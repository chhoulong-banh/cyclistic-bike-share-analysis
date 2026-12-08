-- database: DB_NAME
/*
 06_g1_member_comparison.sql — G1 round 2: how everyday-style casual trips differ from member trips (Q1).

 Phase:        Analyse (G1, simulated Lily round-1 must-fix 2)
 Run:          python scripts/run_sql.py scripts/06_g1_member_comparison.sql | Out-File -Encoding utf8 exports/06_g1_member_comparison.txt
 Read-only:    yes. SELECT only. Descriptive; no decision rule is applied or changed.
 Definition:   everyday-style = weekday AND start_hour 6–19 AND ride_length_min <= 30 (frozen at G0).
               commute window = weekday start hour 7–8 or 16–17 (07:00–08:59, 16:00–17:59; data_notes §5).
*/

DO $$ BEGIN
  IF to_regclass('clean.trips') IS NULL THEN RAISE EXCEPTION 'Project tables missing in "%"', current_database(); END IF;
END $$;

-- 1. Trip profile, 2025: everyday-style casual vs leisure-style casual vs members (all, and same pattern)
WITH t AS (
  SELECT *, (day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30) AS ev
  FROM clean.trips WHERE trip_year = 2025
), g AS (
  SELECT CASE WHEN member_casual='casual' AND ev THEN '1 casual everyday'
              WHEN member_casual='casual' THEN '2 casual leisure'
              ELSE '3 member all' END AS grp, * FROM t
  UNION ALL
  SELECT '4 member everyday-pattern', * FROM t WHERE member_casual='member' AND ev
)
SELECT grp,
       count(*)                                                                  AS trips,
       round(percentile_cont(0.5) WITHIN GROUP (ORDER BY ride_length_min)::numeric, 1) AS median_min,
       round(100.0*avg((day_of_week BETWEEN 2 AND 6 AND start_hour IN (7,8,16,17))::int),1) AS pct_commute_window,
       round(100.0*avg((day_of_week BETWEEN 2 AND 6 AND start_hour IN (7,8))::int),1)        AS pct_morning_commute,
       round(100.0*avg((rideable_type='electric_bike')::int),1)                  AS pct_ebike,
       round(100.0*avg((start_station_canonical = end_station_canonical)::int)
             FILTER (WHERE has_start_station AND has_end_station),1)             AS pct_round_trip
FROM g GROUP BY grp ORDER BY grp;

-- 2. Member top 10 stations 2025 (starts + ends), with the rank of the same station
--    in the casual everyday-style list. Shows whether the target rides where members ride.
WITH touches AS (
  SELECT grp, station FROM (
    SELECT CASE WHEN member_casual='member' THEN 'member'
                WHEN day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
                THEN 'everyday' END AS grp,
           CASE WHEN has_start_station THEN start_station_canonical END AS s1,
           CASE WHEN has_end_station   THEN end_station_canonical   END AS s2
    FROM clean.trips WHERE trip_year = 2025) x
  CROSS JOIN LATERAL (VALUES (s1),(s2)) v(station)
  WHERE grp IS NOT NULL AND station IS NOT NULL
), r AS (
  SELECT grp, station, count(*) AS n, rank() OVER (PARTITION BY grp ORDER BY count(*) DESC) AS rnk
  FROM touches GROUP BY 1,2
)
SELECT m.rnk AS member_rank, m.station, m.n AS member_touches, e.rnk AS everyday_casual_rank
FROM r m LEFT JOIN r e ON e.grp='everyday' AND e.station=m.station
WHERE m.grp='member' AND m.rnk <= 10 ORDER BY m.rnk;
