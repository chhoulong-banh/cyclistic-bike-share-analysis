"""
09_v3_a1_station_sets.py — v3 A1: compare two candidate station sets across 2024 and 2025.

Phase:        Analyze (v3 Phase 2, question A1 — approved for preparation only, 2026-12-06)
Usage:        python scripts/09_v3_a1_station_sets.py
              python scripts/09_v3_a1_station_sets.py --exports-dir <dir> --skip-anchors  (tests)
Inputs:       exports/l2_station_stats.csv    (from scripts/05_export_l2.py; one row per
                                               year × station, all stations)
              exports/l3_tourist_stations.csv (from scripts/06_score_l3.py; top 10 stations by
                                               casual touches per year — called the
                                               "busiest-casual set" in v3)
Outputs:      exports/v3_a1_station_sets.csv  — one row per station in any of the four sets
              exports/v3_a1_set_summary.csv   — set sizes, overlaps, entrants and leavers
              — written only after every check passes. The script REFUSES to run if either
                output already exists: earlier results are never replaced.
Side effects: none outside the two new output files. No database connection, no SQL.
Requires:     the two input exports present (committed in the repo)

What it answers (questions fixed before any result was seen)
- (i)  Same stations across years: for each station selected in 2025, its 2024 value beside its
       2025 value. Reported, no verdict. A station name with no 2024 row is reported as "no
       matching 2024 row found" (blank, never 0): exact-name matching cannot show the station
       was physically absent.
- (ii) Selection rule re-applied each year: which stations the rule picks in 2024 and in 2025.
       Label fixed in advance: "both years" only if the station is in that set in both years.

Units and labels (v3 Phase 1 audit, docs/4_analyse/audit.md §2)
- Counts are STATION TOUCHES (the export's trips_* columns): a trip counts at its start station
  and at its end station; a same-station return counts once. Touches are never distinct trips,
  and touches of different stations or sets are never summed here.
- Member share = member touches / all touches at that station in that year.
- Change % = (2025 − 2024) / 2024 casual touches at the same station name.
- Stations are matched by exact name (data_notes R9: names, not IDs). Names that match only after
  normalising case, spaces, "*" or "/" are FLAGGED for review, never merged (data_notes §5b rule).
- Set C is a volume proxy: it identifies the busiest casual stations, not visitors or intent.
- Neither set is assumed to have higher conversion potential. Station-level timing and
  seasonality are NOT assessed (A2 deferred).
"""
import argparse
import csv
import os
import re
import sys
from pathlib import Path

# ---------------------------------------------------------------------------
# Constants — rules fixed before the run (v3 A1 specification, 2026-12-06)
# ---------------------------------------------------------------------------
REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_EXPORT_DIR = REPO_ROOT / "exports"

STATION_FILE = "l2_station_stats.csv"
BUSIEST_CASUAL_FILE = "l3_tourist_stations.csv"     # historical name; v3 label: busiest-casual
OUT_STATIONS = "v3_a1_station_sets.csv"
OUT_SUMMARY = "v3_a1_set_summary.csv"

YEARS = (2024, 2025)
TOP_N_VOLUME = 50                 # member-heavy rule: among the 50 busiest stations (all riders)
MEMBER_SHARE_MIN = 0.70           # ... with member share of touches >= 70%
BUSIEST_CASUAL_N = 10             # busiest-casual set: top 10 by casual touches

STATION_COLUMNS = {"trip_year", "station", "volume_rank", "in_h2_set",
                   "trips_all", "trips_casual", "trips_member"}
BUSIEST_COLUMNS = {"trip_year", "casual_rank", "station", "trips_casual"}

# Anchors from recorded v2 results (docs/4_analyse/analysis_results.md §3): checked on real exports only.
ANCHORS = {"m_2025": 22, "m_2024": 18, "m_both": 16}

OUT_HEADER = [
    "station",
    "in_member_heavy_2024", "in_member_heavy_2025", "member_heavy_selection",
    "in_busiest_casual_2024", "in_busiest_casual_2025", "busiest_casual_selection",
    "present_2024", "present_2025",
    "casual_touches_2024", "casual_touches_2025", "casual_touch_change_pct",
    "all_touches_2024", "all_touches_2025",
    "member_share_pct_2024", "member_share_pct_2025",
    "volume_rank_2024", "volume_rank_2025",
    "casual_rank_2024", "casual_rank_2025",
    "possible_name_variants",
]


class CheckFailed(Exception):
    """A built-in check failed; nothing is written."""


# ---------------------------------------------------------------------------
# Reading and checking the inputs
# ---------------------------------------------------------------------------
def read_csv(path: Path, required: set) -> list:
    """Read a CSV into a list of dicts and confirm the required columns exist.

    Args:
        path: CSV file.
        required: column names that must be present.
    Returns:
        List of row dicts.
    Raises:
        CheckFailed: file missing or a required column absent.
    """
    if not path.exists():
        raise CheckFailed(f"Missing input {path.name}. Stop: locate or restore the audited "
                          "export (committed in the repo). Do not re-run the v2 export scripts; "
                          "that is not authorised and would query the database.")
    with open(path, newline="", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        missing = required - set(reader.fieldnames or [])
        if missing:
            raise CheckFailed(f"{path.name}: missing columns {sorted(missing)}")
        return list(reader)


def to_int(value: str, where: str) -> int:
    """Parse a non-negative integer, failing loudly instead of guessing."""
    try:
        number = int(value)
    except (TypeError, ValueError):
        raise CheckFailed(f"{where}: not an integer: {value!r}")
    if number < 0:
        raise CheckFailed(f"{where}: negative value {number}")
    return number


def load_stations(rows: list) -> dict:
    """Index station rows by (year, station) and run the station-level checks.

    Checks: only the two study years; no duplicate station in a year; all = casual + member;
    ranks are 1..n in non-increasing order of all touches (ties are not re-ordered here, because
    the export's tie order follows the database collation); the exported member-heavy flag
    equals the rule recomputed from the counts.

    Returns:
        {(year, station): {"all", "casual", "member", "rank", "in_m"}}
    Raises:
        CheckFailed: any check fails.
    """
    stations = {}
    for i, r in enumerate(rows, start=2):
        where = f"{STATION_FILE} line {i}"
        year = to_int(r["trip_year"], where)
        if year not in YEARS:
            raise CheckFailed(f"{where}: unexpected year {year}")
        key = (year, r["station"])
        if key in stations:
            raise CheckFailed(f"{where}: duplicate station {r['station']!r} in {year}")
        rec = {
            "all": to_int(r["trips_all"], where),
            "casual": to_int(r["trips_casual"], where),
            "member": to_int(r["trips_member"], where),
            "rank": to_int(r["volume_rank"], where),
            "in_m": r["in_h2_set"].strip().lower() == "true",
        }
        if rec["all"] != rec["casual"] + rec["member"] or rec["all"] == 0:
            raise CheckFailed(f"{where}: all touches != casual + member (or zero)")
        stations[key] = rec

    for year in YEARS:
        ranked = sorted((v["rank"], v["all"]) for (y, _), v in stations.items() if y == year)
        if not ranked:
            raise CheckFailed(f"{STATION_FILE}: no rows for {year}")
        if [r for r, _ in ranked] != list(range(1, len(ranked) + 1)):
            raise CheckFailed(f"{STATION_FILE}: volume ranks for {year} are not 1..n")
        if any(a < b for (_, a), (_, b) in zip(ranked, ranked[1:])):
            raise CheckFailed(f"{STATION_FILE}: volume rank order disagrees with all touches "
                              f"({year})")

    for (year, name), v in stations.items():
        expected = v["rank"] <= TOP_N_VOLUME and v["member"] / v["all"] >= MEMBER_SHARE_MIN
        if expected != v["in_m"]:
            raise CheckFailed(f"{STATION_FILE}: member-heavy flag wrong for {name!r} ({year})")
    return stations


def load_busiest_casual(rows: list, stations: dict) -> dict:
    """Read the busiest-casual list and check it against the station table.

    Checks: no duplicate station and no duplicate rank in a year; exactly 10 per year, ranks
    1..10; rank order agrees with casual touches (a higher rank never has fewer touches than a
    lower one; equal counts are accepted as ties); each count equals the station table's casual
    touches; no station outside the list has more casual touches than the 10th. A tie at the
    cut-off is reported, not failed, because tie order follows the database collation.

    Returns:
        {year: {station: casual_rank}}
    Raises:
        CheckFailed: any check fails.
    """
    sets = {y: {} for y in YEARS}
    for i, r in enumerate(rows, start=2):
        where = f"{BUSIEST_CASUAL_FILE} line {i}"
        year = to_int(r["trip_year"], where)
        if year not in YEARS:
            raise CheckFailed(f"{where}: unexpected year {year}")
        name, rank = r["station"], to_int(r["casual_rank"], where)
        if name in sets[year]:
            raise CheckFailed(f"{where}: duplicate station {name!r} in {year}")
        if rank in sets[year].values():
            raise CheckFailed(f"{where}: duplicate rank {rank} in {year}")
        if (year, name) not in stations:
            raise CheckFailed(f"{where}: {name!r} not in {STATION_FILE} for {year}")
        if to_int(r["trips_casual"], where) != stations[(year, name)]["casual"]:
            raise CheckFailed(f"{where}: casual touches differ from {STATION_FILE} for {name!r}")
        sets[year][name] = rank

    for year in YEARS:
        if sorted(sets[year].values()) != list(range(1, BUSIEST_CASUAL_N + 1)):
            raise CheckFailed(f"{BUSIEST_CASUAL_FILE}: {year} must have ranks "
                              f"1..{BUSIEST_CASUAL_N}")
        by_rank = sorted((rank, stations[(year, s)]["casual"]) for s, rank in sets[year].items())
        if any(a < b for (_, a), (_, b) in zip(by_rank, by_rank[1:])):
            raise CheckFailed(f"{BUSIEST_CASUAL_FILE}: {year} rank order disagrees with casual "
                              "touches")
        tied_inside = sorted({a for (_, a), (_, b) in zip(by_rank, by_rank[1:]) if a == b})
        if tied_inside:
            print(f"NOTE {year}: tied casual touches inside the busiest-casual list at "
                  f"{tied_inside} (kept as exported; tie order follows the database).")
        cutoff = min(stations[(year, s)]["casual"] for s in sets[year])
        above = [s for (y, s), v in stations.items()
                 if y == year and s not in sets[year] and v["casual"] > cutoff]
        if above:
            raise CheckFailed(f"{BUSIEST_CASUAL_FILE}: {year} misses busier stations {above[:3]}")
        ties = [s for (y, s), v in stations.items()
                if y == year and s not in sets[year] and v["casual"] == cutoff]
        if ties:
            print(f"NOTE {year}: tie at the busiest-casual cut-off with {ties} "
                  "(kept as exported; tie order follows the database).")
    return sets


# ---------------------------------------------------------------------------
# Building the comparison
# ---------------------------------------------------------------------------
def normalise(name: str) -> str:
    """Key used ONLY to flag possible spelling variants; never used to merge stations."""
    key = name.casefold().replace("*", "").replace("/", " & ")
    return re.sub(r"\s+", " ", key).strip()


def selection_label(in_2024: bool, in_2025: bool) -> str:
    """Fixed-in-advance label for rule (ii)."""
    if in_2024 and in_2025:
        return "both years"
    if in_2025:
        return "2025 only"
    if in_2024:
        return "2024 only"
    return "not in set"


def pct(numerator: int, denominator: int) -> str:
    """Percentage to one decimal, or blank when it is undefined."""
    return "" if denominator == 0 else f"{100.0 * numerator / denominator:.1f}"


def build(stations: dict, busiest: dict) -> tuple:
    """Build the per-station rows and the set summary.

    Returns:
        (station_rows, summary_rows)
    """
    member_heavy = {y: {s for (yy, s), v in stations.items() if yy == y and v["in_m"]}
                    for y in YEARS}
    busiest_sets = {y: set(busiest[y]) for y in YEARS}
    in_scope = set().union(*member_heavy.values(), *busiest_sets.values())

    # variant flags: any other station name, either year, with the same normalised key
    by_key = {}
    for (_, name) in stations:
        by_key.setdefault(normalise(name), set()).add(name)

    rows = []
    for name in in_scope:
        r24, r25 = stations.get((2024, name)), stations.get((2025, name))
        variants = sorted(by_key[normalise(name)] - {name})
        rows.append({
            "station": name,
            "in_member_heavy_2024": name in member_heavy[2024],
            "in_member_heavy_2025": name in member_heavy[2025],
            "member_heavy_selection": selection_label(name in member_heavy[2024],
                                                      name in member_heavy[2025]),
            "in_busiest_casual_2024": name in busiest_sets[2024],
            "in_busiest_casual_2025": name in busiest_sets[2025],
            "busiest_casual_selection": selection_label(name in busiest_sets[2024],
                                                        name in busiest_sets[2025]),
            "present_2024": r24 is not None,
            "present_2025": r25 is not None,
            # no matching row → blank, never 0: exact-name matching cannot show physical absence
            # (renames, re-coded IDs and spelling variants, data_notes R9 / §11)
            "casual_touches_2024": r24["casual"] if r24 else "",
            "casual_touches_2025": r25["casual"] if r25 else "",
            "casual_touch_change_pct": (pct(r25["casual"] - r24["casual"], r24["casual"])
                                        if r24 and r25 else ""),
            "all_touches_2024": r24["all"] if r24 else "",
            "all_touches_2025": r25["all"] if r25 else "",
            "member_share_pct_2024": pct(r24["member"], r24["all"]) if r24 else "",
            "member_share_pct_2025": pct(r25["member"], r25["all"]) if r25 else "",
            "volume_rank_2024": r24["rank"] if r24 else "",
            "volume_rank_2025": r25["rank"] if r25 else "",
            "casual_rank_2024": busiest[2024].get(name, ""),
            "casual_rank_2025": busiest[2025].get(name, ""),
            "possible_name_variants": "; ".join(variants),
        })

    # order: member-heavy 2025 first, then busiest-casual 2025, then 2024-only; busiest first
    def order(row: dict) -> tuple:
        group = (0 if row["in_member_heavy_2025"] else 1 if row["in_busiest_casual_2025"]
                 else 2)
        casual = row["casual_touches_2025"] if row["casual_touches_2025"] != "" else -1
        return (group, -casual, row["station"])
    rows.sort(key=order)

    m, c = member_heavy, busiest_sets
    summary = [
        ("member_heavy_2024_size", len(m[2024]), ""),
        ("member_heavy_2025_size", len(m[2025]), ""),
        ("member_heavy_both_years", len(m[2024] & m[2025]), ""),
        ("member_heavy_2025_only", len(m[2025] - m[2024]), "; ".join(sorted(m[2025] - m[2024]))),
        ("member_heavy_2024_only", len(m[2024] - m[2025]), "; ".join(sorted(m[2024] - m[2025]))),
        ("busiest_casual_2024_size", len(c[2024]), ""),
        ("busiest_casual_2025_size", len(c[2025]), ""),
        ("busiest_casual_both_years", len(c[2024] & c[2025]), ""),
        ("busiest_casual_2025_only", len(c[2025] - c[2024]), "; ".join(sorted(c[2025] - c[2024]))),
        ("busiest_casual_2024_only", len(c[2024] - c[2025]), "; ".join(sorted(c[2024] - c[2025]))),
        ("overlap_sets_2024", len(m[2024] & c[2024]), "; ".join(sorted(m[2024] & c[2024]))),
        ("overlap_sets_2025", len(m[2025] & c[2025]), "; ".join(sorted(m[2025] & c[2025]))),
        ("selected_2025_no_matching_2024_row",
         sum(1 for s in m[2025] | c[2025] if (2024, s) not in stations),
         "; ".join(sorted(s for s in m[2025] | c[2025] if (2024, s) not in stations))),
        ("stations_with_possible_name_variants",
         sum(1 for r in rows if r["possible_name_variants"]),
         "; ".join(r["station"] for r in rows if r["possible_name_variants"])),
    ]
    return rows, summary


# ---------------------------------------------------------------------------
# Writing (temp files first; replaced only when everything passed)
# ---------------------------------------------------------------------------
def write_csv(path: Path, header: list, rows: list) -> None:
    """Write rows to <path>.tmp; the caller renames after all checks pass."""
    with open(path.with_suffix(".csv.tmp"), "w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(header)
        for row in rows:
            writer.writerow([row[h] for h in header] if isinstance(row, dict) else row)


def main(argv: list = None) -> int:
    """Run A1. Returns 0 on success, 1 when a check fails (nothing written)."""
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[1])
    parser.add_argument("--exports-dir", type=Path, default=DEFAULT_EXPORT_DIR)
    parser.add_argument("--skip-anchors", action="store_true",
                        help="tests only: skip the checks against recorded v2 set sizes")
    args = parser.parse_args(argv)
    out_dir = args.exports_dir
    targets = [out_dir / OUT_STATIONS, out_dir / OUT_SUMMARY]

    existing = [t.name for t in targets if t.exists()]
    if existing:
        # bounded task: never replace earlier results; the owner decides what to do with them
        print(f"REFUSED — nothing written. Output already exists: {', '.join(existing)}. "
              "Keep it, or move it elsewhere yourself, then run again.")
        return 1

    try:
        stations = load_stations(read_csv(out_dir / STATION_FILE, STATION_COLUMNS))
        busiest = load_busiest_casual(read_csv(out_dir / BUSIEST_CASUAL_FILE, BUSIEST_COLUMNS),
                                      stations)
        rows, summary = build(stations, busiest)
        sizes = {name: value for name, value, _ in summary}

        if not args.skip_anchors:
            # recorded v2 results: a mismatch means the exports are not the audited ones
            got = {"m_2025": sizes["member_heavy_2025_size"],
                   "m_2024": sizes["member_heavy_2024_size"],
                   "m_both": sizes["member_heavy_both_years"]}
            if got != ANCHORS:
                raise CheckFailed(f"set sizes {got} differ from recorded v2 results {ANCHORS}; "
                                  "check the exports are the audited versions")

        expected_rows = len({r["station"] for r in rows})
        if expected_rows != len(rows):
            raise CheckFailed("output has a duplicate station row")

        write_csv(targets[0], OUT_HEADER, rows)
        write_csv(targets[1], ["metric", "value", "stations"], summary)
    except CheckFailed as exc:
        for t in targets:
            t.with_suffix(".csv.tmp").unlink(missing_ok=True)
        print(f"CHECK FAILED — nothing written. {exc}")
        return 1

    for t in targets:
        os.replace(t.with_suffix(".csv.tmp"), t)
    print(f"OK — {len(rows)} stations written to {OUT_STATIONS}; summary in {OUT_SUMMARY}.")
    for name, value, members in summary:
        print(f"  {name}: {value}" + (f"  [{members}]" if members and value <= 10 else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main())
