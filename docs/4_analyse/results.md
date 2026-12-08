# Results: Who, When, Where (Analyse · G1)

*Newly computed 2026-12-08. Script `scripts/05_g1_who_when_where.sql` (read-only, owner run); output `exports/05_g1_who_when_where.txt`. Rules applied exactly as frozen in `docs/1_ask/stakeholder_brief.md` (accepted by simulated Lily, GPT, at G0). Figures are trips, not riders.*

## Checks on the output
| Check | Result |
|---|---|
| Casual and member trips per year = G0 baseline (Q8) | ✅ 1,998,645 / 1,915,756 casual; 3,585,096 / 3,484,067 member |
| Removed casual trips (C2+C3+C8), both years = cleaning log | ✅ 67,835 + 83,704 = 151,539 = 132 + 151,393 + 14 |
| Everyday + leisure = casual, each year | ✅ 2025: 838,020 + 1,077,736 = 1,915,756 |

## Who: everyday-style casual trips → **main target confirmed (not a close call)**
| | 2024 | 2025 |
|---|---:|---:|
| Everyday-style share of casual trips | 42.7% | **43.7%** (838,020 trips) |
| Round-trip sensitivity (trips with both stations; round trips → leisure) | 39.6% | 40.6% |
| Cleaning band (worst case) | 3.3 pts | 4.2 pts |
| *Context: same pattern among member trips* | 62.4% | 63.3% |

Rule: below 30% → leisure. 43.7% is 13.7 points above; the close-call zone is 25.8–34.2%. The sensitivity (40.6%) is on the same side. **Main target: everyday-style casual trips.**

## When: **summer launch, close call**
Spring (Mar–May) trips as % of summer (Jun–Aug) trips:
| Group | 2024 | 2025 |
|---|---:|---:|
| **Casual everyday-style (target)** | 50.0% (50.03%) | **46.0%** |
| Casual leisure-style | 45.8% | 35.9% |
| *Member (context)* | 68.7% | 62.3% |

Rule: spring if ≥ 50% in 2025. 46.0% → **summer**. 2024 sits exactly at the line (50.03%) and gives the other answer → **close call**, decided by 2025 as the rule says. The main bet's spring launch is **not** supported. Everyday-style trips do pick up earlier than leisure-style trips (46% vs 36%), but not enough to clear the rule.

## Where: **9 stations recommended, 1 reported**
Station coverage of target-group trips: 79.8% have a start station (2025); above the 60% rule, so station level. Start coordinates 100%.

| 2025 rank | Station | Starts + ends 2025 | 2024 rank | Status |
|---:|---|---:|---:|---|
| 1 | DuSable Lake Shore Dr & Monroe St | 18,007 | 2 | recommend |
| 2 | Navy Pier | 16,623 | — | **stability not testable** (name absent in 2024 data) |
| 3 | Streeter Dr & Grand Ave | 15,030 | 1 | recommend |
| 4 | Michigan Ave & Oak St | 13,500 | 4 | recommend |
| 5 | DuSable Lake Shore Dr & North Blvd | 13,432 | 3 | recommend |
| 6 | Millennium Park | 11,999 | 6 | recommend |
| 7 | Shedd Aquarium | 11,611 | 5 | recommend |
| 8 | Theater on the Lake | 10,668 | 9 | recommend |
| 9 | Kingsbury St & Kinzie St | 10,588 | 7 | recommend |
| 10 | Canal St & Madison St | 9,560 | 14 | recommend |

Ranks 11–20 (context): Dusable Harbor, Clinton St & Washington Blvd, Clinton St & Madison St, Clark St & Elm St, Wells St & Concord Ln, Wells St & Elm St, Wells St & Huron St, Michigan Ave & Washington St, Clinton St & Jackson Blvd, Wabash Ave & Grand Ave.

## Q1: how everyday-style casual trips differ from member trips (2025)
*Script `scripts/06_g1_member_comparison.sql`, output `exports/06_g1_member_comparison.txt`. Trip counts match script 05.*

| | Casual everyday-style | Casual leisure-style | Members, all | Members, same pattern |
|---|---:|---:|---:|---:|
| Trips | 838,020 | 1,077,736 | 3,484,067 | 2,206,626 |
| Median length (min) | 9.6 | 15.0 | 8.7 | 8.2 |
| Weekday commute windows (07–09, 16–18) | 35.5% | 3.3% | 28.3% | 42.6% |
| of which morning (07–09) | 10.2% | 0.5% | 11.6% | 17.7% |
| E-bike | 70.5% | 60.9% | 63.4% | 64.0% |
| Round trips (trips with both stations) | 5.0% | 10.5% | 2.2% | 1.4% |

**Reading:** everyday-style casual trips are close to member trips in length and time of day, much closer than leisure-style trips are. Three differences remain, each shown against all member trips and against member trips with the same pattern: **fewer morning-commute trips** (10% vs 12% all, 18% same pattern), **more round trips** (5.0% vs 2.2% all, 1.4% same pattern), and **more e-bike trips** (71% vs 63% all, 64% same pattern).

**Stations:** the members' top 10 are all downtown (River North, West Loop, Loop). 9 of the 10 rank in the everyday-style casual top 24, but the casual group's own top stations are lakefront sites. Two stations sit high on both lists: **Kingsbury St & Kinzie St** (members #1, target #9) and **Canal St & Madison St** (members #4, target #10).

## Material findings for the gate
1. **The target's top stations are mostly lakefront visitor spots.** 7 of the 9 recommended stations are also in the leisure-style top 10; only Kingsbury & Kinzie and Canal & Madison are distinct, and those two are members' #1 and #4 stations. So the everyday-style proxy includes many short weekday daytime rides at visitor spots; it is not a pure "commuter" group. The rules stand; the label and the recommendation must say this.
2. **The 9 stations are a small slice.** They hold 114,395 of the target group's 1,676,040 trip starts and ends (838,020 trips × 2, including ends with no recorded station): about 7%. This measures recorded trip activity at those sites only; it says nothing about campaign visibility or how many riders a campaign would reach.
3. **When is a close call** (2024 at the line, 2025 below it).
4. Navy Pier: high in both groups in 2025 but not testable for stability; reported, not recommended.

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
