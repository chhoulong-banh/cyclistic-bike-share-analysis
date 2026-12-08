-- database: DB_NAME
/*
 04_g0_readonly_check.sql — G0 read-only check of the reused Prepare and Process work.

 Phase:        G0 (Prepare + Process, reused, not re-run)
 Run:          python scripts/run_sql.py scripts/04_g0_readonly_check.sql > exports/04_g0_readonly_check.txt
               (read-only session: the database refuses any change)
 Read-only:    yes. SELECT only, plus a guard block that only reads whether clean.trips exists.
 Runtime:      several full scans of ~11.4 M rows; expect a few minutes on the B1ms server.
 Expected:     values in the comments under each query, taken from
               docs/2_prepare/raw_checks_results.md (R1) and docs/2_prepare/data_notes.md §8–§10.
 Recorded in:  docs/2_prepare/data_source.md §7 and docs/3_process/cleaning_audit.md §4.
 Does NOT:     compute any Who / When / Where result. Coverage and month checks are
               data-fitness checks only (no split by trip style, no station ranking).
*/

DO $$
BEGIN
    IF to_regclass('clean.trips') IS NULL OR to_regclass('raw.trips') IS NULL THEN
        RAISE EXCEPTION 'Project tables missing in database "%": connect to the project database (DB_NAME in private/.env).',
            current_database();
    END IF;
END $$;

-- Q0. Which database? Expected: demo_db
SELECT current_database() AS running_in, now() AS checked_at;

-- Q1. raw.trips rows per file, split by rider type (Prepare). Expected: 24 rows; rows = R1 per file.
--     R1: 202401 144,873 · 202402 223,164 · 202403 301,687 · 202404 415,025 · 202405 609,493
--         202406 710,721 · 202407 748,962 · 202408 755,639 · 202409 821,276 · 202410 616,281
--         202411 335,075 · 202412 178,372 · 202501 138,689 · 202502 151,880 · 202503 298,155
--         202504 371,341 · 202505 502,456 · 202506 678,904 · 202507 763,432 · 202508 790,177
--         202509 714,759 · 202510 646,039 · 202511 356,628 · 202512 140,534
SELECT src_file,
       count(*)                                         AS rows,
       count(*) FILTER (WHERE member_casual = 'casual') AS casual,
       count(*) FILTER (WHERE member_casual = 'member') AS member
FROM raw.trips
GROUP BY src_file
ORDER BY src_file;

-- Q2. raw.trips totals. Expected: 11,413,562 | casual 4,151,155 | member 7,262,407 | other 0
SELECT count(*)                                                         AS raw_rows,
       count(*) FILTER (WHERE member_casual = 'casual')                 AS casual,
       count(*) FILTER (WHERE member_casual = 'member')                 AS member,
       count(*) FILTER (WHERE member_casual NOT IN ('casual','member')
                           OR member_casual IS NULL)                    AS other
FROM raw.trips;

-- Q3. Load log: latest attempt per file. Expected: 24 files, all 'ok', csv_rows = rows_loaded
SELECT count(*)                                          AS files,
       count(*) FILTER (WHERE status = 'ok')             AS ok,
       count(*) FILTER (WHERE csv_rows <> rows_loaded)   AS row_mismatch,
       sum(rows_loaded)                                  AS rows_loaded
FROM (SELECT DISTINCT ON (src_file) * FROM raw.load_log ORDER BY src_file, logged_at DESC) l;

-- Q4. Station decisions (reference data used by C8). Expected: exclude 5 · keep 4
SELECT action, station_type, count(*) AS stations
FROM ref.station_map GROUP BY 1, 2 ORDER BY 1, 2;

-- Q5. Stored reconciliation (clean.rule_log, as built). Expected (rows | casual | member):
--     C1 e-scooter 144,337 | 85,215 | 59,122
--     C2 duplicate ride_id 211 | 132 | 79
--     C3 length outside 1 min - 24 h 285,316 | 151,393 | 133,923
--     C8 operational station 134 | 14 | 120
--     KEPT (clean.trips) 10,983,564 | 3,914,401 | 7,069,163
SELECT step, rows, casual_rows, member_rows, built_at FROM clean.rule_log ORDER BY step;

-- Q6. Rule effects reproduced from the row-level table (independent of rule_log).
--     Expected: identical to Q5.
SELECT coalesce(excluded_reason, 'KEPT (clean.trips)')     AS step,
       count(*)                                            AS rows,
       count(*) FILTER (WHERE member_casual = 'casual')    AS casual_rows,
       count(*) FILTER (WHERE member_casual = 'member')    AS member_rows
FROM clean.trips_all GROUP BY 1 ORDER BY 1;

-- Q7. Rule checks on clean.trips. Expected: all 0 except years = 2024, 2025
SELECT count(*)                                                        AS clean_rows,
       count(*) FILTER (WHERE ride_length_min < 1 OR ride_length_min > 1440) AS bad_length,
       count(*) FILTER (WHERE rideable_type = 'electric_scooter')      AS scooters,
       count(*) FILTER (WHERE ride_id IS NULL OR started_at IS NULL
                           OR member_casual IS NULL)                   AS null_keys,
       count(*) FILTER (WHERE day_of_week NOT BETWEEN 1 AND 7
                           OR start_hour NOT BETWEEN 0 AND 23)         AS bad_calendar,
       count(*) - count(DISTINCT ride_id)                              AS dup_ride_ids,
       string_agg(DISTINCT trip_year::text, ', ')                      AS years
FROM clean.trips;

-- Q8. Clean trips by year and rider type (new baseline for Analyse; not recorded before).
--     Expected: 4 rows; total = 10,983,564; casual total 3,914,401
SELECT trip_year, member_casual, count(*) AS trips
FROM clean.trips GROUP BY 1, 2 ORDER BY 1, 2;

-- Q9. Calendar completeness: every month present in both years. Expected: 12 months each year.
SELECT trip_year,
       count(*)          AS months_present,
       min(month_trips)  AS smallest_month_trips
FROM (SELECT trip_year, trip_month, count(*) AS month_trips
      FROM clean.trips GROUP BY 1, 2) m
GROUP BY 1 ORDER BY 1;

-- Q10. Station coverage (fitness for Where): share of clean trips with a named station,
--      by year x rider type x bike type. No expected value recorded; result goes to the audit.
SELECT trip_year, member_casual, rideable_type,
       count(*)                                                          AS trips,
       round(100.0 * avg(has_start_station::int), 1)                     AS pct_start_station,
       round(100.0 * avg(has_end_station::int), 1)                       AS pct_end_station,
       round(100.0 * avg((has_start_station AND has_end_station)::int), 1) AS pct_both
FROM clean.trips GROUP BY 1, 2, 3 ORDER BY 1, 2, 3;

-- Q11. Separation: does schema "analysis" exist yet? Expected before G1: no row, or an empty schema.
SELECT n.nspname AS schema, count(c.oid) AS objects
FROM pg_namespace n LEFT JOIN pg_class c ON c.relnamespace = n.oid
WHERE n.nspname = 'analysis' GROUP BY 1;
