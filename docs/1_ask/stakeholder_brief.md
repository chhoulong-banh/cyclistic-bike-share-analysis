**Status: Accepted by simulated Lily (GPT), 2026-12-09** (ASK-03, round 1) · **scope and decision rules frozen**; changes only by reopening Ask (plan §12) · Senior Data Analyst (Claude).

# Stakeholder brief — Lily Moreno's first conversion campaign

Tags: [E] evidence · [A] assumption or analyst proposal · [U] unknown. Exact rule calculations are in the appendix.

## 1. The decision
Lily Moreno briefs her campaign team on Monday on the first campaign to convert casual riders into annual members: **who** to target, **when** to launch, **where** to reach them, and **how to test it**. Executives review the final proposal.

## 2. Definitions
- **Everyday-style casual trip** — Lily's description: *short trips during the working week to get somewhere (work, errands, appointments)*. **Analyst proposal [A]** for the data: weekday (Mon–Fri), starting 06:00–19:59, lasting 30 minutes or less. The hours cover the working day, not only commuting; 30 minutes marks a trip to get somewhere rather than a ride for its own sake.
- **Leisure-style casual trip** — every other casual trip.
- These are **trip patterns, not people** [E: the data has a trip key, no rider identifier]. They don't show whether a rider is local or a visitor, and no one is excluded by location.

## 3. Starting belief and decision rules (fixed before analysis)
Lily's starting belief: everyday-style trips are the first audience. Alternative: leisure-style trips. All thresholds below are **analyst proposals [A]**; Lily set none of them.

| | Rule (2025 decides; 2024 checks stability) | Business reason |
|---|---|---|
| **Who** | Everyday-style share of casual trips **below 30%** → leisure-style trips become the first audience. Close calls reported (A1, A2) | At about 1 in 3 casual trips the pattern is a common way casual riders use the bikes, so station promotion would meet it often [A]. A trip share is not a count of potential customers [E]; the test decides whether the group converts |
| **When** | Target group's March–May trips **at least 50%** of its June–August trips → **spring**; otherwise **summer** (A3) | Lily starts early only with enough target activity for a useful test. Half the summer level is proposed as "enough" [A] |
| **Where** | Up to **10** stations in the target group's 2025 top 10 that are also in its 2024 top 20; fewer is fine (A4–A5) | Lily's team can cover about 10 locations [A, provisional]. Two-year stability keeps one-year spikes out of a weeks-long test |

## 4. Test and success measure (analyst proposal [A])
Campaign stations compared with matched stations without the campaign, over the same period. Success = the **difference in conversion rate** (casual riders who buy a membership ÷ eligible casual riders), campaign minus comparison, **adjusted for the same difference before launch**. Definitions and tracking needs: A6.

## 5. Assumptions and unknowns
| Item | Type |
|---|---|
| Station signage and on-site promotion are available; about 10 locations can be covered | [A] provisional (Lily) |
| Staffing and budget for a spring start | [U] |
| Systems can link a rider's casual trips, campaign exposure and membership purchase | [U] — without it the test cannot measure success |
| Trips carry the publisher's label "casual" or "member" | [E] |
| How that label maps to pass types (single ride, day pass) | [U] |
| The analyst team has seen earlier figures from this data, so the thresholds were **not set blind** | Disclosure |

## 6. Scope
**In:** how casual and member trips differ; Who / When / Where; test design and the data it needs. **Out:** why riders buy; app, email and paid media; pricing and the offer; staffing and budget.

---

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

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
