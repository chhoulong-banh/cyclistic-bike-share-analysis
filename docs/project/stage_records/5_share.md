**Status: Passed 2026-12-12.** Opened 2026-12-11. Plan: `docs/project/plan.md` §3 Stage 5.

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
| 2026-12-11 | 1 | 1 | 3 | Stage opened; required reading; goal check; run 1 (script 15) |
| 2026-12-11 to 12 | 2 | about 3 (script 17; Tableau build and two republishes) | about 18 (QA notes 1–3, SHARE-01/02, two closing-question rounds, EXEC-01/02, with replies) | Dashboard built and published; reviews closed. Planned 2–3 sessions: 2 sittings, but relays far above plan |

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

### Step 5.1e — deck built (Senior Data Analyst and Data Analyst, 2026-12-11; `docs/5_share/cyclistic_share_deck.pptx`)
- 8 main slides + 2 appendix: (1) headline; (2) three recommendations and timing; (3) how casual and members ride (native line chart, three stat cards); (4) Who; (5) When (close call); (6) Where (visitor vs commuter-type); (7) the test and what Lily must secure (pitch and call to action); (8) limits ranked; Appendix A definitions, B how the work was done. Exact figures and sources in every slide's notes (plan §9).
- Native, editable PowerPoint charts; colours per plan §8 (casual blue, member orange only for those meanings: a first draft used orange for the "Where" label, changed). Built with `docs/5_share/deck_source/build.js`.
- **PPTX checked:** file validation passed; rendered and every slide inspected; fixed: line-chart axis started at −1%, a threshold label overlapping a bar, title alignment on slide 1.

### Step 5.4 (part 1) — verify and defend: the 10 hardest questions (Senior Data Analyst, 2026-12-11)
Includes the two plan-required questions (noise; what the definition can't show about riders). Each answered from the accepted results or stated as a limit. The 5-minute run-through follows once the dashboard is built.

1. **"2024 said spring. Is a 0.0003 difference real?"** No rule here measures random variation; the rule set in advance lets the newest year decide, and 2025 is clearly below 0.50 (0.460). The close call is disclosed; the test runs in summer and measures the effect.
2. **"Seven of ten corners are tourist spots. Aren't we targeting visitors?"** Possibly: the target is a trip pattern, and the data has no rider ID. That's why the test pool adds member-busy commuter corners, so the test can compare the two, if it has enough conversions.
3. **"How many people is 43.7%?"** Unknown: it is a share of trips, not riders. The test measures how many riders convert.
4. **"Why should we trust the numbers?"** Every figure comes from a saved query; raw trips reconcile to the clean table, every removal counted; a separate AI session (QA) traced every figure; rules were agreed before this project's results (earlier figures seen, disclosed).
5. **"What will it cost, and how many memberships will it bring?"** The trip data has no prices or revenue, so we can't estimate either. The test's result, with Cyclistic's own pricing, answers it.
6. **"Why only station signage, not email or the app?"** Channel access isn't confirmed; the channel team owns that (brief scope). The findings on places and times apply to any channel.
7. **"Why not launch earlier, in spring?"** The agreed rule says summer on 2025 figures; and a spring launch puts the test's baseline period in winter, when fewer casual riders are eligible.
8. **"The data is a year old."** Yes: 2025 is up to 11 months older than the newest published data, a stated limit; the newer months can be checked before launch.
9. **"What about e-bike riders without a station?"** About 3 in 10 e-bike trips have no station and e-bikes are growing (65% of casual trips in 2025), so station results lean toward classic bikes; stated as a limit.
10. **"How will we know it worked?"** Conversion rate at campaign corners minus comparison corners, adjusted for the difference before launch; it needs tracking that links casual trips, exposure and purchase, and the rider-data owner's approval.

### Step 5.2a — dashboard published by the owner; analyst check (2026-12-11)
Link: https://public.tableau.com/app/profile/chhoulong.banh/viz/CyclisticCasualridersvsmembers/1_Howtheyride (viewed by the analyst in the built-in browser, desktop and phone width).
- **Desktop, both pages: matches the approved prototype.** Headlines, number tiles, legends (title above items), charts, timing line and footnotes as specified. Check values seen: Who 43.74% / 42.73%; When 182,257 / 364,274 and 167,988 / 364,912; Where Navy Pier 30,889 ... Dusable Harbor 8,776; member-busy Kingsbury and Canal. Footnotes carry the data-age limit and the licence credit.
- **Workbook name:** published under the existing workbook `Cyclistic: Casual riders vs members` (same link as the earlier version), not the new name in the guide. Owner's choice to confirm; the earlier version's content is replaced.
- **To fix:** (1) phone width: charts collapse and overlap, number-tile subtitles cut off (phone layout, guide Part K, not yet applied); (2) Who subtitle says "Dashed line" but the line is solid with a "30.00%" label: change subtitle to "Line: 30% threshold" or make the line dashed; (3) Where chart shows the field label "corner" above the names: right-click it → Hide Field Labels for Rows.
- **Owner decision (2026-12-11): dashboard passes as published**, under the existing workbook name and link. The three fixes are not made. **Recorded as open against plan §9** (dashboard done-definition: "no cut-off text on desktop or a real phone"): the phone view is broken. Stated to Lily in SHARE-02; to be fixed before the executives (step 5.6) or recorded as a limit, the owner's call.

### Step 5.4 (part 2) — 5-minute run-through (Senior Data Analyst, 2026-12-11)
Talk track for the deck (about 40 seconds a slide; slides 9–10 are backup). Practised out loud by the owner before the executives.
1. **(Slide 1, 20 s)** "About 4 in 10 casual trips already look like member trips. We recommend targeting those riders first, in a summer test, and measuring who buys a membership."
2. **(Slide 2, 45 s)** "Three recommendations. Who: everyday-style trips, 43.7% of casual trips, above the 30% bar agreed before this project's results; to be clear, our team had seen earlier figures from this data, and the brief discloses it. When: summer; spring reached 0.46 of summer, below the 0.50 bar. Where: 10 stable corners as a shortlist. Timing on site: below the 40% planning cutoff, so the campaign team chooses the hours; the starting point is Monday, Wednesday, Thursday and Friday 3 to 6pm, plus Friday midday."
3. **(Slide 3, 40 s)** "Here's the difference. Member trips peak at 8am and 5pm; casual trips at 5pm. Members' trips are shorter, 8.7 minutes against 11.9, and fewer are at weekends, 23% against 37%."
4. **(Slide 4, 35 s)** "The 43.7% is stable: 42.7% the year before. The same pattern covers 63% of member trips. But it's a trip pattern, not a person; the test shows who converts."
5. **(Slide 5, 30 s)** "Summer is a close call: 2024 would have said spring, by a hair. We let the newest year decide, as agreed, and say so openly."
6. **(Slide 6, 40 s)** "Seven of the ten corners are visitor sites. We didn't move the rule; Lily chose to add member-busy corners to the test, so we can compare the two, if the test has enough conversions."
7. **(Slide 7, 45 s)** "The ask: approve a summer test with random campaign corners, and secure three things: tracking that links trips, exposure and purchases; rider-data approval; and staff, about 15 hours per campaign corner per week."
8. **(Slide 8, 30 s)** "What we can't tell you: who the riders are, whether small differences are real, a growing share of e-bike trips without stations, and data up to 11 months old. The test will estimate extra conversions and how uncertain that estimate is; it won't tell us who the riders are or why they ride, or settle whether last year's seasonal difference was chance."
Close (15 s): "One decision today: approve the summer test and its three prerequisites."

## Packages and replies

### SHARE-01 — analyst team → Lily (sent 2026-12-11; round 1)
Cover note below, followed by `report.md` (without status line and footer) and the ten questions from step 5.4, as of the same date. Full text: `private/backups/2026-12-10/SHARE-01_package.txt`.
```
SHARE-01: report, deck and dashboard plan for your review

Lily, here are the deliverables for your campaign team and the
executives, built from the findings you accepted in ANALYSE-03. No
finding, rule or figure has changed. Our QA Analyst checked every
figure and wording; their fixes are made (QA notes 1-2: Share).

What's included
1. The report (2 pages + appendices), in full below.
2. The deck: 8 slides + 2 appendix slides, recommendation first:
   (1) 4 in 10 casual trips already look like member trips
   (2) Three recommendations (Who 43.7%, When summer, Where 10
       corners) and the timing note
   (3) Member trips peak at 8am and 5pm; casual at 5pm
   (4) Who: 43.7% of casual trips already look like member trips
   (5) When: launch in summer, a close call across years
   (6) Where: 7 of the 10 top corners are visitor sites
   (7) The ask: approve a summer test and secure three things
   (8) What the data can't tell us, most important first
   Appendix: definitions; how the work was done.
3. The dashboard plan (Tableau, 2 pages): page 1 how casual and
   member trips differ (hour of day, day of week); page 2 Who, When,
   Where and timing. Our team will build it next; screenshots follow
   in SHARE-02, before the executives see anything.
4. Ten hard questions the executives may ask, with our answers.

One new descriptive finding since ANALYSE-03 (no finding changed):
e-bikes rose from about 52% to 65% of casual trips in one year, and
about 3 in 10 e-bike trips have no station, so station-based results
miss a growing part of riding. It is added to the limits.

What we'd like from you
- Can you brief your team and take this to the executives?
- Is anything claimed that the data doesn't show?

Please reply in your standard format, labelled "SHARE-01 reply".
=== REPORT ===
```

### SHARE-02 — analyst team → Lily (prepared 2026-12-11; round 2 of 2)
Full text: `private/backups/2026-12-10/SHARE-02_package.txt`; with the deck PDF `private/backups/2026-12-10/cyclistic_share_deck_for_lily.pdf`.

### SHARE-01 reply — Lily (GPT), 2026-12-11 (relayed by the owner; round 1)
```
SHARE-01 reply

* Verdict: REVISE — I can brief the campaign team on the core recommendations. Three claims need correction before executive circulation; final Share acceptance also awaits the actual deck, figures and dashboard in SHARE-02.
* Must-fix (ranked):
   1. Evidence — Rider identity: “Some of these trips are visitors’ short hops” is presented as established. The data identifies activity at visitor sites, not visitors. Likewise, member-busy corners do not establish commuting purpose. These remain hypotheses motivating the test.
   2. Usefulness / evidence — Cost and expected memberships: Hard question 5 is not adequately answered. A test result plus membership pricing does not establish campaign cost or predict memberships from a wider rollout. I need campaign resource estimates for approval; expected conversions remain unknown before testing.
   3. Evidence — Channel applicability: “The findings on places and times apply to any channel” is unsupported. Station activity does not establish when or where app, email or paid-media audiences can be reached. Those findings can inform the channel team, subject to its own evidence.
* Nice-to-have: Keep the distinction between the descriptive ten-corner shortlist and randomly assigned campaign locations explicit in the presentation. Carry forward the disclosed unverified sensitivity and member-comparison gap in the supporting evidence.
* Campaign-team line: Prepare a summer test targeting short weekday daytime casual trips, comparing lakefront and member-busy settings, with tracking, privacy approval and a staffing budget secured before launch.
```

### Changes after the SHARE-01 reply (Senior Data Analyst, 2026-12-11; round 1 of 2 used)
Backups: `private/backups/2026-12-10/*_before_share01_reply`; change list `share01_changes.json`.
| Item | Change |
|---|---|
| Must-fix 1: rider identity | Report limit 1, deck slides 4 and 8: "many of these trips are at visitor sites; who makes them is unknown"; visitors and commuting stated as hypotheses. **"Commuter-type" renamed "member-busy" everywhere** (report, deck, Figure 2, dashboard spec, `corners.csv` via script 17 re-run, definitions: "not a trip purpose") |
| Must-fix 2: cost and expected memberships | Report ask and deck slide 7: resources to approve, estimate [A]: signage at each campaign corner plus about 15 staffed hours per campaign corner per week (Lily's provisional figure, ANALYSE-01), e.g. 5 campaign corners ≈ 75 staffed hours a week; money cost needs Cyclistic's rates; expected memberships unknown until the test. Question 5 answer rewritten (below). Rule 15: cost stated as staff time and materials |
| Must-fix 3: channels | Question 6 answer rewritten (below) |
| Nice-to-have: shortlist vs random assignment | Report Where row; deck slide 6 note and slide 7 step 1 ("pool beyond the 10-corner shortlist") |
| Nice-to-have: carry the two gaps | Already in results (§1 A2 [U]; §4 member gap); to be listed in SHARE-02 supporting evidence |
Rechecked: deck rebuilt, validated, slides rendered; report body still 2 pages; script 17 checks passed; repeat-error search clean ("commuter", "visitors' short hops", "any channel").

**Questions 5 and 6, revised:**
5. **"What will it cost, and how many memberships will it bring?"** Resources, estimated [A]: signage at each campaign corner plus about 15 staffed hours per campaign corner per week (Lily's provisional figure); with 5 campaign corners, about 75 staffed hours a week for the test. Money cost needs Cyclistic's staff and signage rates. Expected memberships are unknown before the test, and a test result alone won't predict a wider rollout.
6. **"Why only station signage, not email or the app?"** Channel access isn't confirmed; the channel team owns it. Our findings describe station activity only; they can inform the channel team, subject to its own evidence on when and where app, email or paid-media audiences can be reached.

### SHARE-02 reply — Lily (GPT), 2026-12-11 (relayed by the owner; round 2 of 2)
```
SHARE-02 reply

* Verdict: REVISE — The supplied revisions resolve my three SHARE-01 concerns. The resource estimate supports approval in principle, with money costs still to be confirmed. The complete package is not yet ready for executive circulation.
* Must-fix (ranked):
   1. Usefulness — Final artifacts: I could inspect the two report figures, but no deck PDF was available in the attachments, and the dashboard could not be opened through my review tool. Provide reviewable deck pages and dashboard screenshots so acceptance covers the actual deliverables.
   2. Usefulness — Phone dashboard: The acknowledged phone display failure remains unresolved. Complete the agreed mobile check, or obtain an explicit scope decision to circulate a desktop-only dashboard.
   3. Evidence — Talk-track slide 8: “The test answers the first two” overpromises. The proposed test estimates additional conversions and their uncertainty; it does not establish rider identity or purpose, or resolve whether historical seasonal differences reflect random variation.
* Nice-to-have: In the spoken presentation, retain the disclosure that earlier figures were seen before thresholds were agreed.
* Campaign-team line: Prepare the summer test and its tracking, privacy and staffing prerequisites; release the executive package once the final artifacts are reviewable and the remaining claims are corrected.
```

### Changes after the SHARE-02 reply (Senior Data Analyst, 2026-12-11)
| Item | Change |
|---|---|
| Must-fix 1: reviewable artifacts | The PDF did not reach Lily (relay limit). Images made: `deck_slides_1-6.jpg`, `deck_slides_7-10.jpg` (rendered from the deck), `dashboard_page1.jpg`, `dashboard_page2.jpg` (captured from the live dashboard, desktop) in `private/backups/2026-12-11/` |
| Must-fix 2: phone | **Owner decision needed:** fix (guide Part K) or explicit desktop-only scope |
| Must-fix 3: talk track slide 8 | "The test will estimate extra conversions and how uncertain that estimate is; it won't tell us who the riders are or why they ride, or settle whether last year's seasonal difference was chance." |
| Nice-to-have: disclosure | Talk track slide 2 now says the team had seen earlier figures, disclosed in the brief |
**Round limit reached (2 of 2): plan §5.3, the owner chooses:** accept on the analyst team's recommendation, or one closing question to Lily (are the round-2 items resolved, yes/no, no new must-fix items).

### EXEC-01 — package to the executives (sent 2026-12-12 ~00:40, relayed by the owner)
Text-only package (relay carries no files): decision asked, Who, how the groups ride, When, Where, the test and three pre-launch needs, limits. No "we will" items.

### EXEC-01 reply — executives (GPT), 2026-12-12 (relayed by the owner, word for word; round 1)
* Verdict: REVISE — The proposed summer test is clear and worth pursuing. We support the direction, but need an accurate approval package.
* Must-fix:
   1. Credibility — Review attribution: “Independent review” misrepresents the separate AI QA session. Also distinguish Lily’s acceptance of the findings from the final artifact review, which remains unconfirmed in this record.
   2. Evidence — Timing cutoff: The 40% cutoff applies to the combined five-slot schedule, averaged equally across corners—not to any single time block. Its failure leaves staffing hours to the campaign team.
   3. Approval scope — Budget: Separate approval in principle from permission to launch or spend. Tracking, privacy approval and a priced staffing/signage plan must be secured before deployment; an unspecified budget cannot be approved.
* Nice-to-have: Carry the baseline-adjusted conversion measure into the executive summary so “extra memberships” clearly means an estimated campaign effect.
* Campaign-team line: Develop the summer test across lakefront and member-busy settings, with launch conditional on measurable outcomes, privacy clearance and an approved spending cap.
* Question for Lily: What spending cap and number of campaign corners will you bring back for authorisation before launch?

### Changes after the EXEC-01 reply (Senior Data Analyst, 2026-12-12)
| Item | Severity | Change in EXEC-02 |
|---|---|---|
| 1 "Independent review" | material | Now: "checked by a separate AI session (QA), same model family as the analyst team". Lily accepted the findings (ANALYSE-03, SHARE replies); she could not view the deck and dashboard pages through the relay; the owner closed that item (plan §5.3) on QA's check |
| 2 40% cutoff | material | Now: the five busiest stable slots together hold 34.54% of everyday-style casual trips, averaged equally across corners, below the 40% cutoff, so hours are left to the campaign team. (EXEC-01 wrongly said "any single time block") |
| 3 Approval scope | material | Ask split: (A) approval in principle now; (B) launch and spend only after tracking, data-owner approval and a priced plan with a spending cap come back |
| Nice-to-have | — | Measure stated: estimated campaign effect = campaign-corner conversion rate minus comparison-corner rate, adjusted for the pre-launch difference |
| Question for Lily | — | For Lily to answer (GPT through the owner); carried item under rule 16 when answered |

### EXEC-02 — revised package (sent 2026-12-12 ~00:45): review attribution corrected; 40% cutoff restated; ask split into Decision A (approval in principle) and Decision B (launch and spend, later); measure defined.

### EXEC-02 reply — executives (GPT), 2026-12-12 (relayed by the owner, word for word; round 2)
ACCEPT — Decision A only. Proceed with developing the summer test. Launch and spending remain unauthorised until Lily returns with the tracking, privacy approval and priced plan, including a spending cap and campaign-corner count.
One terminology correction for the record: 34.54% is the average across corners of their target-group visit shares—starts and ends—not trip shares. This does not change our approval in principle.

**Outcome:** executives ACCEPT Decision A (approval in principle). Share exit met (Lily and executives accept).
**Terminology correction (routine, accepted):** 34.54% = average across corners of everyday-style casual *visit* shares (starts and ends), not trip shares. EXEC-02 said "trips"; the deck notes and results say "visits"/corner average. Use "visit shares" from now on.
**Carried to Act (rule 16):** Decision B — Lily returns with (a) tracking, (b) data-owner/privacy approval, (c) priced staffing and signage plan with spending cap and campaign-corner count; launch and spending unauthorised until then. Executives' question to Lily (cap and corner count) answered within (c).

## QA note

### QA note 1: Share (2026-12-11, word for word; relayed by the owner)

QA note 1: Share

Read: plan (in full; amendments since my last read: rules 14, 16, step 5.4, QA checklist, goal check), stage record 5, prompts/qa_checklist.md, results.md (addendum) and exports/15, report.md and both figures (viewed), the deck (all 10 slides' text, chart data and notes, extracted from the .pptx; not rendered by me), dashboard_spec.md, exports/dashboard/*.csv, scripts 16 and 17 (headers and checks). I edited no files. Independence (A4): separate session, same model family as the analysts.

CHECKED
- D1 Accuracy: pass. Addendum vs 15 H2, H3, B1, B2: member weekday 08:00 8.36% and 17:00 11.87%; casual 4.27% and 11.00%; 06:00-09:00 block 15.71% vs 7.39% (2024 15.14% vs 7.32%); 15:00-18:00 26.89% and 26.11%; e-bike shares 51.72% -> 65.13% and 51.20% -> 63.41%; medians 16.28 / 10.24 and 9.21 / 8.50; e-bike start-station coverage 69.63% and 67.58%. Report table, recommendation rows and Appendix A; deck notes on all 10 slides; deck line-chart series = 15 H2 to 4 decimals; Who columns 0.4273 / 0.4374; When bars 182,257 / 364,274 / 167,988 / 364,912; Where bars = 13 P2.
- D2 Reconciliation: pass. H2 weekday totals 1,203,161 and 2,669,341 = Mon-Fri sums of 10 D2; dashboard CSVs equal the exports (corners = 13 P2; day_of_week = 10 D2; hour_weekday = 15 H2; month = 12 N2; who_share = 11 W1); script 17 stops on any mismatch. Dashboard check values recomputed from the CSVs: Sat casual 395,581 / 1,915,675 = 20.6%; hour 17 casual 132,326 / 1,203,161 = 11.0%, member 11.9%; hour 8 member 8.4%, casual 4.3%.
- D3 Completeness: pass (station coverage and e-bike growth stated as a limit).
- D6 Credibility: licence credit footer on report, spec and dashboard footnotes: pass (see R3 for the data description).
- D8 Traceability: pass (report Appendix A; deck notes; spec check-value table).
- D12 Course and case items: report covers the six case deliverables, opens with the three recommendations and the ask, defines terms (Appendix B), keeps file names out of the body, ranks limits, and ends with an AI reflection. Deck: 8 main slides + 2 appendix, recommendation first. Dashboard: 2 pages, a check value per chart, headlines number + fact within 12 words (page 1: 10 words; page 2: 9). Exception: accessibility (R6).
- Not run: rendering of the report (page count) and of the deck; the analyst's record says both were rendered and checked.

FAILED
M1. Disclosure overstated (D11; MATERIAL). Report "Method: every rule ... was agreed with Lily before results were seen"; deck slide 2 subtitle "agreed with Lily before any result was seen"; slide 10 "Rules first ... before results were seen". Brief §5, accepted by Lily: every rule was set by a team that had seen earlier figures on what it tests. These are the executive deliverables; plan success test 2 is "nothing claimed that the data does not show". Fix: "agreed with Lily before this project's results; the team had seen earlier figures from this data (disclosed in the brief)".

M2. Timing outcome reworded again (D9; MATERIAL). Report "Timing on site: activity is spread across the week, so staff hours are the campaign team's choice" gives as the reason the reading Lily struck in ANALYSE-02 (must-fix 1). Deck slide 2 "weekday afternoons are a starting point" brings back Tuesday (QA note 3, item 2) and drops Friday 12:00-15:00. Fix, both: "Below the 40% planning cutoff, so the campaign team chooses the hours. Starting point: the busiest stable slots, Mon, Wed, Thu, Fri 15:00-18:00 and Fri 12:00-15:00."

M3. Claims about people and conversion that trip data can't show (D10; MATERIAL).
  - Deck slide 4: "These casual riders already use the bikes the way members do" (results, after QA note 3 item 4: "shares the main member trip pattern; whether these riders convert is for the test").
  - Deck slide 6 "so the test shows which kind of corner converts", and report Where row "Compare conversion at visitor-site and commuter-type corners": Lily's caveat is dropped (ANALYSE-02 A: the test may not have enough conversions to compare the settings conclusively).
  - Figure 1 and deck slide 3 title "Members commute; casual riders ride in the afternoon"; report "Members ride short, regular trips". "Commute" and "regular" are about people; the data shows trip timing. Fix, e.g. "Member trips peak at 8am and 5pm; casual trips peak once, at 5pm".

M4. Data-age limit missing from the deck slides and the dashboard (D5; MATERIAL: a stated limit). Brief §5 (ASK-07, acknowledged by Lily): the age of the data is "stated as a limit in every deliverable". The report has it (limit 5); the deck has it only in slide 8's notes; the dashboard spec has no line for it. Fix: one line on deck slide 8, and in the page 2 footnote of the dashboard.

R1. Close call hidden by rounding (D7; routine). Report "Close call: 2024 was 0.50" and the dashboard When title "(0.50 in 2024)": at the threshold, 0.50 doesn't show which side 2024 fell on. Use "0.5003, just above 0.50" (deck slide 5 already says "by 0.0003").

R2. Cleaning band compared with the wrong figure (plan rule 14; routine). Report "Removals (5.7% of casual, 2.7% of member trips) could move the 43.74% by at most 4.2 points". The band is defined on 2025 data-quality removals (83,785 of 1,999,460 = 4.19%), excluding e-scooters, not on the 5.7%. Fix: "Data-quality removals in 2025 (4.2% of casual trips) could move ... by at most 4.2 points"; keep 5.7% / 2.7% as a separate fact.

R3. "Every Divvy bike trip ... (11.4 million)" (D6/D10; routine). Report and deck slide 10. 11.4 million is the raw count, including 144,337 e-scooter trips, and it is the publisher's released set, a processed selection (data source record §2). Fix: "11.4 million trips released by the publisher (bikes and e-scooters), 2024-2025".

R4. Colours with two meanings (plan §8; routine). #257DE0 is casual and also "visitor site"; #0B4E9B is everyday-style and also "commuter-type"; grey is spring and also "other" (dashboard spec; report Figure 2). In Figure 2 the grey bar (Michigan Ave & Oak St) has no word, so its meaning is carried by colour alone. Fix: a separate palette for site types, and the word "other" on the bar.

R5. "Busiest corners" without saying for whom (D10; routine). Figure 2 title, deck slide 6 title, dashboard Where title. They are the busiest for everyday-style casual trips; the member top 10 is different (13 P6). Fix: "busiest for everyday-style casual trips".

R6. Accessibility promised but not specified (D12; routine). The stage mapping says the spec has "a text alternative per chart" and "contrast checked"; it has neither. Fix: a text-alternative line per sheet (Tableau: Alt text on each dashboard object) and a contrast line for the new shades.

R7. "Separate reviewer ... traced each" (A4/D10; routine). Deck slides 2 and 10, report Method. Plan §8 never lets an AI review read as human or independent. Fix: "checked by a separate AI session (QA)".

R8. Deck slide 4 subtitle "starting 6am-8pm" (D4; routine). The definition is 06:00-19:59. Fix: "starting 6:00am-7:59pm".

NOT BLOCKING
- Dashboard page 2 headline "43.7%" rounds 43.74% from results; acceptable. If plan §9 "only numbers from results.md" is read literally, use 43.74%.
- Addendum heading "share of each label's 2025 trips by start hour; weekdays Mon-Fri": the denominator is the label's weekday trips (15 H2); say so.
- Pattern for the AI log (plan §10; checklist §3): M2 and M3 repeat errors fixed in Analyse (Tuesday; "look like members"). They were caught here before Lily, so they are not escaped defects, but the same wording came back in new documents. Suggest: before any deliverable is shown, search it for the outcome and claim sentences QA fixed in earlier stages.

VERDICT: FIX FIRST
- M1-M4 are material: wording only, but they change what the executives would conclude, and M4 restores a limit promised to Lily.
- R1-R8 are routine.
- No figure changes. Re-check: changed sentences only, in one short QA round (recommended, because M2 and M3 are repeats), then SHARE-01 to Lily.

### Fixes made after QA note 1: Share (Senior Data Analyst, 2026-12-11)
No figure changed. Files: `report.md`, `scripts/16_report_figures.py` (figures redrawn), deck `build.js` (rebuilt; validation passed; slides rendered and inspected: two titles that wrapped onto the subtitle were shortened), `dashboard_spec.md`. Report body still 2 A4 pages (rendered). Also: report Figure 1 alt text "Member trips peak…" (M3); results addendum heading names its weekday denominator (not blocking).
Each row is a changed sentence, in order; where a sentence was changed twice, the later row is final.

| QA item | Severity | Where | New text (changed sentence) |
|---|---|---|---|
| M1, R7 | material | report | - **Method:** every rule (30%, 0.50, top 10/top 20, 40%) was agreed with Lily before this project's results; the team had seen earlier figures from this data (disclosed in the brief); every figure comes from a saved query, checked by a separate AI session (QA). |
| M1, R7 | material | deck | 'Each rule was agreed with Lily before this project's results (earlier figures seen, disclosed); every figure checked by a separate AI session (QA)' |
| M1 | material | deck | ['Rules first', 'Thresholds (30%, 0.50, top 10/top 20, 40%) agreed with Lily before this project's results; the team had seen earlier figures from this data (disclosed in the brief)'] |
| R7 | routine | deck | ['Checks', 'Every figure from a saved query; a separate AI session (QA) traced each; AI errors caught are logged'] |
| M2 | material | report | **Timing on site:** Below the 40% planning cutoff, so the campaign team chooses the hours. Starting point: the busiest stable slots, Mon, Wed, Thu, Fri 15:00–18:00 and Fri 12:00–15:00. |
| M2 | material | deck | 'Timing on site: Below the 40% planning cutoff, so the campaign team chooses the hours. Starting point: the busiest stable slots, Mon, Wed, Thu, Fri 15:00–18:00 and Fri 12:00–15:00.' |
| M3 | material | deck | Everyday-style casual trips share the main member trip pattern: it covers 63% of member trips. Whether these riders convert is for the test. |
| M3 | material | deck | She chose to add member-busy corners to the test pool. Comparing the two kinds of corner is a test question; the test may not have enough conversions to settle it. |
| M3 | material | report | / Compare conversion at visitor-site and commuter-type corners, if the test has enough conversions to tell them apart / |
| M3 | material | deck | 'Member trips peak at 8am and 5pm; casual trips peak once, at 5pm' |
| M3 | material | report figures (script 16) | 'Member trips peak at 8am and 5pm; casual trips peak once, at 5pm' |
| M3 | material | report | Member trips are short and peak at 8am and 5pm on weekdays; casual trips are longer, more often at weekends and in summer, with one main peak at 5pm. |
| M3 | material | dashboard spec | `Weekday trips by start hour (member trips peak at 8am and 5pm; casual at 5pm)` |
| M4 | material | deck | ['3 in 10 e-bike trips have no station', 'E-bikes rose to 65% of casual trips, so station results miss a growing share.']]; 'Also: the data is up to 11 months older than the newest published data; weather, events and pass types are not separated.' |
| M4 | material | dashboard spec | Trips, not riders. 2024–2025 data, up to 11 months older than the newest published data. Data: Divvy trip data, Lyft Bikes and Scooters, LLC (Divvy Data License Agreement); City of Chicago. Simulated case study.` 7. |
| R1 | routine | report | Close call: 2024 was 0.5003, just above 0.50 / |
| R1 | routine | dashboard spec | `When: summer. Spring was 0.46 of summer in 2025 (2024: 0.5003, just above 0.50)` |
| R2 | routine | report | Cleaning removed 5.7% of casual and 2.7% of member trips. Data-quality removals in 2025 (4.2% of casual trips) could move the 43.74% by at most 4.2 points: not enough to change the answer. |
| R3 | routine | report | - **Data:** 11.4 million trips released by the publisher (bikes and e-scooters), Chicago, 2024–2025, under the Divvy Data License Agreement. |
| R3 | routine | deck | ['Data', '11.4 million trips released by the publisher (bikes and e-scooters), Chicago, 2024–2025; 10,982,861 bike trips after cleaning'] |
| R4 | routine | report figures (script 16) | color=['#7B4FB0' if r[0] in visitor else ('#008C7A' if r[0] in commuter else '#A6761D') for r in rows] |
| R4 | routine | report figures (script 16) | '   visitor site' if r[0] in visitor else ('   commuter-type' if r[0] in commuter else '   other' |
| R4 | routine | report figures (script 16) | site types in figure 2 use their own palette (visitor #7B4FB0,               commuter-type #008C7A, other #A6761D), never the casual/member colours |
| R4 | routine | deck | [ser('v', 'Visitor site'), ser('c', 'Commuter-type'), ser('o', 'Other')],   { x: 0.6, y: 1.8, w: 8.4, h: 4.95, barDir: 'bar', barGrouping: 'stacked', chartColors: ['7B4FB0', '008C7A', 'A6761D'] |
| R4, R6 | routine | dashboard spec | Page 2 adds **everyday-style `#0B4E9B`** (dark blue) and **spring `#9AA5B1`** (grey); site types have their own palette, never the casual/member colours: **visitor site `#7B4FB0`** (purple), **commuter-type `#008C7A`** (teal), **other `#A6761D`** (ochre). Contrast and colour-blind separation of all added shades checked with a palette validator (2026-12-11). |
| R4 | routine | dashboard spec | 4. Drag `site_type` onto **Color**: **visitor site** `#7B4FB0`, **commuter-type** `#008C7A`, **other** `#A6761D`. Then drag `site_type` onto **Label** too, so each bar carries its word. |
| R5 | routine | report figures (script 16) | '7 of the 10 busiest corners for everyday-style casual trips are visitor sites' |
| R5 | routine | deck | 'Where: 7 of 10 top corners for everyday-style trips are visitor sites' |
| R5 | routine | dashboard spec | `Where: the 10 busiest stable corners for everyday-style casual trips; 7 are visitor sites` |
| R5 | routine | deck | ['WHERE', '10', 'busiest stable corners for these trips; 7 are lakefront or visitor sites' |
| R5 | routine | report | Use the **10 busiest stable corners for everyday-style casual trips** as the shortlist |
| R8 | routine | deck | weekday, starting 6:00am–7:59pm, 30 minutes or less |
| R6 | routine | dashboard spec | Part J2: alt text per chart; colour words; contrast line in the Rules |
| M3 (shortened to fit one line) | material | deck | 'Member trips peak at 8am and 5pm; casual at 5pm' |
| R5 (title shortened to fit; subtitle names everyday-style casual trips) | routine | deck | 'Where: 7 of the 10 top corners are visitor sites' |
| M2 (case) | material | deck | 'Timing on site: below the 40% |

**Not blocking:**
- 43.7% headline kept (rounds 43.74%, which is in results).
- Repeat-error pattern accepted: before any deliverable is shown, search it for the outcome and claim sentences QA fixed in earlier stages (done for this fix: "weekday afternoons", "the way members do", "before results were seen", "separate reviewer", "activity is spread", "commute", "regular": none left, except "commuter-type" as a defined corner label).

### QA note 2: Share (2026-12-11, word for word; relayed by the owner)

QA note 2: Share

Read: every changed sentence in the fixes table, in the files themselves: report.md and dashboard_spec.md (searched line by line), the rebuilt deck (all slide text, notes and chart colours, extracted again), both redrawn figures (viewed). I edited no files.

RESOLVED (check IDs)
- M1 (D11): report Method and deck slides 2 and 10: "agreed with Lily before this project's results; the team had seen earlier figures from this data (disclosed in the brief)". Matches brief §5.
- M2 (D9): report and slide 2 give the accepted outcome in the same words: below the 40% planning cutoff, so the campaign team chooses the hours. Slots exactly Mon, Wed, Thu, Fri 15:00-18:00 and Fri 12:00-15:00; no Tuesday. Dashboard timing text compares the 34.5% corner average with the cutoff; 35.1% given separately.
- M3 (D10): slide 4 "share the main member trip pattern ... whether these riders convert is for the test"; Lily's caveat on comparing corner types kept on slide 6 and in the report Where row; "commute" and "regular" replaced by peak times (report text, Figure 1, slide 3, dashboard title, alt text).
- M4 (D5): data age on deck slide 8 itself and in both dashboard footnotes (report already had it).
- R1 (D7): report and dashboard When title "0.5003, just above 0.50"; slide 5 keeps "by 0.0003".
- R2 (plan rule 14): band now compared with the 2025 data-quality removals (83,785 / 1,999,460 = 4.2% of casual trips); 5.7% / 2.7% a separate sentence.
- R3 (D6): report and slide 10 "11.4 million trips released by the publisher (bikes and e-scooters)".
- R4 (plan §8): site types have their own palette (purple, teal, ochre) in Figure 2, the slide 6 chart and the spec; every Figure 2 bar carries its word, "other" included; casual and member colours only on the slide 3 chart.
- R5 (D10): Figure 2 and the dashboard Where title name everyday-style casual trips; the shortened slide 6 title is qualified by its subtitle.
- R6 (D12): Part J2 alt text per chart (caption fallback) and a contrast line; alt-text figures match the results.
- R7 (A4): "a separate AI session (QA)" in the report and slides 2 and 10; "traced each" holds for these deliverables (QA note 1 traced every figure in them).
- R8 (D4): slide 4 "starting 6:00am-7:59pm".
- No figure changed in any file checked.

NOT RESOLVED OR NEW
1. Figure 1 title "casual trips peak once, at 5pm" (D10; routine, new). The figure's own annotation shows a small 8am rise (4.27% at 08:00 vs 3.21% at 07:00 and 3.37% at 09:00, 15 H2), so "once" overstates; the report body already says "one main peak". Fix in script 16: "casual trips have one main peak, at 5pm"; redraw. Slide 3's "casual at 5pm" is fine.

NOT BLOCKING
- #0B4E9B is the everyday-style colour and also marks the summer bars (slide 5, dashboard sheet G). The bars are everyday-style trips, so it holds one meaning, but the legend there says "Summer". Strict plan §8: a separate shade for the season.
- The new site-type colours aren't in plan §8's colour line: add them at the next plan: commit, or name the spec as the single source.
- Report and deck headlines keep "already look like member trips": a trip-pattern claim, explained on slide 4; acceptable.

VERDICT: PASS. The new item is one word in a figure title: fix and record it; no further QA round. Then SHARE-01 to Lily.

### Fixes and decisions after QA note 2: Share (Senior Data Analyst, 2026-12-11)
| Item | Severity | Fix or decision |
|---|---|---|
| 1 Figure 1 title "peak once" | routine | Script 16: "Member trips peak at 8am and 5pm; casual trips have one main peak, at 5pm" (title size 11 so it fits); Figure 1 redrawn and viewed |
| Not blocking: summer bars in #0B4E9B | — | **Decision: keep.** The bars are everyday-style trips, the meaning that colour carries; spring is grey; the legend words "Spring/Summer" name the split. No new shade (no new colour rules in Share) |
| Not blocking: site-type colours not in plan §8 | — | **Decision: the dashboard spec (Rules) is the single source** for the added colours (everyday-style, spring, site types) until the next `plan:` commit, when they are added to plan §8 (noted for Act) |
| Not blocking: "already look like member trips" | — | Kept (QA: acceptable) |

### QA note 3: Share (2026-12-11, delta review, word for word; relayed by the owner)
Read: live dashboard (built-in browser, desktop and 375 px), the four images, current .pptx (11 changed strings checked on slides 2, 4, 6-9; 10 slides), talk track. No files edited. A4: separate session, same model family.

FINDINGS
1. D9/D10, MATERIAL: talk track slide 2 "Timing on site is the team's choice; weekday afternoons are a starting point." Third return of this wording (QA note 3 Analyse item 2; QA note 1 Share M2): brings back Tuesday, drops Fri 12-15 and the cutoff. Fix: say what slide 2 says ("below the 40% planning cutoff, so the campaign team chooses the hours; starting point Mon, Wed, Thu, Fri 3-6pm and Fri midday").
2. D12 / plan §9, MATERIAL: phone page 2 headline cut to "43.7% of casual trips already"; both DuSable corners show "DuSable Lake Shore Dr & .." (can't be told apart); phone pages omit the desktop number cards. Lily's SHARE-02 must-fix 2, still open. Fix: guide Part K, or an explicit desktop-only scope decision by the owner, added to the limits.
3. D1, ROUTINE (severity confirmed): Who subtitle "Dashed line" but the line is solid. Fix: "Line: 30% threshold" or a dashed line.
4. D12, NIT (confirmed): "corner" field label on Where. Hide Field Labels for Rows.
5. Rule 16, ROUTINE: talk track slide 8 "how uncertain that estimate is" (Lily's wording; no overclaim) but A6 defines no measure of uncertainty: carry to Stage 6 under change register #3.
6. Plan §9, ROUTINE: published as "Cyclistic: Casual riders vs members" (owner's recorded decision); dashboard_spec.md still names the new workbook and says "don't overwrite it". Update the names table and Part L.
7. D12, NIT: page 1 headline's numbers are times; optional "Member trips peak at 8am (8.4%) and 5pm; casual at 5pm".
8. D9, NIT: dashboard timing line leaves out "below the 40% planning cutoff"; outcome correct; optional.

CONFIRMED: desktop values = CSVs (43.74/42.73; 182,257/364,274; 167,988/364,912; Navy Pier 30,889 ... Dusable Harbor 8,776; page 1 tiles); wording within results.md; colours match report and deck; slide 2 disclosure line does not overclaim; all four images legible and match the live dashboard and the current .pptx.

VERDICT: FAIL on items 1-2. After they're cleared: PASS WITH NITS, no further QA round. Lily's rounds are used (2 of 2): the plan §5.3 closing question should list both as resolved.

### Fixes and decisions after QA note 3: Share (Senior Data Analyst, 2026-12-11)
| Item | Severity | Fix or decision |
|---|---|---|
| 1 Talk track slide 2 timing | material (repeat error, 3rd time) | Replaced with the slide 2 wording: "When: summer … Timing on site: below the 40% planning cutoff, so the campaign team chooses the hours; the starting point is Monday, Wednesday, Thursday and Friday 3 to 6pm, plus Friday midday." |
| 2 Phone page 2 | material | **Closed by owner decision (plan §5.3), 2026-12-12 00:33:** phone view accepted as published. Owner's real-phone screenshot (`private/backups/2026-12-12/phone_page2.png`): charts render; page 2 headline cut to "43.7% of casual trips already"; both DuSable corners truncated. Known limit, stated to Lily. Analyst recommended a 10-minute fix; owner declined. Analyst error: my first phone check viewed page 1 only. |
| 3 Who subtitle "Dashed line" | routine | Owner edits in Tableau: subtitle → "Line: 30% threshold"; republish with Ctrl+S |
| 4 "corner" field label | nit | Optional, owner: Where sheet → Analysis → Table Layout → untick Show Field Labels for Rows |
| 5 "how uncertain" undefined | routine | Carried to Stage 6: change register #3 extended (A6 needs a stated uncertainty measure before launch) |
| 6 Workbook name in guide | routine | dashboard_spec.md names table, note and Part L step 3 now use `Cyclistic: Casual riders vs members` (owner's decision) |
| 7, 8 | nit | Not taken; outcome correct as published |

### Closing question (plan §5.3) — Lily's replies, 2026-12-12 (relayed by the owner, word for word)
**First reply (00:24):** "No. Item 1 remains unverified: the four images are not accessible in this message. Item 2 lists both alternatives without identifying whether the phone layout was fixed or desktop-only circulation was authorised. Item 3 and the spoken disclosure are resolved. No new must-fix items."
(Analyst error: the draft carried both phone alternatives for the owner to delete; it should have waited for the decision.)

**Second reply (00:35):**
- **Item 1: NO** — The five images remain inaccessible here; I cannot confirm their review.
- **Item 2: YES** — I accept the stated phone limitations, with desktop as the reference view and full names available in the report.

No new must-fix items.

**Status:** items 2, 3 and the disclosure accepted by Lily. Item 1 not verifiable by Lily: the relay cannot carry files (PDF, link and images all failed). QA note 3 confirmed the images are legible and match the live dashboard and the deck. **Item 1 closed by owner decision (plan §5.3), 2026-12-12 00:35:** Lily could not view files through the relay; QA note 3 independently confirmed the images are legible and match the live dashboard and deck. Lily review of Share complete; next: executive review (step 5.6).

### QA note 4: Share (2026-12-12, post-close wording fix, word for word; relayed by the owner)
Scope: deck slide 7 (title, subtitle, steps, card, notes); report Decision status and Who "How to test it"; stage record Material issues vs ai_log 68-79; report page count (my own approximate render). No files edited. A4: separate session, same model family.

FINDINGS
1. D12 / plan §9, ROUTINE: body length not confirmed. Last check that the body fit 2 pages was at 836 words; now 991. My approximate render (A4, 11 pt, 2 cm margins, pandoc + LibreOffice) = 2 pages + 5 lines on page 3. Fix: render with your usual method, record the count; if over, trim ~30 words without touching the decision text (e.g. the Where row's last sentence repeats the Decision status).
2. D8, ROUTINE: Material issues header says "ai_log rows 68-78"; issue #8 is row 79. Fix: "68-79".
3. D3, ROUTINE: table omits two material errors recorded in row 68 (QA note 1: disclosure overstated, M1; data-age limit missing, M4). Fix: add a row.
4. D8, NIT: #2 "3 times ... QA notes 1 and 3" - name the Analyse note: "QA note 3: Analyse; QA notes 1 and 3: Share".
5. D10, NIT: slide 7 step 4 "conversion" -> "conversion rate".
6. D10, NIT (optional): slide 7 step 3 "Run in summer (after Decision B)".

CONFIRMED: slide 7 title, subtitle, Decision B card and notes match EXEC-02 (tracking; rider-data owner approval; priced plan with spending cap and corner count); estimate tagged [A] and correct (15 x 5 = 75); no overclaim. Report Decision status matches EXEC-02 and slide 7; Who "How to test it" matches A6. Material issues #1, #3-#8 match ai_log rows 68, 72-74, 76, 77, 79.

VERDICT: PASS WITH NITS. Items 1-3: fix and record, no further QA round. Nits optional.

### Fixes after QA note 4: Share (Senior Data Analyst, 2026-12-12)
| Item | Severity | Fix |
|---|---|---|
| 1 Report length | routine | Rendered: pandoc → HTML (A4, 11 pt Arial, 2 cm margins, tables 9.5 pt, figures as in the file) → Chrome PDF. Before: **3 pages** (991 body words). After: **2 pages** (888 words; ~103 cut). Analyst error: my first renders printed a stray title block, so I cut more than the ~30 words needed. Cut: Where row's last sentence and shortened "pool adds member-busy" repeat; Who "How to test it" compressed (same measure); business task, data, cleaning and method bullets shortened; limits 1–4 tightened (no limit dropped; data-age limit kept); finding paragraph and AI reflection shortened. **Decision status text unchanged.** Before-version: `private/3_archive/old_versions/2026-12-12/report_before_decisionA.md` |
| 2 Header rows | routine | "68–79" |
| 3 Missing row | routine | Row #9 added (disclosure overstated, data-age limit missing) |
| 4 Note naming | nit | Taken |
| 5 "conversion rate" | nit | Taken; deck rebuilt, validated, slide 7 rendered |
| 6 "(after Decision B)" | nit | Not taken; the card below already states it |

## Routine fixes
- Owner feedback while building (2026-12-11): Part F unclear on colour and its reference-line/axis steps differ in the desktop app; Part H showed only one label and the 2024 tooltip was unexplained; Parts I and J too thin to follow. **Fix (routine):** Parts F, H, I, J rewritten click by click: single-colour step via the Color box; reference line via a `Threshold 30%` field on Detail (works in every version); axis step optional; "Allow labels to overlap other marks"; the 2024 tooltip explained and made optional; dashboard steps with where to drop each item and a troubleshooting table. Backup `private/backups/2026-12-10/dashboard_spec_before_owner_feedback.md`.
- **Owner review of the build guide (2026-12-11, second round):** steps still didn't match the desktop app, labels crowded, and the design was hard for executives to read. The owner asked whether the design had been prototyped: **it had not** (the guide was written from memory of Tableau, unseen). **Fix:** `docs/5_share/dashboard_prototype.html`, built from the same five CSV files, rendered and checked on desktop and phone width; simplified: per page one headline, three number cards, two or three charts with short titles, one short timing line, one footnote. The Tableau guide will be rewritten to reproduce the approved prototype. Root cause for the reflection: a deliverable meant to be read was specified before anyone looked at it.
- **Prototype approved by the owner (2026-12-11):** `docs/5_share/dashboard_prototype.html` (headline, three number tiles, legend strip with title above items, charts, footnote; page 2 adds the timing line). Six iterations with the owner established Tableau's real constraints (fixed 1000 × 800 tiles; a legend placed as a side column takes the full height). Guide rewritten to build it: one Vertical container per page with rows (headline, number tiles, legend strip, charts, footnote); Part E step 7 clarified; Part F threshold via Analytics → Constant Line (the owner's finding); Part H second label removed. Steps whose wording may differ by version are marked ⚠. Backup `private/backups/2026-12-10/dashboard_spec_before_prototype_guide.md`. Number-tile figures all from results (§5, addendum, §1–§3).

## Material issues
Summary; details in the fix tables above and ai_log rows 68–79.
| # | Issue | Caught by | Resolution |
|---|---|---|---|
| 1 | Claims about people and purpose (visitors as fact, "commuter-type", "members commute") | QA note 1; Lily SHARE-01 | Hypotheses wording; "member-busy" label |
| 2 | Timing outcome reworded (Tuesday back, Fri midday and cutoff dropped), 3 times | QA note 3: Analyse; QA notes 1 and 3: Share | Slide 2 wording used everywhere |
| 3 | No cost estimate | Lily SHARE-01 | Resource estimate added |
| 4 | Tableau guide written without a prototype | Owner | Prototype approved, guide rewritten |
| 5 | Talk track overpromised what the test shows | Lily SHARE-02 | Slide 8 line reworded |
| 6 | Phone view called working after checking page 1 only | QA note 3 | Owner decision: stated limit, accepted by Lily |
| 7 | "Independent review", 40% cutoff scope, approval mixed with spend | Executives EXEC-01 | EXEC-02; Decision A accepted |
| 8 | Deck slide 7 and report still asked for full approval after EXEC-02 | Analyst, cross-stage review 2026-12-12 | Reworded to Decision A / Decision B; sent to QA |
| 9 | Disclosure overstated (M1); data-age limit missing (M4) | QA note 1: Share | Disclosure reworded; data-age limit added |

## Outcome
**Share passed, 2026-12-12.** Lily accepted the findings and the talk track; the phone view was accepted by Lily as a stated limit; the artifact-review item was closed by the owner (plan §5.3) on QA note 3's check. Executives (EXEC-02) accepted **Decision A**: approval in principle to develop the summer test across lakefront and member-busy corners. **Decision B** (launch and spend) is not authorised until Lily returns with tracking, data-owner approval and a priced plan with a spending cap and corner count: carried to Act.
Deliverables: `docs/5_share/` report (2 pages), deck (8 + 2 slides), dashboard guide and prototype, published Tableau dashboard (desktop reference view; phone page 2 headline and two DuSable names shortened, stated limit).

### Goal check at close (plan §13)
1. Still answers §1 (how casual riders and members differ, to convert casual riders)? **Yes**: Who/When/Where plus a test to measure conversion.
2. Would Lily say yes to the success test today? **Yes** for findings; she could not see the pages (relay limit), so "accepted" covers content, not visuals.
3. Recommendations stronger or weaker? **Same strength, more honest:** visitors now hypotheses, approval scoped to Decision A.
4. Process time vs insight? **No — process grew faster.** About 18 relays against a 2–3 session plan, mostly re-sending packages that weren't QA'd or couldn't carry files. Corrective action for Act: every package QA'd before sending; text-only packages from the start; no choices left inside a paste block.
5. Owner skill built: built and published a two-page Tableau dashboard with a phone layout; checked a QA finding against an export himself.


## Analyst reflection
- **What went wrong most:** wording, not numbers. 11 AI errors this stage (ai_log 68–78), 5 escaped QA; no figure was wrong in any export. Every material escape was a claim beyond the data (people, purpose, certainty) or a statistic with the wrong unit or scope (the 40% cutoff, three times).
- **Root cause:** I paraphrased accepted outcomes instead of copying them, and I sent packages (talk track, EXEC-01) without QA because they felt like "just wording".
- **Tooling lesson:** I wrote a Tableau guide without prototyping it; the owner's real constraints (fixed grid, legend columns) should have been asked first.
- **Checking lesson:** I declared the phone view working after viewing one page in an emulator. Pages × devices, ticked, and real-device evidence.
- **Relay lesson:** files never reach GPT through this relay; I should have planned text-only packages from SHARE-01 instead of trying PDF, link and images.
- **For Act:** QA every package; copy outcome wording verbatim; no alternatives inside a paste block; track Decision B under rule 16.


## Owner notes
*Asked for on 2026-12-12; owner's words go here.*


## Stage close-out checklist (plan §4)
- [x] Course and case deliverables for this stage mapped and met (§3.0)
- [x] QA note passed (QA note 3: pass with nits once items 1–2 cleared; item 2 by owner decision)
- [x] Review reply saved word for word
- [x] Outcome written
- [x] Prompt library for the stage written (`prompts/5_share.md`, TCREI format)
- [x] AI log up to date
- [x] README status and repository map updated
- [x] Analyst reflection written
- [x] Owner notes asked for
- [x] Owner spot check of one QA finding: **confirmed** 2026-12-12 (QA note 3: When 2025 167,988 / 364,912 = `exports/12_when.txt` line 6 = dashboard)
- [x] Commit checklist run (§11)
