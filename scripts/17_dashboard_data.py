"""
17_dashboard_data.py — Share: small CSV files for the Tableau dashboard, taken from saved exports (no database).

Stage:        5 Share (plan step 5.1, dashboard specification)
Usage:        python scripts/17_dashboard_data.py
Inputs:       exports/10_descriptive.txt (D2), 11_who.txt (W1), 12_when.txt (N2), 13_where.txt (P2, P6),
              15_descriptive_more.txt (H2)
Outputs:      exports/dashboard/*.csv (5 files; counts only, shares are calculated in Tableau)
Side effects: writes the CSV files only
Requires:     Python 3 standard library
Checks:       each file's totals are printed and compared with the expected totals in results.md; the script
              stops with an error if any differs (plan rule 14, check the checker)
Privacy:      aggregates only (no trip rows); allowed under the Divvy Data License (data source record)
"""
import csv, os, re, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
EXP = os.path.join(ROOT, 'exports')
OUT = os.path.join(EXP, 'dashboard')


def tables(name):
    """Return the export's result tables, in order, as lists of row lists (header first)."""
    text = open(os.path.join(EXP, name), encoding='utf-8-sig').read().replace('\r', '')
    out = []
    for block in text.split('\n\n'):
        lines = [l for l in block.split('\n') if '|' in l and not set(l.strip()) <= set('-+')]
        if len(lines) >= 2:
            out.append([[c.strip() for c in l.split('|')] for l in lines])
    return out


def num(s):
    return int(s.replace(',', ''))


def write(name, header, rows):
    os.makedirs(OUT, exist_ok=True)
    with open(os.path.join(OUT, name), 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(header)
        w.writerows(rows)


def expect(label, got, want):
    print(f'{label}: {got:,} (expected {want:,})')
    if got != want:
        sys.exit(f'CHECK FAILED: {label}')


# 1. Weekday trips by start hour, 2025 (15 H2)
h2 = tables('15_descriptive_more.txt')[1][1:]
rows = [[r[0], int(r[1]), num(r[2])] for r in h2]
write('hour_weekday_2025.csv', ['rider_type', 'start_hour', 'trips'], rows)
expect('hour casual weekday 2025', sum(r[2] for r in rows if r[0] == 'casual'), 1203161)
expect('hour member weekday 2025', sum(r[2] for r in rows if r[0] == 'member'), 2669341)

# 2. Trips by day of week, both years (10 D2)
d2 = tables('10_descriptive.txt')[1][1:]
rows = [[num(r[0]), r[1], int(r[2]), r[3], num(r[4])] for r in d2]
write('day_of_week.csv', ['trip_year', 'rider_type', 'day_of_week', 'day_name', 'trips'], rows)
expect('day casual 2025', sum(r[4] for r in rows if r[0] == 2025 and r[1] == 'casual'), 1915675)
expect('day member 2025', sum(r[4] for r in rows if r[0] == 2025 and r[1] == 'member'), 3483484)

# 3. Trips by month and group, both years (12 N2); casual = everyday-style + leisure-style
n2 = tables('12_when.txt')[1][1:]
rows = []
for r in n2:
    y, m = num(r[0]), int(r[1])
    rows += [[y, m, f'{y}-{m:02d}-01', 'casual', 'everyday-style', num(r[2])],
             [y, m, f'{y}-{m:02d}-01', 'casual', 'leisure-style', num(r[3])],
             [y, m, f'{y}-{m:02d}-01', 'member', 'member', num(r[4])]]
write('month.csv', ['trip_year', 'month', 'month_start', 'rider_type', 'trip_style', 'trips'], rows)
expect('month everyday 2025', sum(r[5] for r in rows if r[0] == 2025 and r[4] == 'everyday-style'), 837991)
expect('month casual 2025', sum(r[5] for r in rows if r[0] == 2025 and r[3] == 'casual'), 1915675)

# 4. Who: everyday-style share by year (11 W1)
w1 = tables('11_who.txt')[0][1:]
rows = [[num(r[0]), num(r[1]), num(r[2])] for r in w1]
write('who_share.csv', ['trip_year', 'casual_trips', 'everyday_trips'], rows)
expect('who everyday 2025', [r[2] for r in rows if r[0] == 2025][0], 837991)

# 5. Where: the 10 corners (13 P2) with site type; commuter-type = in the 2025 member top 10 (13 P6)
t13 = tables('13_where.txt')
p2, p6 = t13[1][1:], t13[5][1:]
member_top = {r[0] for r in p6}
visitor = {'Navy Pier', 'DuSable Lake Shore Dr & Monroe St', 'DuSable Lake Shore Dr & North Blvd',
           'Millennium Park', 'Shedd Aquarium', 'Theater on the Lake', 'Dusable Harbor'}   # judgement [A]
rows = []
for r in p2:
    if not r[5].startswith('RECOMMENDED'):
        continue
    kind = 'commuter-type' if r[0] in member_top else ('visitor site' if r[0] in visitor else 'other')
    rows.append([r[0], num(r[1]), int(r[2]), num(r[3]), int(r[4]), kind])
write('corners.csv', ['corner', 'trips_2025', 'rank_2025', 'trips_2024', 'rank_2024', 'site_type'], rows)
expect('corners listed', len(rows), 10)
expect('Navy Pier 2025', [r[1] for r in rows if r[0] == 'Navy Pier'][0], 30889)
print('All checks passed; files in exports/dashboard/')
