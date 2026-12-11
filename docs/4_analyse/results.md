**Status: Accepted by simulated Lily (GPT), 2026-12-10** (ANALYSE-03, round 2) · Senior Data Analyst (Claude)

# Results — how casual and member trips differ, and what it means for the first campaign

Tags: [E] evidence (source: `exports/<file>` query) · [A] assumption · [U] unknown. All figures are **valid bike trips** in `analysis.trips` (10,982,861 trips, 2024–2025, Chicago local time) [E, 10 D4]. "Casual" and "member" are the publisher's trip labels; counts are trips, not riders.

## Summary (for Lily)
| Decision | Rule (frozen at Ask / ANALYSE-01) | Result 2025 | 2024 check | Answer |
|---|---|---|---|---|
| **Who** | Everyday-style share of casual trips ≥ 30% → everyday-style | **43.74%** | 42.73% | **Everyday-style trips**; not a close call |
| **When** | March–May ÷ June–August ≥ 0.50 → spring | **0.460** | 0.5003 | **Summer**; **close call** (2024 on the other side) |
| **Where** | 2025 top 10 corners also in 2024 top 20, at most 10 | 10 corners pass | all within 2024 top 14 | **10 corners**; 7 are lakefront or visitor sites [A] |
| **Days and times** | Up to 5 slots, 2025 top 5 also in 2024 top 10; if they hold < 2 × an even spread, timing is the team's choice | 5 slots: 34.54% average corner share (cutoff 40%) | ranks 1–5 | **Below the planning cutoff → the campaign team chooses the timing.** Busiest stable slots, as a starting point: Mon, Wed, Thu, Fri 15:00–18:00 and Fri 12:00–15:00 |

## 1. Who — the target group
- **Everyday-style trips** (weekday, starting 06:00–19:59, 30 minutes or less) are **43.74%** of 2025 trips labelled casual: 837,991 of 1,915,675 [E, 11 W1]. The rule's threshold is 30% → **target group: everyday-style trips** [E, 11 W2].
- **Close-call checks:** cleaning band B = 4.19 points (fixed before the share, cleaning audit §4), so a close call needs the share within 4.19 points of 30; it is 13.74 points away → not a close call [E, 11 W2]. Without round trips (A2): 40.57% of casual trips with both stations recorded (531,511 of 1,310,000), same side of 30 → not a close call [E, 11 W3]. The denominator is printed as exactly 1,310,000; QA asked for a hand trace to rule out a display problem. **Kept as an unverified sensitivity result [U]** (Lily's option, ANALYSE-02): A2 would fall below 30% only if the denominator exceeded 1,771,000, 35% above the printed figure.
- **Stability:** 2024 share 42.73% (853,920 of 1,998,618) [E, 11 W1].
- **Checks:** flag recomputed from timestamps: 0 weekend, 0 outside hours; 76 trips counted as ≤ 30 min are up to 0.3 seconds over (stored length rounded to 0.01 min), under 0.01% of the group, no effect [E, 11 W4].
- **Members for comparison:** everyday-style casual trips share the main member trip pattern: it covers 63.34% of 2025 member trips (62.44% in 2024) [E, 11 W6]. Whether these riders convert is for the test.

## 2. When — launch season
- Everyday-style trips starting March–May ÷ June–August, 2025: 167,988 ÷ 364,912 = **0.460** < 0.50 → **summer** [E, 12 N1].
- **Close call (A3):** 2024: 182,257 ÷ 364,274 = 0.5003, which would have meant spring by 0.0003 [E, 12 N1]. 2025 decides; the close call is reported. The 2025 gap comes mostly from May: 77,966 trips in 2025 vs 94,645 in 2024 [E, 12 N2]; why is unknown [U].
- **Members and leisure-style casual for comparison** (derived from 12 N2, parts shown): spring ÷ summer ratio 2025, members 780,374 ÷ 1,252,635 = 0.623; leisure-style casual 195,790 ÷ 545,709 = 0.359; everyday-style casual 0.460. Members ride relatively more in spring; leisure-style casual riding is the most summer-heavy. The target group sits between them.

## 3. Where — campaign locations (corners)
- **Coverage:** 79.82% of 2025 everyday-style trips have a start station (≥ 60%), so stations are used, not areas [E, 13 P1]. About a fifth of the group's trips start without a station; all are e-bike trips (classic bikes always record a start station, Prepare R8), so they are not in the ranking's start counts.
- **Recommended corners** (trips starting or ending there; a trip at one corner twice counts once) [E, 13 P2]:

| # | Corner | 2025 trips | 2025 rank | 2024 rank |
|---|---|---:|---:|---:|
| 1 | Navy Pier | 30,889 | 1 | 1 |
| 2 | DuSable Lake Shore Dr & Monroe St | 16,301 | 2 | 2 |
| 3 | DuSable Lake Shore Dr & North Blvd | 13,057 | 3 | 3 |
| 4 | Michigan Ave & Oak St | 12,733 | 4 | 4 |
| 5 | Millennium Park | 11,310 | 5 | 6 |
| 6 | Shedd Aquarium | 11,044 | 6 | 5 |
| 7 | Kingsbury St & Kinzie St | 10,704 | 7 | 7 |
| 8 | Theater on the Lake | 10,358 | 8 | 8 |
| 9 | Canal St & Madison St | 9,498 | 9 | 14 |
| 10 | Dusable Harbor | 8,776 | 10 | 9 |

- No ties, no cuts, every corner has 2024 trips [E, 13 P2].
- **Merged corners (change register #9):** Navy Pier is the only one of the 7 judgement-merged corners on the list (Kingsbury St & Kinzie St includes two numbered docks merged as one, a separate kind of merge, cleaning audit §3B). Unmerged, its main dock alone ranks 1 in both years (29,404 trips in 2025), so it is still recommended; the second dock ("Streeter Dr/Grand Ave") has 1,599 [E, 13 P5].
- **Members for comparison:** only 2 of the 10 corners (Kingsbury St & Kinzie St, Canal St & Madison St) are in the 2025 member top 10; the member top 10 is downtown and Near North corners [E, 13 P6; area labels A].

## 4. Days and times for on-site promotion (rule accepted in ANALYSE-01)
- Summer, the 10 corners, everyday-style visits (a trip starting or ending there; a round trip counts twice): 71,390 visits in 2025 [E, 14 T1].
- **Picked slots** (share = average over corners of each corner's share) [E, 14 T3]:

| # | Slot | 2025 share | 2025 rank | 2024 rank |
|---|---|---:|---:|---:|
| 1 | Friday 15–18 | 9.02% | 1 | 1 |
| 2 | Thursday 15–18 | 6.83% | 2 | 4 |
| 3 | Friday 12–15 | 6.35% | 3 | 3 |
| 4 | Wednesday 15–18 | 6.18% | 4 | 2 |
| 5 | Monday 15–18 | 6.16% | 5 | 5 |

- Together the five slots hold **34.54%** as an **average of the ten corners' shares** (each corner weighted equally, as accepted in ANALYSE-01) [E, 14 T3]. Counted over all visits instead, they hold 25,073 of 71,390 visits = **35.12%** (derived from 14 T2: 6,587 + 4,820 + 4,837 + 4,264 + 4,565), the figure to use when estimating activity during staffed hours. The planning cutoff is 40% (twice an even spread over 25 usable slots; an even spread would give five slots 20%) → **the schedule does not meet the planning cutoff, so, as accepted, the campaign team chooses the timing.** This does not show that timing matters little: the five slots hold more activity than an even spread would (34.54% vs 20%); they did not reach the cutoff set for planning around them. They are the busiest stable slots, a starting point for staffing. Tuesday 15–18 is not among them (rank 6, 5.84%) [E, 14 T2].
- 15:00–18:00 is the busiest block on each weekday [E, 14 T2: for each day, its 15–18 share is the highest]; over the week it holds 24,331 of 71,390 visits (34%), and Friday 18,642 (26%) [E, 14 T6; derived].
- **Exceptions to the common rota:** none. Every corner has 4 or 5 of the picked slots in its own top 10 [E, 14 run 2 T4].
- **Members at the same corners** peak at weekend and weekday afternoons; their top slot is Sunday 12–15 [E, 14 T5]. Not like for like: members' shares are over all 42 slots including weekends, the target group's over 25 weekday slots by definition; ANALYSE-01 rule 4 promised members' shares in the same slots, which T5 does not give (not re-run: information only, cannot change the outcome; rule 15).

## 5. How casual and member trips differ (case's descriptive analysis)
| | Casual 2025 | Member 2025 | Source |
|---|---:|---:|---|
| Trips | 1,915,675 | 3,483,484 | 10 D1 |
| Median ride (min) | 11.89 | 8.74 | 10 D1 |
| Mean ride (min) | 19.90 | 12.18 | 10 D1 |
| Saturday + Sunday, % of the label's trips | 37.1% | 23.3% | 10 D2 (20.6 + 16.5; 12.6 + 10.7) |
| Busiest day | Saturday | Thursday (2024: Wednesday) | 10 D3 |
| Everyday-style pattern, % of the label's trips | 43.74% | 63.34% | 11 W1, W6 |

2024 shows the same differences (casual median 12.63, member 8.88; weekend 38.0% vs 24.1%) [E, 10 D1–D2]. Casual trips are longer, more weekend and more summer-heavy; members ride shorter, on weekdays, through more of the year.

## 6. Surprises
1. **The everyday-style shortlist is mostly visitor sites.** 7 of the 10 corners are on the lakefront or at attractions (Navy Pier, the two DuSable Lake Shore Dr corners, Millennium Park, Shedd Aquarium, Theater on the Lake, Dusable Harbor) [E, 13 P2]. Short weekday daytime trips there are probably partly visitors' short hops [A]. The definition picks trips, not people who could ride regularly (Lily's preference in ASK-02). This doesn't change the rule's answer; it changes what the shortlist means (draft recommendation 3).
2. **When is a near tie across years:** 2024 would have meant spring by 0.0003.
3. **Afternoon, not morning:** the busiest slots are 15:00–18:00 and Friday midday; morning commute blocks (06–09) are the quietest usable blocks at these corners [E, 14 T2].

## 7. Limits, ranked by how much they could change a recommendation
1. **Trips are not people** [E: no rider ID]: the share of trips is not the share of riders, and trip activity at a corner is not the number of riders a campaign reaches. The test (brief A6–A7) is what measures conversion.
2. **Visitor sites in the shortlist** (surprise 1) [A]: could change *which* corners are worth a membership pitch. Handled by Lily's test design choice (A7) and the Stage 6 pairing, not by changing the rule.
3. **When is a close call**: a year like 2024 would have said spring.
4. **Station coverage 79.82%**: e-bike trips without stations (every trip missing a start station is an e-bike) are left out of Where and days-and-times, so both lean toward classic-bike riding.
5. **Data age:** 2025 is up to 11 months older than the newest released data (brief §5).
6. **Rules were set by a team that had seen earlier figures** (brief §5; ANALYSE-01 disclosure).
7. Weather, events and the "casual" label's mix of pass types [U] are not separated.

## 8. Draft recommendations (final in Stage 6, Act)
1. **Who:** target riders making **everyday-style casual trips** (short weekday daytime trips): 43.74% of casual trips, stable across both years, and the pattern that makes up most member riding (63.34%).
2. **When:** **launch in summer (June–August)**, as the rule decides on 2025; accepted by Lily, with the cross-year close call disclosed (2024's figures would have said spring) and no spring override (ANALYSE-02 B).
3. **Where and when on site:** use the **10 corners** as the descriptive shortlist and the A7 random draw for the test; **include member-busy corners** (such as Kingsbury St & Kinzie St and Canal St & Madison St) in the candidate pool alongside the lakefront corners, with random assignment kept (Lily, ANALYSE-02 A). Comparing the two settings is a test question; neither setting shows who the riders are, and the test may not have enough conversions to compare them conclusively [A]. **Timing on site is the campaign team's choice:** the busiest stable slots (Monday, Wednesday, Thursday and Friday 15:00–18:00, and Friday 12:00–15:00) hold 34.54% as an average of the corners' shares, below the 40% cutoff; they hold 35.12% of all summer 2025 target-group visits at the 10 corners. They are a starting point for staffing; final hours are an operational choice.
Each needs, before launch: tracking that links a rider's casual trips, campaign exposure and membership purchase; the rider-data owner's approval; staffing and budget (brief §5 [U]; change register #1).

## How this answers the case's Analyze questions
| Case question | Where answered |
|---|---|
| How organise the data? | One analysis view, `analysis.trips`; scripts 10–14, read-only, numbered |
| Properly formatted? | Process (cleaning audit §5); flag rechecked from timestamps (11 W4) |
| Surprises? | §6 |
| Trends and relationships? | §2, §4, §5 (casual vs member; season; time of day) |
| How do the insights answer the business question? | Summary table; §8 |

## Addendum (2026-12-11, Share): two descriptive comparisons for the report and dashboard
*Added after Lily's acceptance, as planned in Share (stage record 5, carried items). Descriptive only: no rule, finding or recommendation above changes. Source: `exports/15_descriptive_more.txt` (script 15). QA-checked with the Share report; Lily told in the first Share package.*

**Time of day** (share of each label's 2025 weekday trips (Mon–Fri) by start hour; denominator = the label's weekday trips) [E, 15 H2]:
- Trips labelled member have two weekday peaks: **08:00–08:59 (8.36%)** and **17:00–17:59 (11.87%)**, a commuting shape.
- Trips labelled casual have a small 08:00 rise (4.27%) and one larger afternoon peak at **17:00–17:59 (11.00%)**.
- By 3-hour block, all days: **06:00–09:00 holds 15.71% of member trips but 7.39% of casual trips** in 2025 (2024: 15.14% vs 7.32%) [E, 15 H3]. Both labels have their largest block at 15:00–18:00 (member 26.89%, casual 26.11%).

**Bike type** [E, 15 B1, B2]:
- Electric bikes took a larger share of trips in 2025 than in 2024 for both labels: casual **51.72% → 65.13%**, member **51.20% → 63.41%**.
- Casual trips on classic bikes are longer (median 16.28 min in 2025) than casual e-bike trips (10.24 min); for members the gap is small (9.21 vs 8.50).
- Every classic-bike trip has a start station; e-bike trips have one 69.63% (casual) and 67.58% (member) of the time in 2025. **So station-based results (Where, days and times) miss about 3 in 10 e-bike trips, and e-bikes are a growing share of riding** [derived from B1–B2]. This strengthens limit 4 (§7).

**Checks:** H1 and H3 trips sum to 10 D1 for each label and year; H2 weekday totals (1,203,161 casual; 2,669,341 member) equal the Monday–Friday sums in 10 D2; B1 sums per label and year equal 10 D1; shares sum to 100 (rounding) [E, by hand].

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
