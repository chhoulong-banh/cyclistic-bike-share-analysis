-- database: DB_NAME
/*
 11_who.sql — Analyse: the Who rule. Share of trips labelled casual that are everyday-style, with the
              close-call checks A1 (cleaning band) and A2 (round trips), as frozen in the stakeholder brief.

 Stage:        4 Analyse (plan step 4.1; brief §3 Who, appendix A1, A2)
 Usage:        python scripts/run_sql.py scripts/11_who.sql | Out-File -Encoding utf8 exports/11_who.txt
 Inputs:       analysis.trips (read only)
 Outputs:      printed results, saved by the owner to exports/11_who.txt
 Side effects: none. SELECT only.
 Requires:     scripts/08_station_name_map.sql run (view analysis.trips exists)
 Run order:    any order with 10; before the When, Where and days-and-times scripts (they need the target group)
 Re-run safe:  yes
 Definition (brief §2, frozen): everyday-style = labelled casual, Monday-Friday (day_of_week 2-6; public
               holidays count as weekdays), start_hour 6-19 (06:00-19:59 Chicago time), ride_length_min <= 30.
 Rule (frozen):  2025 share < 30% -> leisure-style becomes the target group; otherwise everyday-style.
                 Close call if |share - 30| <= max(B, 3), B = 4.19 points (A1, inputs fixed in cleaning audit §4:
                 R 83,785, C 1,915,675, B = 100 x R / (C + R)); or if A2 falls on the other side of 30%.
                 The rule decides even in a close call. 2024 checks stability.
 Alternatives covered (rule 12): the share could be moved by cleaning (A1 band), by round trips that are rides
               for their own sake (A2), by one unusual year (2024 beside 2025), or by a coding error in the
               flag (W4 checks: no everyday trip on a weekend, outside the hours or over 30 minutes; W5 hand-
               traceable counts). Not covered, stated as limits: riders vs trips (no rider ID), boundary choices
               (30 min, 06-20) fixed at Ask.
 Result recorded in: docs/4_analyse/results.md, on <run date>
*/

DO $$
BEGIN
    IF to_regclass('analysis.trips') IS NULL THEN
        RAISE EXCEPTION 'analysis.trips missing in database "%": run scripts/08 first.', current_database();
    END IF;
END $$;

-- ---- W1. Everyday-style share of trips labelled casual, by year (grain: year) ----
-- Denominator: valid bike trips labelled casual in analysis.trips that year.
-- Expected denominators: 2024 1,998,618; 2025 1,915,675.
WITH c AS (
    SELECT trip_year,
           (day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30) AS everyday
    FROM analysis.trips
    WHERE member_casual = 'casual'
)
SELECT trip_year,
       COUNT(*)                                             AS casual_trips,
       COUNT(*) FILTER (WHERE everyday)                     AS everyday_trips,
       ROUND(100.0 * COUNT(*) FILTER (WHERE everyday) / NULLIF(COUNT(*), 0), 2) AS everyday_pct
FROM c
GROUP BY 1
ORDER BY 1;

-- ---- W2. Rule applied to 2025, with the A1 close-call band (grain: 2025 only) ----
-- Band B from fixed inputs (not recomputed from data): 100 x 83,785 / (1,915,675 + 83,785) = 4.19.
WITH s AS (
    SELECT 100.0 * COUNT(*) FILTER (WHERE day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19
                                      AND ride_length_min <= 30) / NULLIF(COUNT(*), 0) AS share
    FROM analysis.trips
    WHERE member_casual = 'casual' AND trip_year = 2025
), b AS (
    SELECT ROUND(100.0 * 83785 / (1915675 + 83785), 2) AS band
)
SELECT ROUND(s.share, 2)                                          AS share_2025,
       b.band                                                     AS band_b,
       GREATEST(b.band, 3)                                        AS close_call_width,
       ROUND(ABS(s.share - 30), 2)                                AS distance_from_30,
       (ABS(s.share - 30) <= GREATEST(b.band, 3))                 AS a1_close_call,
       CASE WHEN s.share < 30 THEN 'leisure-style' ELSE 'everyday-style' END AS target_group_by_rule
FROM s, b;

-- ---- W3. A2 round-trip sensitivity, by year (grain: year) ----
-- Denominator: trips labelled casual with both start and end station recorded (standard names not null).
-- Numerator: those that are everyday-style AND end at a different standard station name.
-- Close call (2025) if a2_pct and W1's share are on opposite sides of 30.
WITH c AS (
    SELECT trip_year,
           (day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30) AS everyday,
           (start_station_std <> end_station_std) AS different_end
    FROM analysis.trips
    WHERE member_casual = 'casual'
      AND start_station_std IS NOT NULL AND end_station_std IS NOT NULL
)
SELECT trip_year,
       COUNT(*)                                                     AS casual_trips_both_stations,
       COUNT(*) FILTER (WHERE everyday AND different_end)           AS everyday_not_round_trip,
       ROUND(100.0 * COUNT(*) FILTER (WHERE everyday AND different_end) / NULLIF(COUNT(*), 0), 2) AS a2_pct,
       COUNT(*) FILTER (WHERE NOT different_end)                    AS round_trips_any_style
FROM c
GROUP BY 1
ORDER BY 1;

-- ---- W4. Check the flag by a second method (course 5 check and recheck; rule 14), all years ----
-- Recomputes weekday, hour and length from the raw timestamps instead of the stored columns.
-- Expected: 0, 0, and 0 or a few in the last column: ride_length_min is rounded to 0.01 min, so a trip of up
-- to 30 min 0.3 s counts as 30.00 (brief: "30 minutes or less"; effect reported, rule unchanged).
SELECT COUNT(*) FILTER (WHERE EXTRACT(isodow FROM started_at) > 5)                 AS weekend_by_timestamp,
       COUNT(*) FILTER (WHERE EXTRACT(hour FROM started_at) NOT BETWEEN 6 AND 19)  AS outside_hours_by_timestamp,
       COUNT(*) FILTER (WHERE ended_at - started_at > interval '30 minutes')       AS over_30_by_timestamp
FROM analysis.trips
WHERE member_casual = 'casual'
  AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30;

-- ---- W5. Components for a hand trace (rule 14), 2025 casual (grain: 2025 x weekday flag x hour band x length band) ----
-- Expected: the row weekday=t, in_hours=t, le_30=t equals W1's 2025 everyday_trips; all rows sum to 1,915,675.
SELECT (day_of_week BETWEEN 2 AND 6)    AS weekday,
       (start_hour BETWEEN 6 AND 19)    AS in_hours,
       (ride_length_min <= 30)          AS le_30,
       COUNT(*)                         AS trips
FROM analysis.trips
WHERE member_casual = 'casual' AND trip_year = 2025
GROUP BY 1, 2, 3
ORDER BY 1 DESC, 2 DESC, 3 DESC;

-- ---- W6. Comparison with members (information; not used by the rule), by year ----
-- Denominator: valid bike trips labelled member that year.
SELECT trip_year,
       COUNT(*) AS member_trips,
       ROUND(100.0 * COUNT(*) FILTER (WHERE day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19
                                        AND ride_length_min <= 30) / NULLIF(COUNT(*), 0), 2) AS member_everyday_pattern_pct
FROM analysis.trips
WHERE member_casual = 'member'
GROUP BY 1
ORDER BY 1;
