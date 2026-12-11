**Status: Draft** (2026-12-11) · Senior Data Analyst (Claude) · for QA, then Lily (SHARE-01)

# Converting casual riders: who to target, when to launch, where to reach them

**About 4 in 10 casual trips already look like member trips: short, on weekdays, in the daytime. We recommend targeting those riders first, in a summer test at two kinds of busy corner, and measuring how many buy memberships.**

## Recommendations and the ask
| | Recommendation | Why (from the data) | How to test it |
|---|---|---|---|
| **1. Who** | Target riders making **everyday-style** casual trips (weekday, starting 06:00–19:59, 30 minutes or less) | 43.74% of 2025 casual trips (2024: 42.73%), above the 30% threshold agreed in advance; the same pattern covers 63% of member trips | Campaign vs comparison corners; success = estimated campaign effect (conversion-rate difference, adjusted for the pre-launch gap) |
| **2. When** | **Launch in summer** (June–August) | Spring had 0.46 of summer's everyday-style trips in 2025, below the 0.50 agreed for a spring start. Close call: 2024 was 0.5003, just above 0.50 | Run the test in summer; its baseline is the weeks before launch |
| **3. Where** | Shortlist the **10 busiest stable corners** for everyday-style casual trips; draw test corners at random from a pool that **adds member-busy corners** | All 10 are top 10 in 2025 and top 20 in 2024; 7 are lakefront or visitor sites | Compare conversion at visitor-site and member-busy corners, if the test has enough conversions to tell them apart. |

**Timing on site:** Below the 40% planning cutoff, so the campaign team chooses the hours. Starting point: the busiest stable slots, Mon, Wed, Thu, Fri 15:00–18:00 and Fri 12:00–15:00.

**Decision status (executives, EXEC-02, 2026-12-12):** **approved in principle (Decision A)** to develop the summer test. **Launch and spending are not yet authorised (Decision B):** Lily returns for a second approval with tracking that links a rider's casual trips, campaign exposure and membership purchase; approval from the owner of rider data; and a priced staffing and signage plan with a spending cap and the number of campaign corners. Planning estimate [A]: about 15 staffed hours per campaign corner per week (5 corners = about 75 hours a week); the money cost needs Cyclistic's rates. Expected memberships are unknown until the test reports.

## How casual and member trips differ
| (2025) | Casual | Member |
|---|---:|---:|
| Typical trip (median) | 11.9 min | 8.7 min |
| Trips on Saturday or Sunday | 37% | 23% |
| Trips starting 06:00–09:00 | 7.4% | 15.7% |
| Spring trips as a share of summer (everyday-style casual vs members) | 0.46 | 0.62 |
| Trips on e-bikes (2024 → 2025) | 52% → 65% | 51% → 63% |

Members ride short weekday trips peaking at 8am and 5pm; casual trips are longer, more often at weekends, with one main peak at 5pm. The casual trips that follow the member pattern are the target.

<p><img src="fig/fig1_weekday_hour.png" width="49%" alt="Line chart: share of weekday trips by start hour, 2025. Member trips peak at 08:00 (8.4%) and 17:00 (11.9%); casual trips rise slightly at 08:00 (4.3%) and peak at 17:00 (11.0%)."> <img src="fig/fig2_corners.png" width="49%" alt="Bar chart: the 10 recommended corners by everyday-style casual trips, 2025, from Navy Pier (30,889) to Dusable Harbor (8,776); 7 visitor sites, 2 member-busy, 1 other."></p>

## The task, the data and how it was prepared
- **Business task:** find how casual and member trips differ (2025; 2024 as a check) so Lily Moreno can choose who, when and where to target, and how to test it.
- **Data:** 11.4 million Chicago trips (bikes and e-scooters), 2024–2025, under the Divvy Data License Agreement; no rider ID, age or address.
- **Cleaning:** removed e-scooters, duplicates, trips under 1 minute or over 24 hours and depot trips; one name per station. 10,982,861 trips remain. Cleaning removed 5.7% of casual and 2.7% of member trips; data-quality removals could move the 43.74% by at most 4.2 points, not enough to change the answer.
- **Method:** every rule (30%, 0.50, top 10/top 20, 40%) was agreed with Lily before this project's results (earlier figures seen, disclosed in the brief); every figure comes from a saved query.

## Limits, most important first
1. **The target is a trip pattern, not a type of person.** "Everyday-style" describes when and how long a trip is, not who makes it. Many of these trips are at visitor sites; whether visitors make them, and whether member-busy corners reflect commuting, are hypotheses. The test shows who converts.
2. **Trips are not riders.** A share of trips is not a share of people, or of people a campaign reaches.
3. **When is a close call:** 2024 would have favoured spring, and the rules don't measure random variation.
4. **About 3 in 10 e-bike trips have no station,** so station results lean toward classic-bike riding.
5. **Data age and context:** 2025 is up to 11 months older than the newest data; weather, events and pass types are not separated.

## AI reflection
AI (Claude) drafted the work; a separate AI session (QA) checked every figure; GPT played Lily and the executives. Its errors (a re-worded outcome, mixed denominators, overstated claims) were caught before acceptance; next time, check each conclusion against its rule first.

---
## Appendix A: sources for every figure
| Figure | Source (saved query output) |
|---|---|
| 43.74%, 42.73%, 63% (63.34%) | Who script, W1, W6 |
| 0.46 (0.460), 0.50 (0.5003), 0.62 (0.623) | When script, N1, N2 (members derived: 780,374 ÷ 1,252,635) |
| 10 corners, ranks, trips (Figure 2) | Where script, P2; member-busy = member top 10, P6 |
| Timing slots; 34.54% (corner average) and 35.12% (all visits) vs 40% | Days-and-times script, T2–T3 |
| Medians, weekend shares | Descriptive script, D1–D2 |
| 06:00–09:00 shares, hour of day (Figure 1), e-bike shares, station coverage by bike type | Descriptive script 2, H2–H3, B1–B2 |
| 10,982,861; 5.7% / 2.7%; 4.2-point band (4.19) | Cleaning audit §4 |

Full results: the Analyse results document (accepted by simulated Lily, 2026-12-10, with a descriptive addendum 2026-12-11). Scripts: `scripts/10_descriptive.sql` to `scripts/15_descriptive_more.sql`; figures: `scripts/16_report_figures.py`.

## Appendix B: definitions
**Casual / member:** the publisher's label on each trip. **Everyday-style trip:** casual, Monday–Friday (public holidays count as weekdays), starting 06:00–19:59 Chicago time, 30 minutes or less. **Corner:** a street corner, counting any docks there as one location. **Visitor site:** lakefront or attraction corner (analysts' judgement). **Member-busy corner:** also in the 2025 member top 10 (says nothing about why people ride there).

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
