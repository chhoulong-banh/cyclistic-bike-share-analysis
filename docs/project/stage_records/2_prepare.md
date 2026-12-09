**Status: Passed 2026-12-09.** Opened and closed 2026-12-09. Plan: `docs/project/plan.md` §3 Stage 2.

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

## Step 2.3 — data source record drafted (2026-12-09)
`docs/2_prepare/data_source.md`, organised by the case's seven Prepare questions. Licence and publisher data pages re-read on 2026-12-09 (two terms not in earlier notes: no correlating the data with customers' information; "data mining" listed as prohibited while analysis is permitted, recorded as [U]).
**Rule 12 mapping (shown to the owner with the output):**
| Course / case item | Where in the record |
|---|---|
| Where is the data located? (case) | §1 |
| How is it organised? (case); structured/long data, data types, primary key, metadata, naming conventions, population vs sample (course 3) | §2 |
| Bias and credibility; ROCCC (case, course 3); sampling, confirmation, interpretation bias (course 3) | §3 |
| Licensing, privacy, security, accessibility (case); anonymisation, consent, ownership, openness, access control (course 3) | §4 |
| How was integrity verified? (case) | §5 |
| How does it help answer the question? (case) | §6 |
| Any problems with the data? (case) | §7 |
| Key tasks: store appropriately (§1, §4), identify organisation (§2), sort and filter (§2, Q1–Q8), determine credibility (§3) | as listed |
| Deliverable: description of all data sources used | the whole record |
| Starter script approach (case folder) | §5 |
**Rule 14 check:** traced by hand: 2,258,624, 2,347,958, 12,767 and 11,413,562 appear in the check output; 2024 and 2025 file totals (5,860,568 / 5,552,994) re-summed from R1; 277,923 = 143,918 + 134,005 (R6).

## Part 2: the 11 new monthly files (after ASK-06, 2026-12-09)
Lily chose the latest 12 months, so January–November 2026 must be downloaded, checked and loaded. December 2025 and all of the stability year are already loaded and checked.
**Scripts checked before any instruction (rule 13):** `02_load_raw.py` loads one file per run, replaces that file's rows if re-run (no duplicates), accepts only official file names: safe for adding files. `01_raw_checks.py` had 2024–2025 daylight-saving dates only; **2026 dates added** (8 March, 1 November; checked against the US rule). It writes its report to a named file, so the new run writes to a new file and the original results stay unchanged.
**Steps for the owner (one per turn):** (1) download and unzip the 11 files; (2) check database space; (3) raw checks on all 35 files, written to `raw_checks_results_2026.md`; (4) load the 11 files; (5) re-run an extended read-only check.

**Part 2 cancelled (2026-12-09):** the owner declined the extra sessions; Lily acknowledged Option A (ASK-07). The 2026 daylight-saving dates added to `01_raw_checks.py` are kept (correct and harmless).

## Analyst reflection (mid-stage, 2026-12-09, after step 2.2)
**Went well:** required reading done before any work; reuse vs redo decided openly by the owner; check output compared with every expected value by script.
**Went wrong:** (1) the first version of the check covered only what already existed; three course items (primary key, date coverage, completeness) were added only after the owner asked about the learning material; (2) the branch clean-up removed `exports/`, and the owner found it through a failed run; (3) the first comparison script read the wrong table (caught before recording).
**Pattern:** the analyst follows the document being worked on but not the materials around it (course material, side effects); the owner, not the analyst's own checks, caught the gaps.
**Added after ASK-06/07:** the analyst team recommended a scope change (latest 12 months) without weighing the owner's time; the owner reversed it. Recommendations that cost the owner work now state that cost in the owner's terms (sessions, downloads, runs) before the owner decides.
**Changes (plan amended, working rules 12–14):** map course and case items before showing an output; state side effects before any delete or move; check any comparison script against one hand-traced value before trusting it.

## Packages and replies
*(Lily is informed only, at the end of the stage.)*

### PREPARE-01 — analyst team → Lily (for information, prepared 2026-12-09)
```
PREPARE-01: data preparation status (for information; no review needed)

Lily, the data is ready for cleaning. In short:
- What we have: 11.4 million bike-share trips from January 2024 to December
  2025, all 24 monthly files, checked and loaded unchanged. Every file
  matches its source row for row.
- What it is: one row per trip. It has no rider identifier, so every result
  will be a share of trips, not of people.
- Credibility: the operator's own published records, under a licence that
  allows non-commercial analysis. Riders' personal information is not in
  the data and won't be used.
- Known gaps, all handled in the next stage:
  - about a third of e-bike trips have no station recorded, so station
    results lean towards classic-bike riding;
  - 211 trips appear in two files; some trips have clock errors or last
    under a minute;
  - how the "casual" label maps to single-ride and day passes is not
    published.
- Agreed limit: the data is up to 11 months older than the newest
  available (as you acknowledged in ASK-07).
- Timing: on plan. Next is cleaning; Monday remains a planning update.

No reply needed. The full data source record is available if you want it.
```


## QA note
### QA note 1: Prepare — QA Analyst (separate Claude session), relayed by the owner 2026-12-09
*(Word for word as relayed, including the QA session's working notes at the start.)*
> Most headline figures match so far. Next I'll check the sums by script and confirm the sources behind the dates, the "times" field, and the 2.2 GB figure.
>
> The course 3 copy is the glossary only, as the stage record says, so I'm checking against its definitions. Now the live licence page and the publisher's file listing.
>
> The licence page and the publisher's listing are read; the listing turns up something important. Two last checks: where the "May and June 2024" claim comes from, and the 2.2 GB figure.
>
> **QA note 1: Prepare**
>
> I edited no files. I read the case study's Prepare section and course 3 from your connected folders; your copy of course 3 is the glossary only, so I checked against its definitions. I also read `exports/04_prepare_check.txt`, the live licence page and the publisher's file listing.
>
> **Checked**
> - **Plan step 2.4, loaded rows = file rows.** I compared all 24 per-file counts in the database (Q1) with the counts taken from the files (R1) using my own script: no differences. The load log (Q3) shows 24 files, 24 ok and 0 mismatches. This passes.
> - **Figures trace to the outputs.** All of these match `04_prepare_check.txt` or `raw_checks_results.md`:
>   - total 11,413,562; casual 4,151,155 and member 7,262,407; the three bike-type counts;
>   - missing start stations 2,258,624 (= 2,190,975 + 67,649) and missing end stations 2,347,958 (= 13,122 + 2,264,496 + 70,340);
>   - 12,767 missing end coordinates; 256 trips ending before they start; 496 of zero length;
>   - 277,923 trips under a minute (= 143,918 + 134,005). The script counts 0 to under 60 seconds, so the "publisher says these were removed" claim holds;
>   - "about a third" of e-bike trips have no start station (33.3%) or no end station (34.4%);
>   - the 211 trips that appear in two files; `data_notes.md` confirms both copies are in the May and June 2024 files;
>   - the date range and the load times.
> - **The case's Prepare roadmap.** All seven guiding questions have a section (§1–§7). All four key tasks are mapped and the deliverable is met.
> - **Licence wording.** It matches the live page: Lyft Bikes and Scooters, LLC is the licensor and the City of Chicago owns the data. Use for non-commercial analyses and reports is permitted. The record's list of prohibited uses is accurate, including the data-mining clause, and Motivate isn't named anywhere on the page. The page doesn't require any credit wording, so the record's credit line is the project's own standard, which is fine.
> - **"Days and times"** in §6 traces to Lily's ASK-04 reply.
>
> **Failed**
> 1. **ROCCC "Current", §3: newer data exists and the record doesn't say so (material).**
>    - *What's wrong:* the publisher's listing has monthly files for January–November 2026; November 2026 was posted on 7 December. The record says the download page was checked on 30 November 2026, when January–October 2026 were already there, and it still marks "Current" as [E] with no qualification. The case asks for "the previous 12 months" of data. 2025 isn't that any more.
>    - *Why it matters:* the brief has 2025 decide every rule. A reviewer, or the executives, will ask why the analysis uses data that's 11 months older than what's available. It's also a ROCCC finding the record is required to report.
>    - *Fix:* Prepare can't change the years used, because plan §12 allows that only by reopening Ask. State the fact as [E], mark "Current" as **partly**, and give the reason (2025 was frozen in Ask with 2024 as the stability check). Then let the owner decide whether this goes to Lily as a scope question or is recorded as a stated limit.
> 2. **The year totals in §2 are file years, not trip years.**
>    - *What's wrong:* "2024: 5,860,568; 2025: 5,552,994" are totals by file. R10 shows files group trips by start month up to May 2024 and by end month from June 2024. So some trips that started in December 2024 sit in a 2025 file: 53 trips in the January 2025 file started outside that month.
>    - *Why it matters:* every rule counts trips by `started_at`. A reader will take these as trip-year totals, and plan §8 requires every count to say what it counts.
>    - *Fix:* label them "by file year" (§7 already notes that the file month differs from the trip month).
> 3. **"Every recorded trip" overstates what the data covers (§2 population, §3 Comprehensive, §3 sampling bias).**
>    - *What's wrong:* §7 says the publisher removed staff trips and says it removed trips under 60 seconds. So the files hold the trips the publisher *released*, a processed selection of what was recorded.
>    - *Why it matters:* the record says "every recorded trip" in three places, and §7 contradicts all three.
>    - *Fix:* say "population of the **released** trips", and add the publisher's processing as a known selection.
> 4. **Course 3 concepts are applied wrongly in three places.**
>    - **Sampling bias.** Course 3 defines it as over- or under-representing members of a population by working with a non-representative subset. Station-based results use only trips that have a station, and those lean towards classic bikes. That *is* sampling bias in the course's terms, yet the record says "none" and invents a "missing-station bias" instead. Fix: put it under sampling bias. Also note that observer bias doesn't apply to machine-recorded trips, so a reviewer sees it was considered.
>    - **First-party data.** Inside the story, the data is Cyclistic's own, so first-party. In reality, the analysts are outsiders using open data the operator published, which isn't first-party for them. Fix: state both and show which one the "Reliable" verdict rests on.
>    - **Long data, and "frequent riders count many times".** Course 3 defines long data as one subject with several rows. The subject here is a rider, and there's no rider identifier, so "many trips per rider" can't be observed. Fix: tag both claims [A], not [E].
> 5. **§3 confirmation bias overstates the safeguard.** It says the risk is "guarded by decision rules fixed before analysis". But the Ask disclosure says every rule was set by someone who had seen the numbers it tests. Fix: say "reduced, not removed: thresholds were not set blind (brief §5)". Otherwise the record claims a protection that the brief itself says is partial.
>
> **Not blocking**
> - §1 says 2.2 GB, but `data_notes.md` says 2.30 GB (2,303,423,500 bytes). Use one figure, and say whether it's GB or GiB.
> - §7 says "496 last zero time"; it should be "496 have zero length".
> - §4 says "Cyclistic's real systems", but Cyclistic is fictional. Say "the operator's own systems".
> - §4 security is tagged [E], but QA can't verify it. Cite the private handling policy as the source instead.
> - `data_notes.md`, which §1 cites, has two stale lines: it says the repository "holds only a small sample", but no sample file is tracked; and it refers to `docs/5_share/final_report.md`, which isn't in this branch. That contradicts §4, so mark it superseded or correct it.
>
> **Verdict: FIX FIRST.**
> - Items 2–5 are wording and tag fixes that change no figure.
> - Item 1 is material. It needs the owner's decision on whether the 2026 data goes to Lily as a scope question or is stated as a limit, before `PREPARE-01` is sent.
>
> The licence terms come from a fetch tool's summary of the page, not a verbatim copy. A human check of the exact wording before publishing would be prudent.

### Fixes made after QA note 1: Prepare (2026-12-09)
| # | Fix |
|---|---|
| 1 | Confirmed by the analyst on the publisher's bucket listing (eleven 2026 files, January–November; November posted 2026-12-07). §3 "Current" now **Partly**, with the fact [E] and the reason (years frozen in Ask). **Owner decision pending:** scope question to Lily, or stated limit |
| 2 | §2 totals labelled "by file year" |
| 3 | "Released" trips, a processed selection, in §2 and §3 |
| 4 | Sampling bias now covers station-based results; observer bias considered and set aside; first-party stated both ways; long data and repeat riding tagged [A] |
| 5 | Confirmation bias "reduced, not removed" (thresholds not set blind) |
| NTH | 2.30 GB (2,303,423,500 bytes); "496 have zero length"; "operator's own systems"; security sourced to the private handling policy; `data_notes.md` marked superseded |
| 1 (decision) | **Owner decision (2026-12-09): ask Lily** whether to move to the latest 12 months; Ask reopened for that question only (ASK-06). Prepare waits for her answer: under option B, 11 new files must be downloaded, checked and loaded before Prepare can close. **Ended:** Lily chose B; the owner declined the extra work; Lily acknowledged Option A (ASK-07). Existing data kept; no new files |
| Open | QA's note that licence terms came from a fetch tool's summary: the owner should read the licence page once before publishing |
Backup: `private/backups/2026-12-09/data_source_before_QA1.md`.


### QA note 2: Prepare — QA Analyst (separate Claude session), relayed by the owner 2026-12-09
*(Word for word as relayed, including the QA session's working notes at the start.)*
> The brief differs from the backup only where expected, and the README and change register #6 agree. Next, the data source record itself and the Ask record from ASK-06 onwards.
> The fixes are all in place. One quick look at the superseded marking in `data_notes.md`, then the note.
> QA note 2: Prepare
> I compared the current files with the backups taken before QA note 1 and before ASK-06. I edited no files.
> Resolved
>
> 1. Items 1–5 in `data_source.md`.
>    * Item 1, newer data: "Current" is now Partly. The 2026 releases are stated as fact [E], the decision from ASK-06/07 is given, and the age of the data is a stated limit in every deliverable.
>    * Item 2: the totals are labelled "by file year", with a pointer to why trip years differ.
>    * Item 3: the record now says "released" trips, a processed selection, in §2 and in the ROCCC "Comprehensive" row.
>    * Item 4:
>       * sampling bias now covers station-based results, with the course 3 definition quoted;
>       * observer bias is considered and set aside;
>       * first-party is stated both ways (inside the story, and in reality);
>       * long data and repeat riding are tagged [A].
>    * Item 5: confirmation bias is "reduced, not removed", with a pointer to the brief.
>    * Nice-to-haves: all are applied. The file size is 2.30 GB (2,303,423,500 bytes), "496 have zero length" is fixed, "operator's own systems" replaces "Cyclistic's real systems", security is sourced to the private handling policy, and `data_notes.md` carries a superseded banner.
> 2. The brief. It differs from `stakeholder_brief_before_ASK06.md` only in the status line and the new limit row in §5. The brief §5, `data_source.md` §3 ("Current"), the README (status table and data line) and change register #6 all agree: calendar 2025 decides, 2024 checks stability, and the age of the data is a stated limit.
> 3. Nothing new in `data_source.md`. Apart from the fixes listed, the file matches the backup taken before QA note 1 line for line. No figure changed.
>
> Not resolved or new
> None that blocks. Three routine record items:
>
> * Prepare stage record: the last row of the fixes table still says "Prepare waits for her answer: under option B, 11 new files must be downloaded…". Add one line saying how it ended: ASK-07 acknowledged, existing data kept, no new files.
> * Ask stage record: the close-out checklist's "Review reply saved word for word" lists ASK-03 to ASK-05 only. Add ASK-06 and ASK-07, which are saved above it.
> * `data_source.md` §1 cites `data_notes.md` for the file size and download dates, but `data_notes.md` is marked to be kept only until this record is accepted. Under plan rule 13 (side effects), move those two facts into `data_source.md`, or cite the file metadata directly, before `data_notes.md` is removed.
>
> Verdict: PASS.
>
> * Step 2.4 is met: loaded rows equal file rows for all 24 files, and the licence wording matches the page.
> * The three routine items can go in with the close-out commit without another QA check.
> * The open point stays with you: read the licence page yourself once before publishing.

### Fixes made after QA note 2: Prepare (2026-12-09)
| # | Fix |
|---|---|
| 1 | Fixes table: how item 1 ended (ASK-07 acknowledged; existing data kept; no new files) |
| 2 | Ask close-out checklist lists ASK-03 to ASK-07 |
| 3 | `data_source.md` §1 now states the file size and download dates as its own facts (from the file metadata recorded on 2026-11-30), no longer citing `data_notes.md` |

## Routine fixes

## Material issues

## Outcome
**Passed 2026-12-09.** Data reused and checked read-only (all 8 queries matched). Data source record written and passed QA (note 2). Lily informed (PREPARE-01, sent by the owner; no reply). One scope question raised and settled with Lily (ASK-06/07: data years kept, age of data a stated limit). `data_notes.md` **kept** (partly superseded): `data_source.md` no longer cites it, but six other files do (setup guide, cleaning script, four check queries) for Process content; it goes when the Stage 3 cleaning audit replaces those sections. The analyst first removed it after checking only `data_source.md`; a repository-wide reference check caught the six other files before the commit, and the removal was undone (rule 13 miss).

## Analyst reflection (final, at close)
**Went well:** reading done before any work; every check value compared by script; QA's newer-data finding confirmed on the source and taken to Lily rather than buried; the record names course concepts as the course defines them.
**Went wrong:** the check first covered only existing work (owner caught it); `exports/` lost in the clean-up; a comparison script read the wrong table; an older note's "current" claim was repeated without re-checking the publisher; course concepts misapplied (QA caught them); a scope change was recommended without stating the owner's cost, then reversed.
**Pattern:** most misses come from relying on earlier notes and the document in hand instead of re-reading sources on the day, and from not pricing work in the owner's terms.
**Changes:** rules 12–14 (in the plan); for rule 13, search the whole repository for references before any removal, not only the obvious file; re-read external sources on the day they are cited; state the owner's cost in sessions and runs before any recommendation that adds work.

## Addendum after close: course reflection round (2026-12-09, owner request)
Mechanical check of the Prepare outputs against every course 3 glossary term, the case and capstone Prepare roadmaps, the starter script, and course 1 (not read before). Added to `data_source.md` (no figure changed): §2 complete data types and database design (single table, redundancy, foreign-key join, load metadata); §3 external data; §4 data governance and GDPR (not applicable); new §4b data life cycle with archive and destroy **proposals** for the owner to decide at Act (change register #8). Judged not worth adding: unbiased sampling, metadata repository, interoperability, notebook, data element, data model. Plan amended: course 1 for all stages (§3.0); reflections use the five whys (§4); rule 15 data strategy for recommendations; rule 13 now requires a repository-wide reference search. QA of the addendum in the next QA round. Backups: `private/backups/2026-12-09/data_source_before_addendum.md`, `plan_before_course1.md`.

**Five whys on this stage's main miss** (applying the new rule to this record): (1) Why were course items missed? The check and record were built from the case roadmap and earlier notes. (2) Why only those? The course material was read as a list of topics, not checked term by term against the output. (3) Why not checked term by term? There was no step that compared output against the course mechanically. (4) Why no such step? The plan required reading, not a coverage check. (5) Why? Reading was assumed to be enough to apply. **Root cause:** reading without a coverage check. **Change:** rule 12 now applies term by term (as done in this round), not topic by topic.

## Owner notes
None given at close (owner asked for the commit and a final reflection round).

## Stage close-out checklist (plan §4)
- [x] Course and case deliverables mapped and met (step 2.3 mapping table)
- [x] QA note passed (QA note 2: Prepare)
- [x] Summary sent to Lily (`PREPARE-01`, by the owner)
- [x] Outcome written
- [x] Prompt library written (`prompts/2_prepare.md`, TCREI format)
- [x] AI log up to date
- [x] README status and repository map updated
- [x] Analyst reflection written (mid-stage and final)
- [x] Owner notes asked for (none given at close)
- [x] Commit checklist run
