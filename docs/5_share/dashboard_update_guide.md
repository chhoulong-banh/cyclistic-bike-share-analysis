# Updating the Cyclistic dashboard — beginner guide

*Written 2026-12-06 for the project owner. No Tableau experience assumed. About 60 minutes.*

---

## 1. What you are doing, in plain words

Your dashboard is on Tableau Public. It has **two pages**:
- **Page 1 – "1. How they ride"**: three charts showing when casual riders and members ride.
- **Page 2 – "2. When and where"**: a results table and two bar charts.

**The numbers are correct. Some words are not.** A few titles and labels say more than the data shows. You will change **words only**: no numbers, no charts, no colours.

| # | What you'll change | Where | Why |
|---|---|---|---|
| 1 | The big title at the top of page 2 | Page 2 | It says casual trips happen "when **and** where" members ride. Most of them match on time **or** place, not both. |
| 2 | The small print at the bottom of page 2 | Page 2 | To explain the 27–34% range and the exact rush-hour times |
| 3 | The small print at the bottom of page 1 | Page 1 | To say the hour chart shows weekday trips only |
| 4 | The station chart's axis name | Page 2 | *"Casual trips"* is vague; the plain name says what each bar counts |
| 5 | The results table: one column name, the word "held", and some row names | Page 2 | "held" sounds like a lasting trend; row names need exact times |
| 6 | The names of the eight bars in "Trips by segment" | Page 2 | To say "any of the three rules" instead of "any of these" |
| 7 | The pop-up text when you hover over a chart | Both pages | It shows computer names like `member_casual` |
| 8 | Save and publish | — | So the live link updates |

**Do the jobs in order.** After each one, check that the screen matches the *"You should see"* line. If it doesn't, stop and tell Claude what you see. A screenshot helps.

---

## 2. Words you will see

| Word | What it means |
|---|---|
| **Tableau Public app** | The free Tableau program on your computer (blue-and-orange icon). You used it to build the dashboard. Not the website. |
| **Workbook** | The whole Tableau file: both pages plus the charts behind them. Yours is called **Cyclistic: Casual riders vs members**. |
| **Dashboard** | One finished page that readers see. You have two: `1. How they ride` and `2. When and where`. |
| **Sheet** | One single chart. Dashboards are made of sheets. You have six: Weekday hours, Day of week, Month, Segments, Member-heavy stations, Scorecard. |
| **Tab** | The name buttons along the **bottom** of the Tableau window. Click one to open that sheet or dashboard. |
| **Hidden sheet** | Sheets are hidden so readers only see the two dashboards. You'll unhide them to edit and hide them again at the end. |
| **Data pane** | The list of field names down the **left** side of a sheet. |
| **Field** | A column from your data, e.g. `station` or `trips_casual`. |
| **Tooltip** | The small box that pops up when you hover the mouse over a bar or line. |
| **Marks card** | A small panel on the left, under "Filters", with buttons labelled **Color, Size, Label, Detail, Tooltip**. |
| **Alias** | A display name. It changes the words shown, not the data. |
| **Text box** | A box of words placed on a dashboard, e.g. the headline at the top and the small print at the bottom. |

---

## 3. Where things are on the screen

When a **sheet** tab is open, the Tableau window looks roughly like this:

```
┌──────────────────────────────────────────────────────────────────┐
│ File  Data  Worksheet  Dashboard  Analysis  Map  Format ...      │ ← menu bar (top)
├────────────────┬─────────────────────────────────────────────────┤
│ DATA PANE      │  Columns: [ pill ][ pill ]                       │ ← shelves
│ (field list)   │  Rows:    [ pill ]                               │
│  station       ├─────────────────────────────────────────────────┤
│  trips_casual  │                                                  │
│  ...           │                                                  │
│────────────────│            THE CHART                             │
│ FILTERS        │                                                  │
│────────────────│                                                  │
│ MARKS CARD     │                                                  │
│ [Color][Size]  │                                                  │
│ [Label][Detail]│                                                  │
│ [Tooltip]  ←───┼── the Tooltip button you'll use in Job 7         │
├────────────────┴─────────────────────────────────────────────────┤
│ 1. How they ride │ 2. When and where │ Weekday hours │ ...        │ ← tabs (bottom)
└──────────────────────────────────────────────────────────────────┘
```

When a **dashboard** tab is open, the left side changes to a *Dashboard* panel, and the middle shows the finished page with its headline and small print.

---

## 4. Before you start: make a backup (10 minutes)

**Why:** if anything goes wrong, you can get the old version back. **Don't skip this.**

1. Open your web browser and go to:
   `https://public.tableau.com/app/profile/chhoulong.banh/viz/CyclisticCasualridersvsmembers/1_Howtheyride`
2. Wait until you see three charts.
3. Under the charts there is a row of small icons. Click the one that looks like an **arrow pointing down into a tray** (Download).
   - *You should see* a small window with choices such as *Image*, *PDF*, *Tableau Workbook*.
4. Click **Tableau Workbook**, then **Download**.
   - *You should see* a file ending in **.twbx** in your **Downloads** folder.
5. Move that file into this folder on your computer:
   `D:\SourceCode\GitHub\cyclistic-bike-share-analysis\private\backups\`
6. Rename it `2026-12-06_dashboard_v2.twbx`.
7. **Test the backup:** open the Tableau Public app → menu **File → Open…** → choose that file → **Open**.
   - *You should see* the two page tabs at the bottom.
   - Close it: **File → Close**. If it asks to save, click **No / Don't Save**.

**If there is no Download icon, or no "Tableau Workbook" choice:** stop and tell Claude. **Don't continue without a backup.**

---

## 5. Open the dashboard for editing (5 minutes)

1. Open the **Tableau Public app** on your computer.
2. Menu **File → Open from Tableau Public…**
3. Sign in if asked.
4. Click **Cyclistic: Casual riders vs members** → **Open**.
   - *You should see* two tabs at the bottom: **1. How they ride** and **2. When and where**.
5. **Right-click** the tab **1. How they ride** → click **Unhide All Sheets**.
   - *You should see* six more tabs appear at the bottom: **Weekday hours, Day of week, Month, Segments, Member-heavy stations, Scorecard**.

You're ready.

---

## 6. The jobs

### Job 1 — Page 2 headline (2 minutes)

1. Click the tab **2. When and where** at the bottom.
2. At the very top-left of the left panel, make sure **Default** is selected (not *Phone*).
3. **Double-click** the big title at the top of the page. It currently says:
   *27–34% of casual trips happen when and where members ride*
   - *You should see* a window called **Edit Text**.
4. Press **Ctrl+A** to select all the text, then type:

   ```
   27–34% of casual trips meet a timing, station or route rule
   ```

5. Press **Ctrl+A** again. Make sure the size box shows **16** and **B** (bold) is on.
6. Click **OK**.
   - *You should see* the new title at the top of page 2.

**Stuck?** If double-clicking opens something else, click once on the title (a grey border appears), click the small **▼** on the border's top-right, then **Edit Text…**.

---

### Job 2 — Page 2 small print (5 minutes)

1. Stay on **2. When and where**.
2. **Double-click** the small print at the very bottom of the page (it starts *"% = share of each rider type's own trips…"*).
   - *You should see* the **Edit Text** window.
3. Press **Ctrl+A**, then type these **three lines**. Press **Enter** at the end of line 1 and line 2:

   ```
   Bars: % of each rider type's own 2025 trips; trips, not riders. Hover any bar for details.
   27–34% = trips meeting any of the three rules, each counted once. The range comes only from the rush-hour window: wide = weekday trips starting 7:00–9:59 or 16:00–18:59; narrow = 7:00–8:59 or 16:00–17:59 (Chicago time).
   Data: Divvy / Lyft Bikes and Scooters, LLC (Divvy Data License Agreement). Method: github.com/Chhoulong-Banh/cyclistic-bike-share-analysis
   ```

4. Press **Ctrl+A**, set the size to **9**, then click **OK**.
5. **If the text is cut off** (you can't see all three lines): click the small print once → on the left, click the **Layout** tab → find **Height** → make the number bigger until all three lines show. **Don't make the font smaller.**

---

### Job 3 — Page 1 small print (3 minutes)

1. Click the tab **1. How they ride**. Make sure **Default** is selected at the top-left.
2. **Double-click** the small print at the bottom.
3. Press **Ctrl+A**, then type (one line):

   ```
   % = share of each rider type's own 2025 trips (hour chart: share of weekday trips only); trips, not riders; hours by trip start, Chicago time. Data: Divvy / Lyft Bikes and Scooters, LLC (Divvy Data License Agreement). Method: github.com/Chhoulong-Banh/cyclistic-bike-share-analysis
   ```

4. **Ctrl+A** → size **9** → **OK**.
5. If it's cut off, increase **Height** as in Job 2, step 5.

---

### Job 4 — Station chart axis name (3 minutes)

1. Click the tab **Member-heavy stations** at the bottom.
   - *You should see* 22 horizontal bars with station names on the left.
2. In the **Data pane** (the field list on the left), find the field called **Casual trips**. If you can't find it, look for **trips_casual** instead.
3. **Right-click** it → **Rename**.
4. Type `Casual trips starting or ending here` and press **Enter**.
   - *You should see* the words under the bars change to **Casual trips starting or ending here**.
   - Each bar counts the casual trips that start or end at that station; a trip that starts and ends at the same station counts once.
5. **Check:** the top bar is **Kingsbury St & Kinzie St** and its value is **17,634**.

**Stuck?** If there's no **Rename** in the menu, you right-clicked the coloured box at the top (a "pill"). Right-click the name in the **left-hand list** instead.

---

### Job 5 — Results table: column name and "held" (5 minutes)

1. Click the tab **Scorecard**.
   - *You should see* a table with six rows and columns for 2024 and 2025.
2. In the **Data pane** on the left, find **2024 → 2025**. If it's not there, look for **status_2024_2025**.
3. **Right-click** it → **Rename** → type `Same verdict in both years?` → press **Enter**.
4. In the table, find a cell that says **held**. **Right-click the word "held"** → click **Edit Alias…**.
5. Type `yes` → **OK**.
   - *You should see* all six rows now say **yes**.
   - If **Edit Alias…** isn't in the menu, skip steps 4–5. That's fine.

---

### Job 6 — Results table: row names (5 minutes)

Stay on **Scorecard**. For each row in the table below:
1. **Right-click the row's name** in the left part of the table (the words, not the numbers).
2. Click **Edit Alias…**.
3. Type the new name → **OK**.

| The row now says | Type this instead |
|---|---|
| *Rush-hour trips, wide (%)* — or *Weekday rush-hour trips, decided window 7-9 / 16-18 (%)* | `Weekday trips starting 7:00–9:59 or 16:00–18:59 (%)` |
| *Rush-hour trips, narrow (%)* — or *Weekday rush-hour trips, literal window 7-8 / 16-17 (%)* | `Weekday trips starting 7:00–8:59 or 16:00–17:59 (%)` |
| *Trips at member-heavy busy stations (%)* | `Trips touching the 22 member-heavy stations (%)` |
| *Jun-Aug trips (%)* | `June–August trips (%)` |

Leave *Weekend trips (%)* and *Median ride length (min)* as they are.

- *You should see* the new row names. If a name is cut off, use the menu **Format → Cell Size → Wider** (repeat if needed).
- **Check:** the 2025 column for the first row still says **25.4 vs 38.6 = PASS**.

---

### Job 7 — The bar names in "Trips by segment" (5 minutes)

This is the only job where you paste a block of text into a formula box. Copy it exactly.

1. Click the tab **Segments**.
   - *You should see* eight pairs of bars (blue casual, orange member).
2. In the **Data pane** on the left, find **Segment label**. **Right-click** it → **Edit…**
   - *You should see* a window with a formula that starts with `CASE`.
3. Click inside the formula box, press **Ctrl+A**, then paste this whole block:

   ```
   CASE [seg_order]
   WHEN 1 THEN "Rush hours (wide)"
   WHEN 2 THEN "Rush hours (narrow)"
   WHEN 3 THEN "Member-heavy stations"
   WHEN 4 THEN "Member-heavy routes"
   WHEN 5 THEN "Rush hours at those stations or routes (wide)"
   WHEN 6 THEN "Rush hours at those stations or routes (narrow)"
   WHEN 7 THEN "Any of the three rules (wide)"
   WHEN 8 THEN "Any of the three rules (narrow)"
   END
   ```

4. Look at the bottom-left of the window. It must say **The calculation is valid**. Then click **OK**.
   - *You should see* the new bar names.
5. **Check:** hover the blue bar for **Any of the three rules (wide)** → **33.5%**.

**Stuck?** If it says *contains errors*, press **Ctrl+A** in the box and paste the whole block again, from `CASE` to `END`.

---

### Job 8 — Hover pop-ups (tooltips) (20 minutes)

**What you're doing:** replacing the pop-up text with plain sentences. You'll do this on all six sheets, the same way each time.

**How to edit a pop-up (the same every time):**
1. Click the sheet's tab at the bottom.
2. On the **Marks card** (left side), click the button labelled **Tooltip**.
   - *You should see* a window called **Edit Tooltip** with some text in it.
3. Click inside the big text box. Press **Ctrl+A**, then **Delete**. The box is now empty.
4. Build the new text by following the table for that sheet, top row to bottom row:
   - **Type** = type the grey text exactly. Watch for spaces at the start or end.
   - **Insert** = click **Insert ▼** at the top-right of the window and pick the field named. It appears in grey brackets, like `<station>`. Don't type field names yourself.
   - **Enter** = press the Enter key for a new line.
5. Click **OK**, then hover over a bar or line to check.

**If the field name isn't in the Insert list:** use the second name shown in brackets. Some fields still have their old names.

#### 8a — Weekday hours
| Step | Do | What |
|---|---|---|
| 1 | Insert | **Rider type** (or **member_casual**) |
| 2 | Type | ` trips starting at hour ` |
| 3 | Insert | **start_hour** |
| 4 | Type | ` on weekdays: ` |
| 5 | Insert | **% of weekday trips** (or **Share within day type**) |
| 6 | Type | ` of that rider type's 2025 weekday trips` |

*You should see* (hover hour 17, blue line): **casual trips starting at hour 17 on weekdays: 11.0% of that rider type's 2025 weekday trips**

#### 8b — Day of week
| Step | Do | What |
|---|---|---|
| 1 | Insert | **day_name** |
| 2 | Type | `, ` |
| 3 | Insert | **Rider type** (or **member_casual**) |
| 4 | Type | `: ` |
| 5 | Insert | **% of trips** (or **Share of rider type**) |
| 6 | Type | ` of that rider type's 2025 trips` |

*You should see* (blue Saturday bar): **Sat, casual: 20.6% of that rider type's 2025 trips**

#### 8c — Month
Same as 8b, but in step 1 insert **Month of month_start** instead of **day_name**.
*You should see* (blue line, August): **Aug, casual: 16.9% of that rider type's 2025 trips**

#### 8d — Segments
| Step | Do | What |
|---|---|---|
| 1 | Insert | **Segment label** |
| 2 | Type | `, ` |
| 3 | Insert | **Rider type** (or **member_casual**) |
| 4 | Type | `: ` |
| 5 | Insert | **% of trips** (or **% of rider type's trips**) |
| 6 | Type | ` of that rider type's 2025 trips` |

*You should see* (blue bar, Any of the three rules (wide)): **Any of the three rules (wide), casual: 33.5% of that rider type's 2025 trips**

#### 8e — Member-heavy stations
| Step | Do | What |
|---|---|---|
| 1 | Insert | **station** |
| 2 | Type | `: ` |
| 3 | Insert | **Casual trips starting or ending here** (or **trips_casual**) |
| 4 | Type | ` casual trips started or ended here in 2025` |

*You should see* (top bar): **Kingsbury St & Kinzie St: 17,634 casual trips started or ended here in 2025**

#### 8f — Scorecard
| Step | Do | What |
|---|---|---|
| 1 | Insert | **Measure** (or **measure**) |
| 2 | Type | `, ` |
| 3 | Insert | **Year** (or **trip_year**) |
| 4 | Type | `: casual vs member = ` |
| 5 | Insert | **Result** (the field that fills the table cells) |

*You should see* (2025, ride-length row): **Median ride length (min), 2025: casual vs member = 11.89 vs 8.74 = FAIL**

**Only fields used in the chart appear in the Insert list.** If **Result** isn't listed, check it's on the **Text** button of the Marks card (it fills the table cells).

---

### Job 9 — Check, hide the sheets, save (10 minutes)

1. **Quick check:** hover these and compare:
   - Page 1, Weekday hours chart, hour 17, blue line → **11.0%**
   - Page 2, Segments, *Any of the three rules (wide)*, blue → **33.5%**
   - Page 2, Stations, top bar → **17,634**
2. **Phone view** (on each of the two page tabs):
   - On the left panel, click **Device Preview**, then choose **Phone** at the top.
   - Scroll down. Check the new title and small print are readable and not cut off.
   - If the small print is cut off, click it → **Layout** tab → make **Height** bigger.
   - Click **Device Preview** again to leave.
3. **Hide the six sheets:** right-click each of these tabs → **Hide Sheet**: Weekday hours, Day of week, Month, Segments, Member-heavy stations, Scorecard.
   - *You should see* only the two page tabs left.
4. **Save:** menu **File → Save to Tableau Public**. You can also press **Ctrl+S**.
   - **Do not** use "Save As". It makes a second copy online with a new link.
   - *You should see* your web browser open the updated dashboard.

---

### Job 10 — Check the live page and tell Claude (5 minutes)

1. Open the link from section 4, step 1.
2. Page 2: the new headline and three-line small print are there.
3. Hover a few bars: the pop-ups are plain sentences.
4. **Tell Claude it's done.** Claude will then open the live page, check every value, and take screenshots for the record.

---

## 7. Checklist

- [ ] Backup `.twbx` saved and tested (section 4)
- [ ] Workbook open, six sheets unhidden (section 5)
- [ ] Job 1 — page 2 headline
- [ ] Job 2 — page 2 small print (3 lines)
- [ ] Job 3 — page 1 small print
- [ ] Job 4 — "Casual trips starting or ending here" (top bar 17,634)
- [ ] Job 5 — "Same verdict in both years?" and "yes"
- [ ] Job 6 — four row names
- [ ] Job 7 — eight bar names (33.5% check)
- [ ] Job 8 — six pop-ups
- [ ] Job 9 — checks, phone view, sheets hidden, **Save** (not Save As)
- [ ] Job 10 — live page checked, Claude told

**If anything doesn't match the "You should see" line, stop and send Claude a screenshot.** That's quicker than guessing.

---

*Sources for the check values: `docs/4_analyse/analysis_results.md` (11.0%, 20.6%, 16.9%, 25.4%, 33.5%, 17,634) and `exports/l2_scorecard.csv` (25.4 vs 38.6, 11.89 vs 8.74). The detailed technical version of these edits is Part P of `docs/5_share/dashboard_build_reference.md`.*
