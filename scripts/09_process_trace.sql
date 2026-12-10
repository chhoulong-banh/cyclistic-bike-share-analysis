-- database: DB_NAME
/*
 09_process_trace.sql — Process: trace clean rows back to raw, split what the analysis view removes,
                        and test the judgement merges (QA note 1: Process).

 Stage:        3 Process (plan step 3.5)
 Usage:        python scripts/run_sql.py scripts/09_process_trace.sql | Out-File -Encoding utf8 exports/09_process_trace.txt
 Inputs:       raw.trips, clean.trips_all, clean.trips, analysis.trips, analysis.station_names,
               analysis.station_name_map (read only)
 Outputs:      printed results, saved by the owner to exports/09_process_trace.txt
 Side effects: none. SELECT only.
 Requires:     scripts/08_station_name_map.sql run (run 3, after QA note 1)
 Run order:    after 08; before any analysis script
 Re-run safe:  yes (T1 shows different random rows each run)
 Alternatives covered (rule 12): a concurrent name pair may be one dock with two labels OR two docks
               (S1: station IDs per name, same months); a depot-like name may be a real station (S2:
               position); the trace may hide a mapping error (T2: a renamed station traced explicitly).
 Result recorded in: docs/3_process/cleaning_audit.md, on <run date>
*/

DO $$
BEGIN
    IF to_regclass('analysis.trips') IS NULL THEN
        RAISE EXCEPTION 'analysis.trips missing in database "%": run scripts/08 first.', current_database();
    END IF;
END $$;

-- ---- T1. Five random trips in analysis.trips next to their raw row (step 3.5) ----
-- Expected: same rider type, bike type and times as raw; ride_length_min = end - start; day_of_week
-- matches the start date (1 = Sunday); standard names = trimmed raw names unless the name is mapped
WITH pick AS (                       -- 5 random kept trips; TABLESAMPLE avoids sorting 11 million rows
    SELECT ride_id, src_file
    FROM clean.trips_all TABLESAMPLE SYSTEM (0.05)
    WHERE excluded_reason IS NULL
    ORDER BY RANDOM() LIMIT 5
)
SELECT a.ride_id, a.src_file,
       r.member_casual AS raw_rider, a.member_casual AS clean_rider,
       r.rideable_type AS raw_bike,
       r.started_at    AS raw_start, a.started_at AS clean_start,
       r.ended_at      AS raw_end,   a.ride_length_min,
       a.day_of_week, TO_CHAR(a.started_at, 'Dy') AS weekday,
       r.start_station_name AS raw_start_station, a.start_station_std,
       r.end_station_name   AS raw_end_station,   a.end_station_std
FROM pick p
JOIN analysis.trips a USING (ride_id, src_file)
JOIN raw.trips r      USING (ride_id, src_file);
-- If fewer than 5 rows print (a removed trip was sampled), re-run once.

-- ---- T2. One trip at a renamed station: raw "Streeter Dr & Grand Ave" -> standard "Navy Pier" ----
SELECT a.ride_id, r.start_station_name AS raw_start_station, a.start_station_std, a.started_at
FROM analysis.trips a
JOIN raw.trips r USING (ride_id, src_file)
WHERE r.start_station_name = 'Streeter Dr & Grand Ave'
ORDER BY RANDOM()
LIMIT 1;

-- ---- T3. Trips removed by the analysis view, by year and rider type ----
-- Expected: total = 08 M3 (42 from run 3, plus Hastings LWS trips from run 4)
SELECT t.trip_year, t.member_casual, COUNT(*) AS trips_removed
FROM clean.trips t
LEFT JOIN analysis.station_names s ON s.raw_name = t.start_station_name
LEFT JOIN analysis.station_names e ON e.raw_name = t.end_station_name
WHERE s.action = 'exclude' OR e.action = 'exclude'
GROUP BY 1, 2 ORDER BY 1, 2;

-- ---- T4. Fixed misspellings are gone: no name key with more than one standard name (course 4) ----
-- Expected: 0 rows
SELECT name_key, COUNT(DISTINCT std_name) AS standard_names, STRING_AGG(DISTINCT std_name, ' | ') AS names
FROM analysis.station_names
WHERE action <> 'exclude'
GROUP BY name_key HAVING COUNT(DISTINCT std_name) > 1;

-- ---- T5. Inputs for the brief's cleaning band A1, 2025 only ----
-- A1: R = 2025 casual trips removed by data-quality rules (C2, C3, C8, and the view's operational name);
--     C = 2025 casual trips kept in analysis.trips. Scope exclusions (C1 e-scooters) not counted.
SELECT
    COUNT(*) FILTER (WHERE excluded_reason IN ('C2 duplicate ride_id', 'C3 length outside 1 min - 24 h',
                                               'C8 operational station'))           AS removed_c2_c3_c8,
    (SELECT COUNT(*) FROM clean.trips t WHERE t.trip_year = 2025 AND t.member_casual = 'casual')
  - (SELECT COUNT(*) FROM analysis.trips a WHERE a.trip_year = 2025 AND a.member_casual = 'casual') AS removed_by_view,
    (SELECT COUNT(*) FROM analysis.trips a WHERE a.trip_year = 2025 AND a.member_casual = 'casual') AS kept
FROM clean.trips_all
WHERE trip_year = 2025 AND member_casual = 'casual';

-- ---- S1. Judgement merges: station IDs used by each name, 2025 (one dock with two labels, or two docks?) ----
-- Same ID(s) for both names in the same months -> one dock with two labels; different IDs -> two docks.
-- IDs were re-coded in 2025. NOTE (QA note 2): this query groups IDs across all of 2025, not by month, so it
-- cannot prove "same ID in the same months"; read it as a pattern only. All 7 merges are judgement [A].
WITH pairs AS (
    SELECT n.raw_name, n.name_key, m.canonical_name
    FROM analysis.station_names n
    JOIN analysis.station_name_map m ON m.canonical_name = n.std_name
    WHERE m.kind = 'same position, concurrent' OR m.name_key = 'STREETER DR & GRAND AVE'
)
SELECT p.canonical_name, t.start_station_name AS raw_name,
       MIN(t.trip_month) AS first_month, MAX(t.trip_month) AS last_month,
       COUNT(*) AS starts_2025,
       STRING_AGG(DISTINCT t.start_station_id, ', ') AS station_ids
FROM clean.trips t
JOIN (SELECT DISTINCT raw_name, canonical_name FROM pairs) p ON p.raw_name = t.start_station_name
WHERE t.trip_year = 2025
GROUP BY 1, 2 ORDER BY 1, 5 DESC;

-- ---- S2. "NEW HASTINGS" position against the depot names excluded in C8 (all trips, starts and ends) ----
-- Close to the depot -> keep the [A] "operational"; far away -> treat as a possible customer station.
WITH ends AS (
    SELECT TRIM(start_station_name) AS station, start_lat AS lat, start_lng AS lng, trip_month, excluded_reason
    FROM clean.trips_all WHERE start_station_name ILIKE '%hastings%'
    UNION ALL
    SELECT TRIM(end_station_name), end_lat, end_lng, trip_month, excluded_reason
    FROM clean.trips_all WHERE end_station_name ILIKE '%hastings%'
)
SELECT station, COUNT(*) AS trip_ends,
       ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY lat)::numeric, 5) AS median_lat,
       ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY lng)::numeric, 5) AS median_lng,
       MIN(trip_month) AS first_month, MAX(trip_month) AS last_month,
       STRING_AGG(DISTINCT COALESCE(excluded_reason, 'kept'), ', ') AS status
FROM ends
GROUP BY 1 ORDER BY 2 DESC;
