-- database: DB_NAME
/*
 04_prepare_check.sql — Prepare: confirm the earlier download and load are complete and unchanged.

 Stage:        2 Prepare (plan §3, steps 2.1–2.4; owner decision A, 2026-12-09: reuse and verify)
 Usage:        python scripts/run_sql.py scripts/04_prepare_check.sql | Out-File -Encoding utf8 exports/04_prepare_check.txt
 Inputs:       raw.trips, raw.load_log, ref.station_map (read only)
 Outputs:      printed results, saved by the owner to exports/04_prepare_check.txt
 Side effects: none. SELECT only; the runner opens a read-only session.
 Requires:     scripts/00–02 already run (database set up and all 24 files loaded)
 Run order:    any time after the load; before Stage 3
 Re-run safe:  yes
 Expected:     values from docs/2_prepare/raw_checks_results.md (R1, R3, R4, R5, R8, R10), shown under each query
 Course link:  case/capstone Prepare roadmap (organisation, sort and filter, credibility, integrity);
               course 3 (primary key, ROCCC: current and comprehensive, completeness)
 Result recorded in: docs/2_prepare/data_source.md §7, on <run date>
*/

-- ---- Guard: stop if this is not the project database ----
DO $$
BEGIN
    IF to_regclass('raw.trips') IS NULL THEN
        RAISE EXCEPTION 'raw.trips missing in database "%": connect to the project database (DB_NAME in private/.env).',
            current_database();
    END IF;
END $$;

-- ---- Q0. Which database, and when ----
SELECT current_database() AS running_in, now() AS checked_at;

-- ---- Q1. Rows per file, split by rider type (R1) ----
-- Expected: 24 files; each row count equals R1:
--   202401 144,873 · 202402 223,164 · 202403 301,687 · 202404 415,025 · 202405 609,493 · 202406 710,721
--   202407 748,962 · 202408 755,639 · 202409 821,276 · 202410 616,281 · 202411 335,075 · 202412 178,372
--   202501 138,689 · 202502 151,880 · 202503 298,155 · 202504 371,341 · 202505 502,456 · 202506 678,904
--   202507 763,432 · 202508 790,177 · 202509 714,759 · 202510 646,039 · 202511 356,628 · 202512 140,534
SELECT src_file,
       COUNT(*)                                         AS rows,
       COUNT(*) FILTER (WHERE member_casual = 'casual') AS casual,
       COUNT(*) FILTER (WHERE member_casual = 'member') AS member
FROM raw.trips
GROUP BY src_file
ORDER BY src_file;

-- ---- Q2. Totals and category values (R1, R5) ----
-- Expected: 11,413,562 rows · casual 4,151,155 · member 7,262,407 · other 0
--           electric_bike 6,585,548 · classic_bike 4,683,677 · electric_scooter 144,337 · other 0
SELECT COUNT(*)                                                              AS raw_rows,
       COUNT(*) FILTER (WHERE member_casual = 'casual')                      AS casual,
       COUNT(*) FILTER (WHERE member_casual = 'member')                      AS member,
       COUNT(*) FILTER (WHERE member_casual IS NULL
                           OR member_casual NOT IN ('casual', 'member'))     AS other_rider_type,
       COUNT(*) FILTER (WHERE rideable_type = 'electric_bike')               AS electric_bike,
       COUNT(*) FILTER (WHERE rideable_type = 'classic_bike')                AS classic_bike,
       COUNT(*) FILTER (WHERE rideable_type = 'electric_scooter')            AS electric_scooter,
       COUNT(*) FILTER (WHERE rideable_type IS NULL
                           OR rideable_type NOT IN ('electric_bike', 'classic_bike', 'electric_scooter')) AS other_bike
FROM raw.trips;

-- ---- Q3. Load log: latest attempt per file ----
-- Expected: 24 files · 24 ok · 0 row mismatches · 11,413,562 rows loaded
SELECT COUNT(*)                                        AS files,
       COUNT(*) FILTER (WHERE status = 'ok')           AS ok,
       COUNT(*) FILTER (WHERE csv_rows <> rows_loaded) AS row_mismatch,
       SUM(rows_loaded)                                AS rows_loaded,
       MIN(logged_at)                                  AS first_logged,
       MAX(logged_at)                                  AS last_logged
FROM (SELECT DISTINCT ON (src_file) * FROM raw.load_log ORDER BY src_file, logged_at DESC) AS latest;

-- ---- Q4. Missing station names by bike type (R8) ----
-- Expected: classic_bike start 0 / end 13,122 · electric_bike start 2,190,975 / end 2,264,496
--           · electric_scooter start 67,649 / end 70,340
SELECT rideable_type,
       COUNT(*)                                                                         AS rows,
       COUNT(*) FILTER (WHERE start_station_name IS NULL OR TRIM(start_station_name) = '') AS no_start_station,
       COUNT(*) FILTER (WHERE end_station_name   IS NULL OR TRIM(end_station_name)   = '') AS no_end_station
FROM raw.trips
GROUP BY rideable_type
ORDER BY rideable_type;

-- ---- Q5. Station decisions held as reference data ----
-- Expected: exclude 5 (operational) · keep 4 (1 public, 3 temporary)
SELECT action, station_type, COUNT(*) AS stations
FROM ref.station_map
GROUP BY action, station_type
ORDER BY action, station_type;

-- ---- Q6. Primary key: is ride_id unique? (R3; course 3: primary key) ----
-- Expected: null or blank 0 · extra copies within a file 0 · extra copies across files 211
SELECT
    (SELECT COUNT(*) FROM raw.trips WHERE ride_id IS NULL OR TRIM(ride_id) = '')        AS null_or_blank,
    (SELECT COUNT(*) - COUNT(DISTINCT (src_file, ride_id)) FROM raw.trips)               AS extra_within_file,
    (SELECT COUNT(*) - COUNT(DISTINCT ride_id) FROM raw.trips)                           AS extra_across_files;

-- ---- Q7. Date coverage: current and comprehensive (R4, R10; ROCCC) ----
-- Expected: all timestamps parse (R4); earliest start on or after 2024-01-01; latest start on or
-- before 2025-12-31; starts outside 2024–2025 = 0 (inferred from R10, not recorded directly);
-- 24 distinct start months; ended before start 256; zero-length 496 (R4)
WITH t AS (
    SELECT started_at::timestamp AS s, ended_at::timestamp AS e FROM raw.trips
)
SELECT MIN(s)                                                       AS earliest_start,
       MAX(s)                                                       AS latest_start,
       COUNT(*) FILTER (WHERE s < '2024-01-01' OR s >= '2026-01-01') AS starts_outside_2024_2025,
       COUNT(DISTINCT date_trunc('month', s))                       AS start_months,
       COUNT(*) FILTER (WHERE e < s)                                AS ended_before_start,
       COUNT(*) FILTER (WHERE e = s)                                AS zero_length
FROM t;

-- ---- Q8. Completeness: blank values in each of the 13 columns (R3, R4, R5, R8) ----
-- Expected: ride_id 0 · rideable_type 0 · started_at 0 · ended_at 0 · member_casual 0
--           start_station_name 2,258,624 · start_station_id 2,258,624
--           end_station_name 2,347,958 · end_station_id 2,347,958
--           start_lat 0 · start_lng 0 · end_lat 12,767 · end_lng 12,767
SELECT
    COUNT(*) FILTER (WHERE ride_id            IS NULL OR TRIM(ride_id)            = '') AS ride_id,
    COUNT(*) FILTER (WHERE rideable_type      IS NULL OR TRIM(rideable_type)      = '') AS rideable_type,
    COUNT(*) FILTER (WHERE started_at         IS NULL OR TRIM(started_at)         = '') AS started_at,
    COUNT(*) FILTER (WHERE ended_at           IS NULL OR TRIM(ended_at)           = '') AS ended_at,
    COUNT(*) FILTER (WHERE start_station_name IS NULL OR TRIM(start_station_name) = '') AS start_station_name,
    COUNT(*) FILTER (WHERE start_station_id   IS NULL OR TRIM(start_station_id)   = '') AS start_station_id,
    COUNT(*) FILTER (WHERE end_station_name   IS NULL OR TRIM(end_station_name)   = '') AS end_station_name,
    COUNT(*) FILTER (WHERE end_station_id     IS NULL OR TRIM(end_station_id)     = '') AS end_station_id,
    COUNT(*) FILTER (WHERE start_lat          IS NULL OR TRIM(start_lat)          = '') AS start_lat,
    COUNT(*) FILTER (WHERE start_lng          IS NULL OR TRIM(start_lng)          = '') AS start_lng,
    COUNT(*) FILTER (WHERE end_lat            IS NULL OR TRIM(end_lat)            = '') AS end_lat,
    COUNT(*) FILTER (WHERE end_lng            IS NULL OR TRIM(end_lng)            = '') AS end_lng,
    COUNT(*) FILTER (WHERE member_casual      IS NULL OR TRIM(member_casual)      = '') AS member_casual
FROM raw.trips;
