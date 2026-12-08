# Stakeholder brief — Lily Moreno's first conversion campaign

**Status: Draft (2026-12-09)** · Senior Data Analyst (Claude) · Stage 1 Ask, step 1.4 · from `ASK-01` and `ASK-02 reply` · not yet checked by QA or reviewed by Lily.
Tags: [E] evidence · [A] assumption · [U] unknown.

## 1. The decision
Lily Moreno must brief her campaign team on Monday on the first campaign to convert casual riders into annual members: **who** to target first, **when** to launch, **where** to reach them, and **how to test it and judge success**. Executives review the final proposal.

## 2. What a useful answer looks like
| Question | Useful answer | Not useful |
|---|---|---|
| Who | One named group of casual trips, its share, and how it differs from member trips | "Casual riders differ from members" with no group chosen |
| When | Spring or summer, with the activity pattern behind it | A monthly chart with no choice |
| Where | A shortlist of up to 10 stations that hold up across two years | A long ranked list |
| Test | Campaign stations vs comparable stations, same period, with the success measure and the tracking it needs | "Track promo codes" |

## 3. Definitions (from Lily's description of the rider)
- **Everyday-style casual trip** [A]: a short trip during the working week to get somewhere (work, errands, appointments). In trip data: **weekday (Mon–Fri) and starts 06:00–19:59 and lasts 30 minutes or less**.
  - *Why these limits:* 06:00–19:59 covers the working day including errands and appointments, not only commuting hours; 30 minutes is a "getting somewhere" trip rather than a ride for its own sake.
  - *Why not "different end station":* about a third of e-bike trips have no recorded station [E, raw check R8], so a round-trip test would classify those trips differently. Round trips are used only as a sensitivity check on trips with both stations.
- **Leisure-style casual trip:** every other casual trip.
- These are **trip patterns, not people** [E]. They say nothing about whether a rider is local, a visitor or likely to buy; no one is excluded by location.

## 4. Starting belief and decision rules (fixed before analysis)
**Starting belief (Lily's, `ASK-01`):** casual riders whose trips resemble member trips are a promising first audience. **Alternative:** leisure-style trips, if the evidence points there.

| | Rule (2025 decides; 2024 checks stability) | Business reason |
|---|---|---|
| **Who** | If everyday-style trips are **below 30%** of casual trips, recommend leisure-style trips as the first audience. **Close call** if the share is within the cleaning band (the most that cleaning removals could shift it, computed before the share) or if the round-trip sensitivity lands on the other side of 30%; close calls are reported with both figures | At 30%, about 1 in 3 casual trips, this pattern is a mainstream way casual riders use the bikes, not a niche, so station-based promotion would meet it often enough to be worth a first test. A trip share is not a count of potential customers [A], so the test (§5) decides whether the group converts |
| **When** | **Spring launch** if the target group's March–May trips are **at least 50%** of its June–August trips; otherwise **summer**. If 2024 gives the other answer, it is a close call | Lily prefers starting early only if there is enough target activity to make the test useful. At half the summer level, a spring test would see enough target riders at the stations; below that, a summer start gives the test a fair chance |
| **Where** | Up to **10** stations: the target group's top stations by trips starting or ending there in 2025 that are also in its **2024 top 20**. Fewer is fine. If under 60% of the target group's trips have a recorded start station, recommend areas instead (only if ≥ 95% have start coordinates) | Lily's team can cover about 10 locations [A, provisional]. Requiring a place in both years keeps one-year spikes out of a test that will run for weeks |

## 5. Test and success measure (to be completed with the recommendations)
- **Design:** campaign stations vs comparable stations without the campaign, matched on target-group activity and area, over the same period.
- **Success measure:** additional casual → member conversions attributable to the campaign (campaign stations minus comparison stations).
- **Tracking needed** [U]: rider account linked across casual trips and the membership purchase; the station where the rider was exposed; purchase date. Promo codes alone don't show that the campaign caused a purchase.

## 6. Scope
**In:** how casual and member trips differ; Who / When / Where; the test design and the data it needs. 2025 trips, with 2024 for stability.
**Out (handed to others):** why riders buy (Q2); app, email and paid media (channel team); pricing and the offer; staffing and budget; proving conversion before the test.

## 7. Assumptions and unknowns Lily should see now
| Item | Type | Effect |
|---|---|---|
| Station signage and on-site promotion are available | [A] provisional | Shapes Where |
| About 10 locations can be covered | [A] provisional | Caps the shortlist |
| Staffing and budget for a spring start | [U] | Could move When regardless of the data |
| Systems can link casual use, exposure and purchase | [U] | Without it, the test can't measure success |
| "Casual" means trips labelled casual by the publisher, not a confirmed pass type | [U] | Interpretation only |
| The analyst team has seen earlier figures from this data, so these thresholds were **not set blind** | Disclosure | Lily should weigh this before accepting them |

## 8. What we will deliver
Analyse: results with these rules applied and a comparison with member trips. Act: three recommendations, each with the evidence, the test, the success measure, limits, and what we need from Lily. Share: report, deck and dashboard for the campaign team and executives (plan §9).

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
