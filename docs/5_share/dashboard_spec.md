**Status: Draft** (2026-12-11) · Senior Data Analyst and Data Analyst (Claude) · for QA, then the owner builds (plan step 5.2)

# Dashboard specification and build guide (Tableau Public)

A click-by-click guide for building the dashboard in **Tableau Public (desktop app, Windows)**. You don't need to know Tableau: follow the steps in order and check the number at the end of each sheet. If the check fails, stop and look at the "If something looks wrong" table under that sheet.

**Time:** about 1–2 hours in total. You can stop after any Part; Tableau keeps your work when you save.

## What you're building
Two pages in one workbook:

| Page | Tab name | Purpose | Charts |
|---|---|---|---|
| 1 | `1. How they ride` | How casual and member trips differ (the case's core question) | Weekday trips by start hour · Trips by day of week |
| 2 | `2. Who, when, where` | The three findings behind the recommendations | Who: everyday-style share by year · When: spring vs summer · Where: the 10 corners · a text box on timing |

**Names (fixed, don't change later)**
| What | Name |
|---|---|
| Workbook (Tableau Public title) | `Cyclistic: Who, when and where to convert casual riders` |
| Page 1 tab | `1. How they ride` |
| Page 2 tab | `2. Who, when, where` |
| Sheets (hidden when published) | Weekday hours · Day of week · Who · When · Where |

*This is a new workbook. Your earlier one (`Cyclistic: Casual riders vs members`) stays as it is; don't overwrite it.*

**Rules (from the project plan)**
- Every share is **calculated in Tableau from the trip counts**, never typed in.
- Every chart has a **check value** from the accepted results. If the check fails, the chart is built wrong.
- Every number on the page must also be in the results document.
- **Save with File → Save to Tableau Public (Ctrl+S) only. Never Save As**: a new name creates a new viz and a new link.
- Colours: **casual `#257DE0`** (blue), **member `#F47230`** (orange). Page 2 adds **everyday-style `#0B4E9B`** (dark blue) and **spring `#9AA5B1`** (grey); site types have their own palette, never the casual/member colours: **visitor site `#7B4FB0`** (purple), **member-busy `#008C7A`** (teal), **other `#A6761D`** (ochre). Contrast and colour-blind separation of all added shades checked with a palette validator (2026-12-11). This spec is the single source for these added colours until they are added to plan §8. Every colour also has a word on the chart (legend or label), never colour alone.

**Data files** (small summary tables, counts only; made by `scripts/17_dashboard_data.py` from the saved query outputs; no trip-level data):
| File | What's in it | Used by |
|---|---|---|
| `exports/dashboard/hour_weekday_2025.csv` | Weekday trips by start hour, 2025, casual and member | Weekday hours |
| `exports/dashboard/day_of_week.csv` | Trips by day of week, 2024 and 2025 | Day of week |
| `exports/dashboard/who_share.csv` | Casual trips and everyday-style trips by year | Who |
| `exports/dashboard/month.csv` | Trips by month, by rider type and trip style, both years | When |
| `exports/dashboard/corners.csv` | The 10 recommended corners, trips and ranks both years, site type | Where |

---

## Part A — The Tableau screen (read once)
| Area | Where | What it does |
|---|---|---|
| **Data pane** | Left column | The fields (columns) of your file. **Abc** = text, **#** = number, **=#** = a field you calculated |
| **Columns shelf** | Strip at the top labelled "Columns" | Fields here go **across** (x-axis) |
| **Rows shelf** | Strip below, "Rows" | Fields here go **up and down** (y-axis) |
| **Filters shelf** | Box on the left, above Marks | Keep only some values (e.g. 2025) |
| **Marks card** | Below Filters (Color, Size, Label, Tooltip) | How the marks look; a field on **Color** = one colour per value |
| **Canvas** | Middle | The chart |
| **Tabs** | Bottom | Data Source, sheets, dashboards |

A field dropped on a shelf becomes a **pill**. **Green** pill = continuous (an axis); **blue** pill = discrete (categories). Each pill has a **▼** on its right end that opens its menu.

---

## Part B — The data files (already made)
The five CSV files are already in `exports\dashboard\` (made by the analyst on 2026-12-11 with `scripts/17_dashboard_data.py`; all checks passed). Nothing to do here.
*Only if a file is missing or the results change:* in PowerShell, from the repo folder, run `python scripts/17_dashboard_data.py`. It ends with **All checks passed**; if it says CHECK FAILED, stop and tell the analyst.

---

## Part C — Connect the five files
1. Open **Tableau Public**. On the Start page: **Connect → To a File → Text file**.
2. Open `exports\dashboard\hour_weekday_2025.csv`.
3. Add the other four: in the **Data Source** tab, left pane, click **Add** (next to *Connections*) → **Text file** → pick `day_of_week.csv`. Repeat for `who_share.csv`, `month.csv`, `corners.csv`.
   - Each file opens as its **own connection** (they aren't joined). That's what we want: each sheet uses one file.
   - If Tableau puts two files side by side with a line between them (a "relationship"), drag the second file away from the canvas and add it as a separate connection instead.
4. Check the field types in each connection: numbers show **#**, names show **Abc**. In `month.csv`, `month_start` should show a calendar icon; if it shows **Abc**, right-click it → **Change Data Type → Date**.

---

## Part D — Sheet "Weekday hours" (page 1)
**Shows:** % of each rider type's **weekday** trips that start in each hour, 2025. Two lines.
**Data:** `hour_weekday_2025`.

1. Click **Sheet 1** at the bottom. Top-left of the Data pane, pick the **hour_weekday_2025** connection.
2. **Calculated field:** menu **Analysis → Create Calculated Field…** → name `% of weekday trips` → formula:
   `SUM([trips]) / MIN({FIXED [rider_type] : SUM([trips])})` → it should say *The calculation is valid* → **OK**.
   *Why:* the bottom of the fraction is all of that rider type's weekday trips, so each line adds up to 100%.
3. **Percentage format:** in the Data pane, right-click `% of weekday trips` → **Default Properties → Number Format… → Percentage → 1 decimal place → OK**.
4. Drag `start_hour` to **Columns**. If the pill says `SUM(start_hour)`: **▼ → Dimension**, then **▼ → Discrete** (blue; labels 0–23).
5. Drag `% of weekday trips` to **Rows**.
6. Drag `rider_type` onto **Color** (Marks card).
7. If you see bars, not lines: Marks card dropdown (*Automatic*) → **Line**.
8. **Colours:** click **▼** on the colour legend (top right) → **Edit Colors…** → click **casual** → **Choose Color…** (or double-click) → type `#257DE0` in the HTML field → **OK**; **member** → `#F47230` → **OK** → **OK**.
9. **Check:** hover hour **17**: casual **11.0%**, member **11.9%**. Hover hour **8**: member **8.4%**, casual **4.3%**.
10. Rename the tab: double-click **Sheet 1** → `Weekday hours`.

| You see | Cause | Fix |
|---|---|---|
| One dot or one bar | `start_hour` still a SUM | Step 4 |
| One line only | `rider_type` not on Color | Step 6 |
| Hour 17 shows 0.11 | Percentage format not set | Step 3 |
| Hour 17 casual ≠ 11.0% | Wrong formula or wrong connection | Step 1–2 |

---

## Part E — Sheet "Day of week" (page 1)
**Shows:** % of each rider type's trips on each day, 2025. Grouped bars.
**Data:** `day_of_week`.

1. New sheet: bottom bar → **New Worksheet** icon. Pick the **day_of_week** connection (top of the Data pane).
2. Calculated field `% of trips`: `SUM([trips]) / MIN({FIXED [trip_year], [rider_type] : SUM([trips])})` → **OK**. Set Percentage, 1 decimal (as Part D step 3).
3. Drag `day_name` to **Columns**; then `rider_type` to **Columns**, to the right of `day_name`.
4. Drag `% of trips` to **Rows**. Drag `rider_type` onto **Color**.
5. **2025 only:** drag `trip_year` to **Filters** → if asked, choose **All values** → **Next** → min **2025**, max **2025** → **OK**.
6. **Calendar order:** `day_name` pill **▼ → Sort…** → Sort By **Field** → Ascending → Field **day_of_week**, Aggregation **Minimum** → close. Order: Sun … Sat.
7. Hide repeated labels: right-click the *casual / member* labels under the bars → untick **Show Header**.
8. **Check:** casual **Sat 20.6%**, casual **Sun 16.5%**.
9. Rename the tab: `Day of week`.

| You see | Fix |
|---|---|
| Casual Saturday about 7% | Wrong formula: the FIXED part must include `trip_year` and `rider_type` |
| Values about half | 2024 included: step 5 |
| Days alphabetical | Step 6 |
| One bar per day | Step 3: `rider_type` must also be on Columns |

---

## Part F — Sheet "Who" (page 2)
**Shows:** everyday-style trips as a % of casual trips, 2024 and 2025, against the 30% threshold.
**Data:** `who_share`.

1. New sheet; pick **who_share**.
2. Calculated field `Everyday-style share`: `SUM([everyday_trips]) / SUM([casual_trips])`. Percentage, 1 decimal… then change to **2 decimals** for this field only (the check needs 43.74%).
3. Drag `trip_year` to **Columns** (**▼ → Dimension**, **Discrete** if needed). Drag `Everyday-style share` to **Rows**. You get two bars.
4. Colour: Marks card **Color** → **Edit…** / colour box → `#0B4E9B`.
5. **Label:** drag `Everyday-style share` onto **Label**.
6. **30% line:** left pane **Analytics** tab → drag **Reference Line** onto the chart → **Table** → Value: **Constant 0.3** → Label: **Custom** → type `Threshold 30%` → **OK**.
7. Axis from 0: right-click the left axis → **Edit Axis… → Range: Fixed, start 0, end 0.5** → close.
8. **Check:** 2025 **43.74%**, 2024 **42.73%**.
9. Rename: `Who`.

---

## Part G — Sheet "When" (page 2)
**Shows:** everyday-style trips in spring (Mar–May) and summer (Jun–Aug), 2024 and 2025.
**Data:** `month`.

1. New sheet; pick **month**.
2. Calculated field `Season`:
   `IF [month] >= 3 AND [month] <= 5 THEN "Spring (Mar–May)" ELSEIF [month] >= 6 AND [month] <= 8 THEN "Summer (Jun–Aug)" END` → **OK**.
3. Filters: drag `trip_style` to **Filters** → tick only **everyday-style**. Drag `Season` to **Filters** → untick **Null** → **OK**.
4. Drag `trip_year` to **Columns** (Dimension, Discrete), then `Season` to **Columns** to its right. Drag `trips` to **Rows** (shows `SUM(trips)`).
5. Drag `Season` onto **Color**: Spring `#9AA5B1`, Summer `#0B4E9B`.
6. Drag `trips` onto **Label**.
7. **Check:** 2025 spring **167,988**, summer **364,912**; 2024 spring **182,257**, summer **364,274**.
8. Rename: `When`.

*(The ratio 0.46 is written in the chart title on the dashboard, not calculated here: it's spring ÷ summer from the two checked bars.)*

---

## Part H — Sheet "Where" (page 2)
**Shows:** the 10 recommended corners, ranked by everyday-style casual trips in 2025, coloured by site type.
**Data:** `corners`.

1. New sheet; pick **corners**.
2. Drag `corner` to **Rows**, `trips_2025` to **Columns** (horizontal bars).
3. **Sort by value:** `corner` pill **▼ → Sort… → By Field → Descending → trips_2025 (Sum)** → close. Navy Pier at the top.
4. Drag `site_type` onto **Color**: **visitor site** `#7B4FB0`, **member-busy** `#008C7A`, **other** `#A6761D`. Then drag `site_type` onto **Label** too, so each bar carries its word.
5. Drag `trips_2025` onto **Label**.
6. **Tooltip:** drag `rank_2024` onto **Tooltip** (shows the 2024 rank on hover).
7. **Check:** Navy Pier **30,889**; Canal St & Madison St **9,498** (member-busy); 10 bars.
8. Rename: `Where`.

---

## Part I — Dashboard page 1: `1. How they ride`
1. **New dashboard:** bottom bar → **New Dashboard** icon. Left pane → **Size → Fixed size → Desktop Browser (1000 × 800)**.
2. Drag **Weekday hours** onto the canvas (top two thirds). Drag **Day of week** into the bottom third.
3. **Headline** (Objects → **Text**, top edge), size 16, bold:
   `8.4% of member weekday trips start at 8am; casual 4.3%`
4. **Chart titles** (double-click each title → Ctrl+A → type):
   - `Weekday trips by start hour (member trips peak at 8am and 5pm; casual at 5pm)`
   - `Trips by day of week (37% of casual trips are at weekends, 23% of member)`
5. **Legend:** click the Weekday hours chart → **▼** on its border → **Legends → Color Legend (rider_type)** → place top right.
6. **Footnote** (Objects → Text, bottom edge), size 9, one line:
   `% = share of each rider type's own trips. 2025 bike trips, Chicago time. Trips, not riders. 2024–2025 data, up to 11 months older than the newest published data. Data: Divvy trip data, Lyft Bikes and Scooters, LLC (Divvy Data License Agreement); City of Chicago. Simulated case study.`
7. Name the tab: `1. How they ride`.
8. **Check on the dashboard:** hour 17 casual 11.0%; Saturday casual 20.6%.

## Part J — Dashboard page 2: `2. Who, when, where`
1. New dashboard; Size: **Fixed, Desktop Browser (1000 × 800)**.
2. Layout: **Where** on the left half (full height). **Who** top right; **When** below it.
3. **Headline** (top), size 16 bold: `43.7% of casual trips already look like member trips`
4. **Chart titles:**
   - Who: `Who: everyday-style share of casual trips (threshold 30%)`
   - When: `When: summer. Spring was 0.46 of summer in 2025 (2024: 0.5003, just above 0.50)`
   - Where: `Where: the 10 busiest stable corners for everyday-style casual trips; 7 are visitor sites`
5. **Timing text box** (Objects → Text, bottom right), size 10:
   `Timing on site: the campaign team chooses. Busiest stable slots: Mon, Wed, Thu, Fri 15:00–18:00 and Fri 12:00–15:00. They hold 34.5% as an average of the corners' shares, below the 40% planning cutoff (35.1% of all visits).`
6. **Footnote**, size 9:
   `Everyday-style = casual trip, Mon–Fri, starting 06:00–19:59, 30 minutes or less. Member-busy corner = in the member top 10 (not a trip purpose); visitor-site labels are a judgement. Trips, not riders. 2024–2025 data, up to 11 months older than the newest published data. Data: Divvy trip data, Lyft Bikes and Scooters, LLC (Divvy Data License Agreement); City of Chicago. Simulated case study.`
7. Legends: show the **site_type** legend (from Where) and the **Season** legend (from When).
8. Name the tab: `2. Who, when, where`.
9. **Check on the dashboard:** Who 2025 43.74%; When 2025 spring 167,988 and summer 364,912; Where Navy Pier 30,889.

## Part J2 — Text alternatives (accessibility, both pages)
For each chart on each dashboard: click the chart → **▼** on its border → **Edit Alt Text…** (if your version has it; otherwise add the same sentence to the chart's **Caption**: Worksheet → Show Caption) → type:
| Chart | Alt text |
|---|---|
| Weekday hours | `Line chart: share of weekday trips by start hour, 2025. Member trips peak at 8am (8.4%) and 5pm (11.9%); casual trips peak at 5pm (11.0%).` |
| Day of week | `Bar chart: share of trips by day, 2025. Casual trips peak on Saturday (20.6%); member trips are spread across weekdays.` |
| Who | `Bar chart: everyday-style share of casual trips, 42.73% in 2024 and 43.74% in 2025, against a 30% threshold.` |
| When | `Bar chart: everyday-style casual trips, spring vs summer. 2025: 167,988 vs 364,912 (0.46). 2024: 182,257 vs 364,274 (0.5003).` |
| Where | `Bar chart: the 10 corners with most everyday-style casual trips, 2025, from Navy Pier (30,889) to Dusable Harbor (8,776); 7 visitor sites, 2 member-busy, 1 other.` |
Every colour on the dashboard also has a word (legend or label), so nothing depends on colour alone.

## Part K — Phone layout (both pages)
For each dashboard tab:
1. Left pane → **Device Preview** → Device type **Phone** → **Add Phone Layout**.
2. With **Phone** selected (not *Default*), Layout → **Custom** if offered.
3. **Layout** tab → **Item hierarchy**: order the items top to bottom as on the desktop (headline → legend → charts → text boxes → footnote).
4. Click each chart → **Fit: Fit Width**, **Height 350** (Where: **450**).
5. Click each text box → **Fit Width**.
6. Scroll the preview: every title readable, nothing cut off. Click **Device Preview** again to exit.

## Part L — Publish
1. **Page order:** drag `1. How they ride` to the left of `2. Who, when, where`.
2. **Hide the sheets:** right-click each of the 5 sheet tabs → **Hide Sheet**.
3. **File → Save to Tableau Public As…** (first time only) → sign in → name exactly `Cyclistic: Who, when and where to convert casual riders` → **Save**. From then on, use **Ctrl+S** only.
4. On the viz page in your browser → **⚙ Edit Details** → turn on **Show Sheets as Tabs** → **Save**.
5. **Check on a real phone:** both tabs show; tap hour 17 on page 1 (casual 11.0%); page 2 headline reads 43.7%.
6. Send the analyst: the link (without `?publish=yes`), and four screenshots (each page on desktop and on the phone).

| You see | Cause | Fix |
|---|---|---|
| No **Add Phone Layout** | Device Preview off or Phone not chosen | Part K step 1 |
| Desktop layout changed | Edited while **Default** was selected | Select **Phone** first |
| A second viz on your profile | Used Save As or changed the name | Delete the extra (**⋯ → Delete**); use Ctrl+S |
| Only page 1 online | Tabs setting off | Part L step 4 |
| A check value differs | A filter or formula is wrong | Go back to that sheet's table |

---

## Check values (for QA and for you)
| Chart | Check | From the results |
|---|---|---|
| Weekday hours | 17:00 casual 11.0%, member 11.9%; 08:00 member 8.4%, casual 4.3% | Addendum, time of day |
| Day of week | Casual Sat 20.6%, Sun 16.5% (weekend 37.1%); member weekend 23.3% | §5 |
| Who | 2025 43.74%, 2024 42.73% | §1 |
| When | 2025 167,988 / 364,912 (0.460); 2024 182,257 / 364,274 (0.5003) | §2 |
| Where | 10 corners; Navy Pier 30,889; member-busy Kingsbury St & Kinzie St, Canal St & Madison St | §3 |
| Timing text | slots; 34.54% corner average vs cutoff 40%; 35.12% of all visits | §4 |

*Timing text note:* the cutoff is compared with the corner average (34.54%), and the all-visits figure (35.12%) is given separately, as Lily asked in ANALYSE-02.

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
