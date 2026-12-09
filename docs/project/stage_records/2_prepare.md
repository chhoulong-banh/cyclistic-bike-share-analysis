**Status: In progress.** Opened 2026-12-09. Check passed; data source record next. Plan: `docs/project/plan.md` §3 Stage 2.

# Stage record — 2 Prepare

## Required reading (plan §3.0, done 2026-12-09, before any Prepare work)
- **Case study, Prepare section and roadmap** (`Case Study 1_ How does a bike-share navigate speedy success.pdf`).
- **Course 3**, *Prepare Data for Exploration* (`Study Material/03 - Prepare Data for Exploration.docx`): data types and structures, first/second/third-party data, ROCCC (good vs bad data sources), bias (sampling, observer, interpretation, confirmation), data ethics (ownership, transaction transparency, consent, currency, privacy, openness), open data and licensing, metadata (descriptive, structural, administrative), file naming and organisation, data security.

## What applies, and how this stage will meet it
| Course / case item | How it will be met in Prepare | Evidence |
|---|---|---|
| Case deliverable: **a description of all data sources used** | `docs/2_prepare/data_source.md` | The record |
| Where is the data located? | Source URL; the 24 monthly files on the owner's machine (`Case Study 1 - Cyclistic bike/Original Dataset/`, 2.2 GB); database tables | File listing; `raw.load_log` |
| How is the data organised? | Files, columns, grain (one row = one trip, no rider ID), metadata | Raw checks R1–R2 |
| Bias and credibility; does it **ROCCC**? | ROCCC table; bias types from course 3 that apply (e.g. no rider ID means frequent riders are over-represented in trip counts) | Record section |
| Licensing, privacy, security, accessibility | Licence and credit wording; the case's privacy rule (no personal information; no linking purchases to riders); credentials kept private; raw data not republished | Licence page; private-handling policy |
| How was integrity verified? | Raw checks R1–R10; load reconciliation (rows loaded = rows in each file) | `raw_checks_results.md`; check SQL output |
| How does it help answer the question? | Field-by-field map to Who / When / Where / days and times | Record section |
| Any problems with the data? | Known gaps: licensor naming (the case names Motivate International Inc.; the current licence names Lyft Bikes and Scooters), rider-type label mapping, very short trips, missing stations | Record section |
| Key tasks: download and store appropriately; identify organisation; sort and filter; determine credibility | Download and storage described; organisation from R1–R2; sort/filter shown by the checks (counts by file, type, duration) | Check outputs |
| Course 3: data ethics and open data | Openness and licence terms; privacy and anonymisation (data already has no personal fields) | Record section |
| Course 3: naming conventions and metadata | File naming pattern; metadata table | Record section |

## Decision needed from the owner before step 2.1
The data was already **downloaded (2026-11-29), checked with R1–R10 (2026-11-30) and loaded to the database (`raw.trips`, 2026-11-30)** by the scripts in this repo. Plan steps 2.1–2.2 describe doing this work. Two ways to meet them:
- **A. Reuse and verify (analyst recommendation):** keep the existing download and load; the owner runs one read-only check that confirms row counts per file match the raw checks and the load log, and the record says "reused, checked read-only on <date>". No 2.2 GB re-download, no reload.
- **B. Redo:** re-download, re-run R1–R10 and reload. Same result expected; several hours of the owner's time and the database's capacity.

## Owner decision (2026-12-09)
**A — reuse and verify.** The existing download and load are kept; the owner runs one read-only check. Record wording: *reused, checked read-only on <date>*.

## Step 2.1 — read-only check written (Data Analyst)
`scripts/04_prepare_check.sql`: SELECT only, raw schema only. Q1 rows per file (R1), Q2 totals and category values (R1, R5), Q3 load log, Q4 missing stations by bike type (R8), Q5 station reference decisions. Expected values in the script, taken from `docs/2_prepare/raw_checks_results.md`. Checked for write statements: none.

**Added before the run (owner agreed, 2026-12-09):** after checking the course and case materials, three checks tied to course items: Q6 primary key (ride_id uniqueness, R3), Q7 date coverage (ROCCC current and comprehensive, R4/R10), Q8 completeness of all 13 columns. Stopped there: further profiling belongs to Process. Course 3 in the owner's copy is the overview and glossaries only, so its concepts (not worked lessons) are applied. The case's Python starter script compares columns across files; raw check R2 already does this.

## Step 2.2 — read-only check run (owner, 2026-12-09 10:49 Sydney, database demo_db)
Output: `exports/04_prepare_check.txt`. Compared by script with every expected value.

| Query | Expected | Result |
|---|---|---|
| Q1 rows per file | = R1 for all 24 files | ✅ all 24 match; total 11,413,562 |
| Q2 totals and categories | 11,413,562; casual 4,151,155; member 7,262,407; bike types 6,585,548 / 4,683,677 / 144,337; no other values | ✅ match |
| Q3 load log | 24 files, 24 ok, 0 mismatches | ✅ match (loaded 2026-11-30, 15:15–15:28 Sydney) |
| Q4 missing stations by bike type | R8 | ✅ match |
| Q5 station decisions | exclude 5; keep 4 | ✅ match |
| Q6 primary key | 0 blank; 0 repeats within a file; 211 across files | ✅ match |
| Q7 date coverage | starts within 2024–2025; 24 months; 256 end before start; 496 zero length | ✅ match: earliest start 2024-01-01 00:00:39, latest 2025-12-31 23:53:24; 0 outside; the inferred expectation (0) is now confirmed |
| Q8 blanks per column | R3/R4/R5/R8 | ✅ match for all 13 columns |

**Verdict:** the earlier download and load are complete and unchanged. Wording: *reused, checked read-only on 2026-12-09*.
Routine: the `exports/` folder had been removed in the branch clean-up (empty folders aren't kept by git), so the first run failed before reaching the database; folder recreated. The analyst's first comparison script read the wrong table (R10) and flagged false mismatches; corrected before recording.

## Analyst reflection (mid-stage, 2026-12-09, after step 2.2)
**Went well:** required reading done before any work; reuse vs redo decided openly by the owner; check output compared with every expected value by script.
**Went wrong:** (1) the first version of the check covered only what already existed; three course items (primary key, date coverage, completeness) were added only after the owner asked about the learning material; (2) the branch clean-up removed `exports/`, and the owner found it through a failed run; (3) the first comparison script read the wrong table (caught before recording).
**Pattern:** the analyst follows the document being worked on but not the materials around it (course material, side effects); the owner, not the analyst's own checks, caught the gaps.
**Changes (plan amended, working rules 12–14):** map course and case items before showing an output; state side effects before any delete or move; check any comparison script against one hand-traced value before trusting it.

## Packages and replies
*(Lily is informed only, at the end of the stage: `PREPARE-01`.)*

## QA note

## Routine fixes

## Material issues

## Outcome

## Owner notes

## Stage close-out checklist (plan §4)
- [ ] Course and case deliverables mapped and met
- [ ] QA note passed
- [ ] Summary sent to Lily (`PREPARE-01`)
- [ ] Outcome written
- [ ] Prompt library written (`prompts/2_prepare.md`, TCREI format)
- [ ] AI log up to date
- [ ] README status and repository map updated
- [ ] Analyst reflection written (mid-stage reflection above; final at close)
- [ ] Owner notes asked for
- [ ] Commit checklist run
