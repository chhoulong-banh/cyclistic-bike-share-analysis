**Status: Draft** (2026-12-11) · Senior Data Analyst and Data Analyst (Claude) · for QA, then the owner builds (plan step 5.2)

# Dashboard specification and build guide (Tableau Public)

A click-by-click guide for building the dashboard in **Tableau Public (desktop app, Windows)**. You don't need to know Tableau: follow the steps in order and check the number at the end of each sheet. If the check fails, stop and look at the "If something looks wrong" table under that sheet.

**Layout:** the approved prototype is `docs/5_share/dashboard_prototype.html`; open it in a browser beside Tableau.

**Time:** about 1–2 hours in total. You can stop after any Part; Tableau keeps your work when you save.

## What you're building
Two pages in one workbook:

| Page | Tab name | Purpose | Charts |
|---|---|---|---|
| 1 | `1. How they ride` | How casual and member trips differ (the case's core question) | Headline · three number tiles · legend · weekday trips by start hour · trips by day |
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
7. Hide the repeated *casual / member* labels (optional): right-click **one of the words "casual" or "member"** directly under the bars (not the day names at the top) → untick **Show Header**. The day names stay. If the day names disappear instead, press **Ctrl+Z** and right-click the other row of labels.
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
**Shows:** everyday-style trips as a % of casual trips, 2024 and 2025 (two bars), with the 30% threshold as a line.
**Data:** `who_share`.

1. New sheet (bottom bar → **New Worksheet** icon). At the top of the Data pane, click the **who_share** connection.
2. **Calculated field:** **Analysis → Create Calculated Field…** → name `Everyday-style share` → formula `SUM([everyday_trips]) / SUM([casual_trips])` → **OK**.
   Format it: right-click `Everyday-style share` in the Data pane → **Default Properties → Number Format… → Percentage → 2 decimal places → OK**.
3. **Bars:** drag `trip_year` to **Columns**. If the pill is green or says `SUM(trip_year)`: click its **▼ → Dimension** (it turns blue and shows 2024, 2025). Drag `Everyday-style share` to **Rows**. You now see two bars.
4. **Colour (one colour for both bars):** on the **Marks** card, click the **Color** box (the square icon, not the shelf below it) → **More Colors…** (or the colour palette button) → type `0B4E9B` in the hex/HTML field → **OK**. Both bars turn dark blue. *Nothing needs dragging onto Color: there is only one series.*
5. **Numbers on the bars:** drag `Everyday-style share` onto **Label** (Marks card). Each bar shows 42.73% and 43.74%.
6. **The 30% line:** left pane, click the **Analytics** tab (next to **Data**) → drag **Constant Line** onto the chart → drop it on the box for the vertical axis (`Everyday-style share`) → type **0.3** → **Enter**. A line appears at 30%. To show a label: right-click the line → **Edit…** → **Label: Custom** → `30% threshold` → **OK**. To make it dashed: same dialog, **Line** format → dashed.
7. **Start the axis at 0:** right-click the vertical axis → **Edit Axis…** → under **Range** choose **Fixed** (some versions say **Custom**) → Start **0**, End **0.5** → close the dialog. *If your version has no Fixed/Custom option, skip this step: Tableau starts bar axes at 0 by default.*
8. **Check:** the bar labels read **2025: 43.74%** and **2024: 42.73%**; the line sits at 30%.
9. Rename the tab: double-click it → `Who`.

| You see | Fix |
|---|---|
| One bar, or a line instead of bars | `trip_year` still green: step 3, **Dimension**; Marks dropdown → **Bar** |
| Labels show 0.44 | Step 2 format not set |
| Line at 0.3% | Type `0.3`, not `30` |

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
**Shows:** the 10 recommended corners, ranked by everyday-style casual trips in 2025, coloured by site type. Everything on this chart is **2025**.
**Data:** `corners`.

1. New sheet; pick the **corners** connection.
2. Drag `corner` to **Rows** and `trips_2025` to **Columns**. You get 10 horizontal bars.
3. **Sort, biggest at the top:** click **▼** on the `corner` pill → **Sort…** → **Sort By: Field** → **Descending** → field **trips_2025**, aggregation **Sum** → close. Navy Pier is now at the top. *(Shortcut: the small sort icon that appears when you hover the bottom axis.)*
4. **Colour by site type:** drag `site_type` onto **Color**. Then click **▼** on the colour legend (top right) → **Edit Colors…** → click **visitor site** → pick colour → **More Colors / Choose Color** → `7B4FB0` → **OK**; **member-busy** → `008C7A`; **other** → `A6761D` → **OK**.
5. **Numbers on every bar:** drag `trips_2025` onto **Label**. Tableau may show only Navy Pier's number, because it hides labels it thinks would overlap. Fix: click **Label** (Marks card) → tick **Allow labels to overlap other marks** (and check **Marks to Label: All**). All 10 numbers appear.
6. *(Removed: a second label crowds the bars. The Site type legend names each colour.)*
7. **Optional: stability on hover.** Drag `rank_2024` onto **Tooltip**. *Why 2024 here:* a corner only qualified if it was also in the **2024 top 20**, so hovering shows its 2024 rank as the proof that it's stable, not a one-year spike. The bars and labels stay 2025. Skip this step if you prefer.
8. **Check:** 10 bars; Navy Pier **30,889** at the top; Canal St & Madison St **9,498** (member-busy).
9. Rename the tab: `Where`.

| You see | Fix |
|---|---|
| Only Navy Pier has a number | Step 5: **Allow labels to overlap other marks** |
| Bars in alphabetical order | Step 3 |
| All bars one colour | Step 4: `site_type` must be on **Color** |
| A corner name is cut off | Drag the right edge of the name column wider |

---

## How the dashboard pages are built (read before Parts I and J)
The layout is the approved prototype, `docs/5_share/dashboard_prototype.html` (open it in a browser and keep it beside Tableau). Each page is a **fixed 1000 × 800** canvas built as **rows, top to bottom**, inside one **Vertical** container:

| Row | Page 1 | Page 2 | Height (about) |
|---|---|---|---|
| 1 | Headline (Text) | Headline (Text) | 50 |
| 2 | Three number tiles (three Text objects in a Horizontal container) | Three number tiles | 90 |
| 3 | Legend: Rider type (title on top, items in one row below) | Two legends side by side: Site type, Season | 55 |
| 4 | Two charts side by side: Weekday hours · Day of week | Where (left) · Who above When (right) | the rest |
| 5 | Footnote (Text) | Timing line (Text), then footnote (Text) | 40 / 30 + 40 |

**Why rows inside one Vertical container:** each legend then sits in its own row across the page, instead of a side column that takes the full 800 px height.

**Three ways to place things** (all under the left **Dashboard** pane):
- **Objects** (bottom of the pane): *Vertical*, *Horizontal*, *Text*. Drag one onto the page.
- **Sheets** (top of the pane): drag a sheet onto the page.
- **While dragging,** a grey shaded area shows where the item will land. Let go only when the grey is where you want it. Wrong place: **Ctrl+Z** and drag again.

**Setting a row's height** (steps marked ⚠ differ between versions; check on your screen): click the item → the **Layout** tab (top of the left pane) → **Size**: type the height. If there is no height box, drag the item's bottom edge up or down on the page.

---

## Part I — Dashboard page 1: `1. How they ride`
1. **New dashboard:** bottom bar → **New Dashboard** icon. Left pane → **Size → Fixed size → Desktop Browser (1000 × 800)**.
2. **The frame:** drag **Vertical** (Objects) onto the empty page. It fills the page.
3. **Row 1, headline:** drag **Text** into the Vertical container. Type `Member trips peak at 8am and 5pm; casual trips at 5pm` → select it → size **18**, **Bold** → **OK**. Height about 50.
4. **Row 2, number tiles:**
   a. Drag **Horizontal** (Objects) into the Vertical container, **below** the headline (grey line under the headline).
   b. Drag **Text** into the Horizontal container. Type three lines, then format each line (select it, then size/colour):
      - `TYPICAL TRIP` — size 9, grey `#4A5568`
      - `8.7 vs 11.9 min` — size 20, bold
      - `member vs casual (median)` — size 9, grey
   c. Drag a second **Text** into the same Horizontal container, to the **right** of the first; same pattern: `WEEKEND TRIPS` / `23% vs 37%` / `member vs casual`.
   d. Third **Text**, to the right: `TRIPS STARTING 6–9AM (ALL DAYS)` / `15.7% vs 7.4%` / `member vs casual`.
   e. Make the three equal: click the Horizontal container's grey border → **▼** → **Distribute Contents Evenly** (⚠ if missing, drag their edges). Height about 90.
5. **Row 4, charts (do this before the legend):**
   a. Drag **Horizontal** into the Vertical container, **below** the number tiles.
   b. Drag the sheet **Weekday hours** into it. Drag **Day of week** into the same Horizontal container, to the **right**.
   c. Make Weekday hours wider: drag the line between the two charts to about 60% / 40%.
6. **Row 3, the legend:** Tableau usually adds the **rider_type** legend automatically, often as a column on the right.
   a. Find the legend (box titled *rider_type* with casual/member). Drag it by its grey top bar and drop it **between the number tiles and the charts**, so the grey area is a thin full-width strip.
   b. If Tableau added no legend: click the Weekday hours chart → **▼** on its border → **Legends → Color Legend**, then move it as in (a).
   c. Items in one row under the title: click the legend → **▼** → **Arrange Items → Single Row** (⚠ check the wording on your screen).
   d. Title: click the legend → **▼** → **Edit Title…** → type `Rider type` → **OK**.
   e. If a second rider_type legend appeared, click it → **✕**.
   f. Height about 55.
7. **Chart titles** (double-click each title on the page → **Ctrl+A** → type → **OK**):
   - Weekday hours: `When weekday trips start` and a second line, size 9, grey: `% of each group's weekday trips, by start hour`
   - Day of week: `Trips by day` and a second line, size 9, grey: `% of each group's trips`
8. **Row 5, footnote:** drag **Text** to the **bottom** of the Vertical container. Type, size 9, grey:
   `2025 bike trips, Chicago time. Trips, not riders. Data: Divvy trip data, Lyft Bikes and Scooters, LLC (Divvy Data License Agreement); City of Chicago. Data up to 11 months older than the newest published. Simulated case study.`
9. **Name the page:** double-click the dashboard tab → `1. How they ride`.
10. **Compare with the prototype** (page 1): same rows in the same order. **Checks:** hover hour 17 casual **11.0%**; Saturday casual **20.6%**.

| You see | Fix |
|---|---|
| The legend is a tall column on the right | It's outside the Vertical container: drag it into the strip between tiles and charts (step 6a) |
| The number tiles are stacked, not side by side | They aren't inside the Horizontal container: Ctrl+Z, drop each onto the right edge of the previous tile |
| Charts landed beside the headline | Ctrl+Z; drop onto the bottom edge of the number-tile row |
| Text cut off in a tile | Make the row taller, or the number size 18 instead of 20 |
| Items overlap / float | You held Shift (floating). Ctrl+Z and drag without Shift |

---

## Part J — Dashboard page 2: `2. Who, when, where`
Same frame as page 1.
1. **New Dashboard** → **Size: Fixed size → Desktop Browser (1000 × 800)** → drag **Vertical** onto the page.
2. **Row 1, headline:** **Text** → `43.7% of casual trips already look like member trips` → size **18**, **Bold**.
3. **Row 2, number tiles:** **Horizontal** below the headline, three **Text** objects inside (same formatting as Part I step 4):
   - `WHO` / `43.7%` / `of casual trips are everyday-style (threshold 30%)`
   - `WHEN` / `Summer` / `spring 0.46 of summer (bar 0.50); 2024: 0.5003`
   - `WHERE` / `10 corners` / `a shortlist; campaign corners drawn at random`
   Distribute evenly; height about 90.
4. **Row 4, charts:**
   a. **Horizontal** below the number tiles.
   b. Drag **Where** into it (left).
   c. Drag **Vertical** into the same Horizontal container, to the **right** of Where.
   d. Drag **Who** into that right-hand Vertical container; then **When** into it, **below** Who.
   e. Drag the line between Where and the right-hand column to about 55% / 45%.
5. **Row 3, the two legends:**
   a. Drag **Horizontal** into the main Vertical container, **between** the number tiles and the charts.
   b. Find the **site_type** legend (from Where) and drag it into this Horizontal container. Then the **Season** legend (from When), to its right.
   c. For each: **▼ → Arrange Items → Single Row** (⚠); **▼ → Edit Title…** → `Site type` and `Season`.
   d. Remove any other legends (click → ✕). Height about 55.
6. **Chart titles:**
   - Where: `Top 10 corners for everyday-style trips` / second line, size 9, grey: `Trips starting or ending here, 2025`
   - Who: `Everyday-style share of casual trips` / `Dashed line: 30% threshold`
   - When: `Spring vs summer (everyday-style trips)` / `Trips starting March–May vs June–August`
7. **Row 5a, timing line:** **Text** below the charts, size 10: **Timing on site:** (bold) `the campaign team chooses. Starting point: Mon, Wed, Thu, Fri 3–6pm and Fri 12–3pm.`
8. **Row 5b, footnote:** **Text** at the bottom, size 9, grey:
   `Everyday-style = casual trip, Mon–Fri, starting 06:00–19:59, 30 min or less. Member-busy = in the member top 10 (not a trip purpose); visitor-site labels are a judgement. Trips, not riders. Data: Divvy trip data, Lyft Bikes and Scooters, LLC (Divvy Data License Agreement); City of Chicago. Data up to 11 months older than the newest published. Simulated case study.`
9. **Name the page:** `2. Who, when, where`.
10. **Compare with the prototype** (page 2). **Checks:** Who 2025 **43.74%**; When 2025 spring **167,988**, summer **364,912**; Where Navy Pier **30,889**.

Same troubleshooting table as Part I.

---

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
