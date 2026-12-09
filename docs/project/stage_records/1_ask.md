# Stage record — 1 Ask

**Status: Passed 2026-12-09** (reopened twice; second reopening closed by ASK-06: latest 12 months). Reopened earlier the same day; Brief accepted in round 1; reopened the same day to add the course and case items required by plan §3.0 (amended 2026-12-09), for Lily's confirmation in round 2. Plan: `docs/project/plan.md` §3 Stage 1.

## Disclosure (plan §7.8)
The analyst team (Claude) has seen results from an earlier exploration of this data, including how often casual trips fall on weekday daytimes, their seasonal pattern and their busiest stations. This Ask stage is therefore **not blind**. Any decision rule set in this stage will be set from Lily's answers and marketing logic, and the stakeholder brief will repeat this disclosure so Lily sees it before she accepts any threshold.

## Course and case mapping (plan §3.0; read 2026-12-09, after the first acceptance)
Read: case study scenario, characters and Ask roadmap; course 2 *Ask Questions to Make Data-Driven Decisions* (SMART questions, problem types, structured thinking, scope of work, context, stakeholders, fairness).

| Course / case item | Where it is met |
|---|---|
| Business task statement (case deliverable 1) | Brief §1 (added in reopening) |
| Consider key stakeholders (case key task) | Brief §1 summary + appendix table (added) |
| SMART questions (course 2) | Brief appendix: SMART check of Who / When / Where (added) |
| Problem types (course 2) | Brief §1: finding patterns, categorising things (added) |
| Scope of work: deliverables, timeline, milestones, reports (course 2) | Brief appendix "scope of work" (added; dates proposed, Lily to confirm in ASK-04) |
| Context (course 2; case facts) | Brief §5b: 30% commuters, purchase–rider privacy limit (added) |
| Stakeholder expectations; clarify before analysis (course 2) | ASK-02 questions and Lily's answers |
| Fairness: avoid leading questions (course 2) | **Partly missed:** ASK-02 question 1 offered "such as visitors" as an example of someone to exclude, which leans toward an answer. Lily's reply rejected excluding visitors by location, so no rule was affected. Recorded, not changed |
| Prompting framework TCREI (course 8) | `prompts/1_ask.md` (rewrite pending, step 3 of the reopening) |

## Reopening (2026-12-09)
Owner approved reopening Ask to add the course and case items above; decision rules unchanged. Backup of the accepted brief: `private/backups/2026-12-09/stakeholder_brief_before_course_items.md`. Next: QA check of the added sections, then `ASK-04` to Lily (round 2).

## Packages and replies (word for word)

### ASK-01 — Lily → analyst team (received 2026-12-09, relayed by the owner)
> Team, I believe converting casual riders into annual members is a growth opportunity for Cyclistic. I need to decide who we should target first, when to launch, and where to reach them for our first conversion campaign.
> Please explain how casual trips differ from member trips and bring me three recommendations I can brief the campaign team on next Monday. Include how we could test them and judge success.
> My starting belief is that casual riders whose trips resemble member trips may be a promising audience, but challenge that if the evidence points elsewhere. Keep clear what the trip data tells us and what we still need to learn about people's reasons for buying.

### ASK-02 — analyst team → Lily (sent 2026-12-09)
```
ASK-02: questions from your analyst team

Thank you, Lily. Before we write the brief, we need your answers to seven
questions. Each one decides a rule we will fix before we look at any figures,
so the analysis can't be bent to fit the data afterwards. Short answers are
fine; "I don't know" is a useful answer too.

1. Audience. You suggest casual riders whose trips resemble member trips.
   When you picture that rider, what does their riding look like (for example
   weekday trips to get somewhere, short trips, commuting hours)? Is anyone
   you would NOT want in the first campaign, such as visitors?

2. Size. How large must a group be, as a share of casual trips, before it is
   worth a first campaign on its own? If the member-like group turns out to
   be smaller than that, should we recommend a different first audience?

3. Timing. Which launch windows are realistic for your team: spring
   (March-May), summer (June-August), or later? What would make you prefer
   launching early in the season rather than at the peak?

4. Places. Our data shows where trips start and end, by station. For a first
   campaign, roughly how many locations could your team realistically cover
   (on-site promotion, signage, street teams)?

5. Channels. Apart from stations, which channels can your team use at launch?
   We will only describe where riders are; choosing digital channels sits
   with another team.

6. Testing. What would a test look like that you could actually run: some
   stations or areas get the campaign and comparable ones don't, or a
   before-and-after comparison? Can Cyclistic count new memberships by
   station, area or promo code? That decides which success measure we can
   propose.

7. The brief. Who reads it on Monday: only the campaign team, or the
   executives too? Is there anything they will expect to see that we should
   plan for now?

Please label your reply "ASK-02 reply".
```

### ASK-02 reply — Lily → analyst team (received 2026-12-09, relayed by the owner)
> 1. Audience. I picture short trips made during the working week to get somewhere—work, errands or appointments. Commuting is one possibility, not the whole audience. My preference is people who could use Cyclistic regularly; don't exclude visitors based on location alone or assume a trip pattern proves someone is local.
> 2. Size. I don't have a defensible minimum share. Propose a cutoff with a business reason, remembering that trip share is not a count of potential customers. If the group is too small to support a practical first test, recommend an alternative.
> 3. Timing. Spring and summer are both options for planning. I prefer starting early if there is already enough target activity to make the test useful; otherwise, wait for summer. Actual staffing and budget availability still need confirmation.
> 4. Places. For planning, assume we could cover roughly ten locations. That is a provisional capacity assumption, not a requirement to fill ten slots. A smaller, useful shortlist is fine.
> 5. Channels. Plan around station signage and on-site promotion provisionally. I cannot confirm app, email or paid-media access yet; the channel team needs to do that. Identify useful places and times without assuming we can contact individual riders.
> 6. Testing. I would prefer campaign locations or areas compared with comparable locations without the campaign, over the same period. Success means additional casual-to-member conversions attributable to the campaign. I don't know whether our systems can link prior casual use, exposure and membership purchases. Specify the tracking we would need; promo-code purchases alone may not establish that effect.
> 7. The brief. Monday's immediate audience is the campaign team; executives will review the final proposal. I need three clear recommendations, why they follow from the evidence, the proposed test, and what resources or decisions you need from me. Make assumptions and material unknowns visible.

## QA note
### QA note 1 — QA Analyst role, **run in GPT** (not the separate Claude session plan §2.1 requires; attribution corrected 2026-12-09), relayed by the owner 2026-12-09
> * Checked: Read the full plan, Ask stage record and stakeholder brief. Checked business reasons, traceability to Lily's answers, prior-data disclosure, definitions and tags, test design, tracking needs, length and credits. All three decision rows contain business reasons. Prior exposure to results is disclosed. The simulation footer and licence credit are present.
> * Failed:
>    1. Brief §§3–4 — Proposal attribution and tags: Lily did not specify the hours, duration or numerical decision thresholds. These are not consistently identified as analyst proposals with [A] tags. Claims that the thresholds ensure sufficient station activity are assumptions, while "a trip share is not a count of potential customers" is incorrectly tagged [A]. This blurs proposed business judgments and established facts.
>    2. Brief §§3–4 — Incomplete rule definitions: The cleaning band lacks a precise calculation and threshold comparison; the round-trip sensitivity lacks its calculation and denominator. "Areas" and their selection/stability rules are undefined, as is the outcome when coordinate coverage fails. These gaps prevent consistent application after freezing.
>    3. Brief §5 — Conversion attribution: Subtracting conversion counts at matched stations does not by itself establish additional conversions caused by the campaign. The measure lacks eligible-population denominators, a conversion window and treatment of baseline differences. Tracking also omits comparison-group assignment and exposure timing. These omissions could make unequal audiences or pre-existing differences look like campaign effects.
>    4. Brief §7 — Unknown classified ambiguously: The publisher's casual label is an observed category; its mapping to pass types is the unknown. The current [U] row combines the two, obscuring what is known.
>    5. Brief overall — Length and status: At 1,065 words with several tables, the brief does not demonstrate the required approximately one-page length. Its Draft status also appears below the title rather than on the first line required by plan §8.
> * Verdict: FIX FIRST

### Fixes made after QA note 1 (2026-12-09)
| # | Fix |
|---|---|
| 1 | Hours, duration and every threshold marked "analyst proposal [A]"; activity claims tagged [A]; "trip share is not a count of customers" now [E] (no rider identifier) |
| 2 | Appendix A1–A5: exact cleaning band formula and close-call test; round-trip numerator and denominator; station ranking (starts or ends, ties, missing 2024 names); areas defined (0.01° grid, same rank rule); outcome when coordinate coverage also fails |
| 3 | Appendix A6: paired assignment recorded before launch; eligible riders; conversion window; effect adjusted for the pre-launch difference; tracking adds group assignment and exposure timing |
| 4 | Label split: the "casual" label [E]; its mapping to pass types [U] |
| 5 | Status moved to the first line; body cut to 611 words (one page), exact calculations moved to an appendix |
Backup of the first draft: `private/backups/2026-12-09/stakeholder_brief_before_QA1.md`.


### QA note 2 — QA Analyst role, run in GPT (as note 1), relayed by the owner 2026-12-09
> * Resolved: 1, 2, 4, 5. Proposal labels and tags are corrected; calculation definitions and fallbacks are supplied; observed labels are separated from unknown pass types; status is first and the shortened body has a separate appendix.
> * Not resolved or new:
>    * Item 3 — §4 / Appendix A6: The conversion window extends through 30 days after campaign end, but the effect calculation says "during the campaign." The baseline eligible population is undefined, and riders visiting both campaign and comparison stations have no group-assignment rule. The additions improve the design, but these ambiguities still prevent a reproducible conversion-rate comparison.
>    * New — Appendix A4: Shared ranks can produce more than ten recommended stations, conflicting with "up to 10." The rule needs a defined outcome when ties exceed the capacity limit.
> * Verdict: FIX FIRST

### Fixes made after QA note 2 (2026-12-09)
| # | Fix |
|---|---|
| 3 | A6: measurement period (launch to 30 days after campaign end) and baseline period of equal length before launch; eligible riders defined for each; a rider's group = where most of their pre-period trips were, even splits excluded and counted; effect = difference in M minus difference in P |
| New | A4: at most 10 stations; ties beyond 10 ordered by 2024 rank, then name; stations cut by a tie reported |
Backup: `private/backups/2026-12-09/stakeholder_brief_before_QA2.md`.

### QA note 3 — QA Analyst role, run in GPT (as note 1), relayed by the owner 2026-12-09
> * Resolved: Both open items. A6 now defines consistent measurement and baseline periods, eligibility for each period, and group assignment for riders using both groups' stations. A4 now caps recommendations at ten with a deterministic tie-break and reports excluded ties.
> * Not resolved or new: None identified within the changes checked.
> * Verdict: PASS

### ASK-03 — analyst team → Lily (sent 2026-12-09)
The brief as committed after QA note 3, with this cover note:
```
ASK-03: stakeholder brief for your review

Lily, here is the brief built from your request (ASK-01) and your answers
(ASK-02). Our QA Analyst has checked it. Please review it and reply in your
standard format, labelled "ASK-03 reply".

Two things to weigh:
- Every threshold is our proposal, not yours; each has a business reason.
- We have seen earlier figures from this data, so the thresholds were not
  set blind. Accepting them freezes the scope and the rules for the project.
=== BRIEF === (full text of docs/1_ask/stakeholder_brief.md, body and appendix, without the status line and footer)
```

### ASK-03 reply — Lily → analyst team (received 2026-12-09, relayed by the owner)
> * Verdict: ACCEPT — The brief answers my request and provides a usable basis for choosing the first campaign. I accept the proposed thresholds as business judgments, with the prior-data disclosure acknowledged. Scope and decision rules are now frozen.
> * Must-fix: None.
> * Nice-to-have: At the final recommendation stage, make explicit what tracking and operational approvals must be secured before the test can launch.
> * Campaign-team line: We will choose one trip-defined audience, a supported launch season and a manageable set of stable locations, then test for additional membership conversions.
>
> Accepted by simulated Lily (GPT), 2026-12-09.

### QA note 4 — QA Analyst (new separate Claude session with the repo, case and course folders), relayed by the owner 2026-12-09
*(Word for word as relayed, including the QA session's working notes at the start.)*
> I'll read the plan, the stage record, and the brief, then check them against the course and case material.
>
> The diff shows the rules table and A1–A6 have no changed lines. Next I'll check the additions against the case study and course 2.
>
> The case study is readable. Now course 2, and a word count on the body, since §1 and §5b added text to it.
>
> Problem types match the course. Next, the course's SMART, scope-of-work and stakeholder content.
>
> Last checks: body length after the additions, the mapping's section references, and how the added tables render.
>
> **QA note 4: Ask**
>
> I read the case study and the course 2 document from your connected folders, so I checked against the sources themselves and not only the mapping table. I edited no files.
>
> **Checked**
> - Plan §2, §3.0, §3 Stage 1, §4 and §8, and the full Ask stage record, including Lily's ASK-01 and her ASK-02 reply, QA notes 1–3, the mapping and the reopening.
> - Case study: scenario, characters, Ask roadmap, and the privacy note at the start of Prepare. Course 2: problem types, SMART, scope of work, context and stakeholders.
> - §1 business task: it matches what the case asks for and covers Lily's Who/When/Where and her test.
> - §1 problem type: "finding patterns" and "categorising things" both fit course 2's definitions.
> - §1 stakeholders against the appendix: they agree, and the case's three named characters are all there.
> - SMART appendix against the frozen rules: Who, When and Where are restated correctly.
> - Timeline against plan §13: the session counts match.
> - Rules and A1–A6 against the last commit: the rules table and A1–A6 are unchanged word for word. The only lines removed are the status line and the old §1 "The decision". Its content (the Monday brief, executives reviewing, how to test) still appears in the new §1, so nothing is lost.
>
> **Failed**
> 1. **Timeline appendix, the Monday note.**
>    - *What's wrong:* the note says the Monday brief "moves to the following week" if Analyse doesn't pass first time. That sets Lily's schedule, and only she can do that (plan §2.2). It's also tucked into an appendix that ASK-04 asks her only to confirm.
>    - *The condition is too narrow:* Prepare and Process also have QA rounds before Monday, and the five sessions before Analyse ends aren't tied to dates.
>    - *It doesn't meet course 2:* a scope of work there has dates and milestones, plus reports saying when each step is done. This appendix has neither.
>    - *Display bug:* there's no blank line after the table, so on GitHub the note shows up as an extra table row.
>    - *Why it matters:* it changes plan success test 1 ("Can I brief my campaign team with this on Monday?"). That makes it material under §6. Put dates on the milestones and ask Lily the Monday question directly in ASK-04.
> 2. **§5b, the 30% commuter fact.**
>    - *What's wrong:* the case says users are *more likely to ride for leisure* **and** about 30% commute. The brief keeps only the commuter half.
>    - *The 30% trap:* the fact also sits right next to a Who threshold that is also 30%. Nothing says that the case's figure is a share of users, not trips, and isn't where the threshold came from.
>    - *Why it matters:* quoting only one half breaks course 2's objectivity point. A reader, or the executives, could also take the 30% threshold as evidence from the case, when it's an analyst proposal [A].
> 3. **§5b and the stakeholder appendix, privacy.**
>    - *What's wrong:* the case says privacy rules stop *the analysts* from using riders' personal information. The brief turns that into "public data can't link purchases to riders." A6 needs rider-level linking. §5b says that needs "privacy approval [U]", but no stakeholder row gives that approval. It's also not said who calculates the rider-level rates, or that the analyst team would get only totals.
>    - *Why it matters:* the whole success measure depends on this tracking. As written, the brief has the analyst team doing exactly what the case rules out, and the person who must approve it is missing.
> 4. **Stage record, the mapping row for scope of work.**
>    - *What's wrong:* it points to "Brief §6–§7", but the brief has no §7 any more; it was renumbered after QA note 1. No section of the brief lists the deliverables either; they appear only inside the timeline rows.
>    - *Why it matters:* the row says the course item is met, but the reference can't be checked. This is a routine fix.
>
> **Not blocking (nice-to-have)**
> - The SMART "When" question can only be answered yes or no, and course 2 says questions should be open-ended. "Who" shows the fix: ask "what share…", then apply the threshold.
> - The SMART "Where" row gives Lily's capacity as its "Relevant" reason, but capacity is a limit on the work, not a reason the question matters. The row also leaves out the A5 fallback to areas.
> - The campaign team "runs station promotion" without an [A] tag, but Lily called that provisional.
> - The body grew from 586 to 702 words. Render it and check it still fits on one page (plan §9).
>
> **Verdict: FIX FIRST.** Items 1–3 need fixing before ASK-04 goes to Lily, and item 1 needs a direct question to her as well.

### Fixes made after QA note 4 (2026-12-09)
| # | Fix |
|---|---|
| 1 | Timeline replaced by a scope-of-work appendix: deliverables, proposed target dates (Lily's to set), a status report to Lily at the end of each stage; the "moves to the following week" decision removed; Monday question to go to Lily directly in ASK-04; table rendering fixed |
| 2 | §5b: both halves of the case fact (leisure and 30% commuters); stated as shares of users, not trips; the 30% trips threshold stated as an analyst proposal set before the figure was read |
| 3 | §5b, stakeholder appendix and A6: test computed inside Cyclistic's systems by their owners; analysts receive group totals only; new stakeholder row for the owner of rider-data privacy. A6 gains a "who computes it" line; its calculation is unchanged |
| 4 | Mapping row now points to the scope-of-work appendix |
| NTH | SMART "When" made open-ended; SMART "Where" relevance and A5 fallback fixed; campaign team's promotion tagged [A, provisional]. Body length re-checked |
Backup: `private/backups/2026-12-09/stakeholder_brief_before_QA4.md`.

### QA note 5 — QA Analyst (separate Claude session), relayed by the owner 2026-12-09
*(Word for word as relayed.)*
> **QA note 5: Ask**
>
> **Resolved**
> - **Item 1, the timeline.** The scope-of-work appendix now has deliverables, dates, milestones and status reports. The "moves to the following week" decision is gone, the Monday question now goes to Lily, and the table displays correctly. Two new errors came in with this fix; they're new items 1 and 2 below.
> - **Item 3, privacy.** §5b now states the case's rule correctly: analysts may not use riders' personal information. A stakeholder row now covers who approves rider-level data, and A6 says who calculates the test. The calculation steps in A6 are unchanged word for word. One small gap is new item 5 below.
> - **Item 4, the mapping row.** It now points to the scope-of-work appendix, which exists.
> - **Nice-to-haves.** The SMART "When" question is now open-ended. "Where" gives the right reason for being relevant and now includes the A5 fallback to areas. The campaign team row is tagged [A, provisional].
> - **Unchanged meaning.** I compared against the backup taken before these fixes. The rules table and A1–A5 are identical, and the §2 rewording keeps the same meaning.
>
> **Not resolved or new**
> 1. **Appendix, "Risk to Monday": the count is wrong (new).** It says "five stages of work … sit before the Monday brief". Ask is done, so only Prepare, Process and Analyse remain before Monday. That's 3 stages and 4 sessions, because Analyse takes 2 (plan §13). Lily would be making her Monday decision on a wrong number.
> 2. **Appendix dates: the owner hasn't confirmed they can meet them (new).** Plan §7.11 allows one stage per sitting. Meeting Monday 14 Dec means Prepare on Thursday, Process on Friday and both Analyse sessions over the weekend, plus QA and Lily's review. The owner runs every step, so these dates commit the owner's time. They're labelled "Lily's to set", but Lily can only judge them if the owner has confirmed they're possible. Get the owner's yes before ASK-04.
> 3. **§5b: "the match is coincidence" can't be checked (item 2, partly open).** Giving both halves of the case fact and saying these are shares of users is resolved. But "set before this figure was read" and "coincidence" are stated as facts with no tag. The brief's own disclosure says the team saw earlier work on this data, so no one can show the threshold wasn't influenced. Replace it with what can be said: "The Who threshold is not derived from this figure [A]. The case was formally read after ASK-03."
> 4. **§4: the success measure was reworded without being logged (new).** "Casual riders who buy a membership" became "members bought". The new wording could count any membership sold, including to riders who were never casual. §4 is the part of the test the campaign team will actually read, and the edit isn't in the fix log. Restore the earlier wording.
> 5. **A6 "Who computes it" leaves out a count A6 needs (new, routine).** It says analysts get only "eligible riders and conversions per group and period". A6 also requires the number of evenly split riders to be reported, so that count has to be in the list too. ASK-04 should also name this new A6 line as a change for Lily to confirm, even though no calculation changed.
> 6. **Stage record (routine).** "Material issues" still says 7 issues across 3 rounds. The "Body length re-checked" line under the nice-to-haves gives no result, and the 3-page finding contradicts it.
>
> **Body length: I don't agree with only telling Lily.**
> - **What the plan requires:** the 1-page rule is a plan §9 done-definition. Plan §12 says only the owner can change the plan, with a `plan:` commit. If Lily accepts 3 pages, the stage still doesn't meet its own done-definition.
> - **It isn't new:** the brief Lily accepted in round 1 had a 587-word body, so it was probably over a page then too. The 1-page checks in QA notes 1–3 counted words and never looked at the rendered page. Today's body is 702 words.
> - **The fix doesn't need cuts:** put one page at the top with the business task, one line each for Who, When and Where with their thresholds, one line on the test, and the 3 unknowns that could stop the test. Everything else becomes appendix, with no rule, test step or unknown cut. That matches how plan §9 handles the report: a page limit on the body, with an appendix.
> - **If you'd rather keep the layout:** the owner amends §9 to something like "body ≤ 1 page plus appendix", or a 3-page limit. Then telling Lily in ASK-04 is fine.
> - **Either way,** the owner decides before ASK-04 goes out.
>
> **Verdict: FIX FIRST.** Items 1, 3, 4 and 5 are quick text fixes. Item 2 and the page-length decision need the owner's yes before ASK-04 goes to Lily.

### Fixes made after QA note 5 (2026-12-09)
| # | Fix |
|---|---|
| 1 | "Risk to Monday" corrected: three stages (Prepare, Process, Analyse; 4 sessions) remain |
| 3 | §5b now reads: "not derived from this figure [A]. The case was formally read after ASK-03." |
| 4 | §4 success measure restored to "casual riders who buy a membership ÷ eligible casual riders" (the earlier change was an unlogged reword made while trimming length; now reverted) |
| 5 | A6 "who computes it" adds the count of evenly split riders excluded; ASK-04 will name this line as a change for Lily |
| 6 | Record corrected below: material issues count; body length result |
| 2, length | **Owner decisions pending** before ASK-04: (a) whether the owner can meet the proposed dates; (b) body length: restructure to a one-page summary + appendix, or amend plan §9 |
**Owner decisions (2026-12-09):** (a) dates: **no calendar dates**, milestones in sequence only; Lily told the Monday brief can't be promised. (b) length: **one-page summary + appendices**, nothing cut. (c) QA notes 1–3 were run in **GPT**, not a separate Claude session; attributions corrected here, in the AI log (rows 5–7) and in the change register (#2).
After these decisions: scope-of-work appendix changed to sequence only; brief restructured: page 1 summary (316 words, renders to 1 page in default Word formatting), full brief and all detail moved to appendices unchanged.
Correction to the fixes after QA note 4: "Body length re-checked" gave no result. Result: the body renders to about 3 pages in default Word formatting (739 words with tables). Backup: `private/backups/2026-12-09/stakeholder_brief_before_QA5.md`.

### QA note 6 — QA Analyst (separate Claude session), relayed by the owner 2026-12-09
*(Word for word as relayed.)*
> QA note 6: Ask
> I could read the backup taken before the restructure and compared it line by line with the current brief. I edited no files.
> Resolved
>
> * Item 1, the Monday count. It now says three stages and 4 sessions, which matches plan §13.
> * Item 3, §5b. It now says the threshold is "not derived from this figure [A]" and that the case was read after ASK-03. Both can be checked.
> * Item 4, §4 wording. "Casual riders who buy a membership ÷ eligible casual riders" is back.
> * Item 5, A6. The count of evenly split riders is now in the totals the analysts receive. ASK-04 is due to name this line as a change.
> * Item 6, the stage record. The material-issues count and the body-length result are corrected. Moving QA notes 1–3 to GPT is the right correction too.
> * Check 3, nothing lost. Apart from the new summary, the only changes since the backup are the status line, the tag line and the scope-of-work appendix. The full brief (§1–§6), the stakeholder and SMART appendices, the rules table and A1–A6 are word for word the same, with only heading levels changed.
> * Check 4, scope of work. It matches plan §13 (1, 1, 1, 2, 2–3 and 1 sessions) and the owner's decision: sequence only, no dates, Monday not promised, and Lily asked in ASK-04.
> * Check 2, partly. The business task, the Who, When and Where rules and the test on page 1 all match the appendices. The page-1 summary runs to about 240 words, which is consistent with one page; I haven't rendered it.
>
> Not resolved or new
>
> 1. Page 1 leaves out the "not set blind" disclosure (new, material).
>    * What's wrong: page 1 says the rules were "fixed before analysis", but the fact that the team had seen earlier figures is only in appendix §5.
>    * Why it matters: Lily accepted the thresholds with that disclosure acknowledged, and plan §7.8 requires it to be stated. Someone who reads only page 1 would take the thresholds as set blind.
>    * Fix: add "not set blind: the team saw earlier figures from this data (appendix §5)."
> 2. Page 1, unknown 3 changes meaning (new).
>    * What's wrong: the summary lists "Staffing and budget for station promotion at about 10 locations" as an unknown [U] that could stop the test. In the appendix, only staffing and budget for a spring start are unknown. Station promotion at about 10 locations is a provisional assumption [A], not an unknown [U].
>    * Why it matters: a missing spring budget pushes the launch to summer; it doesn't stop the test. As written, page 1 makes the test look riskier and turns an assumption into an unknown.
>    * Fix: "Staffing and budget for a spring start (if missing: summer launch)."
>    * While you're there: add "(full list: appendix §5)", since the label-to-pass-type unknown isn't on page 1.
> 3. Stakeholder appendix, campaign team row: "Briefed on Monday" (new, routine). This contradicts the owner's decision that Monday can't be promised. Change it to "Briefed when the draft recommendations are ready (timing: ASK-04)."
>
> Not blocking
>
> * On page 1, Who and When don't say that 2025 decides and 2024 checks stability. The business task line implies it, but one clause on the "Decision rules" line would make it explicit.
> * Because QA notes 1–3 were run in GPT, plan step 1.5 (every threshold has a reason, no rule depends on data already seen, terms defined) was never done by the QA role the plan specifies. Change register #2 records the deviation. The owner should state there whether step 1.5 counts as met or should be re-run in this session before ASK-04.
>
> Verdict: FIX FIRST. All three items are one-line text fixes. Once they're made, I expect a PASS.

### Fixes made after QA note 6 (2026-12-09)
| # | Fix |
|---|---|
| 1 | Page 1 "Decision rules" line now says "not set blind: the team saw earlier figures from this data, appendix §5" |
| 2 | Unknown 3 now "Staffing and budget for a spring start (if missing: summer launch)"; "(Full list of assumptions and unknowns: appendix §5)" added |
| 3 | Campaign team row: "Briefed when the draft recommendations are ready (timing: ASK-04)" |
| NTH | "2025 decides, 2024 checks stability" added to the page-1 rules line |
| Step 1.5 | Analyst team recommends re-running the full step 1.5 checks in the Claude QA session together with this re-check (QA note 7), so the plan's QA role has checked the whole brief once. The owner's decision is recorded when the paste is sent |

### QA note 7 — QA Analyst (separate Claude session), relayed by the owner 2026-12-09
*(Word for word as relayed. Includes the re-run of plan step 1.5, chosen by the owner.)*
> **QA note 7: Ask**
>
> **Checked**
> - **Part A: all three items and the nice-to-have are resolved.**
>   - Page 1 now says the rules were "not set blind" and points to appendix §5.
>   - Unknown 3 now reads "spring start (if missing: summer launch)", and page 1 links to the full list.
>   - The campaign team row no longer promises Monday.
>   - Page 1 says 2025 decides and 2024 checks stability.
>   - Apart from page 1 and the campaign row, the brief matches the backup taken before the restructure.
> - **Part B, step 1.5, across the whole brief:**
>   - *Main rules:* Who, When and Where each have a business reason, and each threshold is marked as an analyst proposal [A].
>   - *Definitions:* everyday-style follows Lily's own description in her answer 1. She also said no one should be excluded by location; the brief honours that, and it doesn't treat a trip pattern as proof someone is local.
>   - *Rules against her answers:* When follows her answer 3 (start early only with enough activity), and Where follows her answer 4 (about 10 locations; fewer is fine).
>   - *Scope:* channels, and "why riders buy", are out of scope, matching her answer 5 and ASK-01.
>   - *Tags:* [E] is used for facts from the case and the data, [A] for proposals, [U] for unknowns, and they're correct throughout.
>   - *A1:* the band B is a true upper bound on how far the share could move. I checked the algebra.
>   - *Lily's question 6:* the test compares campaign stations with matched stations over the same period, adjusts for the difference before launch, lists the tracking needed and notes the limits of promo codes. All four parts answer her question.
>
> **Failed**
> 1. **The thresholds in the appendix have no reasons.**
>    - *What's missing:* step 1.5 says every threshold needs a reason. The §3 table gives one for 30%, 50% and 10 stations, but these have none:
>      - A1: the 3-point minimum close-call band;
>      - A2: why round trips are tested at all;
>      - A4: why the 2024 cut-off is top 20, not top 10;
>      - A5: the 60% station coverage, 95% coordinate coverage and the 0.01° grid;
>      - A6: the 8-week window and the 30 days after the campaign.
>    - *Also:* A1, A4 and A5 aren't marked [A]. The §3 line "All thresholds below are analyst proposals" covers only the table.
>    - *Why it matters:* these numbers can change the answer. A1 decides what counts as a close call, and A5 decides whether Where can be answered at all. If they're never justified, they look like they were set after the fact.
>    - *Fix:* add one short reason and an [A] tag to each. Their meaning doesn't change.
> 2. **The disclosure doesn't say which figures were seen.**
>    - *What's wrong:* the stage record says the team saw how often casual trips fall on weekday daytimes, their seasonal pattern and their busiest stations. Those are exactly what Who, When and Where measure. The brief, on page 1 and in §5, says only "earlier figures from this data".
>    - *Why it matters:* Lily can't tell that every rule was set by someone who had already seen the numbers that rule tests. Plan §7.8 requires the record to say so, and the brief is the one document she reads.
>    - *Fix:* in §5, name the three measures that were seen and note that they cover all three rules. Keep the page-1 pointer.
> 3. **The Where rule and the A6 pairing don't fit together, and this goes to the heart of Lily's question 6.**
>    - *What's wrong:* Where recommends up to 10 *campaign* locations, the busiest stable stations. A6 then pairs stations and puts only one of each pair in the campaign. That leaves two readings, and both cause a problem:
>      - *Reading 1, pair the 10 recommended stations among themselves:* only about 5 get the campaign. That contradicts "up to 10 campaign locations" and uses half of Lily's capacity.
>      - *Reading 2, pair each recommended station with one outside the list:* the comparison stations have fewer target trips by definition, so they aren't the "comparable locations" Lily asked for.
>    - *What's also undefined:*
>      - how the campaign station is chosen within each pair (by random draw or by judgement; choosing by judgement can bias the test);
>      - what "on area" means in the pairing, since "area" is defined only as the A5 grid cell.
>    - *Why it matters:* Lily asked for a test against *comparable* locations. As written, no one can apply A6 in a way that's both reproducible and fair.
>    - *Fix:* this changes the test design, so it's material (§6). Ask is reopened, so ASK-04 can put the fix to Lily as a named change: say which stations are paired, choose the campaign station within each pair by random draw, and define "area" for the pairing.
>
> **Not blocking**
> - **Close calls:** the rules say close calls are "reported" but not what happens then. Say "the rule still decides; the close call is reported", which A3 already does for When.
> - **"Times":** Lily's answer 5 asked for "useful places and times". The brief gives a launch season, not times of day or days of the week for on-site promotion. Ask Lily in ASK-04 whether the season covers what she meant, or log it as a nice-to-have.
> - **Additional conversions:** Lily's answer 6 asks for *additional conversions*, but A6 gives a difference in rates. Add: additional conversions = effect × eligible campaign riders in M.
> - **Missing definitions:**
>   - *Time zone:* §2 doesn't say 06:00–19:59 is Chicago time.
>   - *Public holidays:* nothing says how holidays that fall on weekdays are treated.
>   - *"Target group":* never defined. It should be "the audience the Who rule selects".
> - **The owner in a brief to Lily:** the scope-of-work appendix names the "project owner", who isn't a character in the story Lily is part of.
> - **Stage record:** "Material issues" still says two items need owner decisions; both are now decided.
>
> **Verdict: FIX FIRST.**
> - Items 1 and 2 add reasons and detail without changing any rule.
> - Item 3 needs a design fix that goes to Lily as a named change in ASK-04.

### Fixes made after QA note 7 (2026-12-09)
| # | Fix |
|---|---|
| 1 | Reasons and [A] added for every appendix threshold: A1 3-point minimum; A2 why round trips are checked; A4 2024 top 20; A5 60%, 95%, 0.01°; A6 8-week and 30-day windows. Appendix opens with "all thresholds are analyst proposals [A]". No meaning changed |
| 2 | §5 disclosure names the three measures seen (weekday-daytime share, seasonal pattern, busiest stations) and says every rule was set by someone who had seen the numbers it tests |
| 3 | **Material, for Lily in ASK-04:** A6 assignment moved to new **A7** with two options: reach first (all Where stations in the campaign, comparison from next-ranked stations) or fair test first (analyst recommendation: pool of up to 20, paired within a 0.05° area, campaign station by random draw). "Area" for pairing defined |
| NTH | Close calls: "the rule still decides; the close call is reported" (rules table and page 1). Additional conversions = effect × eligible campaign-group riders in M. Chicago time; public holidays counted as weekdays [A]; "target group" defined. "Project owner" removed from the brief. "Times" to be asked in ASK-04 |
Backup: `private/backups/2026-12-09/stakeholder_brief_before_QA7.md`.

### QA note 8 — QA Analyst (separate Claude session), relayed by the owner 2026-12-09
*(Word for word as relayed.)*
> **QA note 8: Ask**
>
> The Linux shell on your computer was still downloading, so I copied the brief, the stage record and the backup taken before QA note 7 here and compared them line by line. I edited no files.
>
> **Resolved**
> - **Item 1, threshold reasons.** A1's 3-point minimum, A2's round trips, A4's 2024 top 20, A5's 60%, 95% and 0.01°, and A6's 8-week and 30-day windows each now have a reason tagged [A]. The appendix also opens with "all thresholds are analyst proposals [A]". None of the formulas or numbers changed.
> - **Item 2, disclosure.** §5 now names the three measures that were seen and says every rule was set by someone who had seen the numbers it tests.
> - **Nice-to-haves.** The close-call wording is in the rules table and on page 1. "Additional conversions" is defined, Chicago time is stated, "target group" is defined and the project owner is gone from the brief. The "times" question is deferred to ASK-04, which is fine.
> - **No rule changed meaning.** The only changes since the backup are the items above and A7. The one edit that adds something new is the holiday rule; see "Not blocking".
> - **Page 1 length.** Only the Who line grew, by about a dozen words, so it still fits on one page.
>
> **Not resolved or new**
> 1. **A7: what "area" means is still unclear, and its reason claims something the rule doesn't do.**
>    - *Unclear definition:* "the same 0.05° area (about 5 km)" could mean a grid cell, like A5, or a distance from the station. The two choose different pairs: a grid cell splits neighbouring stations at its edges, and a distance doesn't.
>    - *The reason doesn't hold:* the stated reason says the stations in a pair are "far enough apart that one station's signage isn't seen at its pair". But sharing an area only keeps them *close*; nothing sets a minimum distance. Downtown stations can be a block apart.
>    - *Why it matters:* comparison riders seeing campaign signage would shrink the measured effect. Same-area pairs also produce more riders who use stations in both groups, and A6 excludes riders split evenly between groups.
>    - *Fix:* state the area as a grid cell or a distance, and either set a minimum distance between the stations in a pair or state the spillover risk as a limit.
> 2. **A7: neither option can yet be applied the same way twice.** These steps are missing:
>    - how pairs are formed, for example the closest pre-launch trip counts, and in what order;
>    - what happens on ties;
>    - what happens to a station with no partner in its area, or an odd number of stations in an area;
>    - which window "pre-launch target trips" refers to (the old A6 text "in the 8 weeks before launch" was moved out and not restated);
>    - whether Option 1's matches are recorded before launch. Option 2 says so; Option 1 doesn't.
> 3. **A7 adds thresholds without reasons.** Option 1 uses 2025 ranks 11–30 and the 2024 top 40, and Option 2 uses a pool of 20 and the 2024 top 40. This is the same step 1.5 gap that item 1 just closed.
> 4. **Option 2 changes what the Where rule delivers, and neither A7 nor page 1 says so.**
>    - *What's wrong:* under Option 2 the campaign stations come from a top-20 pool and are chosen by random draw, so they're no longer the Where list. A7's trade-off says "some of the very busiest stations may fall in the comparison group". In fact about half the pool, including roughly half of the Where stations, is expected to go there.
>    - *Page 1:* the Where line still promises "up to 10 stations", and the Test line doesn't mention that there's an open design choice. The SMART "Where" row has the same problem.
>    - *Why it matters:* Lily needs to see on page 1 that choosing Option 2 means the Where list stops being the campaign list. Otherwise she is approving a trade-off she hasn't been shown.
>    - *Fix:* give the trade-off honestly as "about half of the top stations become comparison stations". Add one line to page 1 under Test: "Design choice for Lily: reach first or fair test first (A7)."
>
> **Not blocking**
> - Counting US public holidays as weekdays sits awkwardly with Lily's "working week", and it has no reason. It also doesn't say which holiday list is meant (federal or Illinois). Give a one-line reason, such as "about 10 days a year, too few to change the share [A]", or exclude holidays.
> - The stage record's "Outcome" still reads as if Ask had been accepted and closed, not reopened. Update it when ASK-04 comes back.
>
> **Verdict: FIX FIRST.**
> - Items 1–3 are A7 drafting fixes.
> - Item 4 is about stating the trade-off honestly, which matters most because Lily makes this decision. Once these are fixed, A7 should be ready for ASK-04.

### Owner decision and fixes after QA note 8 (2026-12-09)
Analyst team stopped instead of fixing (fifth QA round since reopening; plan §13 overrun signal) and proposed a split. **Owner approved:** Ask keeps only Lily's design choice; the pairing method moves to Stage 6 (change register #3).
| # | Fix |
|---|---|
| 1–3 | Accepted and moved to Stage 6 (change register #3): area definition, minimum distance and spillover, pair formation, ties, unmatched stations, pre-launch window, reasons for pool thresholds. A7 no longer states any of these |
| 4 | A7 reduced to Lily's choice with the honest trade-off ("about half of the top stations, including about half of the Where list, become comparison stations"); page 1 Test line flags the design choice; SMART Where row notes "or fewer under A7 option 2" |
| NTH | Holidays: US federal holidays counted as weekdays, with a reason [A]. Outcome section to be updated when ASK-04 returns |
Backup: `private/backups/2026-12-09/stakeholder_brief_before_split.md`.

### QA note 9 — QA Analyst (separate Claude session), relayed by the owner 2026-12-09
*(Word for word as relayed, including the owner's decision.)*
> QA note 9: Ask (from the QA session, relayed by the owner)
>
> Resolved: A7 choice and recommendation label; page 1 and SMART Where show
> the choice; change register #3 covers QA note 8 items 1–3; holiday reason
> added; nothing else changed.
>
> Not resolved or new:
> 1. A7 Option 1 states only its cost. Add its benefit, e.g. "every top
>    station reaches riders and all of Lily's capacity is used; but…".
> 2. Change register #3 omits "assignment recorded before launch, under
>    either option". Add it.
>
> Not blocking: #3 type "Scheduled" is not a plan §12 type (use "Material
> issue in scope" or note the deviation); stage record "Material issues"
> should mention QA note 8 and the owner's split.
>
> Verdict: FIX FIRST. Two one-line fixes, no rule changes. No further QA
> round needed: record the edits in the stage record, then prepare ASK-04.
>
> Owner decision: QA stays in a separate Claude session (GPT-as-QA
> considered and declined; not a plan change, nothing to log beyond this
> note).
>
> Next: apply the two fixes, update the stage record, then give me the
> complete ASK-04 package for Lily as one block.

### Fixes made after QA note 9 (2026-12-09)
| # | Fix |
|---|---|
| 1 | A7 option 1 now states its benefit (every top station reaches riders; all of Lily's capacity used) before its cost |
| 2 | Change register #3 adds "assignment recorded before launch under either option" |
| NTH | Change register #3 type now "Material issue in scope (scheduled for Stage 6)"; "Material issues" below mentions QA note 8 and the split |
Per QA note 9, no further QA round: QA passed subject to these two one-line fixes.

### ASK-04 — analyst team → Lily (prepared 2026-12-09; round 2)
Cover note below, followed by the full brief (without status line and footer) as of the same date.
```
ASK-04: brief updated for your confirmation (round 2)

Lily, after you accepted the brief (ASK-03), we checked it against our
course and case-study standards and found items a brief like this should
have. We've added them. None of the three decision rules or thresholds
has changed. Our QA Analyst has checked every change.

What changed:
1. Page 1 is now a one-page summary; everything else is in appendices,
   nothing cut.
2. Added: a business task statement, key stakeholders (including the owners
   of trip and membership systems and of rider data, to be named by you),
   the problem type, a SMART check of the three questions, context from
   the case (users ride more for leisure; about 30% commute; analysts can't
   use riders' personal information), and a scope of work.
3. The disclosure now names what we had seen before setting the rules:
   the weekday-daytime share, the seasonal pattern and the busiest
   stations, i.e. what each rule measures.
4. Every threshold in the appendices now has a reason.
5. The test (A6) adds who computes it: Cyclistic's system owners inside
   their systems; we receive only group totals, including the count of
   riders left out for using both groups' stations equally.
6. NEW, A7: our Where list and a fair test pull against each other, so the
   test design needs your choice (below). The detailed pairing method will
   be built in the final recommendations stage for the option you choose.

Four decisions we need from you:
A. Test design (A7): Option 1, reach first (all top stations get the
   campaign; weaker test), or Option 2, fair test first (our
   recommendation: random pairs; about half of the top stations become
   comparison stations)?
B. Timing: we can't commit to calendar dates, so the Monday campaign-team
   brief can't be promised. Three stages of work come first. What should we
   tell your campaign team?
C. "Places and times": you asked for useful places and times. The brief
   gives places and a launch season. Is the season enough, or do you also
   want days of the week and times of day for on-site promotion?
D. Do you accept the added sections and the A6 change?

Please reply in your standard format, labelled "ASK-04 reply", with your
answers to A-D.

=== UPDATED BRIEF ===
```

### ASK-04 reply — Lily → analyst team (received 2026-12-09, relayed by the owner; round 2)
> * Verdict: REVISE — I accept the added scope and make the decisions below. One factual justification needs correcting.
> * A — Test design: Choose Option 2, prioritising a credible test. I accept that campaign stations may come from outside the Where shortlist and that some shortlisted stations will receive no campaign. This is an authorised exception for test assignment; the Where ranking remains our descriptive shortlist. Random assignment improves the comparison but does not guarantee that spillover or other biases disappear.
> * B — Timing: Tell the campaign team Monday will be a planning update, with findings and draft recommendations following after Analyse is accepted. Do not promise a launch date yet. Report timing risks at each stage.
> * C — Places and times: Include recommended days and times of day for on-site promotion, supported by the selected group's activity. Treat this as an explicit addition to scope; propose the necessary definitions before analysing it.
> * D — Added sections and A6: Accepted. Detailed pairing can be completed in the final recommendations stage before deployment. I will secure named system and privacy owners; their participation, tracking capability and approvals remain unconfirmed.
> * Must-fix:
>    1. Evidence — A5: Below 60% station coverage does not necessarily mean most trips are excluded. At 55%, a majority still have stations. I accept 60% as a proposed business cutoff, but its justification must accurately describe the coverage loss.
> * Nice-to-have: Describe the options as prioritising placement at busy stations versus stronger evaluation. Trip activity does not establish campaign reach.
> * Campaign-team line: Prepare for a controlled conversion test, with some busy locations held back for comparison; Monday is a planning update, not a findings presentation.

### Changes after the ASK-04 reply (2026-12-09)
| Item | Change |
|---|---|
| Must-fix 1 (A5) | Reason for 60% corrected: below it, more than 40% of the group's trips would have no station; the cutoff is a business judgement, not the point where most trips are lost |
| A (test design) | A7 records Lily's choice, Option 2, with her authorised exception and her caveat on spillover and other biases; change register #5 |
| B (timing) | Page 1, stakeholder table and scope of work: Monday is a planning update; findings after Analyse is accepted; no launch date; timing risks reported each stage |
| C (days and times) | Added to scope and page 1; definitions to be proposed and accepted before analysis (change register #4) |
| D | Recorded: added sections and A6 accepted; Lily will secure named system and privacy owners |
| Nice-to-have | Options described as "placement at busy stations first" vs "stronger evaluation first"; note that trip activity does not establish reach |
Round limit reached (2 of 2). **Owner's choice (plan §5.3): one closing question to Lily (ASK-05).**

### ASK-05 — analyst team → Lily (closing confirmation, prepared 2026-12-09)
```
ASK-05: closing confirmation (not a new review round)

Lily, your second review round (ASK-04) was the last one, so we're closing
the Ask stage with one question: are your must-fix and your decisions
recorded correctly? Please don't raise new must-fix items; anything new
goes on a list for a later stage.

How we recorded your ASK-04 reply, word for word from the updated brief:

1. Your must-fix (A5, the 60% reason):
**A5 Coverage fallback.** If under 60% of the target group's 2025 trips have a recorded start station, use **areas** instead (*reason for 60% [A]:* below that, more than 40% of the group's trips would have no station, so a station list would rest on too little of the group to be a fair basis for choosing places; the cutoff is a business judgement, not the point where most trips are lost): grid cells of start coordinates rounded to 0.01° latitude and longitude (about 1.1 km × 0.8 km), with the same rank rule as A4 (*reason for 0.01° [A]:* about the walking catchment of a few stations, small enough to place signage). If under 95% have start coordinates as well (*reason for 95% [A]:* areas are only worth using if they cover nearly all trips; otherwise they would bring back the gap they replace), Where is reported as **not answerable from trip data**, and choosing locations is handed to Lily's team.

2. Decision A (test design), appendix A7:
**A7 Test design — decided by Lily in ASK-04: Option 2.** The options were framed as *placement at busy stations first* versus *stronger evaluation first*; trip activity at a station shows where riders are, not how many a campaign would reach.
- **Option 1 — placement at busy stations first:** every Where station (up to 10) gets the campaign; comparison stations are quieter by design, so the evaluation is weaker.
- **Option 2 — stronger evaluation first (chosen):** stations from a wider pool of busy, stable stations are paired, and in each pair the campaign station is chosen by **random draw**, recorded before launch. About half of the top stations become comparison stations. **Authorised exception (Lily):** campaign stations may come from outside the Where shortlist and some shortlisted stations will receive no campaign; the Where ranking remains the descriptive shortlist. Random assignment improves the comparison but does not guarantee that spillover or other biases disappear.

   Page 1 now reads:
**Test:** campaign stations vs matched stations without the campaign; success = the difference in the share of eligible casual riders who buy a membership, adjusted for the difference before launch. **Design (Lily's choice, A7):** stronger evaluation first: stations paired and the campaign station drawn at random, so some busy stations are held back for comparison; the Where list stays the descriptive shortlist.

3. Decision B (timing), page 1:
**Timing (Lily, ASK-04):** Monday is a **planning update** for the campaign team; findings and draft recommendations follow once Analyse is accepted. No launch date is promised; timing risks are reported at each stage.

4. Decision C (days and times), added to page 1 and scope:
- **Days and times (added by Lily):** recommended days and times of day for on-site promotion; definitions to be proposed and accepted before analysis.
**In:** how casual and member trips differ; Who / When / Where; test design and the data it needs; **recommended days of the week and times of day for on-site promotion**, supported by the target group's activity (added by Lily in ASK-04; definitions proposed to Lily and accepted before it is analysed, change register #4).
   The definitions will come to you for acceptance before any analysis.

5. Decision D: added sections and A6 accepted; you will secure named
   system and privacy owners, which stay unconfirmed until then.

Your nice-to-have: the options are now called "placement at busy stations
first" and "stronger evaluation first", with a note that trip activity does
not establish reach.

Please reply labelled "ASK-05 reply" with:
- Resolved and recorded correctly: YES / NO (if NO: which item and why, one line)
- Ask stage: ACCEPT / NOT ACCEPTED
```

### ASK-05 reply — Lily → analyst team (received 2026-12-09, relayed by the owner)
> * Resolved and recorded correctly: YES
> * Ask stage: ACCEPT

## Routine fixes
None beyond the QA fixes listed above.

## Material issues
None raised by Lily in round 1. QA notes 1–3 found 7 issues, all fixed before ASK-03. After the reopening, QA notes 4–5 found further issues (see the fixes tables); the owner decided both (no dates; one-page summary + appendices). QA note 7 (step 1.5 re-run) found one material design issue (A6/A7 assignment). After QA note 8 the owner approved a split: Lily decides the design option in ASK-04 (A7); the pairing method moves to Stage 6 (change register #3). QA note 9 passed subject to two one-line fixes, made.

## Outcome
**Passed 2026-12-09: accepted by simulated Lily (GPT)** after round 1 (ASK-03, accepted), reopening for course and case items, round 2 (ASK-04, revise: one fix + decisions A–D), and a closing confirmation (ASK-05: YES, ACCEPT) chosen by the owner under plan §5.3. Scope and decision rules frozen. Carried forward: change register #1 (Stage 6), #3 (Stage 6), #4 (start of Analyse), #5 (A7 decision). Scope and decision rules frozen in `docs/1_ask/stakeholder_brief.md`. Lily's nice-to-have logged as change register #1 (for Stage 6). Prompt library for this stage: `prompts/1_ask.md` (added at close, after the owner noticed it was missing).

## Owner notes
None (owner, 2026-12-09).

## Reopening 2 (2026-12-09): newer data (scope question only)
Raised in Prepare by QA (QA note 1: Prepare, item 1): the publisher released January–November 2026 files; the frozen years are 2025 (decides) and 2024 (stability). Plan §12: a change of scope only by reopening Ask with Lily's acceptance. **Owner decision:** ask Lily (analyst recommendation: latest 12 months). Rules, thresholds and test design are not reopened.

### ASK-06 — analyst team → Lily (prepared 2026-12-09)
```
ASK-06: scope question on newer data (Ask reopened for this question only)

Lily, while preparing the data our QA Analyst found that the publisher has
released trip files for January to November 2026 (November posted on
7 December). The brief you accepted uses 2025 to decide every rule and 2024
to check stability, so the analysis would be up to 11 months older than
what is available. The case brief asks for the previous 12 months of data.
Changing the years is a change of scope, so it's yours to decide.

Option A: keep the frozen years (2025 decides, 2024 checks stability).
- No extra work. The age of the data is stated as a limit in every
  deliverable.

Option B (our recommendation): use the latest 12 months.
- December 2025 to November 2026 decides every rule; December 2024 to
  November 2025 checks stability.
- The rules, thresholds and test design stay exactly as you accepted
  them; only the two 12-month windows move.
- Benefits: the most recent riding, which is closest to your launch season;
  it meets the case brief's "previous 12 months"; and our team has never
  seen January to November 2026, so the rules would be tested on data they
  were not set from. That removes most of the "not set blind" concern.
- Cost: about two extra working sessions to download, check and clean 11
  new monthly files before analysis. It does not change what you will
  receive, only when.

Please reply labelled "ASK-06 reply":
- Choice: A / B
- Anything you want us to tell the campaign team about the timing effect
```

### ASK-06 reply — Lily → analyst team (received 2026-12-09, relayed by the owner)
> * Choice: B. Use December 2025–November 2026 for decisions and December 2024–November 2025 for stability. Keep the accepted rules, thresholds and test design unchanged. Retain the prior-data disclosure while distinguishing the newly unseen months.
> * Campaign-team timing: Allow approximately two additional working sessions for data preparation. Monday remains a planning update; findings follow after Analyse is accepted. Explain that the extra work makes the recommendations more current, and report any further timing risk before promising dates.

### After ASK-06 (2026-12-09)
Brief updated: decision year (Dec 2025–Nov 2026) and stability year (Dec 2024–Nov 2025) defined in §2 and used throughout in place of 2025 and 2024; disclosure now separates months seen (all of the stability year, December 2025) from unseen (January–November 2026); timing note added. Rules, thresholds, test design unchanged. A replacement error ("December decision-year–November 2026") was caught on read-back and fixed. Change register #6 decided. Backup: `private/backups/2026-12-09/stakeholder_brief_before_ASK06.md`. QA of these edits folded into the next Prepare QA note.

### Owner decision after ASK-06 (2026-12-09)
The owner chose not to spend the extra data-preparation sessions (download, check and load of 11 files) and to use the existing data (Option A). Owner's choice of route: tell Lily (ASK-07) rather than record an override. The analyst team had recommended B without weighing the owner's time; recorded in the Prepare reflection.

### ASK-07 — analyst team → Lily (prepared 2026-12-09)
```
ASK-07: change to ASK-06 (data years), for your acknowledgement

Lily, after your ASK-06 choice we checked what preparing the 11 new monthly
files would take. The data-preparation capacity for those extra sessions
isn't available, so the team will use Option A instead: calendar 2025
decides every rule and 2024 checks stability, exactly as in the brief you
accepted before ASK-06. Rules, thresholds and test design are unchanged.

What this means:
- The analysis is up to 11 months older than the newest data available
  (January-November 2026). This is stated as a limit in every deliverable,
  and the newer months are named as a check your team could run later.
- The prior-data disclosure returns to its earlier form: the thresholds
  were not set blind for any of the data used.
- Timing: no extra preparation sessions. Monday remains a planning update;
  findings follow after Analyse is accepted.

Please reply labelled "ASK-07 reply":
- Acknowledged: YES / NO (if NO, one line on what you need instead)
```

### ASK-07 reply — Lily → analyst team (received 2026-12-09, relayed by the owner)
> * Acknowledged: YES

### After ASK-07 (2026-12-09)
Brief restored from `private/backups/2026-12-09/stakeholder_brief_before_ASK06.md` (calendar 2025 decides, 2024 stability; disclosure as before); status line updated; the age of the data added to §5 as a stated limit [E]. The ASK-06 version is kept at `private/backups/2026-12-09/stakeholder_brief_ASK06_version.md`. Change register #6 updated.

## Stage close-out checklist (plan §4)
- [x] Course and case deliverables mapped and met (mapping table above)
- [x] QA note passed (notes 1–3 in GPT; 4–9 in a separate Claude session; note 9 PASS subject to two fixes, made)
- [x] Review reply saved word for word (ASK-03, ASK-04, ASK-05, ASK-06, ASK-07)
- [x] Outcome written
- [x] Prompt library written (`prompts/1_ask.md`, TCREI format; simulation set-up in `prompts/roleplay_setup.md`)
- [x] AI log up to date (rows 3–20)
- [x] README status and repository map updated
- [x] Owner notes asked for (owner: none)
- [x] Commit checklist run
