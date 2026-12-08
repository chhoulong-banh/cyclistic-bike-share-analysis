**Status: Draft — reopened 2026-12-09** · accepted by simulated Lily (GPT) in round 1 (ASK-03); course and case items added and layout changed to a one-page summary for her confirmation (round 2). **Decision rules unchanged and still frozen.** · Senior Data Analyst (Claude).

# Stakeholder brief — Lily Moreno's first conversion campaign

Tags: [E] evidence · [A] assumption or analyst proposal · [U] unknown. Page 1 is the summary; everything else is in the appendices, with nothing cut.

## Summary (page 1)
**Business task.** Identify how casual trips and annual-member trips differ in 2025 (2024 as a stability check), so that Lily Moreno can choose who to target first, when to launch and where to reach riders for Cyclistic's first casual-to-member conversion campaign, and how to test whether it works.

**Decision rules** (fixed before analysis, but **not set blind**: the team saw earlier figures from this data, appendix §5; thresholds are analyst proposals [A]; trip patterns, not people [E]; 2025 decides, 2024 checks stability):
- **Who:** if *everyday-style* trips (weekday, starting 06:00–19:59, 30 minutes or less) are below **30%** of casual trips, target *leisure-style* trips instead. Close calls reported.
- **When:** launch in **spring** if the target group's March–May trips are at least **50%** of its June–August trips; otherwise **summer**.
- **Where:** up to **10** stations in the target group's 2025 top 10 that are also in its 2024 top 20; areas if station coverage is too low.

**Test:** campaign stations vs matched stations without the campaign; success = the difference in the share of eligible casual riders who buy a membership, adjusted for the difference before launch.

**Unknowns that could stop the test** [U]:
1. Whether Cyclistic's systems can link a rider's casual trips, exposure and membership purchase.
2. Approval from the owner of rider data to use it (analysts see group totals only).
3. Staffing and budget for a spring start (if missing: summer launch).

(Full list of assumptions and unknowns: appendix §5.)

**Timing:** milestones are in sequence, without dates; the Monday campaign-team brief can't be promised (appendix: scope of work).

---

## Appendix — full brief

### 1. Business task
**Identify how casual trips and annual-member trips differ in 2025 (with 2024 as a stability check), so that Lily Moreno can choose who to target first, when to launch and where to reach riders for Cyclistic's first casual-to-member conversion campaign, and how to test whether it works.**

Problem type: **finding patterns** and **categorising things** (everyday-style vs leisure-style trips); not prediction, since conversion is left to the test.

**Key stakeholders** (appendix): Lily (decides), executives (approve), campaign and channel teams, system and rider-data owners [U] (test tracking).

### 2. Definitions
- **Everyday-style casual trip** — Lily's description: *short trips during the working week to get somewhere (work, errands, appointments)*. **Analyst proposal [A]** for the data: weekday (Mon–Fri), starting 06:00–19:59, lasting 30 minutes or less. Hours cover the working day, not only commuting; 30 minutes marks getting somewhere, not a ride for its own sake.
- **Leisure-style casual trip** — every other casual trip.
- These are **trip patterns, not people** [E: the data has a trip key, no rider identifier]. They don't show whether a rider is local or a visitor, and no one is excluded by location.

### 3. Starting belief and decision rules (fixed before analysis)
Lily's starting belief: everyday-style trips are the first audience. Alternative: leisure-style trips. All thresholds below are **analyst proposals [A]**; Lily set none of them.

| | Rule (2025 decides; 2024 checks stability) | Business reason |
|---|---|---|
| **Who** | Everyday-style share of casual trips **below 30%** → leisure-style trips become the first audience. Close calls reported (A1, A2) | At about 1 in 3 casual trips the pattern is a common way casual riders use the bikes, so station promotion would meet it often [A]. A trip share is not a count of potential customers [E]; the test decides whether the group converts |
| **When** | Target group's March–May trips **at least 50%** of its June–August trips → **spring**; otherwise **summer** (A3) | Lily starts early only with enough target activity for a useful test. Half the summer level is proposed as "enough" [A] |
| **Where** | Up to **10** stations in the target group's 2025 top 10 that are also in its 2024 top 20; fewer is fine (A4–A5) | Lily's team can cover about 10 locations [A, provisional]. Two-year stability keeps one-year spikes out of a weeks-long test |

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
| The analyst team has seen earlier figures from this data, so the thresholds were **not set blind** | Disclosure |

### 5b. Context from the case
- Users are more likely to ride for leisure; about 30% commute daily [E, case brief]. These are shares of **users**, not trips. The Who threshold (30% of casual **trips**) is not derived from this figure [A]. The case was formally read after ASK-03.
- Privacy rules bar the analysts from riders' personal information [E, case brief], so the test (A6) is computed inside Cyclistic's systems by their owners, with approval from the owner of rider data [U]; analysts get group totals only.

### 6. Scope
**In:** how casual and member trips differ; Who / When / Where; test design and the data it needs. **Out:** why riders buy; app, email and paid media; pricing and the offer; staffing and budget.

---

## Appendix — key stakeholders
| Stakeholder | Role in this project | Needs from the analyst team |
|---|---|---|
| Lily Moreno, Director of Marketing | Owns the campaign; accepts the brief, findings and recommendations | Three clear recommendations, the evidence, the test, what she must secure |
| Executive team | Approves the marketing programme | Clear findings, credible visuals, honest limits, a specific ask |
| Campaign team | Briefed when the draft recommendations are ready (timing: ASK-04); runs station promotion [A, provisional] | Who, when, where, in plain words |
| Channel team | Confirms app, email and paid-media access | What the data says about places and times only |
| Cyclistic marketing analytics team (analyst team) | Produces the analysis | Agreed rules before any query |
| Owners of membership and trip systems [U, to be named by Lily] | Would build the tracking and compute the test's rider-level rates | A precise list of what must be linked; group totals only to the analysts |
| Owner of rider-data privacy [U, to be named by Lily] | Approves using rider-level data for the test | What is linked, why, and that analysts see totals only |

## Appendix — SMART check of the three questions (course 2)
| Question | Specific | Measurable | Action-oriented | Relevant | Time-bound |
|---|---|---|---|---|---|
| **Who:** what share of casual trips are everyday-style, and is it at least 30%? | One defined trip group | A share of casual trips | Picks the first audience | Lily's starting belief | 2025; 2024 for stability |
| **When:** what is the ratio of the target group's March–May trips to its June–August trips? Then apply the 50% rule | One group, two seasons | A ratio | Picks spring or summer | Lily's launch preference | 2025; 2024 for stability |
| **Where:** which stations hold the target group's most trips in both years (or areas, if station coverage is too low: A5)? | Named stations or areas | Ranks by trips starting or ending there | Up to 10 campaign locations (Lily's capacity) | Lily needs places to reach riders | 2025 top 10, 2024 top 20 |

## Appendix — scope of work: deliverables, milestones, reports
| # | Deliverable | Stage | Planned effort (plan §13) |
|---|---|---|---|
| 1 | Stakeholder brief, accepted | Ask | 1 session |
| 2 | Data source record | Prepare | 1 session |
| 3 | Cleaning audit | Process | 1 session |
| 4 | Findings accepted by Lily; draft recommendations | Analyse | 2 sessions |
| 5 | Report, deck, dashboard, accepted by Lily and the executives | Share | 2–3 sessions |
| 6 | Final recommendations, with the tracking and approvals needed before launch | Act | 1 session |

**No calendar dates.** The project owner, who runs every step, cannot commit to dates, so milestones are in sequence only. **The Monday campaign-team brief cannot be promised**: three stages (Prepare, Process, Analyse; 4 sessions) come before it. Lily decides what to tell her campaign team (asked in ASK-04).
**Reports:** at the end of each stage Lily receives a short status note (what was delivered, what's next, any risk to timing); every stage has its own record in the project files.

## Appendix — exact rule calculations
**A1 Cleaning band.** R = 2025 casual trips removed by data-quality rules in Process (scope exclusions such as vehicle type not counted); C = 2025 casual trips kept. Band B = 100 × R ÷ (C + R) percentage points: the most the share could move if all or none of the removed trips were everyday-style. Computed before the share. **Close call** if |share − 30| ≤ max(B, 3).

**A2 Round-trip sensitivity.** Denominator: 2025 casual trips with both start and end station recorded. Numerator: those trips that are everyday-style **and** end at a different station. **Close call** if this share and the main share fall on opposite sides of 30%.

**A3 When.** Ratio = target group's 2025 trips starting March–May ÷ those starting June–August (Chicago time). ≥ 0.50 → spring. Same ratio for 2024; if 2024 is on the other side, close call; 2025 decides.

**A4 Where.** For each station: target-group trips starting or ending there (a trip that starts and ends at the same station counts once), ranked separately for 2025 and 2024; equal counts share a rank. Recommend: 2025 rank ≤ 10 and 2024 rank ≤ 20, **at most 10 stations**. If a tie would take the list past 10, the tied stations are ordered by their 2024 rank, then by name, and the list stops at 10; stations cut by the tie are reported. A station with no 2024 trips under that name is reported as "stability not testable", not recommended.

**A5 Coverage fallback.** If under 60% of the target group's 2025 trips have a recorded start station, use **areas** instead: grid cells of start coordinates rounded to 0.01° latitude and longitude (about 1.1 km × 0.8 km), with the same rank rule as A4. If under 95% have start coordinates as well, Where is reported as **not answerable from trip data**, and choosing locations is handed to Lily's team.

**A6 Test.**
- *Assignment:* before launch, stations are paired on the target group's trips in the 8 weeks before launch and on area; one of each pair is chosen for the campaign; the assignment is recorded.
- *Two periods of equal length:* **measurement period** M = launch to 30 days after the campaign ends; **baseline period** P = the same length, ending the day before launch.
- *Eligible riders, for each period:* casual riders with at least one trip at an assigned station in the 8 weeks before the period starts.
- *A rider's group:* the group (campaign or comparison) of the assigned stations where they made most of those trips; riders split evenly are excluded and their number is reported.
- *Conversion rate, per group and period:* eligible riders who buy a membership within the period ÷ eligible riders.
- *Effect:* (campaign rate − comparison rate) in M, minus (campaign rate − comparison rate) in P.
- *Tracking needed [U]:* rider account on every trip; membership purchase date and account; each station's group and campaign dates; the date a rider was first exposed (first trip at a campaign station after launch). Promo codes alone don't show that the campaign caused a purchase.
- *Who computes it:* the system owners, inside Cyclistic's systems; the analyst team receives only the group totals (eligible riders and conversions per group and period, and the number of evenly split riders excluded).

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
