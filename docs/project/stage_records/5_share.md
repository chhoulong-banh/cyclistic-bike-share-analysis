**Status: In progress.** Opened 2026-12-11. Plan: `docs/project/plan.md` §3 Stage 5.

# Stage record — 5 Share

## Goal check at start (plan §13)
1. Still answers the §1 question? **Yes:** findings accepted (ANALYSE-03); Share packages them for Lily and the executives.
2. Would Lily say yes to "Can I brief my campaign team on Monday?" **Yes** on the findings; Share must keep it that way while adding the executives' test (one minute to know what's recommended).
3. Recommendations stronger or weaker? **Weaker in places** (Analyse close). **Corrective, this stage:** one headline story first (casual trips that already ride like members; a summer test at two kinds of corner), and the weak parts presented as what the test answers.
4. Process faster than insight? **Risk.** **Corrective:** no new plan rules in Share unless something breaks; script 15 (hour of day, bike type) before any chart, so the report and dashboard have the case's core comparisons.
5. Owner's own skill? Owner chose the execution-only role (change register #12, revised 2026-12-11); plain-language notes kept in `private/owner_notes/`; the 5-minute run-through (plan §16) stands.

## Required reading (plan §3.0, done 2026-12-11, before any Share work)
- **Case study, Share section and roadmap:** six guiding questions (answered how casual and members differ; what story; relation to the question; audience and best way to communicate; can visualization help; accessible), four key tasks (determine the best way to share; create effective visualizations; present findings; ensure accessibility), deliverable: *supporting visualizations and key findings*. Steps: sketch first; choose a tool (slides, spreadsheet or Tableau); use contrast to draw attention; headlines, subtitles, labels; refine with attention to detail.
- **Course 6**, *Share Data Through the Art of Visualization* (contents and the sections on a recipe for a powerful visualization, correlation and causation, elements of art and the nine principles of design, design thinking, pro tips for headlines, subtitles, labels and annotations, accessibility, effective data stories, Tableau dashboard basics, present with a framework, data caveats and limitations and Q&A preparation): show only what the audience needs, without misleading; ranked bars sorted by value unless order is natural (time); no implied causation from correlation; a five-second test for each visual; accessibility (colour and contrast, text alternatives); frame the presentation with the business task and metrics; prepare for Q&A with caveats and limitations.
- **How to choose a data visualization** (PDF): line or column for change over time (grouped for categories compared), horizontal bars for ranked categories, histograms for distributions, stacked or 100% bars for part-to-whole.
- **Sharing your data findings in presentations: tips and tricks** (PDF): know your flow and audience (executives: brief, results and recommendations); talking points and the five-second rule for slide text; end with the pitch and next steps; leave time for questions; layout: agenda, purpose, data story, pitch, call to action.
- **Course 1** (all stages): data life cycle (share); five whys; data strategy (rule 15).

## Course and case mapping (plan §4 item 8; rule 12)
| Course or case item | How this stage meets it | Where |
|---|---|---|
| Case: answered how casual and members differ? | Report and deck open with the comparison: length, weekend, season, hour of day, bike type (script 15) | Report; deck slide 2–3; dashboard page 1 |
| Case: what story; relation to the question | One headline story written before any chart, tied to Who / When / Where | Report opening; deck slide 1 |
| Case: audience and best way to communicate | Executives: recommendation first, ≤ 8 slides, one minute to the ask; Lily's team: dashboard | Deck; dashboard spec |
| Case: can visualization help; effective visualizations | Each chart chosen by data type (time → line/column; ranking → sorted horizontal bars; part-to-whole → 100% bars), one message per chart, headline = number + fact ≤ 12 words (plan §9) | Dashboard spec; deck |
| Case: accessibility | Plan §8 colours with words, never colour alone; contrast checked; text alternative per chart in the spec; phone layout checked | Dashboard spec; QA |
| Case: deliverable, supporting visualizations and key findings | Report (≤ 2 pages), deck (≤ 8 slides), dashboard (≤ 2 pages) | `docs/5_share/` |
| Course 6: correlation vs causation | Every chart caption says trips, not riders; no claim that a pattern causes buying; the test measures effect | Report limits; QA check D10 |
| Course 6: caveats and Q&A preparation | Step 5.4 verify and defend: 10 hardest questions incl. noise and the definition limit (plan rule as amended) | Step 5.4 |
| Presentation tips: flow, pitch, call to action | Deck: purpose → story → pitch (three recommendations) → call to action (test and what Lily must secure) | Deck |
| Plan §9: report covers the case's six deliverables and an AI reflection | Report sections mapped to the six | Report |
| Course 1: data strategy | Owner effort stated at each run (runs, relays, sittings) | Table below |

## Carried into this stage
- Limits: the definition limit ranked first (everyday-style measures trip timing, not regular riders); A2 denominator unverified [U]; member same-slot comparison gap (Lily's nice-to-have, ANALYSE-03).
- Script 15 (hour of day, bike type) before any chart; its figures added to `results.md` as a descriptive addendum, QA-checked, Lily told in one line (plan §9: dashboard numbers only from `results.md`).
- QA runs `prompts/qa_checklist.md` and cites check IDs; owner spot check of one QA finding at close; AI log severity and escaped-QA columns.
- Step 5.4 always covers noise and the definition limit.

## Owner runs, relays and sittings (plan §13; planned: 2–3 sessions)
| Date | Sitting | Runs | Relays | Note |
|---|---|---|---|---|
| 2026-12-11 | 1 | 1 | 0 | Stage opened; required reading; goal check; run 1 (script 15) |

## Steps
### Step 5.0 — stage opened (Senior Data Analyst, 2026-12-11)
This file. Next: script 15 (Data Analyst), one owner run.

### Step 5.1a — script 15 written (Data Analyst, 2026-12-11)
`scripts/15_descriptive_more.sql`: trips by hour (all days and weekdays, 2025), by 3-hour block (both years), by bike type with medians (both years), start-station coverage by bike type, and a totals check. Every query ≤ 50 rows (runner limit). Descriptive only; no finding changes.
**Owner run 1.** Count after it: 1 run, 0 relays, sitting 1 of 2–3 planned.

### Step 5.1b — owner run 1 (owner, 2026-12-11; output `exports/15_descriptive_more.txt`)
- Checks [E]: C1 = 10 D1; H1, H3, B1 sum to 10 D1 per label and year; H2 weekday totals = Mon–Fri sums in 10 D2 (1,203,161; 2,669,341); shares sum to 100 (by hand).
- Findings added to `results.md` as a descriptive addendum (backup `private/backups/2026-12-10/results_before_addendum15.md`): members' morning commute peak (06–09: 15.71% vs casual 7.39%); e-bike share up sharply 2024 → 2025 (casual 51.72% → 65.13%); about 3 in 10 e-bike trips have no station, so station-based results miss a growing part of riding (strengthens limit 4).
- **Rule 15 (owner effort):** the addendum is QA-checked together with the report, and Lily is told in the first Share package, not in a separate relay. Saves 2 relays.
- Count: 1 run, 0 relays, sitting 1.

### Step 5.1c — report drafted (Senior Data Analyst, 2026-12-11; `docs/5_share/report.md`)
- **Headline story (written first):** about 4 in 10 casual trips already look like member trips; target those riders in a summer test at two kinds of busy corner and measure who buys a membership.
- Opens with the three recommendations, the timing note and the ask; then casual vs member comparison (table and two figures), task/data/cleaning/method, limits ranked (definition limit first), AI reflection; Appendix A sources for every figure, Appendix B definitions. **Body fits 2 A4 pages** (rendered with 11 pt text; checked 2026-12-11).
- **Figures** (`scripts/16_report_figures.py`, drawn from exports 15 H2 and 13 P2/P6; no database access): run by the analyst on copies of the exports, output byte-identical on re-run; the owner can re-run it with one command (optional). Colours: plan §8; two added shades validated for colour-blind separation and contrast. Figure 2's first draft marked Michigan Ave & Oak St as commuter-type (wrong: not in the member top 10); fixed before showing.
- **Rule 14 check:** every figure matched to results and exports; rounded figures shown with their exact values in Appendix A; "one main afternoon peak" (casual has a small 08:00 rise, 15 H2).
- Case's six report deliverables: business task, data sources, cleaning, analysis summary, visualizations and key findings, three recommendations: all present.

### Step 5.1d — dashboard specification and data script (Senior Data Analyst and Data Analyst, 2026-12-11)
- Owner chose option 1 (owner builds in Tableau from a click-level guide), with the earlier version's Tableau build guide (branch `v2-junior-to-senior-ai`, `docs/tableau_build_guide.md`) as the format sample. Read for format only; its numbers and design are not reused.
- `docs/5_share/dashboard_spec.md`: two pages (`1. How they ride`; `2. Who, when, where`), 5 sheets, click-level steps, a check value per chart from `results.md`, headlines (number + fact, ≤ 12 words), footnotes with the licence credit, phone layout, publishing (new workbook name; the owner's earlier viz is kept).
- `scripts/17_dashboard_data.py`: five small CSV files (counts only) from the saved exports; stops if any total differs from results (rule 14). Tested here on copies of the exports: all checks passed. Run by the analyst in the repo folder on 2026-12-11 after the owner found the files missing (all checks passed; no database, exports only); guide Part B updated to say the files already exist.
- **Interpretation stated (plan §9 "only numbers from results.md"):** every number written on the dashboard and every check value is in `results.md`; the charts also plot the other hours and days from the same saved outputs that the results cite.
- **Caught before showing:** the first draft of the timing text compared "35% of visits" with the 40% cutoff, the denominator mix-up Lily flagged in ANALYSE-02; corrected to the corner average (34.5%) with 35.1% given separately.

## Packages and replies

## QA note

## Routine fixes

## Material issues

## Outcome

## Analyst reflection

## Owner notes

## Stage close-out checklist (plan §4)
- [ ] Course and case deliverables for this stage mapped and met (§3.0)
- [ ] QA note passed
- [ ] Review reply saved word for word
- [ ] Outcome written
- [ ] Prompt library for the stage written (`prompts/5_share.md`, TCREI format)
- [ ] AI log up to date
- [ ] README status and repository map updated
- [ ] Analyst reflection written
- [ ] Owner notes asked for
- [ ] Owner spot check of one QA finding
- [ ] Commit checklist run (§11)
