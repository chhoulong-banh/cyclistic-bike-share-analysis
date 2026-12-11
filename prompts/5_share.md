**Status: In use (2026-12-12)** · Stage 5 Share · plan §10

# 5 Share — prompt templates

How the analyst used an AI assistant in the Share stage, in the course's **TCREI** format (Task, Context, References, Evaluate, Iterate). Generalised with `<placeholders>`; no chat transcripts. Simulation set-up is in [`roleplay_setup.md`](roleplay_setup.md).

*Attribution: written by the Senior Data Analyst (Claude). Templates are generalised, not transcripts.*

## 1. Turn accepted results into a short report and deck, recommendation first
**Used for:** `docs/5_share/report.md`, `cyclistic_share_deck.pptx` · [ai_log](../ai_log.md) rows 68–72
```
Task: Write a <length> report and a <n>-slide deck: recommendation first, one message per slide,
every figure traceable to <results document>, limits ranked by how much they could change a decision.
Context: accepted results; the stakeholder's earlier corrections (<reply ids>); audience <who>.
References: plan §8 (colours, rounding); qa_checklist wording checks (D9 outcomes in the rule's words).
Evaluate: does any sentence say who riders are or why they ride? Is each outcome worded exactly as the
frozen rule states it? Does every number match the export it came from?
```
**Evaluate:** QA caught claims about people and a reworded timing outcome; Lily caught visitors stated as fact, a purpose-implying label and a missing cost estimate.
**Iterate:** trip data shows when and where, never who or why; copy outcome wording from the accepted record instead of paraphrasing it.

## 2. Prototype a dashboard in the target tool's real constraints before writing build steps
**Used for:** `docs/5_share/dashboard_prototype.html`, `dashboard_spec.md` · ai_log row 73
```
Task: Build a clickable prototype of <dashboard> at <fixed size>, using only layouts <tool> can make
(<container rules, legend behaviour, fixed grid>), from <data files>; then write click-level steps.
Context: the builder's skill level; the tool and version; feedback on earlier attempts.
References: plan §9 (dashboard done-definition, phone check); check values from the results.
Evaluate: can every element be made in <tool> as shown? Do the check values match? Has the builder
approved the prototype before the guide is written?
```
**Evaluate:** the first guide, written without a prototype, did not match the app; six prototype rounds on the owner's Tableau feedback produced an approved layout.
**Iterate:** ask the builder about the tool's real constraints first; never write build steps for a layout nobody has seen.

## 3. Check a published dashboard on every page and every device it promises
**Used for:** dashboard check, QA note 3 · ai_log row 76
```
Task: Open <published link> on desktop and at phone width; for EVERY page, compare each check value
with <exports> and look for cut-off titles, truncated labels and wording that differs from the record.
Context: the device layouts that were built; known issues already recorded.
References: plan §9; qa_checklist D12.
Evaluate: was every page opened on every device? Is an emulator result confirmed on a real device?
```
**Evaluate:** the analyst checked page 1 only and called the phone view working; QA found page 2 cut off; the owner's real-phone screenshot showed the emulator was wrong about missing bars but right about the cut-offs.
**Iterate:** list pages × devices before checking and tick each; ask for a real-device screenshot as evidence.

## 4. Write a stakeholder package that survives a text-only relay
**Used for:** SHARE-01/02, the §5.3 closing question, EXEC-01/02 · ai_log rows 74, 77, 78
```
Task: Write one ready-to-paste block for <reviewer>: what changed, the decision asked, figures with
their exact definitions, limits, and one closed question (ACCEPT / REVISE with numbered must-fix items).
Context: the relay carries text only (no PDF, link or image reaches the reviewer); reviewer rounds left.
References: plan rule 16 (track every "we will"); §5.3 (two rounds, then the owner decides).
Evaluate: has QA seen this package? Does it need the owner to edit anything before sending (it must not)?
Does each statistic name its unit (trips vs visits) and scope (any slot vs combined slots)? Is review
described as what it was (an AI QA session, not "independent review")? Is approval separated from spend?
```
**Evaluate:** packages sent without QA drew three material and one routine correction from the executives; a block with two alternatives for the owner to delete went out unedited.
**Iterate:** every outgoing package goes through QA first; never put choices inside a ready-to-paste block; describe artifacts in text when files can't travel.
