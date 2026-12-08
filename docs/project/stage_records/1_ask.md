# Stage record — 1 Ask

**Status: Reopened 2026-12-09.** Brief accepted in round 1; reopened the same day to add the course and case items required by plan §3.0 (amended 2026-12-09), for Lily's confirmation in round 2. Plan: `docs/project/plan.md` §3 Stage 1.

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

## Routine fixes
None beyond the QA fixes listed above.

## Material issues
None raised by Lily in round 1. QA notes 1–3 found 7 issues, all fixed before ASK-03. After the reopening, QA notes 4–5 found further issues (see the fixes tables); two need owner decisions (dates; body length).

## Outcome
**Accepted by simulated Lily (GPT), 2026-12-09, in review round 1 of 2.** Scope and decision rules frozen in `docs/1_ask/stakeholder_brief.md`. Lily's nice-to-have logged as change register #1 (for Stage 6). Prompt library for this stage: `prompts/1_ask.md` (added at close, after the owner noticed it was missing).

## Owner notes
*(2–3 lines from the owner, optional; recorded as "none" if skipped)*

## Stage close-out checklist (plan §4)
- [ ] Course and case deliverables mapped and met
- [ ] QA note passed (for the reopened sections)
- [ ] Review reply saved word for word (ASK-04)
- [ ] Outcome written
- [ ] Prompt library written (TCREI format)
- [ ] AI log up to date
- [ ] README status and repository map updated
- [ ] Owner notes asked for
- [ ] Commit checklist run
