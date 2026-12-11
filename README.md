# Cyclistic Bike-Share: Turning Casual Riders into Members

**Can we turn more casual riders into annual members? This project looks at how the two groups ride differently, and uses that to recommend who to target, when to launch and where.**

[Dashboard](https://public.tableau.com/app/profile/chhoulong.banh/viz/CyclisticCasualridersvsmembers/1_Howtheyride) · [Report](docs/5_share/report.md) · [Slides](docs/5_share/cyclistic_share_deck.pptx) · [Final recommendations](docs/6_act/recommendations.md)

## Contents
[Overview](#overview) · [Key findings](#key-findings) · [Recommendations](#recommendations) · [Outcome](#outcome) · [Data and cleaning](#data-and-cleaning) · [Method](#method) · [Results](#results) · [Limits](#limits) · [How I used AI](#how-i-used-ai) · [How to reproduce](#how-to-reproduce) · [Skills shown](#skills-shown) · [What I learned](#what-i-learned) · [Repository map](#repository-map)

---

## Overview

**The company.** Cyclistic is a bike-share company in Chicago with more than 5,800 bikes and 600 docking stations. It's fictional (from the Google Data Analytics capstone), but the trip data is real: Divvy, Chicago's bike-share system.

**The problem.** Riders either pay per trip or per day (**casual riders**) or pay yearly (**members**). The finance team found that members are much more profitable, so the Director of Marketing, **Lily Moreno**, wants a campaign to turn casual riders into members.

**The business task.** Find how casual and member trips differ in 2025 (with 2024 as a check), so Lily can decide:
- **who** to target first,
- **when** to launch,
- **where** to reach riders,
- and **how to test** whether the campaign works.

**Stakeholders.** Lily Moreno (Director of Marketing) asked the questions and reviewed every stage. The executive team approves the campaign.

**Scope.** Chicago, January 2024 – December 2025, bike trips only.

---

## Key findings

![Weekday trips by start hour](docs/5_share/fig/fig1_weekday_hour.png)

- **About 4 in 10 casual trips already look like member trips:** short (30 minutes or less), on weekdays, in the daytime. 43.7% in 2025, 42.7% in 2024. These riders already use the bikes the way members do.
- **The two groups ride at different times.** On weekdays, members' trips peak at 8am and 5pm. Casual riders take longer trips, ride more at weekends, and peak mainly at 5pm.
- **Summer is the best time to launch,** but it was close: in 2024, spring would have been almost as good.
- **The busiest places for these trips are mostly by the lake and at visitor attractions,** such as Navy Pier, Millennium Park and Shedd Aquarium.

![Top 10 corners](docs/5_share/fig/fig2_corners.png)

## Recommendations

1. **Who:** target casual riders who make short weekday daytime trips.
2. **When:** launch in summer (June to August).
3. **Where:** busy lakefront spots, plus busy city spots that members also use.

**Test it fairly instead of guessing.** Pair similar locations, pick one of each pair at random for the campaign, and compare how many people buy a membership. The result says whether the campaign **works**, makes **no clear difference**, or does **harm**. The number of locations is worked out in advance so the test is big enough to give a clear answer.

## Outcome
- The marketing director confirmed she could **brief her team with this on Monday**.
- The leadership team **approved developing the summer test**. Spending and launch need a second approval, once tracking, privacy approval and a costed plan are ready.

---

## Data and cleaning

| | |
|---|---|
| Source | [Divvy public trip data](https://divvy-tripdata.s3.amazonaws.com/index.html), 24 monthly files |
| Size | 11,413,562 trips (2.3 GB) |
| Each trip has | start/end time, start/end station, bike type, rider type (casual or member) |
| Does **not** have | rider ID, age, gender, address or payment details (removed for privacy) |

**Cleaning** (in PostgreSQL; every removed trip is counted):

| Removed | Trips | Why |
|---|---:|---|
| E-scooters | 144,337 | Out of scope (bikes only) |
| Too short or too long | 285,316 | Under 1 minute or over 24 hours: false starts or lost bikes |
| Duplicates | 211 | Same trip recorded twice |
| Depot / test trips | 837 | Staff moving bikes, not riders |
| **Left for analysis** | **10,982,861** | |

I also fixed station names that were spelled differently across the two years, so each station is counted once.

Cleaning removed more casual trips (5.7%) than member trips (2.7%), mostly e-scooters. Even if all of that were added back, the main result (43.7%) would move by at most 4.2 points, so the answer stays the same.

## Method

**Rules first, results second.** Before running any analysis, I agreed each question and its pass/fail rule with the marketing director. That way, the answer couldn't be bent to fit the results:

| Question | Rule agreed in advance | Result |
|---|---|---|
| Who | Target a group if at least **30%** of casual trips look like member trips | 43.7% → **yes** |
| When | Launch in spring if spring has at least **half** of summer's trips; otherwise summer | 0.46 → **summer** |
| Where | Corners in the **top 10** in 2025 that are also in the **top 20** in 2024 | **10 corners** |
| Timing on site | Fix staff hours only if the busiest time slots hold at least **40%** of visits | 34.5% → **team chooses hours** |

*Honesty note: I had looked at some figures from this data in an earlier attempt, before the rules were set. This is disclosed in the brief.*

**Key definition: "everyday-style" trip** = a casual trip on a weekday, starting between 6am and 8pm, lasting 30 minutes or less.

**Checking.** Every rule was also run on 2024 to see whether it held. Every number traces back to a saved SQL output in [`exports/`](exports/).

## Results

| 2025 | Casual | Member |
|---|---:|---:|
| Typical trip length (median) | 11.9 min | 8.7 min |
| Trips at weekends | 37% | 23% |
| Trips starting 6–9am | 7.4% | 15.7% |
| Trips that are "everyday-style" | 43.7% | 63.3% |
| Spring trips as a share of summer | 0.46* | 0.62 |
| Trips on e-bikes (2024 → 2025) | 52% → 65% | 51% → 63% |

*\*everyday-style casual trips*

## Limits
- **Trips, not people.** There's no rider ID, so I can't count individual riders or know who they are.
- **When and where, not why.** The data shows when and where people ride, not their reasons.
- **Missing stations.** About 3 in 10 e-bike trips have no station recorded, so location results lean toward classic bikes.
- **Close call on timing.** 2024 would have pointed to spring.
- **Data age and context.** 2025 data is up to 11 months older than the newest published data, and weather and events aren't separated out.

## How I used AI

I ran this project with AI assistants, each with a fixed role:
- **Claude** drafted the SQL, analysis and documents under my direction.
- **A separate Claude session** checked the work like a QA reviewer, using a written checklist.
- **ChatGPT** played the marketing director and the leadership team, so every stage was reviewed as it would be in a real job.

**The rules the AI had to follow.** The AI wasn't free to improvise. Everything ran under a written project plan that I approved:
- **One plan, no assumptions.** [`docs/project/plan.md`](docs/project/plan.md) sets every role, step and standard. Anything not in the plan wasn't allowed until I approved it and it was recorded in the [change log](docs/project/change_register.md).
- **One step at a time.** The AI did one step, then stopped and waited for me before going on.
- **I ran the data.** I ran every script and tool myself. The analysis scripts were read-only, so they couldn't change the data.
- **I approved every save.** The AI could not save to the project (commit) without my explicit "yes", and could never publish (push).
- **Reviewers had briefs and limits.** The stakeholder and QA roles followed written instructions ([`prompts/`](prompts/)). Each review was limited to two rounds, then I made the call.
- **Everything is on record.** Every review reply is saved word for word in the [stage records](docs/project/stage_records/), and every AI mistake, with who caught it, is in [`ai_log.md`](ai_log.md).

I made the decisions and published the results. Most AI mistakes were wording that claimed more than the data shows; none was a wrong number.

## How to reproduce

1. **Setup:** Python 3.10+, a PostgreSQL database, and `pip install -r requirements.txt`. Copy `.env.example` to `.env` and add your database details. Full guide: [`docs/project/setup.md`](docs/project/setup.md).
2. **Download** the 24 monthly files (Jan 2024 – Dec 2025) from the [Divvy data page](https://divvy-tripdata.s3.amazonaws.com/index.html).
3. **Run in order:**

| Step | Scripts |
|---|---|
| Set up the database | `scripts/00_setup_db.py` |
| Check and load raw data | `scripts/01_raw_checks.py`, `02_load_raw.py` |
| Clean | `scripts/03_clean.py`, `scripts/08_station_name_map.sql` |
| Check cleaning | `scripts/04`–`07`, `09` (read-only) |
| Analyse | `scripts/10`–`15` (read-only), via `python scripts/run_sql.py <file>` |
| Figures and dashboard data | `scripts/16_report_figures.py`, `17_dashboard_data.py` |

## Skills shown
- **SQL** (PostgreSQL): cleaning, joins, window functions, checks on 11 million rows
- **Python:** loading data, charts, data preparation for Tableau
- **Data cleaning and auditing:** every removed row counted and explained
- **Statistics:** setting rules in advance, checking stability across years, designing a fair (randomised, paired) test
- **Visualisation:** Tableau dashboard (desktop and phone), report charts, slides
- **Stakeholder communication:** agreeing questions, presenting limits honestly, revising after review
- **Working with AI:** directing AI assistants, building a review process, logging AI errors

## What I learned
- **Agree the rules before seeing results.** It stopped me from picking the answer I liked.
- **Trip data shows when and where, never who or why.** Most corrections in review were sentences that claimed more than that.
- **Test, don't assume.** The data can find who to target, but only a fair test shows whether the campaign changes anything.
- **Next time:** use rider-level data, if available, to count people instead of trips.

## Repository map

| Folder or file | What's in it |
|---|---|
| [`docs/1_ask/`](docs/1_ask/) | Agreed questions, definitions and rules |
| [`docs/2_prepare/`](docs/2_prepare/) | Data source and completeness checks |
| [`docs/3_process/`](docs/3_process/) | Cleaning audit |
| [`docs/4_analyse/`](docs/4_analyse/) | Results for each question |
| [`docs/5_share/`](docs/5_share/) | Report, slides, dashboard guide |
| [`docs/6_act/`](docs/6_act/) | Final recommendations |
| [`scripts/`](scripts/), [`sql/`](sql/) | All code, numbered in run order |
| [`exports/`](exports/) | Saved output of every script |
| [`docs/project/`](docs/project/) | Plan, stage records, change log |
| [`prompts/`](prompts/) | How AI was used at each stage |
| [`ai_log.md`](ai_log.md) | Every AI-assisted step and error |

---

**Author:** Chhoulong Banh · [LinkedIn](https://www.linkedin.com/in/chhoulongbanh/) · December 2026

**Data licence:** Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago. Raw data isn't republished here.
