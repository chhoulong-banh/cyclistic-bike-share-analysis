# Setup steps 10–17 (archived)

*Moved from `docs/project/setup.md` on 2026-12-08 when the new run started. These steps run the earlier version's analysis scripts, now in `docs/archive/v3/scripts/` and `docs/archive/v3/sql/`. Paths below are as they were; for a working copy, check out tag `v3-closed`.*

## 10. Level 1 analysis (Analyse)
Builds two small summary tables from `clean.trips` (`clean.l1_trip_counts`, `clean.l1_ride_length`), checks them, then prints metrics M1–M6 and the H3 verdict for 2025. One transaction: if a check fails, the file stops and the previous summary tables stay as they were. Expect several minutes on Azure B1ms (it reads ~11M rows three times).

`--allow-write` is required because the file rebuilds the two tables (without it the database refuses the change).

**🪟 Windows**
```
python scripts\run_sql.py sql\04_analyse_l1.sql --allow-write
```
**🍎 macOS / Linux**
```
python3 scripts/run_sql.py sql/04_analyse_l1.sql --allow-write
```
Expected output: no `STOPPED:` line, then 7 result tables (M1 trips · M2 ride length · M3 day of week · M4 month · M5 start hour · M6 bike type + stations · H3 verdict). Your numbers should match `docs/4_analyse/analysis_results.md` §1 exactly if you use the same 24 source files.
- `STOPPED: Check 3a…3d failed` means the summary does not match `clean.trips` — do not use the numbers; the message says which check and by how much.
- Re-running is safe: only the two `l1_` tables are rebuilt; `clean.trips` is never changed.

## 11. Export Level 1 for Tableau (Share)
Tableau Public reads files, not databases. This writes the two Level 1 summary tables to `exports/` as CSV. Read-only in the database; it refuses to export if the summary no longer matches `clean.trips`, and a failed run leaves the old files unchanged.

**🪟 Windows**
```
python scripts\04_export_l1.py
```
**🍎 macOS / Linux**
```
python3 scripts/04_export_l1.py
```
Expected output (actual run, 2026-12-01):
```
exports/l1_trip_counts.csv: 40,394 rows, 10,983,564 trips (= clean.trips ✅)
exports/l1_ride_length.csv: 28 rows, 'all' slices = 10,983,564 trips ✅
```
- In Tableau Public: **Connect → Text file** → `exports/l1_trip_counts.csv`; add `l1_ride_length.csv` as a second data source for medians.
- First time in Tableau? Click-by-click steps with a check value per sheet: [`docs/5_share/dashboard_build_reference.md`](../5_share/dashboard_build_reference.md).
- Shares must be computed from `trip_count` (e.g. `SUM([trip_count])` as % of total per rider type), never typed in. Check: 2025 casual weekend share = 37.2% (`docs/4_analyse/analysis_results.md` §1.1).
- Re-run after any re-run of step 10. Unchanged data gives identical files.

## 12. Level 2 analysis (Analyse)
Builds the station, corridor and segment tables from `clean.trips`, checks them (4a–4g), then prints the H1 and H2 verdicts, segments S1–S4, the unique total, the station and corridor lists and the 2024 stability table. One transaction: if a check fails, the file stops and the previous tables stay as they were. Roughly 10–20 min on Azure B1ms. Same style as step 10.

**🪟 Windows**
```
python scripts\run_sql.py sql\05_analyse_l2.sql --allow-write
```
**🍎 macOS / Linux**
```
python3 scripts/run_sql.py sql/05_analyse_l2.sql --allow-write
```
Expected output: no `STOPPED:` line, then 8 result tables, L2-1 … L2-8. Your numbers should match `docs/4_analyse/analysis_results.md` §2–§3 exactly if you use the same 24 source files.
- `STOPPED: Check 4… failed` means a summary does not match the data — do not use the numbers; the message says which check and by how much.
- Re-running is safe: only the three `l2_` tables are rebuilt; `clean.trips` is never changed. Re-run only if `clean.trips` is rebuilt or a Level 2 definition changes (Decision Log).

## 13. Export Level 2 for Tableau (Share)
Writes the three Level 2 summary tables, plus two ready-to-chart files (segment sizes, scorecard), to `exports/` as CSV. Read-only in the database; refuses to export if the tables no longer match `clean.trips`; a failed run leaves the old files unchanged.

**🪟 Windows**
```
python scripts\05_export_l2.py
```
**🍎 macOS / Linux**
```
python3 scripts/05_export_l2.py
```
Expected output (actual run, 2026-12-02):
```
exports/l2_segment_counts.csv: 84 rows, 10,983,564 trips (= clean.trips ✅)
exports/l2_station_stats.csv: 3,708 rows (stations per year, 50 flagged top-50 each ✅)
exports/l2_member_corridors.csv: 244 rows (member corridors only) ✅
exports/l2_segment_sizes.csv: 32 rows (8 segments per year × rider type) ✅
exports/l2_scorecard.csv: 12 rows (6 verdicts per year) ✅
```
- Re-run after any re-run of step 12. Unchanged data gives identical files.
- In Tableau Public: **Data → New Data Source → Text file** → `l2_segment_sizes.csv`, `l2_station_stats.csv`, `l2_scorecard.csv` ([guide](../5_share/dashboard_build_reference.md) Part I). `l2_segment_counts.csv` and `l2_member_corridors.csv` are for checks and Level 3; they aren't charted.

## 14. Level 3 pieces and tourist share (Analyse)
Splits every clean trip into exactly one piece (Core, Station-only, Route-only, Time-only, None), flags trips touching that year's top-10 casual stations, and checks the pieces against the Level 2 table (3a–3d). One transaction: if a check fails, nothing is kept. Roughly 3–6 min on Azure B1ms.

**🪟 Windows**
```
python scripts\run_sql.py sql\06_analyse_l3.sql --allow-write
```
**🍎 macOS / Linux**
```
python3 scripts/run_sql.py sql/06_analyse_l3.sql --allow-write
```
Expected output: no `STOPPED:` line, then 3 result tables, L3-1 … L3-3. In L3-1, Core must equal S4 from step 12. Actual run, 2026-12-03 (casual trips):
```
2025: Core 82,512 (4.3%) · Station-only 147,530 (7.7%) · Route-only 7,788 (0.4%) · Time-only 403,579 (21.1%) · None 1,274,347 (66.5%)
2024: Core 78,326 (3.9%) · Station-only 139,124 (7.0%) · Route-only 15,979 (0.8%) · Time-only 419,167 (21.0%) · None 1,346,049 (67.3%)
2025 tourist share among trips with a station: all casual 18.1% · Core 3.0% · Station-only 6.2% · Route-only 3.6% · Time-only 15.6%
```

## 15. Level 3 scoring (Recommend)
Exports the Level 3 tables and applies criterion v2 (master_plan §8). Read-only in the database; if any check fails, no file is written.

**🪟 Windows**
```
python scripts\06_score_l3.py
```
**🍎 macOS / Linux**
```
python3 scripts/06_score_l3.py
```
Expected output: one line per piece, then one line for the H2-station campaign reach; `exports/l3_piece_counts.csv`, `l3_tourist_stations.csv`, `l3_scoring.csv`, `l3_station_reach.csv` written. Actual run, 2026-12-03 (reach line added 2026-12-04):
```
Core          4.3%  gate PASS  stability High  channel High    3%: rank 1   5%: below floor
Station-only  7.7%  gate PASS  stability High  channel High    3%: rank 1   5%: rank 1
Route-only    0.4%  gate PASS  stability Low   channel Medium  3%: below    5%: below floor
Time-only    21.1%  gate PASS  stability High  channel Medium  3%: rank 3   5%: rank 2
Station reach (re-run 2026-12-04): S2 226,128 (11.8%) = Station-only 147,530 + Core at stations 78,598; Core on corridors only 3,914 (0.2%)
```

## 16. Level 3 chart for the final report (Act)
Draws `docs/archive/v2_l3_targets.svg` from the two Level 3 exports and `l2_segment_sizes.csv` (both rush-hour windows). No database and no extra packages. It stops without writing if the rank order, channel values or counts no longer match the chart's design (master_plan §8, 2026-12-04).

**🪟 Windows**
```
python scripts\07_chart_l3.py
```
**🍎 macOS / Linux**
```
python3 scripts/07_chart_l3.py
```
Expected output: `docs/archive/v2_l3_targets.svg written`. Re-run after any re-run of step 15.

## 17. Editable PowerPoint version of the chart (Act, optional)
Writes `docs/archive/v2_l3_targets_editable.pptx`: one slide with a native PowerPoint chart you can change yourself (right-click the chart → **Edit Data**; click a bar to recolour it; every text box is editable). Needs `python-pptx` (in `requirements.txt`). Same checks as step 16. The 3% / 5% floors are written as text, not drawn lines, so they stay correct after editing.

**🪟 Windows**
```
python scripts\08_chart_l3_pptx.py
```
**🍎 macOS / Linux**
```
python3 scripts/08_chart_l3_pptx.py
```
Expected output: `docs/archive/v2_l3_targets_editable.pptx written`. Re-running overwrites any manual edits — save your edited copy under another name.

