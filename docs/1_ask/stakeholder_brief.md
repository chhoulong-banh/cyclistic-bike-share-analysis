**Status: Accepted by simulated Lily (GPT), 2026-12-09** (ASK-03 round 1; reopened; ASK-04 round 2; closing confirmation ASK-05; reopened for data years, ASK-06: latest 12 months). **Scope and decision rules frozen**; changes only by reopening Ask (plan §12). · Senior Data Analyst (Claude).

# Stakeholder brief — Lily Moreno's first conversion campaign

Tags: [E] evidence · [A] assumption or analyst proposal · [U] unknown. Page 1 is the summary; everything else is in the appendices, with nothing cut.

## Summary (page 1)
**Business task.** Identify how casual trips and annual-member trips differ over the latest 12 months (December 2025–November 2026; the 12 months before as a stability check), so that Lily Moreno can choose who to target first, when to launch and where to reach riders for Cyclistic's first casual-to-member conversion campaign, and how to test whether it works.

**Decision rules** (fixed before analysis, but **not set blind** for the months seen earlier; January–November 2026 are unseen, appendix §5; thresholds are analyst proposals [A]; trip patterns, not people [E]; the decision year decides, the stability year checks stability (§2)):
- **Who:** if *everyday-style* trips (weekday, starting 06:00–19:59 Chicago time, 30 minutes or less) are below **30%** of casual trips, target *leisure-style* trips instead. In a close call the rule still decides, and the close call is reported.
- **When:** launch in **spring** if the target group's March–May trips are at least **50%** of its June–August trips; otherwise **summer**.
- **Where:** up to **10** stations in the target group's decision-year top 10 that are also in its stability-year top 20; areas if station coverage is too low.
- **Days and times (added by Lily):** recommended days and times of day for on-site promotion; definitions to be proposed and accepted before analysis.

**Test:** campaign stations vs matched stations without the campaign; success = the difference in the share of eligible casual riders who buy a membership, adjusted for the difference before launch. **Design (Lily's choice, A7):** stronger evaluation first: stations paired and the campaign station drawn at random, so some busy stations are held back for comparison; the Where list stays the descriptive shortlist.

**Unknowns that could stop the test** [U]:
1. Whether Cyclistic's systems can link a rider's casual trips, exposure and membership purchase.
2. Approval from the owner of rider data to use it (analysts see group totals only).
3. Staffing and budget for a spring start (if missing: summer launch).

(Full list of assumptions and unknowns: appendix §5.)

**Timing (Lily, ASK-04):** Monday is a **planning update** for the campaign team; findings and draft recommendations follow once Analyse is accepted. No launch date is promised; timing risks are reported at each stage.

---

## Appendix — full brief

### 1. Business task
**Identify how casual trips and annual-member trips differ over the latest 12 months (December 2025–November 2026; the 12 months before as a stability check), so that Lily Moreno can choose who to target first, when to launch and where to reach riders for Cyclistic's first casual-to-member conversion campaign, and how to test whether it works.**

Problem type: **finding patterns** and **categorising things** (everyday-style vs leisure-style trips); not prediction, since conversion is left to the test.

**Key stakeholders** (appendix): Lily (decides), executives (approve), campaign and channel teams, system and rider-data owners [U] (test tracking).

### 2. Definitions
- **Everyday-style casual trip** — Lily's description: *short trips during the working week to get somewhere (work, errands, appointments)*. **Analyst proposal [A]** for the data: weekday (Mon–Fri; US federal public holidays counted as weekdays [A]: about 10 days a year, too few to change the share), starting 06:00–19:59 Chicago time, lasting 30 minutes or less. Hours cover the working day, not only commuting; 30 minutes marks getting somewhere, not a ride for its own sake.
- **Leisure-style casual trip** — every other casual trip.
- **Target group** — whichever of the two the Who rule selects.
- **Decision year** — trips starting 1 December 2025 to 30 November 2026 (Chicago time); it decides every rule. **Stability year** — trips starting 1 December 2024 to 30 November 2025; it checks stability. (Changed from calendar 2025 and 2024 by Lily in ASK-06; rules, thresholds and test design unchanged.)
- These are **trip patterns, not people** [E: the data has a trip key, no rider identifier]. They don't show whether a rider is local or a visitor, and no one is excluded by location.

### 3. Starting belief and decision rules (fixed before analysis)
Lily's starting belief: everyday-style trips are the first audience. Alternative: leisure-style trips. All thresholds below are **analyst proposals [A]**; Lily set none of them.

| | Rule (decision year decides; stability year checks stability) | Business reason |
|---|---|---|
| **Who** | Everyday-style share of casual trips **below 30%** → leisure-style trips become the first audience. Close calls (A1, A2): the rule still decides; the close call is reported | At about 1 in 3 casual trips the pattern is a common way casual riders use the bikes, so station promotion would meet it often [A]. A trip share is not a count of potential customers [E]; the test decides whether the group converts |
| **When** | Target group's March–May trips **at least 50%** of its June–August trips → **spring**; otherwise **summer** (A3) | Lily starts early only with enough target activity for a useful test. Half the summer level is proposed as "enough" [A] |
| **Where** | Up to **10** stations in the target group's decision-year top 10 that are also in its stability-year top 20; fewer is fine (A4–A5) | Lily's team can cover about 10 locations [A, provisional]. Two-year stability keeps one-year spikes out of a weeks-long test |

### 4. Test and success measure (analyst proposal [A])
Campaign stations vs matched stations without the campaign, same period. Success = **difference in conversion rate** (casual riders who buy a membership ÷ eligible casual riders), campaign minus comparison, **adjusted for the pre-launch difference** (A6).

### 5. Assumptions and unknowns
| Item | Type |
|---|---|
| Station signage and on-site promotion are available; about 10 locations can be covered | [A] provisional (Lily) |
| Staffing and budget for a spring start | [U] |
| Systems can link a rider's casual trips, campaign exposure and membership purchase | [U] — without it the test cannot measure success |
| Trips carry the publisher's label "casual" or "member" | [E] |
| How that label maps to pass types (single ride, day pass) | [U] |
| The analyst team has seen earlier figures from this data: **how often casual trips fall on weekday daytimes, their seasonal pattern and their busiest stations**. These are what the Who, When and Where rules measure, so **every rule was set by someone who had seen the numbers it tests**; the thresholds were not set blind. The figures seen covered calendar 2024 and 2025: the **whole stability year and December 2025 of the decision year**. **January–November 2026 (11 of the decision year's 12 months) had not been seen** when the rules were set (ASK-06) | Disclosure |

### 5b. Context from the case
- Users are more likely to ride for leisure; about 30% commute daily [E, case brief]. These are shares of **users**, not trips. The Who threshold (30% of casual **trips**) is not derived from this figure [A]. The case was formally read after ASK-03.
- Privacy rules bar the analysts from riders' personal information [E, case brief], so the test (A6) is computed inside Cyclistic's systems by their owners, with approval from the owner of rider data [U]; analysts get group totals only.

### 6. Scope
**In:** how casual and member trips differ; Who / When / Where; test design and the data it needs; **recommended days of the week and times of day for on-site promotion**, supported by the target group's activity (added by Lily in ASK-04; definitions proposed to Lily and accepted before it is analysed, change register #4). **Out:** why riders buy; app, email and paid media; pricing and the offer; staffing and budget.

---

## Appendix — key stakeholders
| Stakeholder | Role in this project | Needs from the analyst team |
|---|---|---|
| Lily Moreno, Director of Marketing | Owns the campaign; accepts the brief, findings and recommendations | Three clear recommendations, the evidence, the test, what she must secure |
| Executive team | Approves the marketing programme | Clear findings, credible visuals, honest limits, a specific ask |
| Campaign team | Planning update on Monday; findings and draft recommendations after Analyse is accepted; runs station promotion [A, provisional] | Who, when, where, in plain words |
| Channel team | Confirms app, email and paid-media access | What the data says about places and times only |
| Cyclistic marketing analytics team (analyst team) | Produces the analysis | Agreed rules before any query |
| Owners of membership and trip systems [U; Lily will secure named owners] | Would build the tracking and compute the test's rider-level rates | A precise list of what must be linked; group totals only to the analysts |
| Owner of rider-data privacy [U; Lily will secure a named owner] | Approves using rider-level data for the test | What is linked, why, and that analysts see totals only |

## Appendix — SMART check of the three questions (course 2)
| Question | Specific | Measurable | Action-oriented | Relevant | Time-bound |
|---|---|---|---|---|---|
| **Who:** what share of casual trips are everyday-style, and is it at least 30%? | One defined trip group | A share of casual trips | Picks the first audience | Lily's starting belief | Decision year; stability year for stability |
| **When:** what is the ratio of the target group's March–May trips to its June–August trips? Then apply the 50% rule | One group, two seasons | A ratio | Picks spring or summer | Lily's launch preference | Decision year; stability year for stability |
| **Where:** which stations hold the target group's most trips in both years (or areas, if station coverage is too low: A5)? | Named stations or areas | Ranks by trips starting or ending there | Up to 10 campaign locations (Lily's capacity), or fewer under A7 option 2 | Lily needs places to reach riders | Decision-year top 10, stability-year top 20 |

## Appendix — scope of work: deliverables, milestones, reports
| # | Deliverable | Stage | Planned effort (plan §13) |
|---|---|---|---|
| 1 | Stakeholder brief, accepted | Ask | 1 session |
| 2 | Data source record, including the 11 new monthly files (ASK-06) | Prepare | 1 session + about 2 for the new files |
| 3 | Cleaning audit | Process | 1 session |
| 4 | Findings accepted by Lily; draft recommendations | Analyse | 2 sessions |
| 5 | Report, deck, dashboard, accepted by Lily and the executives | Share | 2–3 sessions |
| 6 | Final recommendations, with the tracking and approvals needed before launch | Act | 1 session |

**No calendar dates.** The analyst team cannot commit to dates yet, so milestones are in sequence only. **The Monday campaign-team brief cannot be promised**: three stages (Prepare, Process, Analyse; 4 sessions) come before it. Moving to the latest 12 months (ASK-06) adds about **two working sessions** of data preparation; Monday stays a planning update, and the campaign team is told the extra work makes the recommendations more current. Lily's decision (ASK-04): Monday is a planning update; findings and draft recommendations follow after Analyse is accepted; no launch date promised; timing risks reported at each stage.
**Reports:** at the end of each stage Lily receives a short status note (what was delivered, what's next, any risk to timing); every stage has its own record in the project files.

## Appendix — exact rule calculations
*All thresholds in this appendix are analyst proposals [A], each with its reason.*

**A1 Cleaning band.** R = decision-year casual trips removed by data-quality rules in Process (scope exclusions such as vehicle type not counted); C = decision-year casual trips kept. Band B = 100 × R ÷ (C + R) percentage points: the most the share could move if all or none of the removed trips were everyday-style. Computed before the share. **Close call** if |share − 30| ≤ max(B, 3). *Reason for the 3-point minimum [A]:* a gap smaller than 3 points of casual trips would not change how a campaign team sees the size of the audience, so it is treated as too close to call even if cleaning removed little.

**A2 Round-trip sensitivity.** Denominator: decision-year casual trips with both start and end station recorded. Numerator: those trips that are everyday-style **and** end at a different station. **Close call** if this share and the main share fall on opposite sides of 30%. *Reason [A]:* a trip that ends where it started is often a ride for its own sake, so the share is also shown without them; round trips can't be identified for trips missing a station, so this is a check, not the definition.

**A3 When.** Ratio = target group's decision-year trips starting March–May ÷ those starting June–August (Chicago time). ≥ 0.50 → spring. Same ratio for the stability year; if it is on the other side, close call; the decision year decides.

**A4 Where.** For each station: target-group trips starting or ending there (a trip that starts and ends at the same station counts once), ranked separately for the decision year and the stability year; equal counts share a rank. Recommend: decision-year rank ≤ 10 and stability-year rank ≤ 20, **at most 10 stations**. *Reason for top 20 in stability-year [A]:* stations swap places from year to year; requiring the same top 10 would drop stations that are consistently busy but moved a few places, while top 20 still drops one-year spikes. If a tie would take the list past 10, the tied stations are ordered by their stability-year rank, then by name, and the list stops at 10; stations cut by the tie are reported. A station with no stability-year trips under that name is reported as "stability not testable", not recommended.

**A5 Coverage fallback.** If under 60% of the target group's decision-year trips have a recorded start station, use **areas** instead (*reason for 60% [A]:* below that, more than 40% of the group's trips would have no station, so a station list would rest on too little of the group to be a fair basis for choosing places; the cutoff is a business judgement, not the point where most trips are lost): grid cells of start coordinates rounded to 0.01° latitude and longitude (about 1.1 km × 0.8 km), with the same rank rule as A4 (*reason for 0.01° [A]:* about the walking catchment of a few stations, small enough to place signage). If under 95% have start coordinates as well (*reason for 95% [A]:* areas are only worth using if they cover nearly all trips; otherwise they would bring back the gap they replace), Where is reported as **not answerable from trip data**, and choosing locations is handed to Lily's team.

**A6 Test.**
- *Assignment:* see **A7** (design options for Lily; to be confirmed in ASK-04).
- *Windows [A]:* the 8 weeks before a period long enough to include riders who ride a few times a month, short enough to reflect the current season; 30 days after the campaign because a rider may decide some time after seeing it.
- *Two periods of equal length:* **measurement period** M = launch to 30 days after the campaign ends; **baseline period** P = the same length, ending the day before launch.
- *Eligible riders, for each period:* casual riders with at least one trip at an assigned station in the 8 weeks before the period starts.
- *A rider's group:* the group (campaign or comparison) of the assigned stations where they made most of those trips; riders split evenly are excluded and their number is reported.
- *Conversion rate, per group and period:* eligible riders who buy a membership within the period ÷ eligible riders.
- *Effect:* (campaign rate − comparison rate) in M, minus (campaign rate − comparison rate) in P. **Additional conversions** = effect × eligible campaign-group riders in M.
- *Tracking needed [U]:* rider account on every trip; membership purchase date and account; each station's group and campaign dates; the date a rider was first exposed (first trip at a campaign station after launch). Promo codes alone don't show that the campaign caused a purchase.
- *Who computes it:* the system owners, inside Cyclistic's systems; the analyst team receives only the group totals (eligible riders and conversions per group and period, and the number of evenly split riders excluded).


**A7 Test design — decided by Lily in ASK-04: Option 2.** The options were framed as *placement at busy stations first* versus *stronger evaluation first*; trip activity at a station shows where riders are, not how many a campaign would reach.
- **Option 1 — placement at busy stations first:** every Where station (up to 10) gets the campaign; comparison stations are quieter by design, so the evaluation is weaker.
- **Option 2 — stronger evaluation first (chosen):** stations from a wider pool of busy, stable stations are paired, and in each pair the campaign station is chosen by **random draw**, recorded before launch. About half of the top stations become comparison stations. **Authorised exception (Lily):** campaign stations may come from outside the Where shortlist and some shortlisted stations will receive no campaign; the Where ranking remains the descriptive shortlist. Random assignment improves the comparison but does not guarantee that spillover or other biases disappear.

**Deferred to Stage 6 (Act), change register #3:** the exact pairing method for the chosen option: how pairs are formed and in what order, ties, unmatched stations, the pool size, the area definition and a minimum distance between paired stations (spillover of signage), and the pre-launch window. Each threshold will carry a reason [A].

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
