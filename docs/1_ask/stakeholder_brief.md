# Stakeholder brief: Lily Moreno's first conversion campaign (Ask · G0)

*G0 round 2, 2026-12-08. Prepared by the analyst team (Claude). **Accepted by simulated Lily (GPT) on 2026-12-08, round 2. Scope and thresholds frozen**; changes only by reopening G0 (plan §8).*

## 1. The decision
Lily Moreno (Director of Marketing) must brief her campaign team on the **first** campaign to convert casual riders into annual members: **who** to target first, **when** to launch, and **where** to reach them.

## 2. Her questions, and what a useful answer looks like
| Question | A useful answer is… | Not a useful answer |
|---|---|---|
| **Who** first? | One named casual group, its size as a share of casual trips, and how it rides differently from members | "Casual riders differ from members" with no group chosen |
| **When** to launch? | Spring or summer, with the seasonal pattern that supports it | A monthly chart with no choice |
| **Where** to reach them? | A short list of stations (or areas) that hold up in both years | A ranked list of 50 stations |

## 3. Definitions (from how a marketer would describe the rider)
- **Everyday-style casual trip:** a trip made to *get somewhere* in the working week. Trip features: **weekday** (Mon–Fri) **and** starts **06:00–19:59** **and** lasts **≤ 30 min**. These three tests use start and end times only, so **every trip is classified the same way**, with or without a recorded station.
- **Leisure-style casual trip:** every other casual trip (weekends, late evening, rides over 30 min).
- **Round trips** (same start and end station) can only be identified where both stations are recorded (about 68% of 2025 casual trips). They are therefore **not part of the definition**; they are used only in a sensitivity check (§4, Who).
- This is a **proxy** from trip patterns, not riders or trip purpose. Validating it with app or survey data is handed to Lily's team.

## 4. Main bet and decision rules (fixed at G0, before any analysis query)
**Main bet:** everyday-style casual trips, spring launch, at the stations where those trips concentrate. **Switch:** leisure-style trips, launch season by the same When rule.

| | Rule (2025 decides; 2024 for stability) | Business reason |
|---|---|---|
| **Who** | If everyday-style trips are **below 30%** of casual trips → target leisure-style trips. **Close call** if the share falls inside the cleaning band (below) **or** the round-trip sensitivity (everyday share among trips with both stations, round trips moved to leisure) lands on the other side of 30%. A close call is reported to Lily with both figures; the 30% rule still decides | Everyday-style trips follow the weekday, short-trip pattern that membership is built for, so they are a natural first audience. That is a fit with the product, **not evidence that these riders repeat or will convert**. Under about 1 in 3 casual trips, the audience is too small to carry a first campaign |
| **Cleaning band** | Worst-case shift of the 2025 everyday share from trips removed by C2, C3 and C8: if **all** removed casual trips had been everyday-style, or **none** had. Computed before the share itself. Band = the larger of that bound and 3 points | Scooters (C1) are out of scope by decision, not a data error, so they are not in the bound. From all-years totals, the bound is about 3.7 points; the 2025 value is computed in Analyse |
| **When** | **Spring launch** if the target group's **Mar–May trips are at least 50% of its Jun–Aug trips** (2025). Otherwise **summer**. Close call if 2024 gives the other answer | A spring launch has to reach riders who are already riding. At half the summer level or more, there is enough spring activity to reach, and the campaign builds before the peak. Below that, spring spend reaches too few riders |
| **Where** | **Top 10** stations by the target group's trip starts + ends in 2025 that are also in the **2024 top 20** (ranks, not counts, because the e-bike share changed between years). Others are reported, not recommended. **Area fallback** only if less than 60% of the target group's trips have a start station, **and** only if at least 95% of those trips have start coordinates (areas = about 1 km grid squares from start coordinates); otherwise Where is reported as not answerable at that level | 10 is about what one campaign team can staff or post at for a launch. The top-20 cushion allows normal rank movement but drops one-year spikes. Areas need their own coverage evidence, so the fallback carries its own test |

**Disclosure on the When threshold:** the G0 check (Q1) printed casual trips per file month, so the analyst team had seen the overall casual seasonal pattern (not split by trip style) before setting the 50% figure. The rule is applied only to the split groups, which no query has computed yet.

## 5. Scope
**In:** Q1 (how casual and member trips differ) and what it means for Who/When/Where; 2025 trips, 2024 for stability. **Out (handed to Lily's team):** why riders would buy (Q2); digital and app channels (Q3); pricing and the savings message; seasonal plan design; proving the campaign will convert; rider-level counts (the data has trips, not riders).

## 6. Done-definitions
G1: Who/When/Where with these rules applied, three recommendations, each with its limit sized to its effect. G2: report (≤ 2 pages, recommendations first), deck (≤ 8 main slides), dashboard (1–2 pages). Full list: `docs/project/plan.md` §6.

## 7. Limits Lily should know now
Trips, not riders. "Casual" means trips labelled casual; the publisher does not map the label to its pass types. Data checked read-only on 2026-12-08: all counts matched. About 80% of 2025 casual trips have a start station, so **Where** covers trips with stations (coverage stated with every station result).

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work and publishing by the project owner.*
