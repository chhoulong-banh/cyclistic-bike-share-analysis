# Cyclistic: Where casual riders already ride like members
*Final report · December 2026 · Prepared for Lily Moreno, Director of Marketing*

## The Answer
About **1 in 3 casual trips in 2025** already look like member trips: weekday rush hours, or at the stations and on the routes where members dominate. That is **26.6% to 33.5%** of casual trips (508,805 to 641,409), depending on how wide the rush-hour window is drawn. The recommended first target is the **22 member-heavy stations**: one campaign there reaches **11.8% of casual trips** and covers almost all of the two highest-ranked segments. These patterns **held in 2024**, though the list of member-heavy stations shifted slightly. **Decision requested:** approve a June–August test of an offer at half of those stations, compared with the other half.

## 1. Question and approach
Annual members are more profitable than casual riders, so Marketing wants to convert casual riders. This analysis answers: **how do casual riders and members ride differently, and which differences point to the strongest conversion targets?**

It analyses **5,399,823 Divvy bike trips from 2025** after cleaning (1,915,756 casual, 3,484,067 member). 2024's trips are used only to check whether the patterns repeat. Across both years, every one of the 11,413,562 original rows is accounted for, kept or removed with a counted reason. Four rules shaped the work:
- **Trips, not riders.** The data has no rider IDs: 11.8% of trips is not 11.8% of riders.
- **Pass/fail rules set before looking at the data.** Three expectations (below) were each given a threshold in advance. One choice came later: the rush-hour window (trips starting 7–10 am or 4–7 pm) was set after seeing when trips happen, so the stricter original window (7–9 am or 4–6 pm) is always reported alongside it.
- **Assumptions are labelled [A]** — a judgement, not something the data shows.
- **Every number comes from saved code** that re-checks its own totals. AI helped draft and review; its errors were caught and logged.

The three expectations tested:

| | Expectation | Passes if |
|---|---|---|
| **H1 — When** | Casual trips concentrate in weekday rush hours | ≥ 20% of casual trips |
| **H2 — Where** | Casual trips start or end at member-heavy stations | ≥ 15% of casual trips |
| **H3 — Leisure pattern** | Casual trips lean to weekends, summer and longer rides | All three: weekends ≥ 33% and summer ≥ 30% (each ≥ 10 points above members); median ride ≥ 5 minutes longer |

A **member-heavy station** is one of the 50 busiest stations where at least 70% of trips are by members — 22 stations in 2025, mostly in the West Loop / River North commuter area, plus a cluster in Hyde Park (list in the appendix).

## 2. How casual riders and members differ
- **H3 was not confirmed:** 2 of its 3 parts passed.
- **Casual riders lean towards weekends, but most of their trips are on weekdays.** 37.2% of casual trips are at weekends (members: 23.4%), so **62.8% are Monday to Friday**. A "weekend riders" campaign would miss most of them.
- **Casual riding is strongly seasonal.** June to August holds **47.5%** of casual trips, against 36.0% for members.
- **Ride length barely separates them.** Casual median 11.89 minutes vs 8.74 for members, a gap of 3.15 minutes — below the 5-minute threshold, so this part of H3 failed.
- **Weekday evenings already look member-like.** Between 4 pm and 7 pm, the share of casual trips in each hour is close to members'.

## 3. Which casual trips look like member trips
Four groups of member-like trips were defined **before** the data was run: weekday rush-hour trips; trips at member-heavy stations; trips on member-heavy routes (a station pair with at least 1,000 trips a year, at least 70% by members); and rush-hour trips at those stations or routes.
- **Timing is the strong signal; place is weak.** **25.4%** of casual trips are weekday rush-hour trips (H1 passed; it fails under the stricter window, at 17.3%). Only **11.8%** touch a member-heavy station, against 19.7% for members (H2 failed: threshold 15%).
- **26.6% to 33.5%** of casual trips fall in at least one group, depending on the rush-hour window (members: 49.8% on the wider window).
- **All six results held in 2024**, so these are lasting patterns, not a one-year effect.
- Ranking these groups without overlap (next section) refined which one to target first.

## 4. Which segments to target first
![Level 3 conversion targets](img/l3_targets.svg)

The groups overlap — one trip can be in several — so member-like casual trips were split into **four segments that do not overlap**, each trip counted once (using the wider rush-hour window):

| Segment | What it is |
|---|---|
| **Station-only** | At a member-heavy station, outside rush hours |
| **Core** | Rush hours at a member-heavy station or route |
| **Time-only** | Rush hours, away from member-heavy stations and routes |
| **Route-only** | On a member-heavy route only |

Each segment is scored on **size** and **reachability**, side by side and never combined. Reachability means a **tourist check** (fewer trips at the 10 busiest lakefront and tourist stations than the 18.1% casual average), **stability** since 2024, and a **channel** Cyclistic could use [A]. A **size floor** of 3% of casual trips (5% as a second test) decides which segments are candidates. All rules were fixed before scoring.
- **The biggest segment is not the best first target.** *Time-only* is **21.1%** of casual trips, but reaching riders by time of day assumes app data Cyclistic hasn't shown it has [A].
- ***Station-only* ranks first** (7.7%) at both size floors. *Core* (4.3%) ties with it at the 3% floor.
- **Both leaders share one channel.** A campaign at the 22 stations reaches **226,128 casual trips (11.8%)**.
- *Route-only* passes the tourist check but is **0.4%** of casual trips and **halved** since 2024 — quality without volume.

## 5. Top three recommendations
1. **Where: start at the 22 member-heavy stations.** One campaign there reaches 11.8% of casual trips and both top-ranked segments, and Cyclistic already controls the stations.
2. **When: June–August, on weekdays.** 47.5% of casual trips fall in summer and 62.8% are on weekdays, so a "weekend riders" message would miss most of them.
3. **Next: ask the product team one question.** Can the app message riders by time of day and link trips to accounts? If yes, the largest segment (Time-only, 21.1%) becomes reachable for a second test.

**Decision requested:** approve a June–August test at 11 of the 22 stations, with the other 11 as the comparison, after Marketing and Finance agree what result counts as success. The tie between Station-only and Core is Marketing's call; it is not broken by size.

## 6. How to test it
- **Design:** pair the 22 stations by volume and area; the offer goes to one of each pair, chosen at random, compared with the weeks before.
- **Primary measure:** new annual memberships from casual riders using offer stations vs paired stations.
- **Safety check:** casual trips at offer stations must not fall by more than an agreed amount.
- **Decision rule:** the smallest increase worth paying for and the safety limit are set **before launch** and not changed afterwards.
- **Never run the station and app offers on the same riders at the same time** — nobody could tell which one worked.

## 7. Data Cyclistic needs
1. Casual-to-member conversion events, with dates — without them there is no primary measure.
2. An internal, anonymised link between trips and accounts — turns trips into riders.
3. App messaging by time and place — decides whether Time-only is reachable.
4. Records of who saw the offer.
5. Current conversion rate and member value from Finance — sets the smallest increase worth paying for.

## 8. Limits and risks
- **Trips, not riders.** A few frequent riders could make up much of the 11.8%.
- **Reachability is an assumption [A]**, scored with simple tests fixed before the run.
- **Riding like a member is not wanting to become one.** The test measures that; this analysis cannot.
- **Risk to the business:** pushing conversion could put off casual riders who value not committing. The safety check exists to catch this.
- **22 stations make a small test;** an inconclusive result should be reported as one.

## 9. Reflection
I wrote my own guesses before seeing the data; **2 of 5 were right**. Before scoring the segments, I bet on member-heavy routes as the best target: they were among the least touristy, but **lost on size** (0.4%) — *check volume before quality.* On test design, my first instinct was to run both tests at once for accuracy; I learned that overlapping offers make it impossible to tell which one worked. AI drafted much of the code and text; I checked every result against saved queries, and every AI error caught is logged in the AI log.

---
## Appendix
**The 22 member-heavy stations (2025), busiest first:** Kingsbury St & Kinzie St · Clinton St & Washington Blvd · Clark St & Elm St · Canal St & Madison St · Clinton St & Madison St · Wells St & Elm St · State St & Chicago Ave · Wells St & Huron St · Clinton St & Jackson Blvd · Canal St & Adams St · Daley Center Plaza · University Ave & 57th St · Desplaines St & Kinzie St · Orleans St & Merchandise Mart Plaza · Kingsbury St & Erie St · Larrabee St & Kingsbury St · Broadway & Waveland Ave · Clark St & Lake St · Clinton St & Lake St · Franklin St & Monroe St · Green St & Madison St · Ellis Ave & 60th St.

**AI: where it helped, where it failed, what I'd do differently.**
- *Helped:* drafting SQL and Python with built-in checks, reviewing definitions, and turning results into plain-English text and charts.
- *Failed:* 19 errors are logged in the AI log, all caught before they reached a finding — for example, a segment defined from memory instead of the SQL (it would have double-counted 16,949 trips), a threshold in the wrong unit (12.6%), and a headline that broke the project's own rule to state both rush-hour windows.
- *Next time:* check every definition against the code, never memory; audit the deliverables against the brief before drafting, not after; agree the audience and the decision being asked for before writing the report.

**For reviewers — where each number comes from:** all results are in [`analysis_results.md`](analysis_results.md) (§1 Level 1, §2–§3 groups and 2024 check, §4 segments, §5 test), built by the SQL and Python files listed there; chart from [`exports/l3_scoring.csv`](../exports/l3_scoring.csv); the 2025 trip count and both rush-hour windows from [`exports/l2_segment_sizes.csv`](../exports/l2_segment_sizes.csv). Dashboard: [Tableau Public](https://public.tableau.com/app/profile/chhoulong.banh/viz/CyclisticCasualridersvsmembers/1_Howtheyride). Data: Divvy trip data, Motivate International Inc. licence.
