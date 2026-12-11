# Cyclistic Bike-Share: Who, When and Where to Convert Casual Riders

**How do casual riders and annual members ride differently, and what does that mean for Lily Moreno's first conversion campaign: who to target first, when to launch, and where to reach riders?**

> **Simulated case study.** Cyclistic, Lily Moreno and the executive team are fictional. The analyst team is played by an AI (Claude); Lily Moreno and the executives are played by a second AI (GPT). The project owner runs all data work and tools, relays every message between the two, and publishes the work.

> **Start here: read [`docs/project/plan.md`](docs/project/plan.md) in full before any work.** It is the only source of roles, rules, stages and standards for this project. If something is not in the plan, it is not agreed; ask the owner instead of assuming.

## Summary

Cyclistic wants more annual members. Using 11 million Divvy trips (2024–2025), this project compared how casual riders and members ride and turned the difference into three tested recommendations. About **4 in 10 casual trips (43.74%) already look like member trips**: short, on weekdays, in the daytime. The recommendation is to target those riders first, **launch in summer**, and run a **paired, randomised test** at lakefront and member-busy corners that can show whether the campaign is beneficial, harmful or inconclusive. Rules were agreed with the stakeholder before results; every figure traces to a saved SQL output; an AI analyst team did the work, a separate AI session checked it, and every AI error is logged ([`ai_log.md`](ai_log.md)).

**Deliverables:** [final recommendations](docs/6_act/recommendations.md) · [report](docs/5_share/report.md) · [deck](docs/5_share/cyclistic_share_deck.pptx) · [Tableau dashboard](https://public.tableau.com/app/profile/chhoulong.banh/viz/CyclisticCasualridersvsmembers/1_Howtheyride)

## Status (the only place current status is kept)

| Stage | State |
|---|---|
| 1 Ask | ✅ Passed 2026-12-09 (reopened twice; data years kept as 2025/2024 after ASK-06/07; accepted by simulated Lily, GPT) |
| 2 Prepare | ✅ Passed 2026-12-09 (data reused, checked read-only; QA passed; Lily informed in PREPARE-01) |
| 3 Process | ✅ Passed (2026-12-10): cleaning verified; station names standardised; cleaning audit passed QA; analyses use `analysis.trips` |
| 4 Analyse | ✅ Passed 2026-12-10 (findings accepted by simulated Lily, GPT, round 2 of 2; QA notes 1–4; 4 owner runs, 1 sitting) |
| 5 Share | ✅ Passed 2026-12-12 (Lily accepted; executives accepted Decision A, approval in principle for a summer test; launch and spend carried to Act; QA notes 1–3; owner spot check confirmed) |
| 6 Act | ✅ Passed 2026-12-12 (final recommendations accepted by simulated Lily, GPT, round 2 closed by the owner; "Monday brief: YES"; QA notes 1–2) |

## How this project is run

| Role | Played by | Does |
|---|---|---|
| Lily Moreno, Director of Marketing | GPT | Sets the request; reviews and accepts stage outputs |
| Executive team | GPT | Reviews the final deliverables |
| Senior Data Analyst · Data Analyst · QA Analyst | Claude (QA in a separate session; QA informed by ISO/IEC 25012 and ISO 19011; not certified) | Method, scripts, checks, deliverables |
| Project owner | The owner | Runs all SQL and tools; relays every message between roles, unedited; commits and publishes |

**Data:** Divvy trip data, Jan–Dec 2025 (primary) and Jan–Dec 2024 (stability check), provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago. Raw data is not republished; see the [download page](https://divvy-tripdata.s3.amazonaws.com/index.html).

## Repository map

| Path | What | Stage |
|---|---|---|
| [`docs/project/plan.md`](docs/project/plan.md) | **Project plan: read first.** Roles, stages, rules, standards, done-definitions | All |
| [`CLAUDE.md`](CLAUDE.md) | Start-of-session instructions for the AI analyst team (points to the plan) | All |
| [`docs/project/setup.md`](docs/project/setup.md) | Machine and database setup | All |
| [`docs/project/change_register.md`](docs/project/change_register.md) | Anything not in the plan: nice-to-haves, hand-offs, changes | All |
| [`docs/project/stage_records/`](docs/project/stage_records/) | One record per stage: packages and replies word for word, QA note, outcome | All |
| [`docs/1_ask/stakeholder_brief.md`](docs/1_ask/stakeholder_brief.md) | Stakeholder brief: decision, definitions, decision rules | Ask |
| [`docs/3_process/cleaning_audit.md`](docs/3_process/cleaning_audit.md) | Cleaning audit: the case's Process deliverable | Process |
| [`docs/4_analyse/results.md`](docs/4_analyse/results.md) | Results: rules applied, casual vs member comparison, draft recommendations | Analyse |
| [`docs/5_share/report.md`](docs/5_share/report.md) | Report: recommendations, findings, limits (≤ 2 pages body) | Share |
| [`docs/5_share/dashboard_spec.md`](docs/5_share/dashboard_spec.md) | Dashboard specification and click-level Tableau build guide | Share |
| [`docs/5_share/cyclistic_share_deck.pptx`](docs/5_share/cyclistic_share_deck.pptx) | Deck: 8 slides + appendix, recommendation first (source in `docs/5_share/deck_source/`) | Share |
| [`docs/6_act/recommendations.md`](docs/6_act/recommendations.md) | Final recommendations: three tested recommendations, alternatives, next steps, hand-offs | Act |
| [`docs/2_prepare/raw_checks_results.md`](docs/2_prepare/raw_checks_results.md) | Raw-check output (R1–R10) | Prepare |
| [`docs/2_prepare/data_source.md`](docs/2_prepare/data_source.md) | Data source record: the case's Prepare deliverable | Prepare |
| `scripts/00_setup_db.py`, `01_raw_checks.py`, `02_load_raw.py`, `03_clean.py`, `db.py`, `run_sql.py` | Setup, raw checks, load, cleaning, database helpers | Prepare · Process |
| `sql/00`–`03` | Schemas, raw tables, station decisions, cleaning rules | Prepare · Process |
| `sql/checks/01`–`05` | Read-only check queries | Prepare · Process |
| [`scripts/04_prepare_check.sql`](scripts/04_prepare_check.sql) | Prepare: read-only check that the download and load are complete | Prepare |
| [`scripts/05_process_check.sql`](scripts/05_process_check.sql) | Process: read-only check of the cleaning, and station-name profiling | Process |
| [`scripts/06_station_name_evidence.sql`](scripts/06_station_name_evidence.sql) | Process: evidence (location, months) for each station-name merge | Process |
| [`scripts/07_station_rename_evidence.sql`](scripts/07_station_rename_evidence.sql) | Process: stations renamed at the same dock, and 2024 spelling variants | Process |
| [`scripts/08_station_name_map.sql`](scripts/08_station_name_map.sql) | Process: station-name mapping and the `analysis.trips` view (writes only to schema `analysis`) | Process |
| [`scripts/09_process_trace.sql`](scripts/09_process_trace.sql) | Process: random rows traced to raw, removed trips by rider type, judgement-merge tests (read-only) | Process |
| [`scripts/10_descriptive.sql`](scripts/10_descriptive.sql) | Analyse: descriptive comparison of casual and member trips (case's descriptives) | Analyse |
| [`scripts/11_who.sql`](scripts/11_who.sql) | Analyse: the Who rule with close-call checks A1 and A2 (read-only) | Analyse |
| [`scripts/12_when.sql`](scripts/12_when.sql) | Analyse: the When rule for the target group (read-only) | Analyse |
| [`scripts/13_where.sql`](scripts/13_where.sql) | Analyse: the Where rule, coverage fallback and merged-corner dock split (read-only) | Analyse |
| [`scripts/14_days_times.sql`](scripts/14_days_times.sql) | Analyse: days and times for on-site promotion, rule from ANALYSE-01 (read-only) | Analyse |
| [`scripts/15_descriptive_more.sql`](scripts/15_descriptive_more.sql) | Share: trips by hour of day and bike type, casual vs member (read-only) | Share |
| [`scripts/16_report_figures.py`](scripts/16_report_figures.py) | Share: report figures drawn from saved exports | Share |
| [`scripts/17_dashboard_data.py`](scripts/17_dashboard_data.py) | Share: small CSV files for the Tableau dashboard, from saved exports | Share |
| [`exports/`](exports/) | Saved outputs of the numbered scripts, run by the owner | All |
| [`prompts/reviewer_lily.md`](prompts/reviewer_lily.md), [`reviewer_execs.md`](prompts/reviewer_execs.md) | Briefs for the GPT reviewers | All |
| [`prompts/1_ask.md`](prompts/1_ask.md) | How the analyst used AI in the Ask stage (TCREI format) | Ask |
| [`prompts/2_prepare.md`](prompts/2_prepare.md) | How the analyst used AI in the Prepare stage (TCREI format) | Prepare |
| [`prompts/3_process.md`](prompts/3_process.md) | How the analyst used AI in the Process stage (TCREI format) | Process |
| [`prompts/5_share.md`](prompts/5_share.md) | Share prompt templates (TCREI) | Share |
| [`prompts/6_act.md`](prompts/6_act.md) | Act prompt templates (TCREI) | Act |
| [`prompts/qa_checklist.md`](prompts/qa_checklist.md) | QA checklist: check IDs, severity, QA of the QA (from Share onwards) | Share · Act |
| [`prompts/4_analyse.md`](prompts/4_analyse.md) | How the analyst used AI in the Analyse stage (TCREI format) | Analyse |
| [`prompts/roleplay_setup.md`](prompts/roleplay_setup.md) | How the simulation is run: starting the stakeholder, review packages, QA session | All |
| [`ai_log.md`](ai_log.md) | AI usage log | All |
| `requirements.txt`, `.env.example`, `LICENSE` | Python packages, settings template, licence | All |

Every new file is added here in the same commit.
