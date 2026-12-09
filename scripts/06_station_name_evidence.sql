-- database: DB_NAME
/*
 06_station_name_evidence.sql — Process: evidence for each station-name merge before it is applied.

 Stage:        3 Process (owner decision A, 2026-12-09: station-name cleaning applied at query level,
               each merge backed by evidence)
 Usage:        python scripts/run_sql.py scripts/06_station_name_evidence.sql | Out-File -Encoding utf8 exports/06_station_name_evidence.txt
 Inputs:       clean.trips (read only)
 Outputs:      printed results, saved by the owner to exports/06_station_name_evidence.txt
 Side effects: none. SELECT only.
 Requires:     scripts/05_process_check.sql run (it found the variant groups)
 Run order:    after 05; before any analysis script
 Re-run safe:  yes
 Expected:     E1: 11 names; E2: 18 groups as in 05 (Q6). No fixed expected values for distances or months.
 Course link:  course 4: TRIM, inconsistent strings, "fix the source / analyse the system first"
               (evidence before merging); earlier station rule: merge only if docks are <= 200 m apart
               (sql/checks/03_temp_station_distance.sql)
 Result recorded in: docs/3_process/cleaning_audit.md, on <run date>
*/

DO $$
BEGIN
    IF to_regclass('clean.trips') IS NULL THEN
        RAISE EXCEPTION 'clean.trips missing in database "%".', current_database();
    END IF;
END $$;

-- ---- E1. Names with extra spaces: does the trimmed name also exist? (both years, start or end) ----
-- If yes, the same station is split across two names; TRIM merges them.
WITH n AS (
    SELECT start_station_name AS name FROM clean.trips WHERE has_start_station
    UNION ALL
    SELECT end_station_name FROM clean.trips WHERE has_end_station
), counted AS (SELECT name, COUNT(*) AS touches FROM n GROUP BY name)
SELECT '"' || c.name || '"'                                   AS name_as_stored,
       c.touches,
       (SELECT touches FROM counted t WHERE t.name = TRIM(c.name)) AS trimmed_name_touches
FROM counted c
WHERE c.name <> TRIM(c.name)
ORDER BY c.touches DESC;

-- ---- E2. Each spelling variant, 2025: where the dock is and when the name was used ----
-- Location: median start coordinates of CLASSIC-bike trips (docked, so they sit at the dock;
--           e-bike coordinates are device positions). Months: first and last start month.
-- A merge is supported when two spellings sit within 200 m of each other (earlier station rule);
-- months that do not overlap suggest a rename rather than two docks.
WITH keyed AS (
    SELECT start_station_name AS name,
           REGEXP_REPLACE(REPLACE(REPLACE(UPPER(TRIM(start_station_name)), '*', ''), '/', ' & '), '\s+', ' ', 'g') AS name_key,
           start_lat, start_lng, rideable_type, trip_month
    FROM clean.trips
    WHERE trip_year = 2025 AND has_start_station
), groups AS (
    SELECT name_key FROM keyed GROUP BY name_key HAVING COUNT(DISTINCT name) > 1
), per_name AS (
    SELECT k.name_key, k.name,
           COUNT(*)                                                                  AS starts,
           COUNT(*) FILTER (WHERE rideable_type = 'classic_bike')                    AS classic_starts,
           PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY start_lat) FILTER (WHERE rideable_type = 'classic_bike') AS lat,
           PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY start_lng) FILTER (WHERE rideable_type = 'classic_bike') AS lng,
           MIN(trip_month)                                                           AS first_month,
           MAX(trip_month)                                                           AS last_month
    FROM keyed k JOIN groups g USING (name_key)
    GROUP BY k.name_key, k.name
), main AS (
    SELECT DISTINCT ON (name_key) name_key, lat AS main_lat, lng AS main_lng
    FROM per_name ORDER BY name_key, starts DESC
)
SELECT p.name_key, p.name, p.starts, p.classic_starts,
       ROUND(p.lat::numeric, 5) AS lat, ROUND(p.lng::numeric, 5) AS lng,
       -- distance in metres from the most-used spelling (equirectangular approximation; fine at < 1 km)
       ROUND((6371000 * SQRT(POWER(RADIANS(p.lat - m.main_lat), 2)
             + POWER(RADIANS(p.lng - m.main_lng) * COS(RADIANS(m.main_lat)), 2)))::numeric) AS metres_from_main,
       p.first_month, p.last_month
FROM per_name p JOIN main m USING (name_key)
ORDER BY p.name_key, p.starts DESC;
