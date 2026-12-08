# Cleaning audit (Process · G0)

*Reused, not re-run; checked read-only on 2026-12-08 (`scripts/04_g0_readonly_check.sql`, owner run; output `exports/04_g0_readonly_check.txt`): counts and rule effects reproduced exactly. Fit-for-purpose audit by the analyst team (Claude), 2026-12-08. Cleaning built 2026-11-30 by `scripts/03_clean.py` (`sql/03_clean.sql`); validated 2026-12-01 (`sql/checks/04_post_clean_validation.sql`).*

## 1. Cleaning rules
Exclusions apply in order C1 → C2 → C3 → C8; each removed row is counted once, under the first rule that applies. Excluded rows stay in `clean.trips_all` with their reason; analysis uses the view `clean.trips`.

| Rule | What it does | Why |
|---|---|---|
| C1 | Exclude e-scooters | Scope: bike share only |
| C2 | Keep one copy of a `ride_id` that appears in two files (earliest file) | 211 trips filed in both May and Jun 2024 |
| C3 | Keep 1 min ≤ ride length ≤ 24 h | Removes negative, zero, sub-minute (likely false starts or re-docks) and over-a-day trips (likely unreturned bikes) |
| C4 | Type timestamps and coordinates | All timestamps parse; bad coordinates would become NULL (0 found) |
| C5 | Month, weekday, hour, season from `started_at` | File month is not trip month (filing rule changed mid-2024) |
| C6 | Station **name** is the key | Station IDs were re-coded in 2025 |
| C7 | Blank stations kept and flagged | Removing them would drop about a third of e-bike trips |
| C8 | Exclude trips starting or ending at an operational site in `ref.station_map` | Depot/warehouse moves are not customer rides |

## 2. Effect on casual vs member trips
| Step | Trips | Casual | % of raw casual | Member | % of raw member |
|---|---:|---:|---:|---:|---:|
| raw.trips | 11,413,562 | 4,151,155 | | 7,262,407 | |
| − C1 e-scooter | 144,337 | 85,215 | 2.05% | 59,122 | 0.81% |
| − C2 duplicate | 211 | 132 | 0.00% | 79 | 0.00% |
| − C3 length | 285,316 | 151,393 | 3.65% | 133,923 | 1.84% |
| − C8 operational | 134 | 14 | 0.00% | 120 | 0.00% |
| **= clean.trips** | **10,983,564** | **3,914,401** | **−5.70%** | **7,069,163** | **−2.66%** |

Reconciliation is exact in total and for each rider type. Casual share of trips: 36.4% raw → 35.6% clean.

**Reading:** cleaning removes casual trips at about twice the member rate. Every casual figure in this run is a share of **valid bike trips labelled casual**.

## 3. Post-clean validation (recorded 2026-12-01)
Rule checks all 0 (length, scooters, null keys, weekday range, duplicate IDs); years 2024 and 2025 only; 5 random rows traced to raw (start time and weekday match, weekdays checked against a calendar); duplicates (211) and scooters (144,337) match the raw checks from a separate step.

## 4. Read-only check (2026-12-08, 17:03 Sydney, database demo_db)

| Query | Expected | Result | Match |
|---|---|---|---|
| Q5 stored rule log | = §2 table | identical (built 2026-11-30 23:11 Sydney) | ✅ |
| Q6 rule effects recomputed from rows | = Q5 | identical | ✅ |
| Q7 rule checks | all 0; years 2024, 2025 | all 0; 2024, 2025; 10,983,564 rows | ✅ |
| Q8 clean trips by year × rider type | sums to 10,983,564 / 3,914,401 casual | 2024: casual 1,998,645 · member 3,585,096 · 2025: casual 1,915,756 · member 3,484,067 | ✅ sums match (new baseline) |
| Q9 months present | 12 per year | 12 and 12; smallest month 140,206 (2024), 135,736 (2025) | ✅ |
| Q10 station coverage | none recorded; feeds §5 | classic bikes 100% both ends; e-bikes 66–70% start, 66–68% end, 49–52% both | (new; see §5) |
| Q11 schema `analysis` | absent or empty | absent | ✅ |

**Station coverage of casual trips (derived from Q10):** 2025: 65% of casual trips are e-bikes (2024: 52%). Share of 2025 casual trips with a start station ≈ 80%; with both stations ≈ 68% (2024 ≈ 84% and ≈ 74%).

## 5. Fit for purpose
| Question | Needs | Verdict | Limit, sized to its effect |
|---|---|---|---|
| **Who** | Weekday, start hour, ride length | **Fit** | (a) Trips removed by C2, C3 and C8 (3.65% of casual trips, all years) could shift the everyday share by at most about 3.7 points in the worst case (all removed trips everyday-style, or none). The 2025 bound is computed before the share, and the brief's close-call band uses it. (b) The round-trip test needs both stations, which about 32% of 2025 casual trips lack. It is therefore not part of the definition; it is used only as a sensitivity check on trips with both stations |
| **When** | Trip month, both years complete | **Fit** (Q9: 12 months each year) | Weekdays include US public holidays; small effect on the weekday test, none on months |
| **Where** | Station names, both years | **Fit at station level, with coverage stated.** Casual start-station coverage ≈ 80% (2025), above the brief's 60% rule; the target group's own coverage is confirmed in Analyse | (a) About a third of e-bike trips have no start station. Casual e-bike share rose from 52% (2024) to 65% (2025), so 2025 station counts cover a smaller share of trips than 2024; the stability test uses ranks, not counts, for this reason. (b) Same-station spelling variants are not merged (about 0.3% of 2025 trips). (c) One high-traffic lakefront station name appears in 2025 but not in 2024 data; the 2024 stability test cannot be applied to such stations, so they are reported as "stability not testable", not recommended and not silently dropped |

No re-cleaning is proposed; none of these limits needs it.

---
*Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work and publishing by the project owner.*
