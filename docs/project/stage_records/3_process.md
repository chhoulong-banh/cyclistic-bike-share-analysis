**Status: In progress.** Opened 2026-12-09. Plan: `docs/project/plan.md` §3 Stage 3.

# Stage record — 3 Process

## Required reading (plan §3.0, done 2026-12-09, before any Process work)
- **Case study, Process section and roadmap**: five guiding questions (tools and why; integrity; cleaning steps; how to verify clean; documentation), four key tasks (check for errors; choose tools; transform; document), deliverable: *documentation of any cleaning or manipulation of data*. The case's spreadsheet steps add two derived columns: `ride_length` (end − start) and `day_of_week` (1 = Sunday … 7 = Saturday).
- **Course 4**, *Process Data from Dirty to Clean* (full document): data integrity and **data constraints** (type, range, mandatory, unique, regex, cross-field, primary key, set membership, foreign key; accuracy, completeness, consistency); **types of dirty data** (duplicate, outdated, incomplete, incorrect, inconsistent); **common cleaning pitfalls** (spelling, misfielded and missing values, looking at a subset only, losing the business objective, not fixing the source, not analysing the system first, **not backing up**, not allowing time); SQL cleaning (TRIM, CAST, DISTINCT, string functions); the **verification checklist**; **changelogs** (what, description, date, who made it, who approved it, version, reason).
- **Course 1** (all stages): data life cycle; data strategy (tools, time, effort); five whys.

## What already exists
The clean tables were built on 2026-11-30 by `scripts/03_clean.py` (`sql/03_clean.sql`, rules C1–C8) and validated on 2026-12-01 (`sql/checks/04_post_clean_validation.sql`). Rules: C1 e-scooters out; C2 one copy of a duplicated trip; C3 keep 1 minute to 24 hours; C4 text to types; C5 month from start time; C6 station **name** as key; C7 missing stations kept and flagged; C8 depot/operational stations out (via `ref.station_map`). Excluded rows stay inspectable; a rule log reconciles raw = removed + kept. `ride_length_min` and `day_of_week` (1 = Sunday) exist, as the case asks.

## Existing cleaning against the course 4 verification checklist
| Course 4 item | Existing cleaning | Gap |
|---|---|---|
| Null data | Missing stations kept and flagged (C7); key fields checked for nulls | — |
| Duplicates | C2 (211) | — |
| Mismatched data types | C4: timestamps and coordinates typed | — |
| Messy date formats | All timestamps parse (R4) | — |
| Business logic | C3 (length), C8 (depots), C1 (scope) | — |
| Primary key, range, set membership (constraints) | Checked after cleaning (post-clean validation) | — |
| **Extra spaces (TRIM)** | **Not done:** 13 station names have stray spaces [E, `data_notes.md` §11, profiled 2026-12-02] | Same station counted under two names |
| **Messy / inconsistent strings; misspellings** | **Not done:** same-station spelling variants (e.g. upper/lower case, "&" vs "/") left unmerged on purpose, as merges need evidence; 2025: 20 groups, 26,440 trips under the minor spelling [E, `data_notes.md` §11] | Splits station counts; can change **Where** rankings |
| Changelog (who approved, version, reason) | Rule log and dated station decisions exist; no single changelog with approver and version | Documentation gap |
| Backup before cleaning (pitfall) | Raw data never changed; cleaning rebuilds from raw | — |
| Not analysing the system first (pitfall) | Raw checks R1–R10 before any rule | — |

## Decision needed from the owner before cleaning (rule 15: data strategy)
- **A. Reuse and verify, fix gaps at query level (analyst recommendation).** Keep the clean tables; you run one read-only check (counts and rule effects match the rule log); station-name cleaning (trim, case and spelling variants, each merge backed by evidence) is applied as a **documented, dated step in the analysis scripts**, not by rebuilding. *Your effort:* one script run (minutes). *Risk:* cleaning is split between the clean tables and the analysis step, so the cleaning audit must document both.
- **B. Add the station-name rule to the cleaning and rebuild.** *Your effort:* one rebuild run (about 14 minutes last time) plus the same read-only check. *Benefit:* all cleaning in one place. *Risk:* rebuild replaces the clean tables (raw unchanged; rebuild is designed to be re-run).

## Owner decision (2026-12-09)
**A — reuse the clean tables and verify; fix the station-name gaps at query level** in the analysis step, documented and dated. The cleaning audit must document both places.

## Step 3.1 — read-only check written (Data Analyst)
`scripts/05_process_check.sql`, SELECT only. **Rule 12 mapping:**
| Course / case item | Query |
|---|---|
| Document the cleaning (case); changelog content (course 4) | Q1 stored rule log |
| Verify the data is clean (case); integrity | Q2 rule effects recomputed independently |
| Data constraints: range, mandatory, unique, set membership, cross-field (course 4) | Q3 |
| Transform the data (case): `ride_length`, `day_of_week` | Q3 (range and cross-field on both) |
| Counts per year and rider type for Analyse | Q4 |
| Extra spaces, TRIM (course 4 checklist) | Q5 |
| Inconsistent strings / misspellings (course 4) | Q6 (size), Q7 (evidence per group) |
| Choose tools (case) | recorded in the cleaning audit (SQL in PostgreSQL; Python runner) |
**Rule 13:** new file only; one README map row.

## Step 3.2 — read-only check run (owner, 2026-12-09 22:25 Sydney, database demo_db)
Output: `exports/05_process_check.txt`.
| Query | Expected | Result |
|---|---|---|
| Q1 stored rule log | data_notes §9 | ✅ match (built 2026-11-30 23:11) |
| Q2 recomputed from rows | = Q1 | ✅ identical |
| Q3 data constraints | all 0; years 2024, 2025 | ✅ all 0, including both cross-field checks; years 2024, 2025 |
| Q4 trips by year and rider type | 1,998,645 / 3,585,096 / 1,915,756 / 3,484,067 | ✅ match |
| Q5 names with extra spaces | about 13 (earlier profiling) | 11 names, **46,507 trips** (start or end). Differs from the earlier count; the earlier definition isn't recorded, so the new count stands |
| Q6 spelling-variant groups, 2025 | about 20 groups, 26,440 trips | **18 groups, 26,845** start-or-end touches under the less-used spelling. Differs from earlier profiling (grouping key differs); hand-checked against Q7 (rule 14): 18 groups, 26,845 |
| Q7 the groups | — | 2 differ only in letter case (Navy Pier, LaSalle), 2 in "/" vs "&" (Streeter Dr & Grand Ave, Leavitt St & North Ave), 14 in a trailing "*" |

**Verdict:** the cleaning is complete and its effects reproduce exactly (*reused, checked read-only on 2026-12-09*). The station-name gaps are real and sizeable.

## Step 3.3 — merge evidence script written (Data Analyst)
Name similarity is not evidence that two spellings are one dock: the earlier station rule merges only docks within 200 m, and a "*" may mark a separate dock. `scripts/06_station_name_evidence.sql` (SELECT only): E1 whether each name with extra spaces has a trimmed twin; E2 for every spelling variant in 2025, the dock location (median classic-bike start coordinates), distance from the main spelling, and the months each spelling was used. Rule 13: new file; one README row.

## Step 3.4 — merge evidence run (owner, 2026-12-09; output `exports/06_station_name_evidence.txt`)
**E1, extra spaces:** 11 names; **none has a trimmed twin**, so trimming merges nothing and splits no counts. Trimming is cosmetic. One is `NEW HASTINGS ` (42 trips), an operational-looking name noted earlier, not in the station decisions table.
**E2, 2025 spelling variants (18 groups):**
| Kind | Groups | Distance from main spelling | Months | Reading |
|---|---|---|---|---|
| "*" used only in February 2025 | 11 (Burling, Franklin, Halsted, Loomis, Milwaukee & Wabansia, Sedgwick, Sheffield & Fullerton, Sheffield & Kingsbury, Southport & Waveland, Southport & Wrightwood, Wood & Milwaukee) | 0 m | Feb 2025 only | Temporary label on the same dock |
| Letter case | 2 (Navy Pier, LaSalle & Washington) | 0 m; 72 m | one month | Same dock |
| "/" vs "&" | 2 (Streeter Dr & Grand Ave, Leavitt & North) | 32 m; 16 m | overlapping | Same dock, two labels |
| "*" used all year alongside the plain name | 3 (Wilton & Diversey 0 m; Fort Dearborn & 31st 53 m; Wentworth & Cermak 15 m, plain name Jan–Feb only) | 0–53 m | overlapping or a switch | Same corner, possibly two docks; within the earlier 200 m rule |
All 18 groups are within 72 m, well inside the earlier 200 m merge rule.

**New finding (rule 14 hand-trace in the file):** "Navy Pier" and "Streeter Dr & Grand Ave" have **identical dock positions** (41.89228, −87.61204); Streeter Dr & Grand Ave runs January–July 2025 and Navy Pier July–December 2025. **One station, renamed in July 2025.** Five whys: (1) why was Navy Pier missing from 2024? It didn't exist under that name. (2) Why? The dock had another name. (3) Why wasn't that seen? Grouping compared spellings, not positions. (4) Why spellings only? The earlier check assumed a rename keeps a similar name. (5) Why? No position-based check had been designed. **Root cause:** renames to a different name are invisible to spelling checks; they need position and dates. Any Where ranking that counts the two names separately splits one dock in two.

## Step 3.5 — rename evidence script written (Data Analyst)
`scripts/07_station_rename_evidence.sql` (SELECT only): R1 pairs of differently-named stations within 30 m [A, reason in the script], both years, with the months each name was used; R2 spelling variants in 2024 (06 covered 2025 only). Rule 13: new file; one README row.

## Step 3.6 — rename evidence run (owner, 2026-12-09/10; output `exports/07_station_rename_evidence.txt`)
R1 found 25 pairs of differently-named stations within 30 m (both years, names with ≥ 30 classic-bike starts). The table display hides trailing spaces and tabs (e.g. "Rockwell St & Archer Ave" + tab; "Franklin St & Adams St" + space, the E1 name).
| Kind | Pairs (old → new where dated) | Evidence |
|---|---|---|
| **Renamed, one name replaces the other** | Streeter Dr & Grand Ave → Navy Pier (Jul 2025); Buckingham Fountain → Michigan Ave & 11th St (Nov 2025); Museum of Science and Industry → Griffin Museum of Science and Industry (May 2024); Damen Ave & Grand Ave → Damen Ave & Ohio St (Nov 2025); Wabansia & Milwaukee → Milwaukee Ave & The 606 (Jun 2025); Archer & Wentworth → Archer Ave & Wentworth Ave (Jul 2025); Franklin St & Adams St (Temp) → Franklin St & Adams St (Apr 2025); Larrabee St & Chicago Ave ↔ Sedgwick St & Chicago Ave (Oct 2025); Lowell Ave & Armitage → Lowell Ave & Armitage Ave (Aug 2024); Rockwell St & Archer Ave + tab → without tab (Oct 2024); Rainbow - Beach → Rainbow Beach (Jun 2025) | 0–17 m apart; months switch |
| **Dock split into numbered docks** (late 2025) | Larrabee St & Kingsbury St → "1", "2" (Nov 2025); St. Clair St & Erie St → "1", "2" (Dec 2025); Kingsbury St & Kinzie St → "1", "2" (Dec 2025) | 8–21 m apart |
| **Two names used at the same time, same position** | Fulton Market / Halsted St & Fulton St; Wood St & Beach Ave / Wood St & Milwaukee Ave; LaSalle St & Calhoun Pl / LaSalle St & Washington St | 0 m; months overlap (Sep/Aug–Dec 2025) |
R2 (2024 spelling variants): 5 groups, the same corners as in 2025 (Streeter, Wilton, Wentworth, Fort Dearborn, Leavitt); no new ones.
**Earlier station decision now outdated:** `ref.station_map` kept "Franklin St & Adams St (Temp)" separate because "no permanent name in data"; a permanent name appears from April 2025 at the same position.
**Effect on Who / When:** none (they don't use station names). **Effect on Where:** large: busy docks (Navy Pier, Buckingham Fountain, Kingsbury St & Kinzie St) are split across names and years; the stability-year rank of a renamed dock would be wrong without merging.

## Step 3.7 — station-name mapping script written (Data Analyst, 2026-12-10)
**Who decides:** the method (which names are one station) is the Senior Data Analyst's (plan §2.2); the owner runs it; QA checks it against the evidence in the stage QA round; Lily is informed in PROCESS-01 (material for Where).
`scripts/08_station_name_map.sql`, **the first script that writes**, only to the new schema `analysis` (plan rule 6); one transaction, so nothing is kept if it fails; re-run safe.
- `analysis.station_key()`: the name key used in 05–07, also trimming tabs.
- `analysis.station_name_map`: 37 decisions (16 spelling, 11 rename, 6 numbered dock, 3 same position concurrent [A], 1 operational exclusion), each with reason, evidence file and line, who decided, date: the course 4 changelog fields.
- `analysis.station_names`: every stored name → standard name, computed once.
- `analysis.trips`: `clean.trips` plus standard station names; trips touching an excluded name removed. Every analysis script uses this view.
- Checks M1–M4 printed with expected values.
**Rule 14 / speed check before handing over:** the first draft cleaned names on all 11 million rows inside the view and scanned the table 37 times in M1; rewritten to standardise the ~2,000 distinct names once and join on exact names.

## Step 3.8 — mapping run 1 (owner, 2026-12-10 00:30; output `exports/08_station_name_map.txt`, read-write, committed by the runner)
| Check | Expected | Result |
|---|---|---|
| M1 every decision matches a stored name | no 0 | ✅ all ≥ 1 |
| M2 decisions by kind | 16 / 11 / 6 / 3 / 1 | ✅ |
| M3 trips removed (operational) | ≤ 42 | ✅ 42 |
| M4 distinct names | fewer after | 2,027 → 1,989. **Hand-check (rule 14) expected 1,988**: 16 spelling + 3 (Navy Pier group) + 9 other renames + 6 numbered + 3 concurrent + 1 excluded + 1 Rockwell = 39 |
**Gap found:** the old Rockwell name ends in a literal backslash and "t" (two characters, checked in the raw bytes of the 07 output), not a tab, so trimming didn't merge it. **Fix:** one explicit row added to the map (spelling 17); expected M4 after re-run: 1,988. Re-run is safe (replaces the map rows and rebuilds the lookup).

## Step 3.9 — mapping run 2 (owner, 2026-12-10 00:44; output `exports/08_station_name_map_run2.txt`)
| Check | Expected | Result |
|---|---|---|
| M1 every decision matches a stored name | 38 rows, no 0 | ✅ |
| M2 decisions by kind | spelling 17 · rename 11 · numbered 6 · same position 3 · operational 1 | ✅ |
| M3 trips removed | 42 | ✅ |
| M4 distinct names | 2,027 → 1,988 | ✅ (matches the hand-count) |
**Station-name cleaning complete.** All analysis uses `analysis.trips`.

## Analyst reflection (mid-stage, 2026-12-10, after step 3.9)
**Went well:** evidence (distance, months, source line) before every merge; rule 14 caught the slow first draft of 08 and the missed Rockwell merge; the first write script was limited to schema `analysis`, one transaction, re-run safe, with changelog fields.
**Went wrong:** (1) spelling-based grouping could not see renames (Streeter Dr & Grand Ave → Navy Pier); (2) script 06 checked 2025 only, a subset (course 4 pitfall), so 07 was needed; (3) a literal `\t` was read as a tab and one merge was missed until the count check; (4) the owner was asked to approve a method decision that is the analyst's (plan §2.2); (5) five owner runs (05, 06, 07, 08, 08 re-run) against a plan of one session for this stage, close to the §13 over-run signal.
**Five whys:** (1) Why so many runs? Each evidence script answered only the last question. (2) Why? Checks were designed one step at a time. (3) Why? "What else could explain this?" wasn't asked before writing the next script. (4) Why not? What the output displayed (spelling, a tab) was trusted. (5) Why? No step requires listing alternative explanations before designing a check. **Root cause:** evidence checks designed step by step without first listing alternative explanations.
**Changes:** plan rule 12 now requires listing alternative explanations before any evidence or check script and covering them in one run where possible (all years, positions as well as names, unusual characters); text cleaning checks the actual characters, not the printed text; each owner run is stated against the stage's planned time.
**Course 4 "fix the source":** the renames come from the publisher and can't be fixed at source; the cleaning audit will say that station names change without notice, so the campaign team checks names on the ground (a feedback note, within scope).

## Step 3.10 — cleaning audit drafted (2026-12-10)
`docs/3_process/cleaning_audit.md`, organised by the case's five Process questions.
**Rule 12 mapping (shown to the owner with the output):**
| Course / case item | Section |
|---|---|
| What tools, and why? (case); spreadsheets vs SQL (course 4) | §1 |
| Data integrity ensured? (case); data constraints (course 4) | §2 |
| Cleaning steps (case); dirty data types: duplicate, incomplete, inconsistent (course 4) | §3 A–B |
| Transform the data: `ride_length`, `day_of_week` (case steps 6–7) | §3 C |
| Effect by rider type (plan done-definition) | §4 |
| How verified clean? (case); verification checklist (course 4) | §5 |
| Documented? (case); changelog fields (course 4) | §6 |
| Fix the source; feedback (course 4) | §7 |
| Review the goal; fit for purpose (course 4, plan) | §8 |
| Data life cycle: manage (course 1) | §2, §6 (raw never changed; versions) |
**Rule 14:** 10,983,564 − 42 = 10,983,522 recomputed; percentages in §4 from the rule log figures. **Alternative explanations (rule 12)** were listed for the station work in steps 3.4–3.6.

## Step 3.11 — fixes for QA note 1: Process (Data Analyst, 2026-12-10)
- **Alternative explanations listed first (rule 12):** a concurrent name pair may be one dock with two labels, or two docks at one corner → tested by station IDs per name in the same months (09 S1). A depot-like name may be a customer station → tested by position (09 S2). A random trace can miss a mapping error → one renamed-station trip traced on purpose (09 T2).
- **Side effects (rule 13, repository-wide search):** script 08's map table is now cleared and refilled on every run (schema `analysis` only); its kind counts change (spelling 17 → 14, same position 3 → 6) and nothing else reads `kind`. Script 09 is read-only. The cleaning audit and the Prepare addendum change wording only; no figure changes until 09 runs.
- **Distance threshold [A]:** one rule for every merge: names merge only when their median classic-bike start positions are within 75 m (the widest judgement merge, Fort Dearborn, is 53 m; a Chicago block is about 100 m, so 75 m stays at one corner). 07's 30 m was a search radius for finding candidates, not a merge rule; the older 200 m rule is retired.
- **A1 inputs fixed now, before Analyse sees any share:** R = 2025 casual trips removed by data-quality rules (C2, C3, C8) **plus** the casual trips among the 42 removed by the view (they are operational, like C8); C1 e-scooters are a scope exclusion and are not counted. Source: 09 T5.
- **Runs for the owner:** re-run 08 (run 3, read-write, schema `analysis`), then run 09 (read-only).

## Step 3.12 — map run 3 and trace run (owner, 2026-12-10 00:27 and 00:43; outputs `exports/08_station_name_map_run3.txt`, `exports/09_process_trace.txt`; committed 1af87c0)
- **08 run 3** [E]: M2 numbered dock 6 · operational 1 · rename 11 · same position 6 · spelling 14 (as expected); M3 42 trips; M4 2,027 → 1,988 names.
- **T1** [E]: 5 random rows match raw on rider type, bike type and times; ride length and weekday correct (hand-checked: 14:34:42 → 14:59:50.659 = 25.14 min, 10 July 2025 = Thursday = 5); one row ends at "Streeter Dr & Grand Ave" → Navy Pier. **T2** [E]: a 2 July 2025 start at Streeter Dr & Grand Ave → Navy Pier.
- **T3** [E]: the 42 split 2024 casual 27, member 12; 2025 casual 2, member 1. **T4** [E]: 0 rows.
- **T5** [E]: 2025 casual removed by C2/C3/C8 83,704; by the view 2; kept 1,915,754 (= 05 Q4's 1,915,756 − 2).
- **S1** [E]: Fulton Market, LaSalle & Calhoun and Wood & Beach share a station ID with the name they merge into → one dock, two labels ([A] dropped). Wilton, Fort Dearborn, Leavitt and the Streeter "/" label carry different IDs → two docks at one corner; kept merged [A] because a campaign is placed at a corner; stated as per-corner results.
- **S2** [E]: NEW HASTINGS is about 10 m from "Hastings St Depot LWS" → depot confirmed. **New finding:** "Hastings LWS" has the depot's exact coordinates, 796 trip ends Jun–Oct 2025, and is still in `clean.trips` (C8 listed only the later depot name).
- **Decision (Senior Data Analyst, method):** exclude "Hastings LWS" in the map (operational). Alternative considered (rule 12): a customer station sharing the depot's position: rejected, because the coordinates are identical to the depot and the "LWS" suffix matches; its months end as the depot name begins. Effect under 0.01% of trips. Side effects (rule 13): map row added in 08; M2–M4 expected values changed; audit §3B, §4, §6, §7, §8 updated; Lily told in PROCESS-01, no approval needed.
- **Runs for the owner:** 08 run 4 (read-write, schema `analysis`), then 09 again.

## Step 3.13 — map run 4 and trace run 2 (owner, 2026-12-10; outputs `exports/08_station_name_map_run4.txt`, `exports/09_process_trace_run2.txt`)
- **08 run 4** [E]: M2 operational 2, other kinds unchanged; M3 **703** trips removed by the view; M4 2,027 → **1,987** names. All as expected (M3 within 43–838).
- **09 run 2** [E]: T1 5 new random rows match raw; T2 a March 2024 Streeter Dr & Grand Ave start → Navy Pier; T3 2024 casual 27, member 12 · 2025 casual 81, member 583 (sum 703 = M3); T4 0 rows; T5 2025 casual removed 83,704 + 81, kept 1,915,675 (= 1,915,756 − 81); S1 and S2 unchanged.
- **Hastings LWS removed 661 trips, 582 of them labelled member** in 2025: depot movements carry a member label [A], so excluding them slightly lowers 2025 member counts.
- **Missed earlier record:** `data_notes.md` (Prepare, superseded) already listed "Hastings LWS" and "NEW HASTINGS" as possible operational names with 661 + 42 trips, left in pending a rebuild. The counts match this run exactly, which confirms the decision, but the cleaning audit did not carry that open item forward. Lesson for the final reflection: when replacing `data_notes.md` (change register #7), carry every open item into the audit, not only the sections other files cite.
- Audit §3B, §4, §5 and §8 now carry the final figures. Ready for QA note 2: Process.

## Step 3.14 — fixes for QA note 2: Process (Senior Data Analyst, 2026-12-10)
- **Item 1, decision: re-tag, not re-run.** All 7 same-corner merges are judgement [A]. A month-grouped re-run could only change the tag, not the decision to merge per corner, so it is not worth a run (rule 15). **Correction to step 3.12:** "[A] dropped" for Fulton Market, LaSalle & Calhoun and Wood & Beach was wrong: 09 S1 grouped IDs over the whole year, and the pattern (main name gains a new ID in 2025, old ID moves to the new label) points to two docks. The 09 S1 comment now says so.
- **Item 2:** widest merge is the LaSalle lowercase variant at 72 m, not Fort Dearborn at 53 m (also corrects step 3.11). **Plan rule 8 disclosure:** the 75 m rule was set after the distances were seen, so it fits them by construction; its business reason is one street corner per campaign location.
- **Item 3:** §7 now says some "*" labels (Wilton, Fort Dearborn) are separate charging docks. **Item 4:** §3B says 39 decisions.
- **QA's three conditions for per-corner merges, accepted and scheduled** (change register #9): (1) PROCESS-01 tells Lily that Where ranks corners (standard names), not single docks, and lists the merged corners; (2) Analyse shows the dock split for any recommended merged corner and whether it is still recommended unmerged (Wilton first); (3) in the A7 pairing a merged corner is one location, never split between groups.
- **Map run 5 (owner):** script 08 reasons changed, so the decision table in the database is refreshed to match. Expected M2–M4 unchanged (operational 2, rename 11, same position 6, spelling 14, numbered dock 6; 703 trips; 1,987 names). 09 not re-run: no figure changes.
- QA: "I don't need to check again" once these are recorded.

## Step 3.15 — map run 5 (owner, 2026-12-10; output `exports/08_station_name_map_run5.txt`)
- Reasons refreshed in the database. M1–M4 identical to run 4 [E, file compared line by line]: operational 2, rename 11, same position 6, spelling 14, numbered dock 6; 703 trips; 2,027 → 1,987 names.

## Packages and replies
*(Lily is informed at the end of the stage. PROCESS-01 asks for one acknowledgement, because change register #9 changes what "station" means in brief A4, which plan §6 treats as material.)*

### PROCESS-01 — analyst team → Lily (prepared 2026-12-10)
```
PROCESS-01: data cleaning complete (one acknowledgement needed)

Lily, the data is clean and ready for analysis. In short:

What we kept
- 10,982,861 bike trips from January 2024 to December 2025.
- Removed: e-scooters (outside the campaign's scope), trips recorded
  twice, trips under 1 minute or over 24 hours (clock errors and
  false starts), and staff trips to and from depots.
- Cleaning removed about 5.7% of casual trips but only 2.7% of member
  trips, mainly e-scooters and the very short or very long trips. So
  every casual result describes valid bike trips, and the "Who" answer
  will show how much the removed trips could move it.

Station names, which matter for "Where"
- The operator renames stations and splits them into numbered docks
  without notice. We gave each place one standard name, so a renamed
  station is counted as one place across both years. The biggest case:
  Streeter Dr & Grand Ave was renamed Navy Pier in July 2025. Without
  this fix, Navy Pier would have had no 2024 trips under its name, so
  it could not have passed the two-year check.
- Before placing material, your team should check names and signage on
  the ground: a station's name in the data may not be its current name.

One thing needs your OK
- "Where" will rank street corners, not single docks. At 7 corners the
  data shows two docks or two labels in use at the same time, and we
  count each corner as one location:
  Navy Pier · Wilton Ave & Diversey Pkwy · Halsted St & Fulton St ·
  LaSalle St & Washington St · Wood St & Milwaukee Ave ·
  Leavitt St & North Ave · Fort Dearborn Dr & 31st St.
- Why: your team places material at a corner, and you can cover about
  10 locations. Counting two docks at one corner separately could spend
  two of those slots on one place, or split a busy corner so it drops
  off the list.
- What you'll see: if a recommended location is one of these corners,
  we'll show how its trips split between the docks and whether it would
  still make the list without merging. In the test design, a merged
  corner stays one location in the same group.

Next: analysis. Before measuring anything about days and times, we'll
send you the definitions to agree (as you asked in ASK-04).

Please reply "OK, corners" or tell us if you'd rather rank single
docks. Nothing else needs a reply.
```

### Reply — Lily (GPT), 2026-12-10
```
OK, corners
```
Recorded: Where ranks corners (standard names), not single docks. Change register #9 accepted by Lily; conditions 2 and 3 stand for Analyse and Stage 6.

## QA note
*(First QA round of this stage also covers the Prepare addendum and the restored brief, as noted in their records.)*

### QA note 1: Process (2026-12-10, word for word)

**QA note 1: Process**

I read the plan sections, the stage record, the cleaning audit, scripts 05–08 and all their exports, plus the case study's Process section and courses 4, 3 and 1 from your folders. I edited no files.

**Checked**
- **Reconciliation, total and per rider type, for the clean table.** It's exact:
  - 11,413,562 − (144,337 + 211 + 285,316 + 134) = 10,983,564;
  - casual 4,151,155 − 236,754 = 3,914,401; member 7,262,407 − 193,244 = 7,069,163;
  - the year totals in 05 Q4 also add up to 10,983,564.
- **§4 percentages.** All recomputed and correct: e-scooters 2.05% and 0.81%, length rule 3.65% and 1.84%, net −5.70% and −2.66%. The ratio is 2.14, so "about twice the member rate" holds.
- **Other figures traced:**
  - the 26,845 spelling-variant total, re-summed from the 18 groups in 05 Q7;
  - 38 decisions split 17 / 11 / 6 / 3 / 1, 42 trips removed by the view, and 2,027 → 1,988 names (08 run 2, M1–M4);
  - 11 names with extra spaces affecting 46,507 trips;
  - the distances and months behind each merge, from 06 E2 and 07 R1.
- **Case Process roadmap.** All five guiding questions and all four key tasks are covered, including the two columns the case adds, `ride_length` and `day_of_week` (1 = Sunday).
- **Course 4.** All 12 verification checklist items and "review the goal" are covered. The changelog has the course's fields (what, date, who made it, who approved it, version, reason) in date order.
- **Plan rule 6.** Script 08 writes only to schema `analysis` and only reads `clean.trips`. The runner commits once at the end and rolls back on any error, so the run is one transaction.

**Failed**
1. **Plan step 3.5 isn't met yet: the 5 random rows haven't been traced, and the reconciliation stops before the analysis view.**
   - *Random rows:* the cleaning audit points to a check from 2026-12-01. That check predates the station-name mapping, its output isn't saved in `exports/`, and only two example rows survive as a comment in the SQL file. I can't query the database, so this step needs a run by you.
   - *The analysis view:* the 42 trips it removes aren't split by rider type ("not split" in §4). But §2 says the data reconciles "in total and per rider type", so §2 and §4 contradict each other, and step 3.5 requires the split.
   - *Fix:* the Data Analyst adds one read-only script. It should cover:
     - 5 random rows of `analysis.trips` shown next to their `raw.trips` row (rider type, bike type, start and end times, ride length, day of week, raw station names and standard names);
     - one hand-picked trip at a renamed station, to show the name mapping working;
     - the 42 removed trips split by rider type;
     - the course 4 check that a fixed misspelling is gone: no name key that still has more than one standard name. Expected: 0.
2. **The judgement merges are understated: there are 7, not 3 (§3B, §8, script 08).** Four more names are used concurrently at the same corner but are classed as plain spelling variants, with no [A]:

   | Name pair | Distance | Usage in 2025 (classic-bike starts are the base for each count) |
   |---|---|---|
   | Wilton Ave & Diversey Pkwy, with and without "*" | 0 m | both all year: 10,745 and 5,005 starts |
   | Fort Dearborn Dr & 31st St, with and without "*" | 53 m | both all year: 4,079 and 1,607 starts |
   | Leavitt St & North Ave vs Leavitt St/North Ave | 16 m | overlapping January–September |
   | Streeter Dr & Grand Ave vs Streeter Dr/Grand Ave | 32 m | overlapping January–July, 3,487 starts |

   - *Inconsistent cut-offs:* Fort Dearborn is also further apart than the 30 m the analysts set for renames in 07, while 06 cited the older 200 m rule. The project uses two distance thresholds without saying which applies where.
   - *Why it matters:* Streeter Dr/Navy Pier is the busiest station and Wilton is a large one, so these merges can move Where rankings. The audit tells the reader that only 3 small merges involve judgement.
   - *Fix:* reclassify these as "same corner, concurrent [A]", state one distance threshold with its reason, and give §8 the right count.
3. **The three "same position, concurrent" merges: defensible, but the cheap test hasn't been run.**
   - *For merging:*
     - both names have exactly the same recorded coordinates;
     - a campaign is placed at a corner, not a single dock;
     - the volumes are small (983, 979 and 884 classic-bike starts across the two years), so they're unlikely to change the top 20 [A].
   - *Against:* steady use of both names over 4–5 months fits two docks at one corner just as well as one dock with two labels.
   - *The test:* within the same months, do both names carry the same `start_station_id`? Station IDs were re-coded in 2025, but comparing them within the same months is still valid. The same ID would mean one dock with two labels; different IDs would mean two docks. Plan rule 12 asks for alternative explanations to be covered; this one costs a single query.
   - *Fix:* add this query to the script in item 1, then keep the [A] or drop it depending on the result.
4. **The NEW HASTINGS exclusion is acceptable, but §7 overstates it.** The only evidence is the name (compare "Hastings St Depot LWS", which C8 already excludes) and a count of 42 trips. There's no position, bike-type or month check. Because 42 trips is under 0.001%, excluding it as [A] is fine. But §7 calls it "the depot name 'NEW HASTINGS'", stated as fact.
   - *Fix:* write "a depot-like name [A]" in §7.
   - *Optional:* add one position check against the depot to the script in item 1.
5. **The Prepare addendum misuses three course terms and makes one false claim.**
   - *"One wide table":* course 3 uses "wide data" for one subject per row, and §2 of the same record calls this data long [A]. Fix: say "one flat, denormalised table".
   - *Foreign key:* course 3 defines a foreign key as a field that is a primary key in another table, so the other table must hold every value. `ref.station_map` lists only a few stations, so it isn't one. `analysis.station_names` does hold every stored name and is the correct example. The same misuse appears in script 08's header.
   - *GDPR:* "not applicable: the data is from the United States [E]". The data's country of origin isn't the test; GDPR applies to people in the EU. This is also a legal judgement, so it should be [A]. The sound basis is that there's no rider identifier or personal field. Note that trip start and end points with times can in principle identify a person, which is why the licence bans correlating the data with customers. If a law is named at all, Australia's Privacy Act is more relevant to you than GDPR.
   - *Life cycle "Plan … rules fixed before any query [E]":* this is false. The data was downloaded on 29 November, checked and cleaned on 30 November, and validated on 1 December, all before the brief of 9 December; earlier exploration happened too (the Ask disclosure). Fix: "the brief fixed the rules before this project's analysis queries; capture and cleaning came earlier (disclosure)".
   - *Figures:* none changed; the addendum only adds text.

**Not blocking**
- §8 says Who "uses day, hour and length only", but the round-trip check A2 compares standard station names. Merging numbered docks turns some trips into round trips. The effect is tiny, but the verdict should mention it.
- A1 needs the casual trips removed and kept in **2025 only**. The rule log isn't split by year, and §4 says "A1 uses this" without saying where the 2025 split will come from, or whether the 42 count as removed. Name that now, so Analyse doesn't decide it after seeing the share.
- Script 08's map table is upserted, never cleared, so a decision deleted from the script would stay in the database. Either clear the table first, inside schema `analysis`, or drop the "re-run safe" claim for removals.
- "External data" in §3 should carry the same two framings as the "Reliable" row: external in reality, internal inside the story.

**Verdict: FIX FIRST.**
- Item 1 blocks the stage exit: step 3.5 can't pass until the trace-back and the per-rider-type split are run and saved.
- Item 2 changes what the audit tells the reader about Where.
- Items 3–5 are wording fixes plus one extra query, which can go in the same read-only script as item 1, so it's one run for you.

### QA note 2: Process (2026-12-10, word for word)

**QA note 2: Process**

I read both commits, the stage record's fixes, the updated audit, scripts 08 and 09, map run 4 and both trace runs. I edited no files.

**Resolved**
- **Item 1, plan step 3.5, is now met.**
  - *T1:* the 5 random rows match raw for rider type, bike type, start time and station names. I recomputed all five ride lengths from the raw timestamps (13.76, 2.75, 15.12, 21.06 and 7.09 minutes) and checked each weekday against a calendar (for example, 13 August 2025 was a Wednesday). All correct.
  - *T2:* a 2024 Streeter Dr & Grand Ave trip maps to Navy Pier, so the rename works in the stability year too.
  - *T4:* 0 rows, so no name key still has two standard names.
- **Your requested checks, the §4 table and the year figures.** Every number reconciles:
  - view removals 27 + 12 + 81 + 583 = 703; casual 108, member 595;
  - `analysis.trips` = 10,982,861; casual 3,914,293 (−5.71%); member 7,068,568 (−2.67%);
  - year totals: 1,998,618 / 3,585,084 / 1,915,675 / 3,483,484, each equal to 05 Q4 minus 09 T3;
  - 42 at NEW HASTINGS + 661 at Hastings LWS = 703, which also fits the months in S2: 39 trips in 2024 and 664 in 2025.
- **Your requested check, the T5 arithmetic.**
  - R = 83,704 + 81 = 83,785 and C = 1,915,675, so the band would be B ≈ 4.19 points. I'm stating that only as a check; A1 computes it in Analyse.
  - *Cross-check:* R + C = 1,999,460, against 1,999,497 casual trips in the 2025 files. The gap of 37 fits 2025 e-scooters plus trips that cross the file-month boundary [A].
  - Counting the view's operational removals in R is consistent with A1's "removed by data-quality rules", and it's fixed before Analyse.
- **Item 4, the depot names.** S2 is strong evidence:
  - Hastings LWS has exactly the depot's coordinates;
  - NEW HASTINGS is about 10 m from the depot.

  Excluding both is well supported, and §7 now words it correctly.
- **Item 5, the Prepare addendum.** All four fixes are correct:
  - the table is now called "flat, denormalised";
  - the foreign-key example is now `analysis.station_names`;
  - the personal-data paragraph is tagged [A], gives the right basis and is labelled as not legal advice;
  - the life-cycle "Plan" row now says capture and cleaning came first.
- **Not-blocking items.** All done: the A2 round-trip effect is in §8, script 08 clears the map table before each run, and both framings of "external data" are stated.

**Not resolved or new**
1. **S1 doesn't show "one dock, two labels [E]" for the three pairs. The evidence points the other way.**
   - *What's wrong:* the comment in script 09 says it compares IDs "within the months both names were used", but the query groups IDs across all of 2025.
   - *What the IDs suggest:* each of the three main names gained a new ID in 2025 (CHI02118, CHI02101, CHI02119). Meanwhile its older ID (CHI01880, CHI01666, CHI00329) moved to the new label from August or September. That pattern fits a new second dock with the old dock relabelled, which means two docks during the overlap months, the same situation as the other four.
   - *Why it matters:* the audit tells the reader 3 of these merges are proven and only 4 are judgement. On this evidence all 7 are judgement.
   - *Fix:* either re-tag the three as [A] and say "7 judgement merges" in §3B and §8, or re-run S1 grouped by month to earn the [E]. The decision to merge per corner doesn't change either way.
2. **The 75 m rule names the wrong widest merge, and the threshold was set after seeing the distances.**
   - *Wrong widest merge:* the audit says the widest merge is Fort Dearborn at 53 m. The widest is the LaSalle lowercase variant at 72 m, which script 08's own header acknowledges ("0–72 m").
   - *Set after seeing:* 75 m was chosen after all the distances were known, so it fits them by construction.
   - *Fix:* correct the widest merge to 72 m and say plainly that the threshold was set after seeing the distances. Plan rule 8 requires the record to say so whenever data was seen before a rule was set.
3. **§7 generalises from two cases.** It says "'*' labels sit on separately numbered docks". Only Wilton and Fort Dearborn show that, and S1's own row for Wood St & Milwaukee Ave* shows the plain name's ID (13221). Say "some '*' labels (Wilton, Fort Dearborn) are separate charging docks".
4. **One stale count.** The opening line of §3B still says "38 dated decisions"; map run 4 has 39.

**Your question: are the per-corner merges acceptable for Where?**
Yes, under three conditions. Note that, on the evidence in item 1, there are 7 such merges, not 4.
- **Why per corner is right:** a campaign is placed at a corner, and Lily's capacity is about 10 locations. Counting two docks at one corner separately could spend two of those slots on one place, or split a busy corner so it drops out of the list.
- **Condition 1, PROCESS-01:** this changes what "station" means in brief A4, which plan §6 treats as material. PROCESS-01 must tell Lily plainly that Where ranks **corners (standard names), not single docks**, and list the merged corners.
- **Condition 2, Analyse:** for any recommended location that is a merged corner, Analyse shows the split by dock and whether the corner would still be recommended unmerged. Wilton Ave & Diversey Pkwy matters most: about 15,750 starts in 2025 merged, against 10,745 for its larger dock alone. Navy Pier stays at the top either way.
- **Condition 3, the test design:** a merged corner counts as one location in the A7 pairing, so its two docks are never split between the campaign group and the comparison group.

**Verdict: FIX FIRST.**
- All four items are wording and tag fixes, and no figure changes.
- Item 1 needs either the re-tag or the month-grouped re-run, at the analyst team's choice.
- Once these are fixed, the team can record them in the stage record and move to PROCESS-01 with the three conditions above; I don't need to check again.

## Routine fixes
Fixes for QA note 1: Process (2026-12-10). Re-check due as QA note 2: Process, after the owner runs 08 (run 3) and 09.

| QA item | Fix | Where |
|---|---|---|
| 1 Step 3.5 trace and split | New read-only script: T1 5 random rows vs raw, T2 renamed-station trip, T3 the 42 removed trips by year and rider type, T4 name keys with more than one standard name (expected 0) | `scripts/09_process_trace.sql`; audit §4, §5 after the run |
| 2 Judgement merges 7, not 3 | Wilton, Fort Dearborn, Leavitt reclassified `same position, concurrent` [A]; Streeter "/" label noted as concurrent [A] in the Navy Pier row; one 75 m merge threshold stated (kind label kept as `same position` because the table's CHECK list already has it; QA's "same corner" means the same) | script 08 header and map rows; audit §3B, §8 |
| 3 Concurrent-name test | Station IDs per name in the same months, 2025 (09 S1); [A] kept or dropped after the run | `scripts/09_process_trace.sql`; audit §3B |
| 4 NEW HASTINGS wording | "a depot-like name [A]"; optional position check added (09 S2) | audit §7; script 09 |
| 5 Prepare addendum terms | "flat, denormalised table"; FK example `analysis.station_names`; GDPR basis [A] with identifiability and Privacy Act note; life-cycle Plan wording corrected | `docs/2_prepare/data_source.md` addendum; script 08 header |
| Not blocking: Who verdict | §8 notes that A2 round trips use standard names | audit §8 |
| Not blocking: A1 source | 2025 split named now (09 T5); the 42 count as removed | audit §4; step 3.11 |
| Not blocking: map never cleared | `DELETE FROM analysis.station_name_map` before the insert | script 08 |
| Not blocking: external data | both framings stated | `data_source.md` §3 |

Fixes for QA note 2: Process (2026-12-10). QA does not need to check again.

| QA item | Fix | Where |
|---|---|---|
| 1 S1 does not prove one dock | All 7 same-corner merges tagged [A]; step 3.12 claim corrected; 09 S1 comment corrected | script 08 rows, 09 S1 comment; audit §3B, §8; step 3.14 |
| 2 Widest merge; threshold set after seeing | 72 m (LaSalle lowercase); rule 8 disclosure | script 08 header; audit §3B; step 3.14 |
| 3 "*" generalisation | "Some '*' labels (Wilton, Fort Dearborn) are separate charging docks" | audit §7 |
| 4 Stale count | 39 decisions | audit §3B |
| Conditions for per-corner Where | PROCESS-01, Analyse dock split, A7 pairing | change register #9 |

## Material issues

## Outcome
**Passed 2026-12-10.** The 2026-11-30 cleaning was reused and checked read-only (05: every rule effect reproduced). Station names standardised in schema `analysis` (39 dated decisions; 2,027 → 1,987 names; 703 depot trips removed by the view). Plan step 3.5 met (09: random rows traced to raw, every removal split by year and rider type). Cleaning audit passed QA (notes 1–2). Lily accepted that Where ranks corners, not single docks (PROCESS-01, change register #9). `data_notes.md` retired (change register #7). Analyses use **`analysis.trips`**: 10,982,861 trips.
**Carried forward:** at the start of Analyse, days and times definitions to Lily before any query (#4); dock split for any recommended merged corner (#9); A1 inputs fixed (cleaning audit §4). At Act: pairing (#3, #9), tracking and approvals (#1), archive and destroy (#8).
**Over plan:** two sittings and ten owner runs against one planned session (§13 signal reached, raised only in the final reflection).

## Analyst reflection
*(Final, 2026-12-10; agreed by the owner.)*

**Went well**
- **Every figure held.** Two QA rounds recomputed the reconciliation, the §4 table, the year totals, the T1 ride lengths and weekdays and the A1 inputs: no figure was wrong [E, QA notes 1–2].
- **Course 4 applied, not just named:** verification checklist item by item, data-integrity constraints as queries, changelog with the course's fields, random rows traced to raw, a fix-at-source note for the publisher, and "review the goal" as the Who/When/Where verdict.
- **Decisions fixed before results:** A1's inputs (what counts as removed) were set before Analyse can see the share (plan rule 8).
- **The right people for each decision:** method decisions by the analyst team; a definition change (corners, not docks) taken to Lily as a one-line acknowledgement; the owner only ran scripts.
- **Rule 15 used both ways:** a re-run to earn an [E] tag was declined because it could not change the decision; a run that refreshed the database's reasons was asked for because the record would otherwise disagree with the data.
- **The old notes were retired properly:** read line by line, 15 items placed, references updated in 8 files (first reported to the owner as 16: R1–R10 counted twice; corrected here).

**Went wrong**
1. **A claim the query could not support.** Step 3.12 tagged three merges "one dock [E]" from a query that grouped station IDs over the whole year, while its own comment said "same months". QA caught it.
2. **An open item missed.** The two Hastings depot names were already an open item in the earlier notes; the first audit draft didn't carry it, and it was found again only by a new query.
3. **Wording not checked against its own source.** "Widest merge Fort Dearborn, 53 m" when script 08's header said 72 m; "'*' labels sit on separate docks" generalised from two cases; one invented example ("Kingsbury St & Kinzie St ") caught by my own check; ai_log row numbers in the prompt library first cited wrongly.
4. **A rule set after seeing the data,** not disclosed until QA asked (the 75 m merge distance; plan rule 8 requires the disclosure).
5. **Owner effort over plan.** Ten owner runs (05, 06, 07, 08 runs 1–5, 09 runs 1–2) across two sittings against a plan of one session: the §13 signal "a stage takes 1 session longer than planned" was reached and not raised at the time. Each run was short, but the count was driven by findings arriving one QA round at a time.

**Five whys (items 1–4 share one cause)**
1. Why did QA find claims the evidence didn't support? → The claims were written from what the analyst expected the evidence to show.
2. Why? → Results were read and the record written in one pass, without going back to the exact query line or source line behind each claim.
3. Why wasn't that caught? → Rule 14 (check the checker) asks for one value traced by hand: it covers **numbers**, not **wording**.
4. Why only numbers? → Earlier stages' errors were numeric (wrong table, wrong count), so the rule was written for them.
5. Why does wording matter as much here? → In Process, the decisions are mostly words: an [E] or [A] tag, "widest", "all", "only", "same months". A wrong word changes what the reader trusts as much as a wrong number.

**Root cause:** the project's verification covers numbers but not the wording of claims: evidence tags, superlatives and generalisations.

**Changes** *(owner agreed; plan amended, commit 2b2de6e)*
- **Rule 14 extended:** before a record is shown, every [E] tag and every superlative or generalisation ("widest", "all", "only", "same months", "none") is checked against the exact output line it cites; a query's comment states its grain (per year, per month, per name), and a claim may not be finer than that grain.
- **Rule 13 extended:** when a record replaces or supersedes another, read the old one in full for open items **before** writing the new one, not at retirement.
- **§13 tracking:** the analyst states the running count of owner runs and sittings against the plan at each owner run, and raises the over-run signal when it is reached.

**Course material**
- *Course 1:* five whys (above); data strategy (rule 15); data life cycle (Process = manage/clean; archive and destroy at Act, change register #8).
- *Course 3:* primary key and foreign key corrected (`analysis.station_names`); flat, denormalised table; personal-data basis stated as no identifier, not country.
- *Course 4:* as above under "went well". The course's "verify with a second method" was met by hand counts (1,988 names; 703 = sum of the split).
- *Not yet applied, scheduled:* none for this stage.

## Owner notes
Agreed with the final reflection and the plan changes ("agree and move on"); no further notes.

## Stage close-out checklist (plan §4)
- [x] Course and case deliverables mapped and met (cleaning audit: case's five Process questions; course 4 checklist §5; step 3.10)
- [x] QA note passed (QA note 2: Process: fixes recorded in step 3.14; QA stated no further check needed)
- [x] Summary sent to Lily (`PROCESS-01`; reply "OK, corners")
- [x] Outcome written
- [x] Prompt library written (`prompts/3_process.md`, TCREI format)
- [x] AI log up to date
- [x] README status and repository map updated
- [x] Analyst reflection written (mid-stage and final, five whys)
- [x] Owner notes asked for (owner agreed with the reflection; no further notes)
- [x] Commit checklist run
