# Stage record — 1 Ask

**Status: Reopened 2026-12-09.** Brief accepted in round 1; reopened the same day to add the course and case items required by plan §3.0 (amended 2026-12-09), for Lily's confirmation in round 2. Plan: `docs/project/plan.md` §3 Stage 1.

## Disclosure (plan §7.8)
The analyst team (Claude) has seen results from an earlier exploration of this data, including how often casual trips fall on weekday daytimes, their seasonal pattern and their busiest stations. This Ask stage is therefore **not blind**. Any decision rule set in this stage will be set from Lily's answers and marketing logic, and the stakeholder brief will repeat this disclosure so Lily sees it before she accepts any threshold.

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
### QA note 1 — QA Analyst (separate Claude session), relayed by the owner 2026-12-09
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


### QA note 2 — QA Analyst (same separate session), relayed by the owner 2026-12-09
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

### QA note 3 — QA Analyst (same separate session), relayed by the owner 2026-12-09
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

## Routine fixes
None beyond the QA fixes listed above.

## Material issues
None raised by Lily. QA found 7 issues across 3 rounds (notes 1–3), all fixed before Lily saw the brief.

## Outcome
**Accepted by simulated Lily (GPT), 2026-12-09, in review round 1 of 2.** Scope and decision rules frozen in `docs/1_ask/stakeholder_brief.md`. Lily's nice-to-have logged as change register #1 (for Stage 6). Prompt library for this stage: `prompts/1_ask.md` (added at close, after the owner noticed it was missing).

## Owner notes
*(2–3 lines from the owner, optional; recorded as "none" if skipped)*
