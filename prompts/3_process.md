**Status: In use (2026-12-10)** · Stage 3 Process · plan §10

# 3 Process — prompt templates

How the analyst used an AI assistant in the Process stage, in the course's **TCREI** format (Task, Context, References, Evaluate, Iterate). Generalised with `<placeholders>`; no chat transcripts. Simulation set-up is in [`roleplay_setup.md`](roleplay_setup.md).

*Attribution: written by the Senior Data Analyst (Claude). Templates are generalised, not transcripts.*

## 1. Check an earlier cleaning against the course before reusing it
**Used for:** owner decision A and `scripts/05_process_check.sql` in the [stage record](../docs/project/stage_records/3_process.md) · [ai_log](../ai_log.md) rows 36–38
```
Task: Write SELECT-only checks that show whether an existing clean table still meets the course's
verification checklist and the case's Process steps. Put the expected value under each query.
Context: tables <clean tables>; the stored rule log; the rules and the dates they were applied.
References: course 4 verification checklist and data-integrity constraints; case Process roadmap.
Evaluate: does every checklist item map to a query or a stated reason it doesn't apply? Does the
reconciliation hold per rider type, not only in total?
```
**Evaluate:** stored rule log = rule effects recounted from rows; constraints all 0.
**Iterate:** the check found inconsistent station names the earlier cleaning had left in; reuse doesn't mean "nothing to do".

## 2. List alternative explanations before writing an evidence query
**Used for:** `scripts/06_station_name_evidence.sql`, `scripts/07_station_rename_evidence.sql`, `scripts/09_process_trace.sql` (S1, S2) · plan rule 12 · ai_log rows 38–40, 44, 47–49
```
Task: Before writing a query, list every explanation that could produce <pattern> (e.g. two names at
one position: a rename, a spelling variant, a numbered dock split, two docks at one corner, a depot).
For each, name the evidence that would tell them apart (position, months used, station ID, bike type).
Then write one read-only query that separates them.
Context: <tables and columns available>; what is already known from earlier checks.
References: plan rule 12; earlier evidence outputs.
Evaluate: does the query's grain match the claim? (A query grouped over a whole year cannot prove
"same ID in the same months".)
```
**Evaluate:** each decision cites the query output that supports it; anything the query cannot prove stays [A].
**Iterate:** a year-grouped ID query was first read as proof; QA showed the grain didn't support it. State the grain in the query comment and in the claim.

## 3. Standardise values in an analysis layer, with checks and a hand-count
**Used for:** `scripts/08_station_name_map.sql` (map runs 1–5) · ai_log rows 41–43, 47–49, 51–52
```
Task: Write a script that records each standardisation decision as a dated row (reason, evidence,
decider) in <analysis schema>, applies it through a view, and prints checks with expected values.
Existing tables are never altered.
Context: decisions <list with evidence>; number of distinct values before.
References: plan rule 6 (database); course 4 changelog fields; course 3 primary and foreign keys.
Evaluate: count the expected result by hand before the run (e.g. names after merging); clear and
refill the decision table so a removed decision cannot linger; standardise distinct values once,
not row by row.
```
**Evaluate:** run output matches the hand-count; the one mismatch (1,989 vs 1,988) found a stored literal "\t".
**Iterate:** state one threshold for every merge, say when it was set after seeing the data (plan rule 8).

## 4. Trace clean rows back to raw and split every removal by rider type
**Used for:** `scripts/09_process_trace.sql` (T1–T5) · plan step 3.5 · ai_log rows 47–49
```
Task: Write a read-only script that shows <n> random clean rows next to their raw row, one row
chosen to exercise each cleaning decision, every removal split by year and rider type, and a check
that each fixed value now has one standard form (expected 0 rows).
Context: join keys <keys>; derived columns and how they are computed.
References: plan step 3.5; course 4 verification checklist; brief appendix <cleaning band>.
Evaluate: recompute one derived value by hand (e.g. ride length, weekday); check that split totals
add up to the checks in the earlier script.
```
**Evaluate:** 703 = sum of the split; year totals = earlier totals minus removals.
**Iterate:** sample before sorting on a large table; fix the inputs for later stages (here A1) before anyone sees the result they feed.

## 5. Write the cleaning audit from the case's Process questions
**Used for:** [`docs/3_process/cleaning_audit.md`](../docs/3_process/cleaning_audit.md) · ai_log rows 45, 47, 49, 51
```
Task: Write the cleaning record organised by the case's five Process questions: tools, integrity,
steps taken, verification, documentation. Include the effect on each rider type, a changelog with
the course's fields, feedback for the data's publisher, and a fit-for-purpose verdict per business
question. Tag every claim [E]/[A]/[U].
Context: check outputs <files>; decisions table; earlier records, including their open items.
References: case Process roadmap; course 4 checklist, changelog, "fix at source".
Evaluate: is every open item from earlier records carried forward? Does any generalisation rest on
fewer cases than it implies? Does each judgement say it is one?
```
**Evaluate:** every figure traceable to a saved output; judgement merges counted correctly after QA.
**Iterate:** an open item in a superseded record (two depot names) was missed until a later query found it again; read superseded records for open items before writing the replacement.

## 6. Tell the stakeholder about a method change that changes a definition
**Used for:** `PROCESS-01` (reply "OK, corners") · change register #9 · ai_log row 52
```
Task: Summarise <stage> for <stakeholder> in plain language: what was kept, what was removed and how
it affects each group, and any change to a definition they accepted. Ask for one acknowledgement
only where a definition changes.
Context: brief <section>; the change and its reason; what the stakeholder will see later because of it.
References: stage record; change register entry.
Evaluate: would they understand it without the technical record? Is any claim stated that the
data hasn't yet shown (e.g. a ranking not yet computed)?
```
**Evaluate:** one question, with a default answer; no rankings claimed before Analyse.
**Iterate:** a definition change needs an acknowledgement, not "for information".
