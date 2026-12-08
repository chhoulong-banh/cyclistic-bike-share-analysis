# 05 — Share: Prompt Templates

> Generalised from the Share phase (dashboard pages 1 and 2); no transcripts. Each template lists what it was used for and what to check in the AI's answer.

## 1. Export for a tool that cannot connect to the database
**Phase / task:** Share — feed a dashboard tool that only reads files.
**Used for:** [`scripts/04_export_l1.py`](../scripts/04_export_l1.py), [`exports/`](../exports) · [ai_log](../ai_log.md) row 17

**Prompt template**
```
<tool> can only read files. Write a saved export script for <summary tables>:
read-only; refuse to export if the summary no longer matches <reconciliation table>;
export counts, not percentages; add readable columns using <definitions doc>;
sort rows so an unchanged re-export gives an identical file; write to temporary files
and replace the old files only after checking the new ones add up.
Then show that <verdict values> can be recomputed exactly from the exported files.
```
**What to check:** re-export is identical; stale tables are refused; the verdict values come back exactly from the files; any size or count the AI claims is checked against the real file.

## 2. Build guide for a first-time user of a tool
**Phase / task:** Share — get a chart built correctly by someone new to the tool.
**Used for:** [`docs/5_share/dashboard_build_reference.md`](../docs/5_share/dashboard_build_reference.md) · [ai_log](../ai_log.md) rows 18, 24

**Prompt template**
```
I have never used <tool> (<version>, desktop or browser). Give steps for ONE chart only.
Group steps by the tab I am on, restart numbering at 1 for each tab, start each step with
a short bold label, mark optional steps "optional, only if …". Say what each menu should
show, so I can tell you when my screen differs. End with a check value from <results doc>
that I can hover to confirm, and an "if something looks wrong" table.
Show the text here before writing it into any file.
```
**What to check:** every check value matches; when a step doesn't match the screen, the step is rewritten from the user's screenshot, not re-guessed.

## 3. Review a published dashboard as the stakeholder
**Phase / task:** Share — find what stops a stranger from reading the dashboard.
**Used for:** Part G fixes in [`docs/5_share/dashboard_build_reference.md`](../docs/5_share/dashboard_build_reference.md) · [ai_log](../ai_log.md) row 19

**Prompt template**
```
Open <public link> at desktop width. Review it as <stakeholder>: does the headline land
in 5 seconds; can every chart be read without me in the room (legend, plain-word axis
titles, units, what each % is "of"); is anything misleading (denominators, axis ranges,
repeated labels)? List problems by severity with the smallest fix for each.
For phone width, say whether your view is simulated and ask me to confirm on a real phone.
```
**What to check:** the critical problems (e.g. missing legend) are fixed first; phone results are confirmed on a real device.

## 4. Change shared files only after review
**Phase / task:** All phases — keep control of what goes into the repo.
**Used for:** working rule after [ai_log](../ai_log.md) row 20

**Prompt template**
```
For any change to files in <repo>: show me the exact text in the chat first; write the
file only after I approve; commit only when I say "commit". Treat "save", "record",
"update" and "sync" as edit-only. After writing, show me what changed.
```
**What to check:** nothing is committed without the word "commit"; the file matches the approved draft.

## 5. Write dashboard text for the real reader
**Phase / task:** Share — make every page readable in seconds by the people who will actually look at it.
**Used for:** text standard in [`docs/5_share/dashboard_build_reference.md`](../docs/5_share/dashboard_build_reference.md) (top) and Part G · [ai_log](../ai_log.md) row 25

**Prompt template**
```
The readers are <stakeholder> and <second audience>; they skim. For each page give:
a headline of ≤ 12 words built as "<number> <subject> <fact>", where the number is
visible on the page; chart titles "<what> by <dimension>"; a one-line footnote in the
order how to read · scope · definitions · data credit · link. Replace every internal
code (field names, hypothesis IDs, method terms) with plain words. Apply the same
standard to every page, and list what each existing page must change.
```
**What to check:** a non-data person can say the point after a 5-second look; no raw field name is visible; every page meets the same standard.

## 6. Publish a multi-page workbook without duplicates
**Phase / task:** Share — publish several dashboard pages behind one stable link.
**Used for:** Part N in [`docs/5_share/dashboard_build_reference.md`](../docs/5_share/dashboard_build_reference.md) · [ai_log](../ai_log.md) row 26

**Prompt template**
```
Before I publish <workbook> to <platform>: tell me which action replaces an existing
publication and which creates a new one; which settings exist only on the website
(e.g. showing pages as tabs); and how to hide working sheets. Put each of these as a
numbered step, not in troubleshooting. Fix the final name once.
```
**What to check:** the profile has exactly one viz; every page is reachable from the link.

## 7. Rewrite a report around a decision, under a word limit
**Phase / task:** Share — make the final report match the approved decision.
**Used for:** [`final_report.md`](../docs/5_share/final_report.md) · [ai_log](../ai_log.md) row 50
*Attribution: Claude drafted the analyst work; Codex generated the simulated stakeholder challenges that corrected it; the owner directed and approved. Templates are generalised, not transcripts.*

**Prompt template**
```
Rewrite <report> to lead with <approved decision>. Use only figures from <saved sources>; give
each figure its unit and denominator; define every rule a number depends on. Replace
<superseded recommendation> with <current options>, unranked, and state what would change the
decision. Keep the body under <word limit> by cutting wording, not findings or conditions.
Describe who did what (AI drafting, AI review, owner decisions) without claiming human
verification that didn't happen. Then list every figure with its source.
```
**What to check:** every number is found word for word in a saved source (or its parts are shown); no superseded claim remains; the word count is measured on the body only.

## 8. Regenerate a Word copy and inspect every page
**Phase / task:** Share — rebuild the Word version from the approved Markdown.
**Used for:** [`final_report.docx`](../docs/5_share/final_report.docx) · [ai_log](../ai_log.md) row 51
*Attribution: Claude drafted the analyst work; Codex generated the simulated stakeholder challenges that corrected it; the owner directed and approved. Templates are generalised, not transcripts.*

**Prompt template**
```
Before replacing <file.docx>: compare it with the last version you produced (git and file
metadata); if the owner may have edited it, stop and ask. Back it up. Build the Word copy from
<approved .md> without changing content; keep the existing page size, font and colours.
Render every page and fix layout defects (tables split across pages, stranded lead-in lines,
missing spacing). Confirm the text matches the source word for word, with tables and links.
```
**What to check:** the word-for-word comparison passes; every page was looked at, not just the first; layout fixes don't change content.

## 9. A beginner-friendly guide for a tool the reader has never used
**Phase / task:** Share — instructions the owner can follow in Tableau.
**Used for:** [`dashboard_update_guide.md`](../docs/5_share/dashboard_update_guide.md) · [ai_log](../ai_log.md) row 53
*Attribution: Claude drafted the analyst work; Codex generated the simulated stakeholder challenges that corrected it; the owner directed and approved. Templates are generalised, not transcripts.*

**Prompt template**
```
Write instructions for someone who has never used <tool> and doesn't know this project.
Start with what they are changing and why, a word list and a sketch of the screen. Split the
work into small jobs; one action per step; exact text to type; what they should see after
each step; what to do if stuck. Only include changes the audience needs. Use only fields the
tool can actually offer in that place (check what is in the view). Mark anything you couldn't
verify. Start with a backup that is tested by reopening it.
```
**What to check:** the reader can follow it without asking; each step has a "you should see"; no step depends on project jargon.
