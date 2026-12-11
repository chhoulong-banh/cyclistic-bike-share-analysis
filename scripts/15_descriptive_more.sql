-- database: DB_NAME
/*
 15_descriptive_more.sql — Share: two descriptive comparisons of trips labelled casual and member that the
                           report and dashboard need: trips by hour of day, and trips by bike type.

 Stage:        5 Share (plan §9: dashboard numbers only from results.md; added as a descriptive addendum)
 Usage:        python scripts/run_sql.py scripts/15_descriptive_more.sql | Out-File -Encoding utf8 exports/15_descriptive_more.txt
 Inputs:       analysis.trips (read only)
 Outputs:      printed results, saved by the owner to exports/15_descriptive_more.txt
 Side effects: none. SELECT only.
 Requires:     scripts/08 run (view analysis.trips)
 Run order:    any time after 08
 Re-run safe:  yes
 Purpose:      descriptive context only. No decision rule uses these figures; no finding changes.
 Alternatives covered (rule 12): an hourly pattern driven by weekends (H2 weekdays only beside H1 all days);
               one year only (both years); a bike-type gap driven by trips without stations (B2 station coverage
               by bike type). Not covered: weather, events.
 Row counts:   every query prints at most 50 rows (runner limit; plan rule 14 lesson from script 14).
 Result recorded in: docs/4_analyse/results.md (descriptive addendum), on <run date>
*/

DO $$
BEGIN
    IF to_regclass('analysis.trips') IS NULL THEN
        RAISE EXCEPTION 'analysis.trips missing in database "%": run scripts/08 first.', current_database();
    END IF;
END $$;

-- ---- H1. Trips by start hour, all days, 2025 (grain: rider label x hour; 48 rows) ----
-- Share = % of the label's 2025 trips. Expected: each label's shares sum to 100 (rounding); trips sum to
-- 1,915,675 casual and 3,483,484 member (10 D1).
SELECT member_casual, start_hour, COUNT(*) AS trips,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY member_casual), 2) AS pct_of_label
FROM analysis.trips
WHERE trip_year = 2025
GROUP BY 1, 2
ORDER BY 1, 2;

-- ---- H2. Trips by start hour, weekdays only (Mon-Fri), 2025 (grain: rider label x hour; 48 rows) ----
-- Share = % of the label's 2025 weekday trips.
SELECT member_casual, start_hour, COUNT(*) AS trips,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY member_casual), 2) AS pct_of_label_weekday
FROM analysis.trips
WHERE trip_year = 2025 AND day_of_week BETWEEN 2 AND 6
GROUP BY 1, 2
ORDER BY 1, 2;

-- ---- H3. Stability: share of trips by 3-hour block, both years (grain: year x rider label x block; 32 rows) ----
SELECT trip_year, member_casual, (start_hour / 3) * 3 AS block_start, COUNT(*) AS trips,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY trip_year, member_casual), 2) AS pct_of_label_year
FROM analysis.trips
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3;

-- ---- B1. Trips by bike type, both years (grain: year x rider label x bike type; 8 rows) ----
-- Expected: trips sum per year and label to 10 D1; shares sum to 100.
SELECT trip_year, member_casual, rideable_type, COUNT(*) AS trips,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY trip_year, member_casual), 2) AS pct_of_label_year,
       ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY ride_length_min)::numeric, 2)       AS median_min
FROM analysis.trips
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3;

-- ---- B2. Start-station coverage by bike type and label, 2025 (grain: rider label x bike type; 4 rows) ----
-- Explains why station results lean toward classic bikes. Expected: classic 100% (Prepare R8).
SELECT member_casual, rideable_type, COUNT(*) AS trips,
       ROUND(100.0 * COUNT(*) FILTER (WHERE start_station_std IS NOT NULL) / COUNT(*), 2) AS pct_with_start_station
FROM analysis.trips
WHERE trip_year = 2025
GROUP BY 1, 2
ORDER BY 1, 2;

-- ---- C1. Check and recheck: totals by year and label (grain: year x label) ----
-- Expected: 2024 casual 1,998,618 / member 3,585,084; 2025 casual 1,915,675 / member 3,483,484
SELECT trip_year, member_casual, COUNT(*) AS trips FROM analysis.trips GROUP BY 1, 2 ORDER BY 1, 2;
