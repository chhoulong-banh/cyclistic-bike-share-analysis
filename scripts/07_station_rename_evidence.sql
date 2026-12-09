-- database: DB_NAME
/*
 07_station_rename_evidence.sql — Process: find stations renamed to a different name (same dock,
                                  new name), and spelling variants in 2024, across both years.

 Stage:        3 Process (owner decision A, 2026-12-09)
 Usage:        python scripts/run_sql.py scripts/07_station_rename_evidence.sql | Out-File -Encoding utf8 exports/07_station_rename_evidence.txt
 Inputs:       clean.trips (read only)
 Outputs:      printed results, saved by the owner to exports/07_station_rename_evidence.txt
 Side effects: none. SELECT only.
 Requires:     scripts/06_station_name_evidence.sql run (it found Streeter Dr & Grand Ave -> Navy Pier)
 Run order:    after 06; before any analysis script
 Re-run safe:  yes
 Expected:     R1 includes the pair Streeter Dr & Grand Ave / Navy Pier (same location; months switch in July 2025)
 Course link:  course 4: inconsistent data, "analyse the system first"; course 1: five whys (why did a
               station "disappear" between years?)
 Thresholds [A]: 30 m between docks = same dock (median classic-bike start positions; two docks this
               close serve the same corner, and 06 showed true variants within 0–72 m). Name used in
               at least 30 classic-bike starts, so medians are stable.
 Result recorded in: docs/3_process/cleaning_audit.md, on <run date>
*/

DO $$
BEGIN
    IF to_regclass('clean.trips') IS NULL THEN
        RAISE EXCEPTION 'clean.trips missing in database "%".', current_database();
    END IF;
END $$;

-- ---- R1. Pairs of differently-named stations at the same dock (both years) ----
WITH per_name AS (
    SELECT start_station_name AS name,
           REGEXP_REPLACE(REPLACE(REPLACE(UPPER(TRIM(start_station_name)), '*', ''), '/', ' & '), '\s+', ' ', 'g') AS name_key,
           COUNT(*)                                                       AS classic_starts,
           PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY start_lat)         AS lat,
           PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY start_lng)         AS lng,
           MIN(trip_month)                                                AS first_month,
           MAX(trip_month)                                                AS last_month
    FROM clean.trips
    WHERE has_start_station AND rideable_type = 'classic_bike'
    GROUP BY 1, 2
    HAVING COUNT(*) >= 30
)
SELECT a.name AS name_a, a.classic_starts AS starts_a, a.first_month AS first_a, a.last_month AS last_a,
       b.name AS name_b, b.classic_starts AS starts_b, b.first_month AS first_b, b.last_month AS last_b,
       ROUND((6371000 * SQRT(POWER(RADIANS(a.lat - b.lat), 2)
             + POWER(RADIANS(a.lng - b.lng) * COS(RADIANS(a.lat)), 2)))::numeric) AS metres_apart,
       CASE WHEN a.last_month < b.first_month OR b.last_month < a.first_month THEN 'no overlap'
            WHEN a.last_month = b.first_month OR b.last_month = a.first_month THEN 'switch month'
            ELSE 'overlap' END                                                    AS months
FROM per_name a
JOIN per_name b
  ON a.name_key < b.name_key
 AND ABS(a.lat - b.lat) < 0.0005 AND ABS(a.lng - b.lng) < 0.0007   -- pre-filter (~55 m box)
WHERE 6371000 * SQRT(POWER(RADIANS(a.lat - b.lat), 2)
      + POWER(RADIANS(a.lng - b.lng) * COS(RADIANS(a.lat)), 2)) <= 30
ORDER BY metres_apart, a.classic_starts + b.classic_starts DESC
LIMIT 50;

-- ---- R2. Spelling-variant groups in 2024 (06 covered 2025 only) ----
WITH names AS (
    SELECT start_station_name AS name FROM clean.trips WHERE trip_year = 2024 AND has_start_station
    UNION ALL
    SELECT end_station_name FROM clean.trips WHERE trip_year = 2024 AND has_end_station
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
