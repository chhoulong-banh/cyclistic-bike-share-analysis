**Status: Passed QA (QA note 2: Prepare, 2026-12-09); addendum from the course reflection (§2, §3, §4, §4b) added 2026-12-09, awaiting QA in the next QA round.** · Senior Data Analyst (Claude).

# Data source record

Case deliverable: *a description of all data sources used*. Organised by the case study's seven Prepare questions. Tags: [E] evidence · [A] assumption · [U] unknown.
**Verification:** download and load **reused, checked read-only on 2026-12-09** (`scripts/04_prepare_check.sql`, run by the owner; output `exports/04_prepare_check.txt`; every value matched).

## 1. Where is the data located?
| Item | Value |
|---|---|
| Source | Divvy trip data, published at https://divvy-tripdata.s3.amazonaws.com/index.html [E] |
| Why this data | Cyclistic is fictional; the case study uses Divvy (Chicago) data as its stand-in [E, case brief] |
| Files used | 24 monthly CSV files, `YYYYMM-divvy-tripdata.csv`, January 2024 – December 2025; 2.30 GB (2,303,423,500 bytes) [E, file metadata recorded 2026-11-30] |
| Downloaded | 2024 files monthly from February 2024 to January 2025; 2025 files on 23 June 2026; checked against the download page on 30 November 2026 [E, file metadata recorded 2026-11-30] |
| Stored | Original files on the owner's machine (not in the repository; see §4). Loaded unchanged into PostgreSQL on Azure, table `raw.trips` (every field as text), with a load log `raw.load_log` [E] |

## 2. How is the data organised?
| Concept (course 3) | This data |
|---|---|
| Structure | **Structured** data: rows and columns, 13 columns, the same names and order in all 24 files [E, raw check R2] |
| Grain and format | One row per trip; `ride_id` identifies a trip; there is **no rider identifier** [E]. In course 3's terms it would be **long** data (one subject, many rows) if each rider makes several trips, which is likely but can't be observed without a rider identifier [A] |
| Population or sample | Every trip the publisher **released** for the two years, not a sample [E]. The release is a processed selection of recorded trips (the publisher says staff trips and trips under 60 seconds were removed, §7), and it is not the population of riders (§3) |
| Data types | Text: `ride_id`, station names and IDs. **Nominal**: `rideable_type` (classic, electric bike, electric scooter), `member_casual` (casual, member). Date-time: `started_at`, `ended_at`. **Continuous**: latitude and longitude |
| Primary key | `ride_id` is unique within each file; 211 trips appear in two files (May and June 2024), so it is not unique across files [E, Q6]; handled in Process |
| Metadata | *Descriptive*: file names give year and month. *Structural*: 13 columns, one row per trip. *Administrative*: publisher, download date and load log (§1) |
| Naming convention | Publisher's `YYYYMM-divvy-tripdata.csv` kept unchanged; database objects named by layer (`raw.`, `ref.`, `clean.`) |
| Data types, complete (course 3) | No **ordinal** or **Boolean** fields in the raw data; trip counts derived from it are **discrete**; ride length and coordinates are **continuous**. Boolean flags (e.g. has a start station) are created in Process |
| Database design (course 3) | `raw.trips` is one flat, denormalised table, not **normalised**: station names repeat on every trip (**redundancy**), and the 211 trips in two files are redundant rows. A **foreign key** must point to a table that holds every value as its primary key: `analysis.station_names` (Process) holds every stored station name, so trip station names reference `analysis.station_names.raw_name`. `ref.station_map` lists only a few stations and is a lookup, not a key target. `raw.load_log` holds the load metadata *(corrected after QA note 1: Process)* |
| Sort and filter (case key task) | Shown by the read-only check: rows by file, by rider type and bike type, by blank fields and by date range (Q1–Q8) |

**Size and content** [E, Q1–Q2]: 11,413,562 trips (**by file year**: 2024 files 5,860,568; 2025 files 5,552,994; trip years differ slightly because file month ≠ trip month, §7). Casual 4,151,155; member 7,262,407. Electric bike 6,585,548; classic bike 4,683,677; electric scooter 144,337.

## 3. Bias and credibility: does the data ROCCC?
| ROCCC | Assessment |
|---|---|
| **Reliable** | Inside the case story this is Cyclistic's own **first-party** data; in reality the analysts use open data published by the operator, which is not first-party to them [E]. The verdict rests on it being the operator's own record of its trips. Structurally sound: all columns and categories as expected; all dates parse [E, R2–R5, Q2, Q7]. Known faults are measured (§7) |
| **Original** | Published by the operator itself [E]. In reality, for the analysts it is **external** data (course 3): generated outside their organisation, published as open data. Inside the case story it is Cyclistic's own **internal** data, as in the "Reliable" row |
| **Comprehensive** | All released trips in both years, all 24 months present [E, Q7]; the release excludes trips the publisher removed (§7). But **no rider identifier, demographics, prices paid or trip purpose** [E], and about a third of e-bike trips have no station (§7) |
| **Current** | **Partly.** The files used end in December 2025. The publisher has since released monthly files for January–November 2026 (November posted 7 December 2026) [E, publisher's file listing, read 2026-12-09], so the data used is up to 11 months older than what is available, and the case's "previous 12 months" would now be December 2025–November 2026. The years were fixed in Ask (2025 decides, 2024 for stability) and can change only by reopening Ask [E, plan §12]. **Decision (ASK-06/07):** the years are kept as calendar 2025 and 2024 for capacity reasons; the age of the data is a **stated limit** in every deliverable, and the newer months are a later check for Lily's team |
| **Cited** | Public, under a published licence [E]; licensor naming conflict noted in §4 |

**Bias (course 3):**
- **Sampling bias** (course 3: working with a subset that over- or under-represents part of the population): station-based results use only trips with a recorded station, and missing stations are concentrated in e-bike trips (§7), so **station results over-represent classic-bike riding** [E]. Separately, the data counts trips, not people; riders who ride often are likely to count many times [A], so every share in this project is a share of trips.
- **Observer bias:** not applicable to machine-recorded trip times and stations; considered and set aside.
- **Confirmation bias:** Lily's starting belief (everyday-style riders) and the analyst team's prior sight of earlier figures (Ask disclosure) are **reduced, not removed**, by decision rules fixed before analysis: the thresholds were not set blind (brief §5) [E].
- **Interpretation bias:** the "casual" label is the publisher's; how it maps to pass types is unknown (§7), so we don't read more into it than the label.

## 4. Licensing, privacy, security and accessibility
- **Licence** (read 2026-12-09, https://divvybikes.com/data-license-agreement) [E]: granted by **Lyft Bikes and Scooters, LLC** ("Bikeshare"); the **City of Chicago** owns the data. Use, analysis, copying and modification are permitted, and the data may be included as source material in analyses, reports or studies published or distributed for **non-commercial** purposes.
  Prohibited, among others: hosting or distributing the data **as a stand-alone dataset**; **correlating the data with customers' names, addresses or other information**; implying endorsement by Bikeshare; using the Divvy name or logo without permission.
- **Naming conflict** [U]: the case study says the data is made available by **Motivate International Inc.**; the current licence names Lyft Bikes and Scooters, LLC and doesn't mention Motivate. Which applied historically is unresolved; this project credits the current licensor.
- **"Data mining" clause** [U]: the licence also lists data mining on the website or the data among prohibited uses, while expressly permitting analysis. This project analyses the published files in aggregate for a non-commercial case study, which the permitted-use terms cover [A]; the clause's intended scope is not defined on the page.
- **Data governance** (course 3): the City of Chicago owns the data; the licence sets permitted use; inside this project, the plan's rules govern who may change data (raw data never changed; new objects in a separate schema) [E].
- **Personal-data law** (course 3 names GDPR) [A]: the basis is that the files carry **no rider identifier or personal field**, not the country of origin (GDPR protects people in the EU, wherever data is held). Trip start and end points with times could in principle identify a person, which is why the licence forbids correlating the data with customers; this project works with aggregates only. This is a judgement, not legal advice. If one law is named for the owner, Australia's Privacy Act is more relevant than GDPR.
- **Credit wording, on every deliverable:** *Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
- **Privacy** [E]: trips are anonymised; no personal fields. The case adds that analysts may not use riders' personal information, and the licence forbids linking the data to customers. Course 3: *data anonymization* is already done by the publisher; *consent* and *ownership* sit with the operator's own systems, which is why the conversion test is computed by their owners (brief A6).
- **Security** (per the owner's private handling policy): database credentials only in the owner's private settings, never in the repository or given to an AI tool; read-only sessions for checks.
- **Accessibility and openness** [E]: open data; the repository holds scripts and aggregate outputs only. Raw files are **not republished**; readers are linked to the download page.

## 4b. Data life cycle (course 1: plan, capture, manage, analyse, archive, destroy)
| Stage | This project |
|---|---|
| Plan | The stakeholder brief (9 December) fixed the questions and rules before this project's analysis queries [E]. Capture and cleaning came earlier (29 November – 1 December) and earlier exploration happened too (Ask disclosure) [E] |
| Capture | 24 monthly files downloaded from the publisher (§1) [E] |
| Manage | Original files on the owner's machine (inside a OneDrive folder, so also held by OneDrive's cloud copy); a scratch DuckDB file for the raw checks, outside the repository; PostgreSQL on Azure: `raw`, `ref`, `clean` for this project, plus older tables from earlier work in other schemas. Credentials private [E] |
| Analyse | Read-only scripts; new objects only in schema `analysis` (plan) [E] |
| Archive | **Proposal [A], owner decides at Act:** keep the repository (scripts, records, aggregate outputs); keep the original files until the project is published, then rely on the publisher's archive (the files can be downloaded again) |
| Destroy | **Proposal [A], owner decides at Act:** delete the scratch DuckDB file; drop or export the project's database objects and decide on the older tables; confirm nothing of the raw data is in the repository. The Azure account's free offer end date is not recorded here [U]; it sets a deadline for this decision |

## 5. How was integrity verified?
| Check | Result |
|---|---|
| Raw checks R1–R10 on the files (2026-11-30) | Recorded in `raw_checks_results.md` |
| Rows loaded = rows in each file, all 24 (load log) | ✅ [E, Q3] |
| Rows per file in the database = raw check R1 | ✅ all 24 [E, Q1] |
| Categories, blanks per column, date range, keys | ✅ all as recorded [E, Q2, Q4, Q6–Q8] |
| Approach compared with the case's Python starter script | The starter script loads files and compares column names across them; raw check R2 does the same for all 24 files [E] |

## 6. How does the data help answer the question?
| Lily's question (brief) | Fields used |
|---|---|
| How casual and member trips differ | `member_casual` with every field below |
| **Who:** everyday-style vs leisure-style | `started_at`, `ended_at` → weekday, start hour, ride length; station names for the round-trip check |
| **When:** spring vs summer | `started_at` → month and season |
| **Where:** stations | `start_station_name`, `end_station_name`; coordinates for the area fallback |
| **Days and times** for on-site promotion (added) | `started_at` → day of week and hour |
| Not used | station IDs (re-coded in 2025, §7) |
| Not answerable from this data | Who the riders are; why they buy; prices; conversion (left to the test) |

## 7. Problems with the data
| Problem | Size [E] | Effect / handling |
|---|---|---|
| No rider identifier | All trips | Shares of trips, never riders; conversion can't be observed |
| Missing stations | Start: 2,258,624 trips; end: 2,347,958 (mostly e-bikes and scooters; classic bikes only 13,122 end stations) | Station results cover trips with a station; coverage stated; area fallback in the brief (A5) |
| Missing end coordinates | 12,767 trips | Minor; area fallback uses start coordinates |
| Trip in two files | 211 trips (May/June 2024) | One copy kept (Process) |
| Clock problems | 256 end before they start; 496 have zero length | Excluded with very short and very long trips (Process) |
| Very short trips | 277,923 lasting 0–1 minute (R6: 143,918 casual + 134,005 member), though the publisher says trips under 60 seconds were removed | Publisher's processing statement doesn't match the files [U]; handled by a length rule in Process |
| Staff trips | Publisher says removed; depot-like stations still appear (`ref.station_map`) | Excluded where identified; any remainder unknown [U] |
| Rider-type label | Publisher lists Member, Single Ride, Day Pass, but files have only member/casual | Mapping unconfirmed [U]; figures are of **trips labelled casual** |
| Station IDs re-coded in 2025 | Many names have more than one ID | Station **name** is the key |
| File month ≠ trip month | From June 2024, files group trips by end month | Months taken from `started_at` (Process) |
| E-scooters | 144,337 trips | Out of scope (bike share); excluded in Process |

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work, relaying between roles and publishing by the project owner. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
