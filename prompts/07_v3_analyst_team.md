# v3 — Analyst team prompts (Phase 0–1)

Generalised from the real v3 instructions, incorporating review corrections; these are reusable templates, not verbatim transcripts. Placeholders in `<angle brackets>`. Claude drafted the analyst templates; Codex drafted the stakeholder roleplay challenges and corrected the unknown-versus-assumption instruction on 2026-12-06. The owner directed the exercise.

## 1. Phase 0 — kick-off questions and decision brief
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
**Used for:** `docs/1_ask/decision_brief.md` · `ai_log.md` row 35.

## 2. Phase 1 — audit of earlier work (keep / rework / drop)
**Prompt template**
```
Audit <earlier version> using existing files and outputs only. For pipeline, results,
<scoring method> and deliverables, give keep / rework / drop with a reason. For every figure,
state its unit, denominator and the saved query or export it traces to. Say "traced to saved
output" — not "verified" — unless it was independently recomputed. Name any check that needs a
fresh query or run and ask before doing it. List documentation conflicts as evidence gaps;
do not pick a side without evidence. Give claim locations per document.
```
**What to check:** unsourced figures are found and withdrawn rather than recomputed silently; consistency between two documents is not called an independent check; counting units (distinct trips vs station touches) are named.
**Used for:** Phase 1 audit (returned in chat) · `ai_log.md` rows 36–38.

## 3. Phase 1 — source-documentation lookup (read-only)
**Prompt template**
```
Check the publisher's own pages for <licence> and <field definitions>. Quote only what the
pages state; name the page and date checked. Record conflicts with <project documents> as
evidence gaps with their unresolved questions. Do not infer compliance from a missing clause,
do not rank possible explanations without evidence, and keep every qualification in the
licence (for example non-commercial use). Do not expand the analytical dataset.
```
**What to check:** findings separate what the page says from what it does not; summaries keep the licence's qualifications; cleaning steps are not presented as resolving the publisher's processing.
**Used for:** `docs/4_analyse/audit.md` §4 · `ai_log.md` row 40.
