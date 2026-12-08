# Stakeholder brief: Lily Moreno's first conversion campaign (Ask · G0)

*Draft for G0, 2026-12-08. Prepared by the analyst team (Claude). Status: in review; becomes frozen when accepted by simulated Lily (GPT).*

## 1. The decision
Lily Moreno (Director of Marketing) must brief her campaign team on the **first** campaign to convert casual riders into annual members: **who** to target first, **when** to launch, and **where** to reach them.

## 2. Her questions, and what a useful answer looks like
| Question | A useful answer is… | Not a useful answer |
|---|---|---|
| **Who** first? | One named casual group, its size as a share of casual trips, and how it rides differently from members | "Casual riders differ from members" with no group chosen |
| **When** to launch? | Spring or summer, with the seasonal pattern that supports it | A monthly chart with no choice |
| **Where** to reach them? | A short list of stations (or areas) that hold up in both years | A ranked list of 50 stations |

## 3. Definitions (from how a marketer would describe the rider)
- **Everyday-style casual trip:** a trip someone makes to *get somewhere* as part of their week. Trip features: **weekday** (Mon–Fri) **and** starts **06:00–19:59** **and** lasts **≤ 30 min** **and** is **not a round trip** (start station ≠ end station, tested only where both stations are recorded).
- **Leisure-style casual trip:** every other casual trip (weekends, late evening, long rides, round trips).
- This is a **proxy** from trip features, not a survey of purpose. Validating it with app or survey data is handed to Lily's team.

## 4. Main bet and decision rule (thresholds fixed now, before any analysis query)
**Main bet:** target everyday-style casual riders, launch in **spring**, at the stations where their trips concentrate. **Switch:** leisure riders, summer launch.

| | Rule (2025 data; 2024 for stability) | Business reason |
|---|---|---|
| **Who** | If everyday-style trips are **below 30%** of casual trips → target leisure riders | An everyday rider repeats trips every week, so the group is worth targeting first even as a minority, but under about 1 in 3 casual trips it is too small to carry a first campaign. **Within 3 points of 30%** = close call, reported to Lily as such (cleaning removed 5.7% of casual trips; see cleaning audit) |
| **When** | If the everyday-style group's **summer share** (Jun–Aug trips ÷ year) is **within 5 points of** (or above) the leisure group's → summer launch; otherwise spring | A spring launch only pays off if everyday riders are active before the summer peak. A gap under 5 points gives no early-season audience advantage. If 2024 points the other way, it is reported as a close call; 2025 decides |
| **Where** | Recommend the **top 10** stations by target-group trip starts + ends in 2025 that are also in the **2024 top 20**; others reported, not recommended. If fewer than **60%** of the target group's trips have a recorded station, recommend at area level instead | 10 is about what one campaign team can staff or post at for a launch. A top-20 cushion in 2024 allows normal rank movement but drops one-year spikes |

## 5. Scope
**In:** Q1 (how casual and member trips differ) and what it means for Who/When/Where; 2025 trips, 2024 for stability. **Out (handed to Lily's team):** why riders would buy (Q2); digital and app channels (Q3); pricing and the savings message; seasonal plan design; proving the campaign will convert; rider-level counts (the data has trips, not riders).

## 6. Done-definitions
G1: Who/When/Where with these rules applied, three recommendations, each with its limit sized to its effect. G2: report (≤ 2 pages, recommendations first), deck (≤ 8 main slides), dashboard (1–2 pages). Full list: `docs/project/plan.md` §6.

## 7. Limits Lily should know now
Trips, not riders. "Casual" means trips labelled casual; the publisher does not map the label to its pass types. Roughly a third of e-bike trips have no station, so **Where** covers trips with stations only (coverage stated with every station result).

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work and publishing by the project owner.*
