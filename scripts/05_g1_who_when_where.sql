-- database: DB_NAME
/*
 05_g1_who_when_where.sql — G1 analysis: apply the frozen G0 decision rules.

 Phase:        Analyse (G1)
 Run:          python scripts/run_sql.py scripts/05_g1_who_when_where.sql | Out-File -Encoding utf8 exports/05_g1_who_when_where.txt
 Read-only:    yes. SELECT only (no objects created; schema "analysis" not needed for this step).
 Rules:        docs/1_ask/stakeholder_brief.md §3–§4 (accepted by simulated Lily, GPT, 2026-12-08). Not changed here.
 Definition:   everyday-style = weekday (day_of_week 2–6) AND start_hour 6–19 AND ride_length_min <= 30.
 Order:        A cleaning bound (before the share) -> B Who -> C round-trip sensitivity -> D When
               -> E Where coverage -> F/G Where station lists for BOTH groups (the Who rule picks which is used).
 Runtime:      several scans of ~11 M rows; expect several minutes.
*/

DO $$ BEGIN
  IF to_regclass('clean.trips_all') IS NULL THEN
    RAISE EXCEPTION 'Project tables missing in "%"', current_database(); END IF;
END $$;

-- A. Cleaning band: casual trips removed by C2, C3, C8 per year (C1 scooters excluded by scope).
--    bound_pp = worst case (all or none of the removed trips everyday-style) = 100 * R / (C + R).
--    Band used for the Who close call = greatest(bound_pp, 3).
SELECT trip_year,
       count(*) FILTER (WHERE excluded_reason IS NULL)                                   AS clean_casual_c,
       count(*) FILTER (WHERE excluded_reason IN ('C2 duplicate ride_id',
                                                  'C3 length outside 1 min - 24 h',
                                                  'C8 operational station'))             AS removed_r,
       round(100.0 * count(*) FILTER (WHERE excluded_reason IN ('C2 duplicate ride_id',
                                                  'C3 length outside 1 min - 24 h','C8 operational station'))
             / count(*) FILTER (WHERE excluded_reason IS DISTINCT FROM 'C1 e-scooter'), 2) AS bound_pp
FROM clean.trips_all
WHERE member_casual = 'casual' AND trip_year IN (2024, 2025)
GROUP BY trip_year ORDER BY trip_year;

-- B. Who: everyday-style share of casual trips (members shown as context only).
SELECT trip_year, member_casual,
       count(*)                                                             AS trips,
       count(*) FILTER (WHERE day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19
                           AND ride_length_min <= 30)                       AS everyday_trips,
       round(100.0 * avg((day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19
                          AND ride_length_min <= 30)::int), 2)              AS everyday_pct
FROM clean.trips GROUP BY 1, 2 ORDER BY 1, 2;

-- C. Round-trip sensitivity (brief §4 Who): casual trips with both stations; round trips moved to leisure.
SELECT trip_year,
       count(*)                                                             AS trips_both_stations,
       count(*) FILTER (WHERE start_station_canonical = end_station_canonical) AS round_trips,
       round(100.0 * avg((day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19
                          AND ride_length_min <= 30
                          AND start_station_canonical <> end_station_canonical)::int), 2) AS everyday_pct_sensitivity
FROM clean.trips
WHERE member_casual = 'casual' AND has_start_station AND has_end_station
GROUP BY 1 ORDER BY 1;

-- D. When: Mar–May trips as % of Jun–Aug trips, per group and year (members as context).
SELECT trip_year,
       CASE WHEN member_casual = 'member' THEN 'member (context)'
            WHEN day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
            THEN 'casual everyday' ELSE 'casual leisure' END                AS grp,
       count(*) FILTER (WHERE season = 'Spring')                            AS spring_trips,
       count(*) FILTER (WHERE season = 'Summer')                            AS summer_trips,
       round(100.0 * count(*) FILTER (WHERE season = 'Spring')
             / nullif(count(*) FILTER (WHERE season = 'Summer'), 0), 1)     AS spring_pct_of_summer
FROM clean.trips GROUP BY 1, 2 ORDER BY 2, 1;

-- E. Where coverage per casual group, 2025: start station and start coordinates.
SELECT trip_year,
       CASE WHEN day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
            THEN 'casual everyday' ELSE 'casual leisure' END                AS grp,
       count(*)                                                             AS trips,
       round(100.0 * avg(has_start_station::int), 1)                        AS pct_start_station,
       round(100.0 * avg((start_lat IS NOT NULL AND start_lng IS NOT NULL)::int), 1) AS pct_start_coords
FROM clean.trips WHERE member_casual = 'casual'
GROUP BY 1, 2 ORDER BY 2, 1;

-- F/G. Where: 2025 top 20 stations by starts + ends for each casual group, with the 2024 rank.
--      Recommend = 2025 rank <= 10 AND 2024 rank <= 20. Rank 2024 NULL = name not present in 2024.
WITH touches AS (
    SELECT trip_year, grp, station FROM (
        SELECT trip_year,
               CASE WHEN day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
                    THEN 'everyday' ELSE 'leisure' END AS grp,
               start_station_canonical AS s1, end_station_canonical AS s2,
               has_start_station AS h1, has_end_station AS h2
        FROM clean.trips WHERE member_casual = 'casual') t
    CROSS JOIN LATERAL (VALUES (CASE WHEN h1 THEN s1 END), (CASE WHEN h2 THEN s2 END)) v(station)
    WHERE station IS NOT NULL
), ranked AS (
    SELECT trip_year, grp, station, count(*) AS touches,
           rank() OVER (PARTITION BY trip_year, grp ORDER BY count(*) DESC) AS rnk
    FROM touches GROUP BY 1, 2, 3
)
SELECT a.grp, a.rnk AS rank_2025, a.station, a.touches AS touches_2025,
       b.rnk AS rank_2024,
       CASE WHEN a.rnk <= 10 AND b.rnk <= 20 THEN 'recommend'
            WHEN a.rnk <= 10 AND b.rnk IS NULL THEN 'stability not testable'
            WHEN a.rnk <= 10 THEN 'unstable: report only'
            ELSE 'context' END AS status
FROM ranked a
LEFT JOIN ranked b ON b.trip_year = 2024 AND b.grp = a.grp AND b.station = a.station
WHERE a.trip_year = 2025 AND a.rnk <= 20
ORDER BY a.grp, a.rnk;
