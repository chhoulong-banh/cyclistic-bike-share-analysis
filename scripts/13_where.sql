-- database: DB_NAME
/*
 13_where.sql — Analyse: the Where rule for the target group (everyday-style trips), with the coverage
                fallback A5 and the dock split for merged corners (change register #9).

 Stage:        4 Analyse (plan step 4.1; brief §3 Where, appendix A4, A5; change register #9 condition 2)
 Usage:        python scripts/run_sql.py scripts/13_where.sql | Out-File -Encoding utf8 exports/13_where.txt
 Inputs:       analysis.trips, analysis.station_names, analysis.station_name_map (read only)
 Outputs:      printed results, saved by the owner to exports/13_where.txt
 Side effects: none. SELECT only.
 Requires:     scripts/08 run; target group fixed by exports/11_who.txt (everyday-style)
 Run order:    after 11
 Re-run safe:  yes
 Target group (brief §2): labelled casual, day_of_week 2-6, start_hour 6-19, ride_length_min <= 30.
 Rule (frozen, A4): per standard station name (a corner, change register #9): target trips starting or ending
               there; a trip starting and ending at the same corner counts once. RANK() per year (equal counts
               share a rank). Recommend 2025 rank <= 10 AND 2024 rank <= 20, at most 10; if a tie takes the list
               past 10, order tied stations by 2024 rank, then name, and stop at 10; report stations cut. No 2024
               trips under that name -> "stability not testable", not recommended.
 A5:           if < 60% of 2025 target trips have a start station -> areas (0.01° grid of start coordinates, same
               rank rule); if < 95% also have start coordinates -> Where not answerable from trip data.
 Alternatives covered (rule 12): a corner high only because two docks were merged (P5 dock split, ranked
               unmerged); a one-year spike (2024 rank); a corner busy for members rather than the target group
               (P6); a ranking biased by trips without stations (P1 coverage; P4 areas computed in the same run
               so the fallback needs no second run). Not covered, stated as limits: trips are not people reached;
               e-bike trips without stations lean the list toward classic-bike riding.
 Result recorded in: docs/4_analyse/results.md, on <run date>
*/

DO $$
BEGIN
    IF to_regclass('analysis.trips') IS NULL THEN
        RAISE EXCEPTION 'analysis.trips missing in database "%": run scripts/08 first.', current_database();
    END IF;
END $$;

-- ---- P1. A5 coverage, 2025 target trips (grain: 2025) ----
-- Denominator: 2025 everyday-style trips (expected 837,991, 11 W1). Station path if pct_start_station >= 60.
SELECT COUNT(*)                                                                  AS target_trips_2025,
       ROUND(100.0 * COUNT(*) FILTER (WHERE start_station_std IS NOT NULL) / COUNT(*), 2) AS pct_start_station,
       ROUND(100.0 * COUNT(*) FILTER (WHERE start_lat IS NOT NULL AND start_lng IS NOT NULL) / COUNT(*), 2)
                                                                                 AS pct_start_coordinates
FROM analysis.trips
WHERE trip_year = 2025 AND member_casual = 'casual'
  AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30;

-- ---- P2. The Where rule applied (grain: corner x year; trips starting or ending, round trips once) ----
WITH tgt AS (
    SELECT ride_id, trip_year, start_station_std, end_station_std
    FROM analysis.trips
    WHERE member_casual = 'casual'
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), ends AS (                                      -- UNION (not UNION ALL) counts a round trip once
    SELECT ride_id, trip_year, start_station_std AS corner FROM tgt WHERE start_station_std IS NOT NULL
    UNION
    SELECT ride_id, trip_year, end_station_std FROM tgt WHERE end_station_std IS NOT NULL
), cnt AS (
    SELECT corner, trip_year, COUNT(*) AS trips FROM ends GROUP BY 1, 2
), rk AS (
    SELECT corner, trip_year, trips, RANK() OVER (PARTITION BY trip_year ORDER BY trips DESC) AS rnk FROM cnt
), both_years AS (
    SELECT a.corner, a.trips AS trips_2025, a.rnk AS rank_2025, b.trips AS trips_2024, b.rnk AS rank_2024
    FROM rk a LEFT JOIN rk b ON b.corner = a.corner AND b.trip_year = 2024
    WHERE a.trip_year = 2025 AND a.rnk <= 10
), eligible AS (
    SELECT *, ROW_NUMBER() OVER (ORDER BY rank_2025, rank_2024, corner) AS list_pos
    FROM both_years WHERE rank_2024 <= 20
)
SELECT b.corner, b.trips_2025, b.rank_2025, b.trips_2024, b.rank_2024,
       CASE WHEN b.rank_2024 IS NULL       THEN 'stability not testable'
            WHEN b.rank_2024 > 20          THEN 'not recommended: 2024 rank > 20'
            WHEN e.list_pos > 10           THEN 'cut: tie past 10'
            ELSE 'RECOMMENDED (' || e.list_pos || ')' END AS decision
FROM both_years b LEFT JOIN eligible e USING (corner)
ORDER BY b.rank_2025, b.rank_2024 NULLS LAST, b.corner;

-- ---- P3. 2024 top 20 for reference (grain: corner, 2024) ----
WITH tgt AS (
    SELECT ride_id, start_station_std, end_station_std
    FROM analysis.trips
    WHERE trip_year = 2024 AND member_casual = 'casual'
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), ends AS (
    SELECT ride_id, start_station_std AS corner FROM tgt WHERE start_station_std IS NOT NULL
    UNION
    SELECT ride_id, end_station_std FROM tgt WHERE end_station_std IS NOT NULL
)
SELECT * FROM (
    SELECT corner, COUNT(*) AS trips_2024, RANK() OVER (ORDER BY COUNT(*) DESC) AS rank_2024
    FROM ends GROUP BY corner
) x WHERE rank_2024 <= 20 ORDER BY rank_2024, corner;

-- ---- P4. A5 area fallback, computed now but used ONLY if P1 pct_start_station < 60 (grain: 0.01° cell x year) ----
-- Target trips by start-coordinate cell; same rank rule. Cells shown: 2025 rank <= 10.
WITH c AS (
    SELECT trip_year, ROUND(start_lat::numeric, 2) AS lat2, ROUND(start_lng::numeric, 2) AS lng2, COUNT(*) AS trips
    FROM analysis.trips
    WHERE member_casual = 'casual' AND start_lat IS NOT NULL AND start_lng IS NOT NULL
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
    GROUP BY 1, 2, 3
), rk AS (
    SELECT *, RANK() OVER (PARTITION BY trip_year ORDER BY trips DESC) AS rnk FROM c
)
SELECT a.lat2, a.lng2, a.trips AS trips_2025, a.rnk AS rank_2025, b.trips AS trips_2024, b.rnk AS rank_2024
FROM rk a LEFT JOIN rk b ON b.lat2 = a.lat2 AND b.lng2 = a.lng2 AND b.trip_year = 2024
WHERE a.trip_year = 2025 AND a.rnk <= 10
ORDER BY a.rnk;

-- ---- P5. Change register #9: dock split for the 7 merged corners, and rank if unmerged (grain: dock label x year) ----
-- Dock label = trimmed raw name for names merged as 'same position, concurrent' and for the Streeter "/" label;
-- every other name keeps its standard name (renames and spelling stay merged). All other corners unchanged.
-- "Still recommended unmerged" = the dock's own 2025 rank <= 10 and 2024 rank <= 20 in this unmerged ranking.
WITH lbl AS (
    SELECT n.raw_name, n.std_name,
           CASE WHEN m.kind = 'same position, concurrent' OR n.raw_name LIKE 'Streeter Dr/Grand Ave%'
                THEN REGEXP_REPLACE(TRIM(n.raw_name), '\s+', ' ', 'g') ELSE n.std_name END AS dock
    FROM analysis.station_names n
    LEFT JOIN analysis.station_name_map m ON m.name_key = n.name_key
    WHERE n.std_name IS NOT NULL
), tgt AS (
    SELECT ride_id, trip_year, start_station_name, end_station_name
    FROM analysis.trips
    WHERE member_casual = 'casual'
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), ends AS (
    SELECT t.ride_id, t.trip_year, l.dock, l.std_name FROM tgt t JOIN lbl l ON l.raw_name = t.start_station_name
    UNION
    SELECT t.ride_id, t.trip_year, l.dock, l.std_name FROM tgt t JOIN lbl l ON l.raw_name = t.end_station_name
), cnt AS (
    SELECT dock, std_name, trip_year, COUNT(*) AS trips FROM ends GROUP BY 1, 2, 3
), rk AS (
    SELECT *, RANK() OVER (PARTITION BY trip_year ORDER BY trips DESC) AS rnk FROM cnt
)
SELECT a.std_name AS corner, a.dock, a.trips AS trips_2025, a.rnk AS unmerged_rank_2025,
       b.trips AS trips_2024, b.rnk AS unmerged_rank_2024,
       (a.rnk <= 10 AND COALESCE(b.rnk, 999) <= 20) AS still_recommended_unmerged
FROM rk a LEFT JOIN rk b ON b.dock = a.dock AND b.trip_year = 2024
WHERE a.trip_year = 2025
  AND a.std_name IN ('Navy Pier', 'Wilton Ave & Diversey Pkwy', 'Halsted St & Fulton St',
                     'LaSalle St & Washington St', 'Wood St & Milwaukee Ave', 'Leavitt St & North Ave',
                     'Fort Dearborn Dr & 31st St')
ORDER BY a.std_name, a.trips DESC;
-- Note: a dock label used only in 2024 has no 2025 row here; P5's corner totals may differ from P2 by trips
-- whose start and end are different docks of the same corner (counted once per dock here, once per corner in P2).

-- ---- P6. Comparison with members: member top 10 corners, 2025 (information; not used by the rule) ----
WITH m AS (
    SELECT ride_id, start_station_std, end_station_std
    FROM analysis.trips WHERE trip_year = 2025 AND member_casual = 'member'
), ends AS (
    SELECT ride_id, start_station_std AS corner FROM m WHERE start_station_std IS NOT NULL
    UNION
    SELECT ride_id, end_station_std FROM m WHERE end_station_std IS NOT NULL
)
SELECT * FROM (
    SELECT corner, COUNT(*) AS member_trips_2025, RANK() OVER (ORDER BY COUNT(*) DESC) AS member_rank_2025
    FROM ends GROUP BY corner
) x WHERE member_rank_2025 <= 10 ORDER BY member_rank_2025;

-- ---- P7. Check and recheck: corner counts = starts + ends - round trips (grain: 2025 target trips) ----
-- Expected: sum_over_corners = starts_with_station + ends_with_station - same_corner_round_trips
WITH tgt AS (
    SELECT ride_id, start_station_std, end_station_std
    FROM analysis.trips
    WHERE trip_year = 2025 AND member_casual = 'casual'
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), ends AS (
    SELECT ride_id, start_station_std AS corner FROM tgt WHERE start_station_std IS NOT NULL
    UNION
    SELECT ride_id, end_station_std FROM tgt WHERE end_station_std IS NOT NULL
)
SELECT (SELECT COUNT(*) FROM ends)                                                       AS sum_over_corners,
       (SELECT COUNT(*) FROM tgt WHERE start_station_std IS NOT NULL)                    AS starts_with_station,
       (SELECT COUNT(*) FROM tgt WHERE end_station_std IS NOT NULL)                      AS ends_with_station,
       (SELECT COUNT(*) FROM tgt WHERE start_station_std = end_station_std)              AS same_corner_round_trips;
