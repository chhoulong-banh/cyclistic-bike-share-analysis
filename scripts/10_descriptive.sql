-- database: DB_NAME
/*
 10_descriptive.sql — Analyse: the case's descriptive comparison of trips labelled casual and member.

 Stage:        4 Analyse (plan step 4.1; case Analyze roadmap and Python starter script: descriptive analysis)
 Usage:        python scripts/run_sql.py scripts/10_descriptive.sql | Out-File -Encoding utf8 exports/10_descriptive.txt
 Inputs:       analysis.trips (read only)
 Outputs:      printed results, saved by the owner to exports/10_descriptive.txt
 Side effects: none. SELECT only.
 Requires:     scripts/08_station_name_map.sql run (view analysis.trips exists)
 Run order:    first analysis script; any order with 11
 Re-run safe:  yes
 Purpose:      descriptive context only. No decision rule uses these figures.
 Alternatives covered (rule 12): a difference in averages may come from a few very long trips (median shown
               beside mean); from one year only (both years); from the day mix (by day of week).
 Result recorded in: docs/4_analyse/results.md, on <run date>
*/

DO $$
BEGIN
    IF to_regclass('analysis.trips') IS NULL THEN
        RAISE EXCEPTION 'analysis.trips missing in database "%": run scripts/08 first.', current_database();
    END IF;
END $$;

-- ---- D1. Ride length by year and rider label (grain: year x rider label) ----
-- Expected: trips 2024 casual 1,998,618 / member 3,585,084; 2025 casual 1,915,675 / member 3,483,484
-- (cleaning audit §4). Min >= 1, max <= 1,440 minutes (rule C3).
SELECT trip_year, member_casual,
       COUNT(*)                                                         AS trips,
       ROUND(AVG(ride_length_min), 2)                                   AS mean_min,
       ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY ride_length_min)::numeric, 2) AS median_min,
       MIN(ride_length_min)                                             AS min_min,
       MAX(ride_length_min)                                             AS max_min
FROM analysis.trips
GROUP BY 1, 2
ORDER BY 1, 2;

-- ---- D2. Trips and ride length by day of week (grain: year x rider label x day; 1 = Sunday) ----
-- Expected: 7 days per year and label; share sums to 100.0 within year and label (rounding).
SELECT trip_year, member_casual, day_of_week, TO_CHAR(MIN(started_at), 'Dy') AS day_name,
       COUNT(*)                                                         AS trips,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY trip_year, member_casual), 1)
                                                                        AS pct_of_label_year_trips,
       ROUND(AVG(ride_length_min), 2)                                   AS mean_min,
       ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY ride_length_min)::numeric, 2) AS median_min
FROM analysis.trips
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3;

-- ---- D3. Busiest day (the case's "mode of day_of_week"), by year and rider label ----
-- Expected: 4 rows. Grain: year x rider label.
SELECT DISTINCT ON (trip_year, member_casual)
       trip_year, member_casual, day_of_week, COUNT(*) AS trips
FROM analysis.trips
GROUP BY 1, 2, 3
ORDER BY trip_year, member_casual, COUNT(*) DESC, day_of_week;

-- ---- D4. Check and recheck (course 5): D1 total = analysis.trips total ----
-- Expected: 10,982,861
SELECT COUNT(*) AS analysis_trips_total FROM analysis.trips;
