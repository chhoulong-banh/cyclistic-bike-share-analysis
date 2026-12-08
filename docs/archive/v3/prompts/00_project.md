# 00 — Project-wide: Prompt Templates
> Work that serves every step (plan, standards, repository). Generalised; no transcripts.

## 1. Restructure a repository by the analysis steps
**Phase / task:** Project — make the repo read as one standalone project.
**Used for:** commit `15a64df`, [`standards.md`](../docs/project/standards.md), the README map · [ai_log](../ai_log.md) row 54
*Attribution: Claude drafted the analyst work; Codex generated the simulated stakeholder challenges that corrected it; the owner directed and approved. Templates are generalised, not transcripts.*

**Prompt template**
```
Propose a folder layout grouped by <process steps>, not by version, with superseded material
in an archive. List every move, merge and deletion before acting; keep file history (git mv).
Write one standards page (terms, status labels, attribution, file names). Apply it to current
text only; never rewrite historical records (logs, decision rows, archive), only repair their
links. Back up first, then repair every link and path, re-run a link checker (incl. anchors),
check every file is in the map, and show the diff. Commit only when told.
```
**What to check:** no version names in the current layout; history text unchanged (compare with the backup); zero broken links; code paths that write files still point to existing folders.

## 2. Keep the AI record honest
**Phase / task:** Project — log AI work so a reader can tell who did what.
**Used for:** [`ai_log.md`](../ai_log.md) rows 42–55 · this prompt library
*Attribution: Claude drafted the analyst work; Codex generated the simulated stakeholder challenges that corrected it; the owner directed and approved. Templates are generalised, not transcripts.*

**Prompt template**
```
For each piece of AI-assisted work, record: task, output, how it was checked, issues found,
time saved ("not recorded" if not measured). Name who did each part: <drafting AI>,
<reviewing AI> (never called independent or human review), <owner> (actual instructions and
approvals, with the instruction's wording where it authorised a commit). Don't reconstruct
time savings or approvals. Don't edit earlier rows; add a dated correction note instead.
```
**What to check:** every "approved" names a real owner instruction; AI review is never described as human validation; earlier rows are untouched.
