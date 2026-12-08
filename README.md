# Cyclistic Bike-Share: From Usage Patterns to Conversion Targets | AI-Augmented Workflow

**Where and when do casual riders already ride like members — so marketing knows where to focus first?**

## The Answer
**Decision (confirmed by the owner in this simulated case): gather prerequisites before selecting a pilot.** The 2025 trip data is enough to name three candidate opportunities, not to choose between them: membership measurement, delivery capability, permissions, station access, costs and membership economics are unknown, and any could change the choice. **No campaign, location, channel or timing is approved.**

- **26.6% to 33.5%** of 2025 casual trips (508,805 to 641,409) meet at least one of three rules: starting in weekday rush hours, touching a member-heavy station, or travelling a member-heavy route (≥ 1,000 trips a year, ≥ 70% member trips). Overlapping trips count once; the range depends only on the rush-hour window's width.
- **Candidate opportunities, unranked:** member-heavy places (16 stations selected in both 2024 and 2025), busiest-casual places (9 selected in both years), system-wide timing. The 226,128 trips (11.8%) cover **all 22** member-heavy stations; the 16-station shortlist's coverage has not been calculated.
- These are **trips labelled casual, not riders**, and resembling a member trip does not show intent to buy.

**Read the [final report](docs/5_share/final_report.md)** (Word copy: `docs/5_share/final_report.docx`) · decision detail: [`docs/6_act/decision_support.md`](docs/6_act/decision_support.md).

> **v3 is closed (2026-12-08).** This branch is frozen as the v3 record; work continues as v4 on its own branch. Why: [`docs/project/v3_closing_note.md`](docs/project/v3_closing_note.md).

## Status at v3 closing (2026-12-08)
Other files link here instead of repeating it ([standards §3](docs/project/standards.md)).

| Step | State |
|---|---|
| Ask | ✅ Charter; decision brief and Ask addendum approved |
| Prepare | ✅ 11,413,562 raw rows reconciled · source-documentation gaps G1–G3 recorded as limitations |
| Process | ✅ 10,983,564 clean trips (reused, not re-run) |
| Analyse | ✅ Levels 1–2 and the 2024 comparison · station comparison (A1) run by the owner · station-level timing (A2) **deferred** |
| Act | ✅ Decision confirmed: gather prerequisites before selecting a pilot |
| Share | ✅ Report (Markdown + Word) · 🟡 **Dashboard** partly complete, not finished (open on page 2: truncated result cells, clipped licence line, truncated station names, four labels; guide §8) · 🟡 **Deck** v3 replaced (`final_deck.pptx`): content and 12 slide layouts accepted by the owner; export checked in LibreOffice only (not PowerPoint/Keynote); still labelled *Draft for review* until the final check · ✅ AI log (rows 42–57) and prompts grouped by step · ⬜ final check, dry run, version labels removed: **not done, v3 closed in favour of v4** |

**Data:** Divvy trips Jan–Dec 2025 (primary), Jan–Dec 2024 (comparison only). **Dashboard:** [Tableau Public — Cyclistic: Casual riders vs members](https://public.tableau.com/app/profile/chhoulong.banh/viz/CyclisticCasualridersvsmembers/1_Howtheyride). **Plan and decision log:** [`docs/project/master_plan.md`](docs/project/master_plan.md). Earlier versions: branch `v2-junior-to-senior-ai` (v2), `archive/v1-guided-junior` (v1).

## Role
*v2 role framing (kept):* **Data Analyst, Cyclistic marketing analytics team.** Reports to Lily Moreno (Director of Marketing).
- **I own:** the analysis, its rigour and limitations, and a recommendation to Moreno.
- **Moreno owns:** the marketing strategy and which recommendation goes forward.
- **Executive team owns:** final approval.

**Who did what in v3** (a portfolio exercise; company, stakeholders and decision are simulated):
- **Claude (AI)** — the analyst work: framing drafts, SQL and Python, QA, analysis, the report and this README.
- **Codex (AI)** — generated the simulated Moreno / executive review challenges; separately, implemented owner-authorised corrections to `docs/4_analyse/analysis_results.md` and self-checked them against saved outputs.
- **Owner** — directed the exercise, gave every actual approval, ran the SQL and scripts, commits and pushes.
- No AI check here is independent human validation.

## The challenge
Moreno's goal: convert casual riders into annual members. My question: how do members and casuals ride differently, and which differences are the strongest conversion targets? One dataset, three levels:

| Level | Question | Evidence |
|---|---|---|
| 1. Describe | How do casual riders and annual members ride differently? | Clean, reconciled pipeline; correct descriptive analysis |
| 2. Segment | Which casual trips already look like member trips, and what share are they? | Rule-based segmentation; size as share of casual trips (not riders) |
| 3. Recommend *(historical v2)* | Which segments are the strongest conversion targets for Moreno, and how could she test them? | Non-overlapping segments scored on size and reachability; test design — **superseded** as the decision basis |
| 3. Decision support *(current v3)* | Does the evidence justify proposing a conversion pilot; which opportunity first; what must be confirmed first? | Unranked candidate opportunities, critical unknowns, outcome (b), hypothetical prerequisite plan |

## AI-Augmented Analyst Workflow
AI is used at every phase (see [plan §7](docs/project/master_plan.md#7-ai-augmented-analyst-workflow)); attribution and verification rules are in §7.4–§7.5 and [standards §4](docs/project/standards.md). Material AI-assisted steps are logged in [`ai_log.md`](ai_log.md): the task, the output, how it was checked and issues found (time saved is "not recorded" where it was not measured).

## How to verify
1. **Decision and limits:** [`docs/6_act/decision_support.md`](docs/6_act/decision_support.md), [`docs/4_analyse/audit.md`](docs/4_analyse/audit.md) (keep / rework / drop, dashboard inspection, source gaps).
2. **Every figure:** [`docs/4_analyse/analysis_results.md`](docs/4_analyse/analysis_results.md) names its SQL or script and run date; the CSVs in `exports/` hold the saved outputs. The report's appendix maps each figure to its source.
3. **Verification history** ([plan §7.5](docs/project/master_plan.md)): results are *previously checked in v2* (named check, e.g. load and cleaning reconciliation in [`docs/2_prepare/data_notes.md`](docs/2_prepare/data_notes.md) §8–§10), *traced in v3* (matched to saved output, not recomputed) or *newly computed in v3* (A1: `scripts/09_v3_a1_station_sets.py`, run by the owner). A1's match to the recorded set sizes shows consistency, not independent correctness.
4. **Re-running** needs the database and the raw files (`docs/project/setup.md`); A1 needs only the committed exports.

## Environment
Work runs **locally** (VS Code + Python) against **Azure PostgreSQL**. Results are shared through the live dashboard, the [final report](docs/5_share/final_report.md) and the committed exports; no notebook is used (dropped 2026-12-04, [Decision Log](docs/project/master_plan.md#8-decision-log)). Raw data is not republished — download it from the [official Divvy source](https://divvy-tripdata.s3.amazonaws.com/index.html). Setup steps: [`docs/project/setup.md`](docs/project/setup.md).

## Repository map
The single list of what is in this repo. Every new file is added here in the same change. Documents are grouped by the six steps ([standards §1](docs/project/standards.md)).

**Read in this order:** README → [`final_report.md`](docs/5_share/final_report.md) (the answer) → [`decision_support.md`](docs/6_act/decision_support.md) → [`analysis_results.md`](docs/4_analyse/analysis_results.md) (every number and its query) → [`data_notes.md`](docs/2_prepare/data_notes.md) → [`project_charter.md`](docs/1_ask/project_charter.md).
**Run in this order:** follow [`docs/project/setup.md`](docs/project/setup.md) — scripts are numbered `00` → `01` → `02` …

| Path | What it is | Step |
|---|---|---|
| **Start here** | | |
| `README.md` | Question, answer, **status**, this map | All |
| **1 · Ask** (`docs/1_ask/`) | | |
| [`project_charter.md`](docs/1_ask/project_charter.md) | Business task, stakeholders, hypotheses and thresholds, scope | Ask |
| [`decision_brief.md`](docs/1_ask/decision_brief.md) | Decision question, allowed outcomes, how findings are judged; Part 2: success criteria and hypothesis history (incl. the rush-hour window chosen after the hour profile was seen) | Ask |
| **2 · Prepare** (`docs/2_prepare/`) — also holds the Process results | | |
| [`data_notes.md`](docs/2_prepare/data_notes.md) | Source, licence (incl. non-commercial condition), ROCCC, definitions, limitations, raw checks, cleaning results and validation (§8–§10), source gaps G1–G3 (§12) | Prepare · Process |
| [`raw_checks_results.md`](docs/2_prepare/raw_checks_results.md) | Full R1–R10 output (counts only) | Prepare |
| **4 · Analyse** (`docs/4_analyse/`) | | |
| [`analysis_results.md`](docs/4_analyse/analysis_results.md) | Every result with its SQL/script and run date: Levels 1–2, 2024 comparison, Level 3 counts, station comparison (§6); §4 scoring is historical v2 | Analyse |
| [`audit.md`](docs/4_analyse/audit.md) | What was checked in the earlier work: keep / rework / drop, dashboard inspection, source gaps, what stays defensible | Analyse |
| **5 · Share** (`docs/5_share/`) | | |
| [`final_report.md`](docs/5_share/final_report.md) | Final report (standalone, ≤ 1,500-word body): decision, findings, unranked opportunities, prerequisites, limits, AI attribution | Share |
| `final_report.docx` | Word copy of `final_report.md` (canonical Word version) | Share |
| `final_deck.pptx` | Presentation (v3, 12 slides): gather prerequisites before selecting a pilot. Content and layouts accepted; export checked in LibreOffice only; still marked draft until the final check. The v2 campaign deck is kept in `private/backups/` and the original online deck | Share |
| [`dashboard_update_guide.md`](docs/5_share/dashboard_update_guide.md) | Beginner guide: the current dashboard wording, step by step | Share |
| [`dashboard_build_reference.md`](docs/5_share/dashboard_build_reference.md) | Full build reference for both dashboard pages (Parts A–O) | Share |
| **6 · Act** (`docs/6_act/`) | | |
| [`decision_support.md`](docs/6_act/decision_support.md) | Current decision: gather prerequisites; three unranked opportunities with shortlists; unknowns; hypothetical prerequisite plan | Act |
| **Project** (`docs/project/`) | | |
| [`master_plan.md`](docs/project/master_plan.md) | How the project runs: levels, approval gates, AI workflow, **decision log** | All |
| [`v3_closing_note.md`](docs/project/v3_closing_note.md) | Why v3 was closed: status at closing, what it got right, what went wrong, why v4 | All |
| [`working_rules.md`](docs/project/working_rules.md) | Roles (Claude / Codex / owner), rules of engagement, approval gates; dated review history | All |
| [`standards.md`](docs/project/standards.md) | Words, status labels, attribution, file naming, code standards | All |
| [`setup.md`](docs/project/setup.md) | Step-by-step setup and run guide (Windows / macOS) | All |
| **Archive** (`docs/archive/`) — superseded, kept as a record | | |
| [`v2_test_proposal.md`](docs/archive/v2_test_proposal.md) | The v2 summer test at 11 of 22 stations (superseded by the current decision) | — |
| [`v2_l3_targets.svg`](docs/archive/v2_l3_targets.svg), `v2_l3_targets_editable.pptx` | The v2 Level 3 ranking chart (built by `scripts/07`/`08`) | — |
| [`before_after_v1_v2.md`](docs/archive/before_after_v1_v2.md) | v1 vs v2 comparison: method, proof, where AI helped or was wrong | — |
| **Code — Python** (`scripts/`, run in number order) | | |
| `scripts/db.py` | Shared database connection; reads `DB_*` settings. Imported by other scripts | All |
| `scripts/00_setup_db.py` | Creates schemas `raw`/`ref`/`clean`, raw tables and station decisions; safe to re-run | Prepare |
| `scripts/01_raw_checks.py` | R1–R10 checks on the CSV files (read-only) → `docs/2_prepare/raw_checks_results.md` | Prepare |
| `scripts/02_load_raw.py` | Loads one CSV into `raw.trips`, all-or-nothing, logged | Prepare |
| `scripts/run_sql.py` | Runs a `.sql` file in the database named on its line 1 (`-- database: DB_NAME` = your project database), read-only by default — PostgreSQL's answer to `USE` | All |
| `scripts/03_clean.py` | Runs `sql/03_clean.sql` in one transaction, checks raw = removed + kept, lists stations to review | Process |
| `scripts/04_export_l1.py` | Exports the Level 1 summary tables to `exports/` (read-only; checks the files add up to all clean trips) | Analyse → Share |
| `scripts/05_export_l2.py` | Exports the Level 2 summary tables to `exports/` (read-only; checks the files add up to all clean trips) | Analyse → Share |
| `scripts/06_score_l3.py` | Level 3: exports the Level 3 count tables (incl. the 10 busiest casual stations, table name `l3_tourist_stations`) and the historical v2 scoring → `exports/l3_*.csv`. Counts reusable; scoring historical | Analyse |
| `scripts/07_chart_l3.py` | *Historical v2:* draws the Level 3 ranking chart → `docs/archive/v2_l3_targets.svg` (no database) | — |
| `scripts/08_chart_l3_pptx.py` | *Historical v2:* same chart as an editable PowerPoint slide → `docs/archive/v2_l3_targets_editable.pptx` (no database) | — |
| `scripts/09_v3_a1_station_sets.py` | Station comparison (A1): member-heavy and busiest casual station sets in 2024 and 2025 from existing exports (no database, no SQL); refuses to overwrite outputs; anchor checks 22 / 18 / 16 | Analyse |
| **Code — SQL** (`sql/`, run in number order) | | |
| `sql/00_schemas.sql` | Schemas: `raw` (as received), `ref` (decisions), `clean` (results, incl. Analyse summary tables `l1_*`) | Prepare |
| `sql/01_load.sql` | Raw tables `raw.trips`, `raw.load_log` + duplicate guard (run by `00_setup_db.py`) | Prepare |
| `sql/02_ref_station_map.sql` | Station decisions as data: exclude depots (C8), keep temporary docks, with reasons | Process |
| `sql/03_clean.sql` | Cleaning rules C1–C8 → `clean.trips_all`, `clean.trips` (view), `clean.rule_log` | Process |
| `sql/04_analyse_l1.sql` | Level 1: summary tables `clean.l1_trip_counts`, `clean.l1_ride_length` + built-in checks → metrics M1–M6 and H3 verdict (2025). Run with `run_sql.py --allow-write` | Analyse |
| `sql/05_analyse_l2.sql` | Level 2: station, corridor and segment tables (`clean.l2_*`) + built-in checks 4a–4g → H1/H2 verdicts, segments S1–S4, unique total, 2024 stability. Run with `run_sql.py --allow-write` | Analyse |
| `sql/06_analyse_l3.sql` | Level 3: non-overlapping pieces (Core, Station-only, Route-only, Time-only) + top-10 tourist stations (`clean.l3_*`) + built-in checks 3a–3d (pieces must match Level 2 exactly). Run with `run_sql.py --allow-write` | Analyse |
| **Code — check queries** (`sql/checks/`, read-only, run by hand) | | |
| `sql/checks/01_load_reconciliation.sql` | Raw load complete? rows per file vs R1 → data_notes §8 | Prepare |
| `sql/checks/02_station_review.sql` | Operational-looking station names → C8 decisions | Process |
| `sql/checks/03_temp_station_distance.sql` | Temporary vs permanent dock distance → no-merge decisions | Process |
| `sql/checks/04_post_clean_validation.sql` | Clean-table rule checks + trace-back to raw → data_notes §10 | Process |
| `sql/checks/05_db_size.sql` | Database and schema sizes (storage check) | Prepare |
| **Data exports** (`exports/`, for Tableau Public) | | |
| `exports/l1_trip_counts.csv` | Trips per year × month × weekday × hour × rider type × bike type × station flags (counts only) | Share |
| `exports/l1_ride_length.csv` | Ride-length quartiles per year × rider type × slice | Share |
| `exports/l2_segment_counts.csv` | Trips per year × rider type × segment flags (S1–S4, any segment, coverage) | Share |
| `exports/l2_station_stats.csv` | Station touches per station per year (start and end; a same-station return counts once), rank, top-50 and H2-set flags, member share — touches are not distinct trips | Share |
| `exports/l2_member_corridors.csv` | Member corridors per year (≥ 1,000 trips, member share ≥ 70%) | Share |
| `exports/l2_segment_sizes.csv` | Ready to chart: trips per year × rider type × segment (S1–S4, unique total), decided and literal H1 window | Share |
| `exports/l2_scorecard.csv` | Ready to chart: every hypothesis verdict for 2024 and 2025 (computed in SQL), held/shifted | Share |
| `exports/l3_piece_counts.csv`, `exports/l3_tourist_stations.csv` | Level 3 counts, for checking; `l3_tourist_stations` = the 10 busiest casual stations per year (a volume proxy, not visitor identity) | Analyse |
| `exports/l3_scoring.csv` | *Historical v2* Level 3 scoring and ranking (channel scores are assumptions); not the current decision basis | Analyse |
| `exports/l3_station_reach.csv` | 2025 casual trips touching the 22 member-heavy stations (= S2, 226,128), split into Station-only and Core-at-stations; Core trips on corridors away from them | Analyse |
| `exports/v3_a1_station_sets.csv` | Station comparison (A1): one row per station in either candidate set, 2024 and 2025 casual trips starting or ending there, member share, change %, name-variant flags | Analyse |
| `exports/v3_a1_set_summary.csv` | Station comparison (A1): set sizes, selected in both years / one year, overlap, unmatched names | Analyse |
| **AI evidence** | | |
| [`ai_log.md`](ai_log.md) | Every material AI use: task, check, issue found | All |
| [`prompts/`](prompts/README.md) | Reusable prompt templates by phase (`01_ask.md`, `02_prepare.md`, `03_process.md`, `04_analyse.md`, `05_share.md`, `06_act.md`) and project-wide `00_project.md` | All |
| **Config** | | |
| `requirements.txt` | Python packages and which script uses each | All |
| `.env.example` | Template for database settings → copy to `private/.env` | All |
| `.gitignore`, `LICENSE` | Files git ignores; project licence | — |
| **Not in the repo (local only)** | | |
| `private/` | Personal notes, credentials (`.env`) — excluded from git | — |
| Raw CSV files | Download from the official source (licence) — see `docs/project/setup.md` step 5 | — |

No `notebooks/` folder (the planned Colab viewer was dropped, Decision Log 2026-12-04). The dashboard link is at the top of this README, so no `dashboard/` folder is needed.
