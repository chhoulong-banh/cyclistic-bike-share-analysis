**Status: In use (2026-12-09)** · Stage 2 Prepare · plan §10

# 2 Prepare — prompt templates

How the analyst used an AI assistant in the Prepare stage, in the course's **TCREI** format (Task, Context, References, Evaluate, Iterate). Generalised with `<placeholders>`; no chat transcripts. Simulation set-up is in [`roleplay_setup.md`](roleplay_setup.md).

*Attribution: written by the Senior Data Analyst (Claude). Templates are generalised, not transcripts.*

## 1. Decide whether to reuse or redo earlier data work
**Used for:** owner decision A in the [stage record](../docs/project/stage_records/2_prepare.md) · [ai_log](../ai_log.md) row 21
```
Task: Compare reusing an earlier download and load (verified by a read-only check) with redoing it.
For each option give what is done, what it costs in the owner's time (downloads, runs, sessions),
and what a reviewer would see in the record.
Context: <dataset>, <what was done earlier and when>, <scripts available>.
References: the stage's plan steps; the earlier load log.
Evaluate: is the cost stated in the owner's terms, not the analyst's?
```
**Evaluate:** both options meet the plan step; the record wording for reuse is fixed ("reused, checked read-only on <date>").
**Iterate:** if a recommendation adds owner work, say so before the owner decides (learned when a scope change was reversed for capacity).

## 2. Design a read-only check that covers the course, not just what exists
**Used for:** `scripts/04_prepare_check.sql` (Q1–Q8) · ai_log rows 22–23
```
Task: Write SELECT-only checks that confirm a loaded dataset matches its source. Put the expected
value under each query.
Context: tables <raw tables>; earlier raw-check results <file>; the stage's course and case items
(here: row counts, categories, load log, missing values, primary key, date coverage, completeness).
References: case roadmap for Prepare; course concepts (primary key, ROCCC, completeness).
Evaluate: map every course/case item to a query before showing the script; say which expected
values are recorded and which are inferred.
```
**Evaluate:** no write statements; every query maps to a roadmap item; inferred expectations are labelled.
**Iterate:** the first version covered only what already existed; check the course list before, not after.

## 3. Compare a check's output with expected values, and check the comparison
**Used for:** step 2.2 result table · ai_log row 24
```
Task: Compare every value in <output file> with its expected value in <source file> and list
mismatches.
Context: output and source formats; which table in the source holds which figures.
References: <output file>, <source file section>.
Evaluate: before trusting the verdict, trace one value by hand to the right table.
```
**Evaluate:** the comparison reads the intended table (a first attempt read the wrong one and showed false mismatches).
**Iterate:** restrict the parser to the named section of the source file.

## 4. Write the data source record from the case roadmap
**Used for:** [`docs/2_prepare/data_source.md`](../docs/2_prepare/data_source.md) · ai_log row 26
```
Task: Write the data source description organised by the case's seven Prepare questions, applying
course concepts (data types, structure, population vs sample, ROCCC, bias types, metadata, ethics,
privacy, security). Tag every claim [E]/[A]/[U].
Context: check results <file>; licence page and publisher data page (re-read today); case and course
notes.
References: <URLs>, <check output>.
Evaluate: is anything stated as fact that only the story, not the data, supports? Is every figure
traceable? Is "current" checked against what the publisher has released today?
```
**Evaluate:** course terms used as the course defines them (e.g. sampling bias from missing stations); "released" not "recorded" trips; facts about riders tagged [A] when the data can't show them.
**Iterate:** re-read sources on the day; an older note missed newer data and two licence terms.

## 5. Put a scope question to the stakeholder
**Used for:** `ASK-06`, `ASK-07` in the Ask record
```
Task: Explain a new fact that affects the agreed scope and give the stakeholder options, each with
its benefit and its cost in time, without changing any agreed rule.
Context: the fact <e.g. newer data released>; what was frozen; who would do the extra work.
References: the brief; the change-control rule.
Evaluate: is the cost to the people doing the work stated, and is the recommendation labelled as ours?
```
**Evaluate:** options are decision-ready; if the decision is later reversed for capacity, the stakeholder is told, not bypassed.
**Iterate:** state the owner's cost before recommending, not after.
