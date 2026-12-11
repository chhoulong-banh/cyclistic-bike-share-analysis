**Status: Passed 2026-12-12** (owner tags and publishes). Opened 2026-12-12. Plan: `docs/project/plan.md` §3 Stage 6.

# Stage record — 6 Act

## Goal check at start (plan §13)
1. Still answers the §1 question? **Yes:** three recommendations with tests and metrics; executives approved Decision A.
2. Would Lily say yes to "Can I brief my campaign team with this on Monday?" **Not yet asked;** ACT-01 asks it.
3. Recommendations stronger or weaker? **Same, scoped honestly** (Decision A only).
4. Process faster than insight? **Yes in Share** (~18 relays). **Corrective:** one document, QA once, Lily once; owner wants to finish quickly.
5. Owner's own skill? Case key task "practise presenting to a friend": defence practice offered (3 questions); owner chose to finish first.

## Required reading (plan §3.0, 2026-12-12)
| Source | What applies | Where met |
|---|---|---|
| Case, Act roadmap | Final conclusion; how the business applies it; next steps; additional data; deliverable = top three recommendations | `docs/6_act/recommendations.md` (conclusion, §1, §3, §4) |
| Case, Act key tasks | Create portfolio; add case study; practise presenting | Owner, after the stage (README is the case-study page; defence practice offered) |
| `Your portfolio and case study checklist.pdf` | Case study: introduction, problems, solutions **with alternatives and pros/cons**, conclusion, next steps (what, who, when) | recommendations.md §2 (alternatives), §3 (who/what/when); README for introduction |
| Course 08 capstone | TCREI prompts; portfolio paragraph | `prompts/6_act.md`; README summary paragraph (step 6.4) |
| Course 01 | Data life cycle: archive, destroy | recommendations.md §5 (change register #8) |

## Carried into this stage
Decision B items (Lily); change register #1 (tracking, approvals), #3 (pairing; uncertainty measure), #8 (archive and destroy), #9 condition 3 (merged corners never split); days-and-times re-run on drawn corners; plan §8 colours.

## Steps
### Step 6.1 — recommendations drafted (Senior Data Analyst, 2026-12-12)
`docs/6_act/recommendations.md`. Next: QA (6.2), then ACT-01 to Lily (6.3).

## QA note 1: Act (2026-12-12, word for word; relayed by the owner)
Scope: docs/6_act/recommendations.md; stage record 6; change register #1, #3. No files edited. A4: separate session, same model family.

FINDINGS
1. Test design, MATERIAL: §3 sets the corner count (item 3, before Decision B) before the uncertainty measure (item 5, before launch). With randomisation within pairs, 5 pairs cannot reach 5% two-sided (2^5 = 32 assignments; smallest p = 2/32 = 0.0625), so the "5 corners" example cannot show a significant effect. Fix: add item 3a and replace item 5 with the text below.
2. Method, ROUTINE: item 5 "95% CI from the pair-level differences" [A] lacks a rider-to-pair rule (A6 assigns riders to groups, not pairs), does not say whether the pair-mean or A6's rider-weighted pooled estimate is primary, and needs a t value with (pairs - 1) degrees of freedom. Fixed by the replacement text below.
3. D10, ROUTINE: §1 Where, data needed: "(who saw signage or staff)" cannot be recorded. Fix: "Exposure proxy: each rider's first trip at a campaign corner after launch (A6)".
4. D10, ROUTINE: §4 pass type "separates tourists from local casual riders" overclaims. Fix: "may help distinguish one-off from repeat casual use [U]".
5. D11, ROUTINE: §1 Who "threshold 30%, agreed in advance" leaves out the disclosure. Fix: add "(set by a team that had seen earlier figures; brief §5)".
6. D7, NIT: §1 Where limit: the 79.82% in brackets measures something else than "3 in 10 e-bike trips"; cite 69.63% (casual e-bike trips with a start station, 15 B2) beside it.
7. D7, NIT: timing paragraph: add "summer 2025, the 10 corners" to the 34.54%.
8. D10, NIT: conclusion "measure the extra memberships the campaign causes" -> "estimate".

REPLACEMENT TEXT (use word for word)
3a (new; before Decision B; Analyst team with Lily): Test size. Before the number of campaign corners is set, estimate the smallest effect the test could detect for a given number of pairs, using pre-launch conversion levels from Cyclistic's systems [A]. With randomisation within pairs, fewer than 6 pairs cannot reach the 5% level (two-sided); the corner count in item 3 is chosen from this estimate and the smallest effect worth acting on.
5 (replace): Uncertainty measure. Primary estimate: the mean, over pairs, of each pair's difference-in-differences (campaign minus comparison; measurement period minus baseline). Each rider is assigned to the pair of the corner where most of their pre-period trips were; even splits are excluded and counted. Report a 95% confidence interval using a t value with (pairs - 1) degrees of freedom [A], and state in advance the smallest effect worth acting on.

CONFIRMED: every listed figure traces (11 W1/W6, 12 N1/N2, 13 P1/P2, 14 T3); 15 x 5 = 75 tagged [A]; matches EXEC-02 (Decision A only; items 1-3 before Decision B; item 7 = Decision B); §2 alternatives fair, C's conversion claim tagged [A]; done-definition met for all three recommendations; change register #9 condition 3 and the days-and-times re-run carried.

VERDICT: FAIL on item 1. If items 1-2 are fixed with the replacement text word for word and items 3-5 are made, no further QA round is needed; nits optional. Then ACT-01 to Lily.

### Fixes after QA note 1: Act (Senior Data Analyst, 2026-12-12)
| Item | Severity | Fix |
|---|---|---|
| 1 Test size before corner count | material | §3 item 3a added word for word; item 3's example now says the count comes from 3a; change register #3 note added |
| 2 Uncertainty method | routine | §3 item 5 replaced word for word |
| 3 Exposure | routine | "Exposure proxy: each rider's first trip at a campaign corner after launch (A6)" |
| 4 Pass type | routine | "may help distinguish one-off from repeat casual use [U]" |
| 5 Disclosure | routine | Added to Who |
| 6–8 | nit | All taken (69.63% cited; "summer 2025, the 10 corners"; "estimate") |


## ACT-01 — package to Lily (sent 2026-12-12 ~01:21, relayed by the owner; round 1 of 2)
Text-only: conclusion, three recommendations, alternatives, next steps, Monday question.

## ACT-01 reply — Lily (GPT), 2026-12-12 (word for word)
1. Monday brief: YES. I can explain the audience, summer choice, location strategy and prerequisites. I cannot yet present a settled test size or request launch authorisation.
2. Verdict: REVISE.
Must-fix:

1. Evidence / usefulness — Test sizing: “Fewer than 6 pairs cannot reach the 5% level” depends on the statistical test; it is not a general minimum. Identify the method supporting that constraint. The smallest effect worth acting on must also inform sizing, rather than remain undecided until later.
2. Evidence — Success metric: The overall campaign-versus-comparison conversion-rate difference and the mean of pair-level differences can produce different estimates. Establish which governs the decision and align the success metric, sizing and uncertainty measure.
3. Evidence — Alternatives: The earlier rejected option put campaigns at all shortlisted corners with quieter comparison corners, not with no comparison. Record the actual alternative and its weaker comparability.

Nice-to-have: Make clear that the test estimates the effect of the combined campaign; it does not separately prove that the audience, season and location choices are optimal.
Campaign-team line: Develop the summer test for short weekday daytime casual activity across lakefront and member-busy settings; settle evaluation and resource requirements before seeking Decision B.

**Success test 1 (plan §1): met** — Lily: "Monday brief: YES".

### Changes after the ACT-01 reply (Senior Data Analyst, 2026-12-12)
| Item | Severity | Change in recommendations.md |
|---|---|---|
| 1 Sizing method | material | §3 item 3a: method named (randomisation test matching within-pair random assignment; smallest two-sided p = 2 ÷ 2^n); Lily sets the smallest effect worth acting on **first**, and sizing uses it |
| 2 Governing metric | material | §1 success metric: mean of pair-level difference-in-differences governs; pooled difference reported alongside. §3 item 5: estimate, test, interval and decision rule aligned with it |
| 3 Alternative B | material | Now A7 option 1 as Lily described it: campaign at all 10 shortlisted corners, quieter comparison corners, weaker comparability |
| Nice-to-have | — | Conclusion: the test estimates the combined campaign's effect, not each choice separately |
Before-version: `private/3_archive/old_versions/2026-12-12/recommendations_before_act01_reply.md`.

## QA note 2: Act (2026-12-12, delta after ACT-01, word for word; relayed by the owner)
Scope: conclusion; §1 success metric; §2 option B; §3 items 3a and 5; ACT-01 reply; fixes table. No files edited. A4: separate session, same model family.

FINDINGS
1. Design, MATERIAL: decision rule and sizing don't line up (Lily's must-fix 2). 3a sizes to detect the smallest effect worth acting on (delta); item 5 requires significance AND estimate >= delta. At a true effect of exactly delta the estimate is below delta about half the time, so the rule passes at most ~50% at the effect the test was sized for, whatever the number of pairs. The corner count (spend) would rest on a power the rule halves. Fix: replacement text below ("working" vs "worth scaling"; size for "working").
2. ROUTINE: 3a "needed to detect that effect" has no power level. Fixed by the text below (80% [A]).
3. NIT: item 5's test doesn't name its statistic (the mean of pair-level DiD). Fixed below.
4. NIT: randomisation test decides, t-interval reports; with few pairs they can disagree: "the test governs". Fixed below.

REPLACEMENT TEXT (word for word)
3a, second sentence (replace): Then the analyst team estimates how many pairs give an 80% chance [A] that the randomisation test is significant (two-sided, 5% level) if the true effect equals the smallest effect worth acting on, using pre-launch conversion levels and pair-to-pair variation from Cyclistic's systems [A].
5, Significance and Decision (replace): Significance: the randomisation test from item 3a on the same estimate (the mean of pair-level differences-in-differences), two-sided, 5% level. Interval: 95% confidence interval for that estimate, t value with (pairs - 1) degrees of freedom [A], for reporting; if the interval and the test disagree, the test governs. Decision: the campaign is working if the test is significant; it is worth scaling if it is working and the estimate is at least the smallest effect worth acting on. The sizing in item 3a is for "working"; at a true effect exactly equal to the smallest effect worth acting on, "worth scaling" is reached only about half the time, whatever the number of pairs.

CONFIRMED: randomisation claim correct (2^n assignments; smallest two-sided p = 2/2^n; 0.0625 at 5 pairs, 0.03125 at 6; ties only raise it), method named (must-fix 1 resolved); pair-level DiD mean governs, pooled reported alongside, Lily sets the smallest effect first; option B = brief A7 option 1, weaker comparability (must-fix 3 resolved); combined-campaign sentence no overclaim; 3a before Decision B, item 3's count from 3a.

VERDICT: FAIL on item 1. Apply the replacement text word for word and record it: no further QA round. Then ACT-02 to Lily.

### Fixes after QA note 2: Act
Replacement text applied word for word to §3 items 3a and 5 (items 1–4). No other changes.

## ACT-02 — package to Lily (sent 2026-12-12 ~01:30; round 2 of 2)
Sizing method and order; governing estimate, test, interval and two verdicts; alternative B corrected; combined-campaign note.

## ACT-02 reply — Lily (GPT), 2026-12-12 (word for word)
Verdict: REVISE. The original must-fixes 1–3 are resolved, but the revised verdict rule introduces one material problem.

1. Evidence / usefulness — Direction of effect: A significant two-sided test could show that the campaign reduces conversions. “WORKING” therefore requires a significant positive effect. A significant negative effect indicates harm; a non-significant result is inconclusive.

Nice-to-have: Treat “worth scaling about half the time” at the threshold as an approximation dependent on the estimator’s distribution, rather than a guarantee for every pair count.
Campaign-team line: Finalise the test with a clear distinction between beneficial, harmful and inconclusive results before seeking launch approval.

### Changes after the ACT-02 reply (Senior Data Analyst, 2026-12-12; rounds used: 2 of 2 → plan §5.3)
| Item | Severity | Change |
|---|---|---|
| 1 Direction | material | §3 item 5: working = significant and positive; harmful = significant and negative; inconclusive = not significant |
| Nice-to-have | — | "about half the time" marked as an approximation assuming a roughly symmetric estimate |

**Owner decision (plan §5.3), 2026-12-12 10:24:** "accept". Lily marked must-fixes 1–3 resolved; her one new item (direction of effect) and the nice-to-have were applied in her wording. No further round.

## Outcome
**Act passed, 2026-12-12.** `docs/6_act/recommendations.md` accepted: conclusion; three recommendations (Who, When, Where), each with the usage difference, test design, success metric, limit and data needed; alternatives with pros and cons; next steps (who, what, when); additional data; archive and destroy proposal. **Success test 1 met:** Lily "Monday brief: YES" (ACT-01). Success test 2: nothing claimed beyond the data after QA notes 1–2 and Lily's two rounds. Executives: Decision A accepted (EXEC-02); Decision B handed to Lily with prerequisites (tracking, rider-data approval, test size from her smallest effect worth acting on, priced plan).

### Goal check at close (plan §13)
1. Answers the §1 question? **Yes.**
2. Lily would say yes on Monday? **Yes, she said it.**
3. Recommendations stronger or weaker? **Stronger:** the test can now say beneficial, harmful or inconclusive, and is sized before money is approved.
4. Process vs insight? **Better than Share:** 1 sitting, 4 QA/Lily rounds, ~8 relays; but 5 statistical errors in one document.
5. Owner skill: owner chose to finish first; case task "practise presenting" left to the owner (`private/1_read_me/05_defend_it.md`).

## Analyst reflection
- **The test design is where I was weakest.** Five errors in one section (ai_log 82–86): sizing after the corner count, an underspecified uncertainty method, an unranked pair of estimates, a rule that passed only ~50% at the sized effect, and a "working" verdict a harmful campaign could meet. Each fix was right but created the next problem; QA's replacement text also carried one in.
- **Root cause:** I wrote statistics as wording, not as a design I had walked through end to end (sizing → estimate → test → verdict, including the harmful case).
- **What worked:** writing Act from accepted material only; one document; QA before every Lily package.
- **For any future test design:** write the decision table first (positive significant / negative significant / not significant × above / below the smallest effect), then size, then the words.

## Owner notes
*Asked for on 2026-12-12; owner's words go here.*

## Stage close-out checklist (plan §4)
- [x] Course and case deliverables for this stage mapped and met (§3.0): top three recommendations; conclusion; application; next steps; additional data; alternatives with pros/cons. Portfolio and presenting: owner, after the stage
- [x] QA note passed (QA notes 1–2: Act, replacement text applied word for word)
- [x] Review reply saved word for word
- [x] Outcome written
- [x] Prompt library for the stage written (`prompts/6_act.md`)
- [x] AI log up to date (rows 81–86)
- [x] README status and repository map updated
- [x] Analyst reflection written
- [x] Owner notes asked for
- [x] Owner spot check of one QA finding: **confirmed** 2026-12-12 (QA note 1: Act: 63.34% member trips = `exports/11_who.txt` line 40)
- [x] Commit checklist run (§11)
