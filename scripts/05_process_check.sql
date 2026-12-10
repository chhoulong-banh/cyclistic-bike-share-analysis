-- database: DB_NAME
/*
 05_process_check.sql — Process: confirm the earlier cleaning is complete and correct, and profile
                        the station-name inconsistencies that the analysis step will clean.

 Stage:        3 Process (plan §3; owner decision A, 2026-12-09: reuse, fix gaps at query level)
 Usage:        python scripts/run_sql.py scripts/05_process_check.sql | Out-File -Encoding utf8 exports/05_process_check.txt
 Inputs:       clean.trips_all, clean.trips (view), clean.rule_log, ref.station_map (read only)
 Outputs:      printed results, saved by the owner to exports/05_process_check.txt
 Side effects: none. SELECT only; the runner opens a read-only session.
 Requires:     scripts/03_clean.py already run (clean tables built 2026-11-30)
 Run order:    after 04_prepare_check.sql; before any analysis script
 Re-run safe:  yes
 Expected:     the earlier notes' §9 (rule log), §10 (post-clean validation), §11 (name profiling); those notes
               (data_notes.md) were removed 2026-12-10, their content is in docs/3_process/cleaning_audit.md §4, §5, §9;
               counts by year from the earlier read-only check (git e5c9487, exports/04_g0_readonly_check.txt)
 Course link:  case Process roadmap (integrity, verify clean, document); course 4 data constraints
               (range, mandatory, unique, set membership, cross-field), dirty data types
               (duplicate, incomplete, inconsistent), verification checklist (TRIM, strings, business logic)
 Result recorded in: docs/3_process/cleaning_audit.md, on <run date>
*/

-- ---- Guard ----
DO $$
BEGIN
    IF to_regclass('clean.trips') IS NULL THEN
        RAISE EXCEPTION 'clean.trips missing in database "%": connect to the project database.', current_database();
    END IF;
END $$;

SELECT current_database() AS running_in, now() AS checked_at;

-- ---- Q1. Stored rule log (document the cleaning) ----
-- Expected (rows | casual | member): C1 e-scooter 144,337 | 85,215 | 59,122 · C2 duplicate ride_id 211 | 132 | 79
--   · C3 length outside 1 min - 24 h 285,316 | 151,393 | 133,923 · C8 operational station 134 | 14 | 120
--   · KEPT (clean.trips) 10,983,564 | 3,914,401 | 7,069,163
SELECT step, rows, casual_rows, member_rows, built_at FROM clean.rule_log ORDER BY step;

-- ---- Q2. Rule effects recomputed from the row-level table (independent of the stored log) ----
-- Expected: identical to Q1
SELECT COALESCE(excluded_reason, 'KEPT (clean.trips)')   AS step,
       COUNT(*)                                          AS rows,
       COUNT(*) FILTER (WHERE member_casual = 'casual')  AS casual_rows,
       COUNT(*) FILTER (WHERE member_casual = 'member')  AS member_rows
FROM clean.trips_all GROUP BY 1 ORDER BY 1;

-- ---- Q3. Data constraints on clean.trips (course 4) ----
-- Expected: every count 0; years 2024, 2025
SELECT COUNT(*)                                                                    AS clean_rows,
       COUNT(*) FILTER (WHERE ride_length_min < 1 OR ride_length_min > 1440)       AS range_ride_length,
       COUNT(*) FILTER (WHERE ride_id IS NULL OR started_at IS NULL
                           OR ended_at IS NULL OR member_casual IS NULL)           AS mandatory_missing,
       COUNT(*) - COUNT(DISTINCT ride_id)                                          AS unique_ride_id,
       COUNT(*) FILTER (WHERE member_casual NOT IN ('casual', 'member')
                           OR rideable_type NOT IN ('classic_bike', 'electric_bike')) AS set_membership,
       COUNT(*) FILTER (WHERE day_of_week NOT BETWEEN 1 AND 7
                           OR start_hour NOT BETWEEN 0 AND 23)                     AS range_calendar,
       COUNT(*) FILTER (WHERE ended_at <= started_at)                              AS cross_field_end_before_start,
       COUNT(*) FILTER (WHERE day_of_week <> EXTRACT(DOW FROM started_at)::int + 1) AS cross_field_day_of_week,
       STRING_AGG(DISTINCT trip_year::text, ', ')                                  AS years
FROM clean.trips;

-- ---- Q4. Clean trips by trip year and rider type ----
-- Expected: 2024 casual 1,998,645 · 2024 member 3,585,096 · 2025 casual 1,915,756 · 2025 member 3,484,067
SELECT trip_year, member_casual, COUNT(*) AS trips
FROM clean.trips GROUP BY 1, 2 ORDER BY 1, 2;

-- ---- Q5. Station names with extra spaces (course 4: TRIM) ----
-- Expected: about 13 names (earlier notes §11, now cleaning_audit.md §9; earlier count, definition may differ slightly)
SELECT COUNT(DISTINCT name)  AS names_with_extra_spaces,
       SUM(trips)            AS trips_affected
FROM (
    SELECT start_station_name AS name, COUNT(*) AS trips FROM clean.trips
    WHERE has_start_station AND start_station_name <> TRIM(start_station_name) GROUP BY 1
    UNION ALL
    SELECT end_station_name, COUNT(*) FROM clean.trips
    WHERE has_end_station AND end_station_name <> TRIM(end_station_name) GROUP BY 1
) AS s;

-- ---- Q6. Same station, different spellings (course 4: inconsistent strings), 2025 ----
-- Groups names by a simple key (trimmed, upper case, '*' removed, '/' read as '&', single spaces).
-- Expected: about 20 groups; about 26,440 trips under the less-used spelling (earlier notes §11, now cleaning_audit.md §9)
WITH names AS (
    SELECT start_station_name AS name FROM clean.trips WHERE trip_year = 2025 AND has_start_station
    UNION ALL
    SELECT end_station_name FROM clean.trips WHERE trip_year = 2025 AND has_end_station
), keyed AS (
    SELECT name,
           REGEXP_REPLACE(REPLACE(REPLACE(UPPER(TRIM(name)), '*', ''), '/', ' & '), '\s+', ' ', 'g') AS name_key,
           COUNT(*) AS touches
    FROM names GROUP BY 1, 2
), groups AS (
    SELECT name_key, COUNT(*) AS spellings, SUM(touches) AS touches, MAX(touches) AS main_spelling_touches
    FROM keyed GROUP BY 1 HAVING COUNT(*) > 1
)
SELECT COUNT(*)                                   AS groups_with_variants,
       SUM(touches - main_spelling_touches)       AS touches_under_minor_spellings
FROM groups;

-- ---- Q7. The variant groups themselves, 2025, largest first (evidence for each merge decision) ----
WITH names AS (
    SELECT start_station_name AS name FROM clean.trips WHERE trip_year = 2025 AND has_start_station
    UNION ALL
    SELECT end_station_name FROM clean.trips WHERE trip_year = 2025 AND has_end_station
), keyed AS (
    SELECT name,
           REGEXP_REPLACE(REPLACE(REPLACE(UPPER(TRIM(name)), '*', ''), '/', ' & '), '\s+', ' ', 'g') AS name_key,
           COUNT(*) AS touches
    FROM names GROUP BY 1, 2
)
SELECT k.name_key, k.name, k.touches
FROM keyed k
WHERE k.name_key IN (SELECT name_key FROM keyed GROUP BY 1 HAVING COUNT(*) > 1)
ORDER BY SUM(k.touches) OVER (PARTITION BY k.name_key) DESC, k.name_key, k.touches DESC
LIMIT 50;
