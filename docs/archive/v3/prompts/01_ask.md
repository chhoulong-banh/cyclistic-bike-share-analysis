# 01 — Ask: Prompt Templates

> DRAFT — for review. Generalised from the Ask phase; no transcripts.

## 1. Challenge the business question
**Phase / task:** Ask — test whether the question fits my role and the data.
**Used for:** [charter §1 Business task](../docs/1_ask/project_charter.md#1-business-task) · [Decision Log](../docs/project/master_plan.md#8-decision-log) (North Star, trips not riders) · [ai_log](../ai_log.md) rows 1–2

**Prompt template**
```
Act as a sceptical senior analyst. My role: <role and who I report to>.
Stakeholder goal: <stakeholder's goal>. My draft question: "<question>".
Data available: <dataset, grain, key columns, what is NOT included>.
1. Is this question mine to answer, or a decision for <stakeholder/execs>?
2. Can the data actually answer it? Name any unit-of-analysis mismatch.
3. Rewrite it as a question I own that the data can answer.
Label every claim [E] evidence / [A] assumption / [U] unknown.
```
**What to check in the output:** every [E] traced to the case brief or a data column; the rewrite stays inside my role; I make the final wording decision.

## 2. Surface hidden assumptions
**Phase / task:** Ask — list what must be true for the recommendation to work.
**Used for:** [charter §9 Limitations & risks](../docs/1_ask/project_charter.md#9-limitations--risks) (behaviour ≠ intent, no $ value) · [ai_log](../ai_log.md) row 4

**Prompt template**
```
Here is my plan: <question, levels, intended recommendation>.
List the hidden assumptions that, if false, would make the recommendation
wrong or unusable. For each: why it matters, how it could be checked,
and who must confirm it (me / <stakeholder> / data).
Rank by impact. Max 8.
```
**What to check:** separates behaviour from intent; flags anything needing stakeholder sign-off; no assumption silently treated as fact.

## 3. Stress-test hypotheses
**Phase / task:** Ask — keep only hypotheses that change a decision.
**Used for:** [charter §6 Hypotheses](../docs/1_ask/project_charter.md#6-hypotheses-written-before-data-each-will-be-confirmed-or-rejected) (H4 dropped, H5 moved, thresholds) · [ai_log](../ai_log.md) rows 3, 5

**Prompt template**
```
Hypotheses: <list>. Stakeholder decision: <e.g. where/when to focus a campaign>.
For each hypothesis:
- Does a true/false result change what <stakeholder> does? If not, drop or merge.
- Is it testable with <data>? If it needs data we lack, move it to "data needed".
- Does it overlap another hypothesis?
Return keep / merge / drop with one-line reasons.
```
**What to check:** each kept hypothesis has a decision attached and a measurable threshold; dropped ones are logged in the Decision Log.

## 4. Kick-off questions and a decision brief
**Phase / task:** Ask — frame the decision with the stakeholder before any analysis.
**Used for:** [`decision_brief.md`](../docs/1_ask/decision_brief.md) · [ai_log](../ai_log.md) rows 35, 39 · moved from the former `07_v3_analyst_team.md`
*Attribution: Claude drafted the analyst work; Codex generated the simulated stakeholder challenges that corrected it; the owner directed and approved. Templates are generalised, not transcripts.*

**Prompt template**
```
Act as the senior analyst. Before any analysis, send <5–7> kick-off questions to <stakeholder>.
For each question, say what would change in the analysis if the answer were X or Y.
Do not answer for the stakeholder; record "don't know" as an unresolved unknown with a hypothetical owner.
Label scenario choices separately from facts and assumptions.
From the answers, draft a one-page decision brief: decision question and allowed outcomes,
audience perspectives, criteria fixed before analysis (qualitative, no scores), evidence status,
scope choices vs assumptions vs unknowns, measurement caveats, boundaries. Cite no unverified
figure. Write no file until I say "approve".
```
**What to check:** figures in the brief carry a source or are left out; scope choices are not recorded as assumptions; approval is not recorded before it is given; options compare targeting opportunities separately from delivery mechanisms; "insufficient evidence" is an allowed outcome.
