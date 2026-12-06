# Cyclistic: What the trip data supports before a conversion pilot
*Final report (v3) · December 2026 · Prepared for Lily Moreno, Director of Marketing · Portfolio case study: the company, stakeholders and decision are simulated*

## The Answer
**Decision (confirmed by the owner in this simulation): gather prerequisites before selecting a pilot.** The 2025 trip data is enough to name three candidate opportunities, not to choose between them: membership measurement, delivery capability, permissions, station access, costs and membership economics are unknown and any could change the choice. **No campaign, location, channel or timing is approved.**

Between **26.6% and 33.5%** of 2025 casual trips (508,805 to 641,409) meet at least one of three rules: starting in weekday rush hours, touching a member-heavy station, or travelling a member-heavy route (a station pair with at least 1,000 trips a year and at least 70% member trips). Trips meeting more than one rule count once. The range depends only on the rush-hour window's width. These are trips, not riders, and do not show intent to buy.

## 1. Question and approach
Marketing's goal is to convert casual riders into annual members. That members are more profitable is the case brief's premise, not something trip data can show: it has no prices or revenue.

The question: **how do casual riders and members ride differently, and what does that support as a first step towards a conversion pilot?**

- **Data.** 5,399,823 Divvy bike trips from 2025 after cleaning (1,915,756 casual, 3,484,067 member); 2024 for comparison only. All 11,413,562 original rows across both years are kept or removed with a counted reason.
- **Units.** Figures are shares of trips labelled casual or member; with no rider IDs, 11.8% of trips is not 11.8% of people. Station counts are *station touches*: a trip counts at its start and end stations (once if it returns where it started). Touches cannot be added up into trips.
- **Pass/fail rules.** Thresholds for H1–H3 were set before analysis. The wider rush-hour window was picked later, after the hour profile had been seen, so both windows are always reported.

## 2. How casual and member trips differ
- **Most casual trips are on weekdays, but weekends weigh more than for members.** Weekends hold 37.2% of casual trips and 23.4% of member trips, so 62.8% of casual trips fall Monday to Friday.
- **Casual trips are more seasonal:** June–August holds 47.5% of casual and 36.0% of member trips.
- **Ride length barely separates them.** The median casual trip is 11.89 minutes and the median member trip 8.74 minutes. The 3.15-minute gap is below the 5-minute threshold, so H3 is **not confirmed** (2 of 3 parts passed).

## 3. Which casual trips resemble member trips
| Test (2025) | Casual | Member | Rule | Result |
|---|---:|---:|---|---|
| H1 weekday rush hours, wide window (trip start 7:00–9:59 or 16:00–18:59) | 25.4% | 38.6% | ≥ 20% | Pass |
| H1 weekday rush hours, narrow window (7:00–8:59 or 16:00–17:59) | 17.3% | 28.3% | ≥ 20% | Fail |
| H2 trips starting or ending at a member-heavy station | 11.8% | 19.7% | ≥ 15% | Fail |

A **member-heavy station** is one of the 50 busiest stations (by all-rider touches) where at least 70% of touches are by members (22 in 2025).

- **The timing rule covers more casual trips than the member-heavy-station rule** (about a quarter vs about 1 in 8). This describes coverage, not which opportunity would convert better.
- **Place and time together:** 4.3% of casual trips (82,512) are rush-hour trips at member-heavy stations or routes on the wide window, and 3.2% on the narrow one.
- **2024 comparison.** All six pass/fail results were the same in 2024 (see §7 on future periods).

## 4. Candidate opportunities (unranked)
Each is a proxy for where or when trips labelled casual happen, not evidence of conversion potential.

| | Opportunity | What supports it | Main limits |
|---|---|---|---|
| **O1** | **Member-heavy places.** Shortlist of 16 stations selected in both 2024 and 2025 | 226,128 distinct 2025 casual trips (11.8%) touch **all 22** member-heavy stations. **The 16-station shortlist's coverage has not been calculated.** | Set membership depends on thresholds. Casual touches fell at 20 of the 22 stations. |
| **O2** | **Busiest-casual places.** Shortlist of 9 stations selected in both years | The highest casual touch counts: 19,182 to 53,521 per station in 2025. Member share 20.5–41.4% | Volume only; it does not identify visitors. No distinct-trip total exists for this set. |
| **O3** | **System-wide timing** | Weekday rush hours, weekdays overall and summer (§2–§3) | Not tied to any place, so delivery depends on unconfirmed capabilities. |

**What the 2024–2025 station comparison (A1) shows**
- 16 member-heavy and 9 busiest-casual stations were selected in both years: persistence of selection, not stable activity.
- Of the busiest-casual names with a 2024 match, eight declined by 5.1–20.2%.
- Streeter Dr & Grand Ave's touches under that exact name fell by 54.2%. Whether that reflects comparable activity at the same physical station is unresolved.
- Navy Pier has no matching 2024 row.
- The two shortlists share no stations.
- Station-level hours and seasonality were **not assessed**, so system-wide timing must not be applied to individual stations.

## 5. Decision
**Outcome (b): gather prerequisites before selecting a pilot.** The framework allowed three outcomes:
- **(a) Conditional pilot.** Ruled out, because missing inputs could change which opportunity is selected. Station access could rule out or narrow O1 and O2. Messaging capability could make O3 deliverable, or not. Costs and economics could favour any option.
- **(b) Gather prerequisites first.** Selected.
- **(c) Insufficient evidence.** Ruled out, because the traced findings do support stated targeting choices.

**Hypothetical prerequisite plan** (planning order only; no team contacted):
1. **Membership/Data.** Can new memberships be observed, with a baseline, at the area or time level each option would need? What do the casual and member labels mean? This comes first because if it fails, no option can be evaluated.
2. **Operations.** Access and capacity at shortlisted stations; whether Streeter Dr & Grand Ave and Navy Pier figures are comparable across years.
3. **Marketing/Product/Legal.** For messaging: can the intended audience be identified, can messages be delivered, is it permitted, and how would exposure be recorded?
4. **Finance/Marketing.** Cost inputs and membership economics.
5. **Partnerships.** Any existing relationships near candidate places; none assumed.

**What would change this:**
- If check 1 fails, no pilot should be proposed until measurement exists.
- One option remaining after checks 1–3 would not on its own justify (a). Costs, economics and every other prerequisite that could change the choice must also be resolved.

## 6. What measuring a pilot would require
Trip data cannot measure conversion. Any pilot design would need:
- **membership records and a baseline;**
- **an agreed comparison approach;**
- **a way to record exposure, where the design needs it.**

Comparing exposed and unexposed areas or periods does not by itself establish attribution: selection differences, seasonality and spillover could each explain a gap. Delivery or open records are possible inputs, not proof of exposure or extra memberships. No targets, sample sizes, durations or returns are set here.

## 7. Limits
- **Trips, not people; behaviour, not intent.** A few frequent riders could account for many trips.
- **Station touches are not distinct trips.** Coverage for the shortlists has not been calculated.
- **Rider labels (G2).** The publisher lists Member, Single Ride and Day Pass but does not map them to the data's casual/member labels. "Casual" here means *trips labelled casual*.
- **Publisher processing (G3).** The publisher says staff trips and trips under 60 seconds were removed, yet the raw files held 277,923 trips under 1 minute. Cleaning applied its own exclusions; the publisher's processing history is unresolved.
- **Licence attribution (G1).** An earlier version of this report named a different licensor from the current agreement. Historical applicability is unresolved (see Appendix).
- **Cleaning removed more casual than member trips** (5.7% vs 2.7%).
- **Two agreeing years do not predict a future launch period.**

## 8. How this was produced
**A portfolio exercise with simulated roles.**
- **Claude (AI)** did the analyst work in v2 and v3: framing, SQL and Python, quality checks, analysis and this report.
- **Codex (AI)** generated the simulated stakeholder challenges. Separately, it applied owner-authorised corrections to the results file and self-checked them against saved outputs.
- **The owner** directed the work, gave every approval and ran the SQL and scripts.

No AI check here is independent human validation.

**What went wrong.** The earlier (v2) version recommended a summer test at 11 stations and assumed Cyclistic controlled its stations; the evidence supported neither. Claude's v3 audit found both, with unit, denominator and licence problems, after those deliverables were drafted. The AI log records errors and how they were found.

**Lesson:** agree the decision, its owners and what the data can support before drafting deliverables; check every figure's unit and source.

---
## Appendix

**Shortlists (exact station names).**
- **O1, member-heavy, selected in both years:** Kingsbury St & Kinzie St · Clark St & Elm St · Canal St & Madison St · State St & Chicago Ave · Clinton St & Madison St · Desplaines St & Kinzie St · Clinton St & Jackson Blvd · Clinton St & Washington Blvd · Daley Center Plaza · Broadway & Waveland Ave · Green St & Madison St · University Ave & 57th St · Canal St & Adams St · Clinton St & Lake St · Larrabee St & Kingsbury St · Ellis Ave & 60th St.
- **Selected in 2025 only:** Wells St & Elm St · Wells St & Huron St · Orleans St & Merchandise Mart Plaza · Clark St & Lake St · Kingsbury St & Erie St · Franklin St & Monroe St.
- **O2, busiest-casual, selected in both years:** DuSable Lake Shore Dr & Monroe St · Streeter Dr & Grand Ave · Michigan Ave & Oak St · DuSable Lake Shore Dr & North Blvd · Millennium Park · Theater on the Lake · Shedd Aquarium · Dusable Harbor · Michigan Ave & 8th St.
- **Selected in 2025 only:** Navy Pier.

**Sources for each figure.**
| Figures | Source |
|---|---|
| 2025 trip counts (5,399,823 = 1,915,756 casual + 3,484,067 member) | `docs/4_analyse/analysis_results.md` §1.2 (M1) |
| Reconciliation (11,413,562 rows), cleaning shares, G1–G3 | `docs/2_prepare/data_notes.md` §9, §12 |
| §2 shares and medians; §3 test results and 2024 comparison | `exports/l2_scorecard.csv`; `docs/4_analyse/analysis_results.md` §1–§3 |
| 26.6–33.5%, 508,805–641,409, 4.3% / 3.2% | `exports/l2_segment_sizes.csv`; `docs/4_analyse/analysis_results.md` §2.2 |
| 226,128 / 11.8% | `exports/l3_station_reach.csv` |
| Shortlists, touch counts, member shares, changes | `exports/v3_a1_station_sets.csv`, `exports/v3_a1_set_summary.csv` |
| Decision, unknowns, prerequisite plan | `docs/6_act/decision_support.md` |

**Dashboard:** [Tableau Public](https://public.tableau.com/app/profile/chhoulong.banh/viz/CyclisticCasualridersvsmembers/1_Howtheyride). Its labels are under revision.

**Data and licence:** Divvy trip data, provided by Lyft Bikes and Scooters, LLC ("Bikeshare"); data owned by the City of Chicago; used under the [Divvy Data License Agreement](https://divvybikes.com/data-license-agreement). That agreement allows the data to be included in analyses, reports or studies published for non-commercial purposes, and prohibits redistributing it as a stand-alone dataset. Raw data is not republished.
