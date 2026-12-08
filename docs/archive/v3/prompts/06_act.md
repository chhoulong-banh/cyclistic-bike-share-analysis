# 06 — Act: Prompt Templates

> Generalised from the Act phase (final report, charts, deck); no transcripts. Each template lists what it was used for and what to check in the AI's answer.

## 1. Audit the deliverables against the brief
**Phase / task:** Act — before calling the work finished.
**Used for:** final fixes to [`docs/5_share/final_report.md`](../docs/5_share/final_report.md) and the deck · [ai_log](../ai_log.md) rows 33, 34

**Prompt template**
```
Audit everything I will hand over (<report>, <deck>, <charts>, <README>) before any fix.
1. List the brief's required deliverables (<case study list>) and say where each one is — or that it is missing.
2. Check every headline number against <results doc> and against my own rules (<rules, e.g. "state both windows in any headline">).
3. Read each output as <audience> who skims: what decision are they asked to make, and is any label analyst jargon?
4. Check links, status lines and records (<AI log>, <decision log>, <definition of done>).
Rank findings by severity with the smallest fix for each. Fix nothing until I approve the plan.
```
**What to check:** each finding points to a file and line; numbers are compared with the source, not with another output; nothing is changed before approval.

## 2. Turn findings into a decision for a non-technical audience
**Phase / task:** Act — write the recommendation and the ask.
**Used for:** *historical (v2)* — the superseded v2 report §5 and deck slides 7 and 9; the current decision uses prompt 4 below

**Prompt template**
```
Using only <results doc>, write <n> recommendations for <stakeholder>: each one is a verb
(where / when / what next), one sentence of evidence with a number from the results, and
no new numbers. Then one "decision requested" sentence they can say yes or no to.
Mark assumptions [A]. Keep to <word limit>; say what you cut.
```
**What to check:** every number exists in the results doc; the decision is an action, not "more information"; assumptions are labelled.

## 3. One chart design in every format
**Phase / task:** Act — the same chart as a report image and as an editable slide.
**Used for:** *historical (v2)* — [`scripts/07_chart_l3.py`](../scripts/07_chart_l3.py), [`scripts/08_chart_l3_pptx.py`](../scripts/08_chart_l3_pptx.py), charts now in [`docs/archive/`](../docs/archive/v2_l3_targets.svg) · [ai_log](../ai_log.md) row 32

**Prompt template**
```
Build <chart> twice from <export files>: as an image for the report and as a native,
editable <PowerPoint> chart. Same title, wording, labels, colours (<colour standard>) and
footnote in both. Read every number from the files; stop without writing if the data no
longer matches the design (<checks>). Render both and show me before saving.
```
**What to check:** the two renders say the same thing; a deliberately broken input makes the script stop; colours follow the standard.

## 4. Decision support with an explicit outcome rule
**Phase / task:** Act — choose between "conditional pilot", "gather prerequisites first" and "insufficient evidence".
**Used for:** [`decision_support.md`](../docs/6_act/decision_support.md) · [ai_log](../ai_log.md) row 45
*Attribution: Claude drafted the analyst work; Codex generated the simulated stakeholder challenges that corrected it; the owner directed and approved. Templates are generalised, not transcripts.*

**Prompt template**
```
Using only saved evidence, list the candidate opportunities (unranked) with what supports each
and its limits. List the unknowns that could change the choice and which function would hold
each. Apply the rule: propose a conditional pilot only if the missing inputs could not change
which opportunity is selected; otherwise recommend gathering prerequisites first; if no traced
finding supports a targeting choice, say the evidence is insufficient. Give a hypothetical,
ordered prerequisite plan (no outreach) and what would change the recommendation. State
coverage figures for the exact set they were computed on.
```
**What to check:** no figure is applied to a different set than it was computed on; the outcome follows the rule, not preference; nothing implies an approved campaign.
