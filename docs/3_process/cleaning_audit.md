**Status: Passed (2026-12-10)** · Stage 3 Process · Senior Data Analyst (Claude) · passed QA (notes 1–2: Process); fixes recorded in the stage record.

# Cleaning audit

Case deliverable: *documentation of any cleaning or manipulation of data*. Organised by the case study's five Process questions. Tags: [E] evidence · [A] assumption · [U] unknown.
**Verification:** the cleaning built on 2026-11-30 was **reused, checked read-only on 2026-12-09** (`scripts/05_process_check.sql`; every rule effect reproduced exactly). The station-name cleaning was **newly computed** on 2026-12-10 (`scripts/08_station_name_map.sql`, run by the owner).

## 1. What tools were chosen, and why?
| Tool | Job | Why |
|---|---|---|
| PostgreSQL (Azure) | Cleaning rules, checks, all counts | 11.4 million trips: far beyond a spreadsheet's 1,048,576-row limit; SQL keeps each rule as saved, re-runnable code (course 4: spreadsheets versus SQL) [E] |
| Python | Raw checks (DuckDB), loading, a runner that opens read-only sessions unless a script must write | Repeatable runs; a check can't change data by accident [E] |
| No spreadsheets | — | The case's Excel/Sheets steps (add `ride_length`, `day_of_week`) are done in SQL instead, with the same meaning (§3) |

## 2. Has data integrity been ensured?
- Raw data is **never changed**; every cleaning step builds from it, and excluded trips stay inspectable with their reason [E].
- Rows reconcile exactly: raw = removed + kept, in total and per rider type (§4) [E, 05 Q1–Q2].
- Data constraints on the clean table (course 4) all hold [E, 05 Q3]: range (ride length 1 minute–24 hours; day 1–7; hour 0–23), mandatory fields present, unique trip ID, set membership (rider type casual/member; bike type classic/electric), cross-field (end after start; day of week agrees with the start date).

## 3. What steps were taken to clean the data?
**A. Cleaning rules (built 2026-11-30, `sql/03_clean.sql`; applied in order, each removed trip counted once):**
| Rule | What it does | Why |
|---|---|---|
| C1 | Remove e-scooter trips | Scope: bike share [E] |
| C2 | Keep one copy of a trip that appears in two files | 211 trips filed in both May and June 2024 [E] |
| C3 | Keep trips of 1 minute to 24 hours | Removes negative, zero and sub-minute trips (likely false starts or re-docks) and trips over a day (likely unreturned bikes) [A] |
| C4 | Convert text to dates and numbers | All timestamps parse; non-numeric coordinates would become empty (none found) [E] |
| C5 | Take month, weekday, hour and season from the start time | File month ≠ trip month [E] |
| C6 | Station **name** is the key | Station IDs were re-coded in 2025 [E] |
| C7 | Keep trips with no station, flagged | Dropping them would remove about a third of e-bike trips [E] |
| C8 | Remove trips at depots and warehouses | Not customer rides; listed with reasons in `ref.station_map` [E] |

**B. Station-name cleaning (2026-12-10, `scripts/08_station_name_map.sql`; owner decision A: applied in the analysis layer, not by rebuilding):** 39 dated decisions in `analysis.station_name_map`, each with reason and evidence, used through the view `analysis.trips`.
| Kind | Decisions | Example | Evidence |
|---|---|---|---|
| Spaces and stray characters trimmed | all names | "Franklin St & Adams St " → "Franklin St & Adams St" | 06 E1 |
| Spelling variants, one name in use at a time (case, "/" vs "&", "*", a literal "\t") | 14 | "Sheffield Ave & Kingsbury St*" (Feb 2025 only) → "Sheffield Ave & Kingsbury St" | 06 E2, 07 R2: all within 72 m |
| Renames (to the name in use in December 2025) | 11 | Streeter Dr & Grand Ave → **Navy Pier** (July 2025); Buckingham Fountain → Michigan Ave & 11th St (November 2025) | 07 R1: same position, months switch |
| Numbered docks → base name | 6 | "Kingsbury St & Kinzie St 1" → "Kingsbury St & Kinzie St" | 07 R1: 8–21 m |
| Same corner, both names used at once: **7 judgement merges [A]** | 6 + Streeter "/" label = 7 | All are probably two docks at one corner, merged per corner. Fulton Market → Halsted St & Fulton St; LaSalle St & Calhoun Pl → LaSalle St & Washington St; Wood St & Beach Ave → Wood St & Milwaukee Ave (in each, the main name gained a new ID in 2025 and its old ID moved to the new label from Aug or Sep: a new second dock, old one relabelled); Wilton Ave & Diversey Pkwy with and without "*" (0 m, both all year); Fort Dearborn Dr & 31st St with and without "*" (53 m); Leavitt St/North Ave (16 m); Streeter Dr/Grand Ave next to Navy Pier (32 m, Jan–Jul 2025) | 06 E2, 07 R1, 09 S1 (IDs grouped over the year, so a pattern, not proof). Merged because a campaign is placed at a corner, not a dock; Analyse shows the dock split for any recommended merged corner |
| Operational names removed | 2 | "NEW HASTINGS" (about 10 m from the depot) and "Hastings LWS" (same coordinates as "Hastings St Depot LWS", Jun–Oct 2025, 796 trip ends); both missed by C8 | 06 E1; 09 S2 |
**Merge rule [A]:** names merge only when their median classic-bike start positions are within **75 m** (the widest merge is the LaSalle lowercase variant, 72 m; a Chicago block is about 100 m, so 75 m stays at one corner). **Set after the distances were seen** (plan rule 8), so it fits them by construction; the business reason is that a campaign is placed at one corner. The 30 m in 07 was only a search radius for candidates; the older 200 m rule is not used.
Result: 2,027 stored names → 1,987 standard names; 703 trips removed by the view [E, 08 run 4 M3–M4].
One earlier decision is superseded: `ref.station_map` kept "Franklin St & Adams St (Temp)" separate because no permanent name existed; one appears from April 2025 at the same position, so the two are merged.

**C. Columns added (case's Process steps):** `ride_length_min` = end − start in minutes (the case formats it as HH:MM:SS; minutes are used for the 30-minute rule) · `day_of_week` 1 = Sunday … 7 = Saturday (as the case's `WEEKDAY(…, 1)`) · `start_hour`, `trip_month`, `trip_year`, `season` (winter Dec–Feb, spring Mar–May, summer Jun–Aug, autumn Sep–Nov) · `has_start_station`, `has_end_station` (Boolean flags) · in the view: `start_station_std`, `end_station_std`.
**Time:** trip times are Chicago local time, never converted [A, consistent with no trips in the skipped spring hour]; audit times are absolute moments.

## 4. Effect on casual and member trips
| Step | Trips | Casual | % of raw casual | Member | % of raw member |
|---|---:|---:|---:|---:|---:|
| Raw | 11,413,562 | 4,151,155 | | 7,262,407 | |
| − C1 e-scooters | 144,337 | 85,215 | 2.05% | 59,122 | 0.81% |
| − C2 duplicates | 211 | 132 | 0.00% | 79 | 0.00% |
| − C3 length | 285,316 | 151,393 | 3.65% | 133,923 | 1.84% |
| − C8 depots | 134 | 14 | 0.00% | 120 | 0.00% |
| = clean | 10,983,564 | 3,914,401 | −5.70% | 7,069,163 | −2.66% |
| − operational names (view) | 703 | 108 | 0.00% | 595 | 0.01% |
| = `analysis.trips` | 10,982,861 | 3,914,293 | -5.71% | 7,068,568 | -2.67% |
[E, 05 Q1–Q2; 08 run 4 M3; 09 T3]. **Cleaning removes casual trips at about twice the member rate**, mainly e-scooters and the length rule, so every casual figure is a share of **valid bike trips labelled casual**. The view removes 703 trips (42 at NEW HASTINGS, 661 at Hastings LWS): 2024 casual 27, member 12; 2025 casual 81, member 583 [E, 09 T3]. Most depot trips are labelled **member**, so staff movements would otherwise have inflated 2025 member counts slightly [A: staff trips carry a member label].
**Source for the brief's cleaning band A1 (fixed before Analyse):** 2025 only, from 09 T5: removed 83,704 + 81 = 83,785; kept 1,915,675 [E]. Removed = 2025 casual trips removed by C2, C3 and C8 **plus** the casual trips removed by the view (operational, like C8). C1 e-scooters are a scope exclusion, not a quality removal, and are not counted. Kept = 2025 casual trips in `analysis.trips`.
By year [E, 05 Q4]: 2024 casual 1,998,645, member 3,585,096 · 2025 casual 1,915,756, member 3,484,067 (`clean.trips`, before the view). In `analysis.trips`: 2024 casual 1,998,618, member 3,585,084 · 2025 casual 1,915,675, member 3,483,484 [E, 05 Q4 − 09 T3].

## 5. How was it verified that the data is clean and ready?
| Check | Result |
|---|---|
| Stored rule log = rule effects recounted from the rows | ✅ identical [05 Q1–Q2] |
| Data constraints (§2) | ✅ all 0 [05 Q3] |
| Every station-name decision matches a stored name; counts by kind; trips removed; names before/after | ✅ [08 run 4 M1–M4: 38 + 1 decisions, 703 trips, 2,027 → 1,987 names] |
| Hand-checks (plan rule 14) | Variant total traced to the group list (26,845); names after merging counted by hand (1,988), which found one missed merge in run 1; 703 = sum of the 09 T3 split; 2025 casual kept 1,915,675 = 1,915,756 (05 Q4) − 81 |
| Trace to raw (plan step 3.5) | 5 random `analysis.trips` rows next to their `raw.trips` row, one renamed-station trip, no name key with two standard names [09 T1, T2, T4] |
| Earlier validation (2026-12-01) | 5 random clean rows traced to raw before the name mapping; superseded by 09 T1 |

**Course 4 verification checklist:**
| Item | Status |
|---|---|
| Sources of errors | Raw checks before any rule; renames traced to the publisher (§7) |
| Null data | Missing stations kept and flagged; key fields never empty |
| Misspelled words / messy strings | Station names standardised (§3B) |
| Mistyped numbers | Coordinates typed; none invalid |
| Extra spaces and characters | Trimmed, including a literal "\t" |
| Duplicates | C2 |
| Mismatched data types | C4 |
| Messy date formats | All dates parse; one format |
| Misleading column labels | Derived columns named for their meaning (§3C) |
| Truncated data | None found (all 13 columns complete where expected) |
| Business logic | C1, C3, C8; operational name removed |
| Review the goal | Cleaning serves Who / When / Where (§8) |

## 6. Has the cleaning been documented? Changelog (course 4)
| # | Component | What changed | Date | Made by | Decided / approved by | Version | Reason |
|---|---|---|---|---|---|---|---|
| 1 | `clean.trips_all`, `clean.trips`, `clean.rule_log` | Built from raw with C1–C8 | 2026-11-30 | Owner (ran `scripts/03_clean.py`) | Rules approved by the owner, 2026-11-30 (earlier records) | Build 1 | Make raw data fit for analysis |
| 2 | — | Build 1 checked read-only; reused | 2026-12-09 | Owner (ran 05) | Owner (decision A) | Build 1 | Avoid an unnecessary rebuild |
| 3 | `analysis` schema: name key, `station_name_map`, `station_names`, view `analysis.trips` | Station-name cleaning, 37 decisions | 2026-12-10 | Owner (ran 08) | Senior Data Analyst (method, plan §2.2) | Map run 1 | Course 4 checklist: spaces, inconsistent strings; renames |
| 4 | `analysis.station_name_map` | Rockwell row added (literal "\t") | 2026-12-10 | Owner (re-ran 08) | Senior Data Analyst | Map run 2 | Hand-count found one missed merge |
| 5 | `analysis.station_name_map` | Map cleared and refilled each run; Wilton, Fort Dearborn, Leavitt reclassified as same corner [A]; one 75 m merge rule | 2026-12-10 | Owner (re-ran 08) | Senior Data Analyst | Map run 3 | QA note 1: Process, items 2 and 3 |
| 6 | `analysis.station_name_map` | "Hastings LWS" excluded as a depot; same-corner reasons updated with station IDs | 2026-12-10 | Owner (re-ran 08) | Senior Data Analyst | Map run 4 | 09 S1 and S2 |
| 7 | `analysis.station_name_map` | Reasons only: all 7 same-corner merges tagged judgement [A]; merge rule text (72 m widest, set after seeing) | 2026-12-10 | Owner (re-ran 08) | Senior Data Analyst | Map run 5 | QA note 2: Process, items 1–2 |
Every decision row carries its own reason, evidence, decider and date in the database.

## 7. Data-quality feedback (course 4: fix the source)
The station-name problems start at the publisher: stations are renamed, split into numbered docks or given temporary labels ("*", "(Temp)", stray characters) without notice, and depot names ("NEW HASTINGS", "Hastings LWS") appear as stations under labels the depot list does not cover. Some "*" labels (Wilton, Fort Dearborn) are separate charging docks (IDs reading "chargingstx"), so a corner can have two docks with almost the same name. These can't be fixed at source by this project. **For the campaign team:** check station names and signage on the ground before placing material; a station's name in the data may not be its current name.

## 8. Is the cleaned data fit for Who, When and Where?
| Question | Verdict | Limit |
|---|---|---|
| **Who** | **Fit** | Uses day, hour and length; the round-trip check (A2) compares standard station names, so merged numbered docks turn a few trips into round trips (tiny effect); cleaning band A1 covers what cleaning removed |
| **When** | **Fit** | All 24 months present in both years |
| **Where** | **Fit at station level with standard names** | About a third of e-bike trips have no station, so station results lean toward classic-bike riding; 7 merges of probably separate docks at one corner are a judgement [A], including Navy Pier (the busiest) and Wilton Ave & Diversey Pkwy; Where ranks **corners (standard names), not single docks** (to Lily in PROCESS-01); names may differ on the ground (§7) |

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*

## 9. Items carried from the earlier notes (`data_notes.md`, removed 2026-12-10)
The earlier notes (written 2026-11-30 to 2026-12-06, before this project's brief) were checked line by line. Every open item or decision is placed here or in another current record; nothing was dropped. The old file stays in git history.

| Earlier item | Where it lives now | Status |
|---|---|---|
| Definitions: ride length in minutes; day 1 = Sunday; seasons; trip times Chicago local time, never converted | §3C here | Current |
| Audit times stored as absolute moments, shown in the owner's zone (`DB_TIMEZONE`, Australia/Melbourne, same offset as Sydney) | §3C here (audit times) | Current |
| Commute windows (weekdays 07:00–09:00 and 16:00–18:00) | Replaced by the brief's everyday-style trip (weekday, 06:00–19:59, 30 min or less) | Superseded by the brief; not used |
| US public holidays counted as weekdays | Brief, everyday-style definition [A]: about 10 days a year, too few to change the share | Current, stated in the brief |
| Cleaning build: `scripts/03_clean.py` on 2026-11-30, 820 s; evidence `clean.rule_log` | §4 here; changelog row 1 | Current |
| Earlier station decisions in `ref.station_map`: depots excluded by C8 (Hastings St Depot LWS, Hubbard St Depot, Base - 2132 W Hubbard, w. Chicago Warehouse, West - Chi - Cassette Repair); "Public Rack - Mobile Ave & Archer Ave" kept ("Mobile" is the street) | §3A C8 here | Current |
| Temporary docks kept separate: Franklin St & Adams St (Temp), Wood St & Taylor St (Temp), Kildare Ave … TEMPORARY (448 m from the permanent dock) | Franklin (Temp) now merged (§3B); Wood St & Taylor St (Temp) still has no permanent name in the data, so stays separate; Kildare stays separate (448 m, beyond the 75 m merge rule) | Current |
| Load reconciliation: 24 of 24 files loaded, rows match per file, 11,413,562 in total | `data_source.md` §1 and §5, from `scripts/04_prepare_check.sql` (Q1–Q8, all matched 2026-12-09) | Current |
| Raw checks R1–R10 | `docs/2_prepare/raw_checks_results.md`; summarised in `data_source.md` §5, §7 | Current |
| Validation 2026-12-01 (rule checks all 0; 5 rows traced; cross-checks R1, R3 = C2 = 211, R5 = C1 = 144,337) | §5 here: re-run as 05 Q1–Q3 and 09 T1 on the final data | Superseded by 05 and 09 |
| Spelling variants, stray spaces, Navy Pier absent from 2024 | Fixed by the station-name map (§3B); the Navy Pier rename joins both years | Resolved |
| Possible depot names "Hastings LWS", "NEW HASTINGS" (661 + 42 trips) | Excluded in the map after the 09 S2 position check (§3B) | Resolved (missed in the first draft of this audit; see the stage record) |
| E-bike trips without a start station (31.7% in 2025) | §8 here (Where limit) and `data_source.md` §7 | Current limit |
| Source gaps G1 licensor name, G2 rider types not mapped to "casual", G3 publisher's removal of staff and short trips not borne out | `data_source.md` §4 (G1) and §7 (G2 rider-type label, G3 staff trips) | Current limits |
| Lines about a sample file and a final report from earlier versions | Not in this project | Dropped: stale |
