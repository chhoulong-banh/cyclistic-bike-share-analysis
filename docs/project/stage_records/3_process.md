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

## Packages and replies
*(Lily is informed only, at the end of the stage: `PROCESS-01`.)*

## QA note
*(First QA round of this stage also covers the Prepare addendum and the restored brief, as noted in their records.)*

## Routine fixes

## Material issues

## Outcome

## Analyst reflection

## Owner notes

## Stage close-out checklist (plan §4)
- [ ] Course and case deliverables mapped and met
- [ ] QA note passed
- [ ] Summary sent to Lily (`PROCESS-01`)
- [ ] Outcome written
- [ ] Prompt library written (`prompts/3_process.md`, TCREI format)
- [ ] AI log up to date
- [ ] README status and repository map updated
- [ ] Analyst reflection written (five whys)
- [ ] Owner notes asked for
- [ ] Commit checklist run
