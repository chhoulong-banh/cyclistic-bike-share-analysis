# Data source record (Prepare · G0)

*Reused, not re-run; checked read-only on 2026-12-08 (`scripts/04_g0_readonly_check.sql`, owner run; output `exports/04_g0_readonly_check.txt`): all counts matched. Prepared 2026-12-08 by the analyst team (Claude). Source material: [`data_notes.md`](data_notes.md) (kept unchanged) and [`raw_checks_results.md`](raw_checks_results.md).*

## 1. Source and licence
| Item | Value |
|---|---|
| Data | Divvy (Chicago) trip data, used as a proxy for the fictional Cyclistic (Google Data Analytics capstone) |
| Publisher / licensor | Lyft Bikes and Scooters, LLC ("Bikeshare"); data owner: City of Chicago |
| Download | https://divvy-tripdata.s3.amazonaws.com/index.html (same version as the download page, checked 2026-11-30) |
| Licence | [Divvy Data License Agreement](https://divvybikes.com/data-license-agreement): use as source material in non-commercial analyses, reports and studies; no stand-alone redistribution; revocable |
| **Credit wording (all deliverables of this run)** | *Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.* |
| This project | Raw files not republished; repo holds aggregates only; readers linked to the download page |

## 2. Period and files
- **2025 (primary)** and **2024 (stability only)**: 24 monthly CSVs `YYYYMM-divvy-tripdata.csv`, Jan 2024 – Dec 2025, 2.30 GB.
- Grain: one row = one trip. `ride_id` is a trip key; **there is no rider identifier**.
- Months are assigned by `started_at` (the publisher changed file assignment mid-2024; see cleaning audit rule C5).

## 3. Database tables (PostgreSQL on Azure, read-only for this run)
| Table | Content |
|---|---|
| `raw.trips` | All 24 files as delivered: 13 source columns as text + `src_file`, `loaded_at` |
| `raw.load_log` | One row per load attempt (csv rows vs rows loaded) |
| `ref.station_map` | Dated station decisions (5 excluded operational sites, 4 reviewed and kept) |
| `clean.trips_all` / `clean.trips` / `clean.rule_log` | Process outputs (see cleaning audit) |

New objects for this run go in schema `analysis` only.

## 4. Fields used for Who / When / Where
| Need | Fields |
|---|---|
| Rider type | `member_casual` |
| Who (trip style) | `started_at`, `ended_at` (→ weekday, start hour, ride length), `start_station_name`, `end_station_name` (round-trip test) |
| When | `started_at` (→ month, season) |
| Where | `start_station_name`, `end_station_name` (station **name** is the key; IDs were re-coded in 2025) |
| Not used | station IDs, coordinates, `rideable_type` (except for the scooter exclusion and coverage reporting) |

All times are Chicago local time, stored without a zone and never converted (assumption, consistent with no trips in the non-existent spring DST hour).

## 5. Known source gaps
| Gap | What is known | Effect on this run |
|---|---|---|
| **G1 Licence attribution** | Current agreement names Lyft Bikes and Scooters, LLC; an earlier project document named Motivate International Inc. Whether an earlier agreement applied historically is unresolved | None on figures. This run uses the credit wording in §1 everywhere. No compliance conclusion is drawn |
| **G2 Rider-type label** | Publisher lists Member, Single Ride, Day Pass; it does not map these to `member_casual` or say whether the label is status at trip time | Counts stand. Every "casual" figure is of **trips labelled casual**. If the label means something else, the reading of who the casual group is could change |
| **G3 Very short trips** | Publisher says staff trips and trips under 60 s were removed; the files still hold 277,923 trips under 1 min | Cleaning removes trips under 1 min and 5 depot-type stations (C3, C8). Any remaining staff/test activity is of unknown size |

## 6. Recorded counts (baseline for the check)
| Check | Recorded value | Source |
|---|---|---|
| Rows per file | 24 values, total **11,413,562** (2024: 5,860,568 · 2025: 5,552,994) | R1, 2026-11-30 |
| Rider type, raw | casual 4,151,155 · member 7,262,407 · no other values | R5 |
| Load | 24/24 files ok; rows per file = CSV = R1 | `raw.load_log`, 2026-12-01 |

## 7. Read-only check (2026-12-08, 17:03 Sydney, database demo_db)

| Query | Expected | Result | Match |
|---|---|---|---|
| Q1 rows per file | = R1, all 24 | 24 files, each = R1 | ✅ |
| Q2 raw totals | 11,413,562 · 4,151,155 · 7,262,407 · 0 | 11,413,562 · 4,151,155 · 7,262,407 · 0 | ✅ |
| Q3 load log | 24 files, 24 ok, 0 mismatch | 24 · 24 · 0 · 11,413,562 loaded | ✅ |
| Q4 station decisions | exclude 5 · keep 4 | exclude 5 (operational) · keep 4 (1 public, 3 temporary) | ✅ |

**Verdict:** *reused, not re-run; checked read-only on 2026-12-08* — every recorded count matched.

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work and publishing by the project owner.*
