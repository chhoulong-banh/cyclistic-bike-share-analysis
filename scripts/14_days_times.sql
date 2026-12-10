-- database: DB_NAME
/*
 14_days_times.sql — Analyse: recommended days and times for on-site promotion, by the rule accepted in
                     ANALYSE-01 (change register #4), for the target group at the Where corners.

 Stage:        4 Analyse (plan step 4.1; change register #4; stage record 4_analyse.md, ANALYSE-01)
 Usage:        python scripts/run_sql.py scripts/14_days_times.sql | Out-File -Encoding utf8 exports/14_days_times.txt
 Inputs:       analysis.trips (read only)
 Outputs:      printed results, saved by the owner to exports/14_days_times.txt
 Side effects: none. SELECT only.
 Requires:     11 (target group: everyday-style), 12 (season: summer, Jun-Aug), 13 (the 10 corners, P2)
 Run order:    after 11, 12, 13
 Re-run safe:  yes
 Rule (accepted, ANALYSE-01):
   Visit   = a target trip starting at a corner (at started_at) or ending there (at ended_at); a round trip = 2.
   Slots   = day (Mon..Sun; holidays as weekdays) x 3-hour block 06-09 .. 21-24, Chicago time (42).
   Usable  = everyday-style: Mon-Fri x blocks 06-09 .. 18-21 = 25 slots.
   Share   = per corner: visits in slot / visits in usable slots, summer (trip month Jun-Aug); averaged over
             corners with > 0 visits (zero-visit corners dropped and listed; QA note 2).
   Pick    = at most 5: 2025 rank 1-5 AND 2024 rank <= 10; ties by 2024 rank, then Monday first, then earlier block.
   Concentration = picked slots' pooled share >= 2 x (picked / 25); if not: "does not meet the planning cutoff"
             (Lily's nice-to-have wording), not "timing cannot matter".
 Alternatives covered (rule 12): members drive the slot (T5 members beside); one corner drives it (equal
               weights; T4 per-corner flags); a one-year spike (2024 rank); visits outside usable slots or overnight
               (T1 counts, expected 0 for this group: a check on the definition). Not covered: weather, events.
 Result recorded in: docs/4_analyse/results.md, on <run date>
*/

DO $$
BEGIN
    IF to_regclass('analysis.trips') IS NULL THEN
        RAISE EXCEPTION 'analysis.trips missing in database "%": run scripts/08 first.', current_database();
    END IF;
END $$;

-- Shared definition, repeated in each query (each query runs on its own):
--   corners = the 10 recommended in exports/13_where.txt P2.

-- ---- T1. Visits by corner and year, and visits outside the usable slots (grain: corner x year) ----
-- Expected: outside_usable = 0 and overnight = 0 (the group's definition allows neither); no corner with 0 visits.
WITH corners(corner) AS (VALUES ('Navy Pier'), ('DuSable Lake Shore Dr & Monroe St'),
        ('DuSable Lake Shore Dr & North Blvd'), ('Michigan Ave & Oak St'), ('Millennium Park'),
        ('Shedd Aquarium'), ('Kingsbury St & Kinzie St'), ('Theater on the Lake'),
        ('Canal St & Madison St'), ('Dusable Harbor')),
tgt AS (
    SELECT * FROM analysis.trips
    WHERE member_casual = 'casual' AND EXTRACT(month FROM trip_month) IN (6, 7, 8)
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), v AS (
    SELECT trip_year, start_station_std AS corner, day_of_week AS dow, start_hour AS hr FROM tgt
    WHERE start_station_std IN (SELECT corner FROM corners)
    UNION ALL
    SELECT trip_year, end_station_std, EXTRACT(dow FROM ended_at)::int + 1, EXTRACT(hour FROM ended_at)::int FROM tgt
    WHERE end_station_std IN (SELECT corner FROM corners)
)
SELECT corner, trip_year, COUNT(*) AS visits,
       COUNT(*) FILTER (WHERE NOT (dow BETWEEN 2 AND 6 AND hr BETWEEN 6 AND 20)) AS outside_usable,
       COUNT(*) FILTER (WHERE hr < 6)                                             AS overnight
FROM v GROUP BY 1, 2 ORDER BY 2, 3 DESC;

-- ---- T2. The rule: pooled share and rank per slot, 2025 and 2024 (grain: slot x year; usable slots only) ----
WITH corners(corner) AS (VALUES ('Navy Pier'), ('DuSable Lake Shore Dr & Monroe St'),
        ('DuSable Lake Shore Dr & North Blvd'), ('Michigan Ave & Oak St'), ('Millennium Park'),
        ('Shedd Aquarium'), ('Kingsbury St & Kinzie St'), ('Theater on the Lake'),
        ('Canal St & Madison St'), ('Dusable Harbor')),
tgt AS (
    SELECT * FROM analysis.trips
    WHERE member_casual = 'casual' AND EXTRACT(month FROM trip_month) IN (6, 7, 8)
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), v AS (
    SELECT trip_year, start_station_std AS corner, day_of_week AS dow, start_hour AS hr FROM tgt
    WHERE start_station_std IN (SELECT corner FROM corners)
    UNION ALL
    SELECT trip_year, end_station_std, EXTRACT(dow FROM ended_at)::int + 1, EXTRACT(hour FROM ended_at)::int FROM tgt
    WHERE end_station_std IN (SELECT corner FROM corners)
), slots AS (                                  -- the 25 usable slots x 2 years x 10 corners (zero-filled)
    SELECT y, c.corner, d, b FROM (VALUES (2024), (2025)) yy(y), corners c,
           generate_series(2, 6) d, generate_series(6, 18, 3) b
), cnt AS (
    SELECT s.y, s.corner, s.d, s.b,
           COUNT(v.corner) AS visits
    FROM slots s LEFT JOIN v ON v.trip_year = s.y AND v.corner = s.corner AND v.dow = s.d
                             AND v.hr >= s.b AND v.hr < s.b + 3
    GROUP BY 1, 2, 3, 4
), per_corner AS (
    SELECT *, visits::numeric / NULLIF(SUM(visits) OVER (PARTITION BY y, corner), 0) AS share FROM cnt
), pooled AS (
    SELECT y, d, b, AVG(share) AS pooled_share,          -- AVG skips NULL shares (zero-visit corners)
           COUNT(share) AS corners_used, SUM(visits) AS visits_all_corners
    FROM per_corner GROUP BY 1, 2, 3
), rk AS (
    SELECT *, RANK() OVER (PARTITION BY y ORDER BY pooled_share DESC) AS rnk FROM pooled
)
SELECT a.d AS day_of_week, TO_CHAR(DATE '2024-01-06' + a.d, 'Dy') AS day_name,   -- 2024-01-07 = Sunday = 1
       LPAD(a.b::text, 2, '0') || '-' || LPAD((a.b + 3)::text, 2, '0') AS block,
       ROUND(100 * a.pooled_share, 2) AS pct_2025, a.rnk AS rank_2025, a.visits_all_corners AS visits_2025,
       ROUND(100 * b.pooled_share, 2) AS pct_2024, b.rnk AS rank_2024, a.corners_used
FROM rk a JOIN rk b ON b.d = a.d AND b.b = a.b AND b.y = 2024
WHERE a.y = 2025
ORDER BY a.rnk, b.rnk, a.d, a.b;
-- Read the pick from this table: rank_2025 1-5 with rank_2024 <= 10, at most 5, ties by rank_2024, Monday
-- first, earlier block. T3 applies it in SQL; the two must agree (rule 14, check the checker).

-- ---- T3. The pick and the concentration test (grain: 2025 slots picked) ----
WITH corners(corner) AS (VALUES ('Navy Pier'), ('DuSable Lake Shore Dr & Monroe St'),
        ('DuSable Lake Shore Dr & North Blvd'), ('Michigan Ave & Oak St'), ('Millennium Park'),
        ('Shedd Aquarium'), ('Kingsbury St & Kinzie St'), ('Theater on the Lake'),
        ('Canal St & Madison St'), ('Dusable Harbor')),
tgt AS (
    SELECT * FROM analysis.trips
    WHERE member_casual = 'casual' AND EXTRACT(month FROM trip_month) IN (6, 7, 8)
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), v AS (
    SELECT trip_year, start_station_std AS corner, day_of_week AS dow, start_hour AS hr FROM tgt
    WHERE start_station_std IN (SELECT corner FROM corners)
    UNION ALL
    SELECT trip_year, end_station_std, EXTRACT(dow FROM ended_at)::int + 1, EXTRACT(hour FROM ended_at)::int FROM tgt
    WHERE end_station_std IN (SELECT corner FROM corners)
), slots AS (
    SELECT y, c.corner, d, b FROM (VALUES (2024), (2025)) yy(y), corners c,
           generate_series(2, 6) d, generate_series(6, 18, 3) b
), cnt AS (
    SELECT s.y, s.corner, s.d, s.b, COUNT(v.corner) AS visits
    FROM slots s LEFT JOIN v ON v.trip_year = s.y AND v.corner = s.corner AND v.dow = s.d
                             AND v.hr >= s.b AND v.hr < s.b + 3
    GROUP BY 1, 2, 3, 4
), per_corner AS (
    SELECT *, visits::numeric / NULLIF(SUM(visits) OVER (PARTITION BY y, corner), 0) AS share FROM cnt
), pooled AS (
    SELECT y, d, b, AVG(share) AS pooled_share FROM per_corner GROUP BY 1, 2, 3
), rk AS (
    SELECT *, RANK() OVER (PARTITION BY y ORDER BY pooled_share DESC) AS rnk FROM pooled
), pick AS (
    SELECT a.d, a.b, a.pooled_share, a.rnk AS rank_2025, b.rnk AS rank_2024,
           ROW_NUMBER() OVER (ORDER BY a.rnk, b.rnk, a.d, a.b) AS pos
    FROM rk a JOIN rk b ON b.d = a.d AND b.b = a.b AND b.y = 2024
    WHERE a.y = 2025 AND a.rnk <= 5 AND b.rnk <= 10
)
SELECT pos, d AS day_of_week, LPAD(b::text, 2, '0') || '-' || LPAD((b + 3)::text, 2, '0') AS block,
       ROUND(100 * pooled_share, 2) AS pct_2025, rank_2025, rank_2024,
       ROUND(100 * SUM(pooled_share) OVER (), 2)                       AS picked_total_pct,
       ROUND(100 * 2.0 * COUNT(*) OVER () / 25, 2)                     AS cutoff_pct,
       CASE WHEN SUM(pooled_share) OVER () >= 2.0 * COUNT(*) OVER () / 25
            THEN 'meets the planning cutoff' ELSE 'does not meet the planning cutoff' END AS concentration
FROM pick WHERE pos <= 5
ORDER BY pos;

-- ---- T4. Exceptions to the common rota: per corner, how many picked slots are in its own top 10 (grain: corner, 2025) ----
-- Run 1 printed every corner's top 10 (100 rows) and the runner cut it at 50; run 2 prints one row per corner.
-- Picked slots (exports/14_days_times.txt run 1, T3): Fri 15-18, Thu 15-18, Fri 12-15, Wed 15-18, Mon 15-18.
-- Flag (ANALYSE-01 rule 4): picked_in_own_top10 <= 2 (most picked slots outside the corner's own top 10).
-- Expected: 10 rows; for the 5 corners shown in run 1 (Canal, Dusable Harbor, both DuSable LSD, Kingsbury):
-- 4, 5, 5, 5, 5.
WITH corners(corner) AS (VALUES ('Navy Pier'), ('DuSable Lake Shore Dr & Monroe St'),
        ('DuSable Lake Shore Dr & North Blvd'), ('Michigan Ave & Oak St'), ('Millennium Park'),
        ('Shedd Aquarium'), ('Kingsbury St & Kinzie St'), ('Theater on the Lake'),
        ('Canal St & Madison St'), ('Dusable Harbor')),
picked(dow, b) AS (VALUES (6, 15), (5, 15), (6, 12), (4, 15), (2, 15)),
tgt AS (
    SELECT * FROM analysis.trips
    WHERE member_casual = 'casual' AND trip_year = 2025 AND EXTRACT(month FROM trip_month) IN (6, 7, 8)
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), v AS (
    SELECT start_station_std AS corner, day_of_week AS dow, start_hour AS hr FROM tgt
    WHERE start_station_std IN (SELECT corner FROM corners)
    UNION ALL
    SELECT end_station_std, EXTRACT(dow FROM ended_at)::int + 1, EXTRACT(hour FROM ended_at)::int FROM tgt
    WHERE end_station_std IN (SELECT corner FROM corners)
), c AS (
    SELECT corner, dow, (hr / 3) * 3 AS b, COUNT(*) AS visits FROM v
    WHERE dow BETWEEN 2 AND 6 AND hr BETWEEN 6 AND 20 GROUP BY 1, 2, 3
), r AS (
    SELECT *, RANK() OVER (PARTITION BY corner ORDER BY visits DESC) AS corner_rank,
           ROUND(100.0 * visits / SUM(visits) OVER (PARTITION BY corner), 2) AS pct_of_corner FROM c
)
SELECT r.corner,
       COUNT(*) FILTER (WHERE p.dow IS NOT NULL AND r.corner_rank <= 10)               AS picked_in_own_top10,
       MAX(CASE WHEN r.corner_rank = 1 THEN r.dow || ' ' || LPAD(r.b::text, 2, '0') || '-'
                || LPAD((r.b + 3)::text, 2, '0') END)                                AS own_top_slot,
       ROUND(SUM(r.pct_of_corner) FILTER (WHERE p.dow IS NOT NULL), 2)                AS picked_pct_of_corner,
       (COUNT(*) FILTER (WHERE p.dow IS NOT NULL AND r.corner_rank <= 10) <= 2)        AS exception_flag
FROM r LEFT JOIN picked p ON p.dow = r.dow AND p.b = r.b
GROUP BY r.corner
ORDER BY r.corner;

-- ---- T5. Comparison: members at the same corners, summer 2025, all 42 slots (information only) ----
-- Grain: slot (day x block), 2025. Pooled the same way (equal corner weights); denominator = each corner's
-- member visits 06:00-24:00. Top 10 shown.
WITH corners(corner) AS (VALUES ('Navy Pier'), ('DuSable Lake Shore Dr & Monroe St'),
        ('DuSable Lake Shore Dr & North Blvd'), ('Michigan Ave & Oak St'), ('Millennium Park'),
        ('Shedd Aquarium'), ('Kingsbury St & Kinzie St'), ('Theater on the Lake'),
        ('Canal St & Madison St'), ('Dusable Harbor')),
m AS (
    SELECT * FROM analysis.trips
    WHERE member_casual = 'member' AND trip_year = 2025 AND EXTRACT(month FROM trip_month) IN (6, 7, 8)
), v AS (
    SELECT start_station_std AS corner, day_of_week AS dow, start_hour AS hr FROM m
    WHERE start_station_std IN (SELECT corner FROM corners)
    UNION ALL
    SELECT end_station_std, EXTRACT(dow FROM ended_at)::int + 1, EXTRACT(hour FROM ended_at)::int FROM m
    WHERE end_station_std IN (SELECT corner FROM corners)
), c AS (
    SELECT corner, dow, (hr / 3) * 3 AS b, COUNT(*) AS visits FROM v WHERE hr >= 6 GROUP BY 1, 2, 3
), s AS (
    SELECT dow, b, AVG(visits::numeric / tot) AS pooled_share
    FROM (SELECT *, SUM(visits) OVER (PARTITION BY corner) AS tot FROM c) z GROUP BY 1, 2
)
SELECT * FROM (
    SELECT dow AS day_of_week, LPAD(b::text, 2, '0') || '-' || LPAD((b + 3)::text, 2, '0') AS block,
           ROUND(100 * pooled_share, 2) AS member_pct_2025, RANK() OVER (ORDER BY pooled_share DESC) AS member_rank
    FROM s
) x WHERE member_rank <= 10 ORDER BY member_rank;

-- ---- T6. Visits by day and by block on their own, target group, summer 2025 (grain: day; block) ----
-- Check and recheck: both sums equal T1's 2025 total (all visits are in usable slots).
WITH corners(corner) AS (VALUES ('Navy Pier'), ('DuSable Lake Shore Dr & Monroe St'),
        ('DuSable Lake Shore Dr & North Blvd'), ('Michigan Ave & Oak St'), ('Millennium Park'),
        ('Shedd Aquarium'), ('Kingsbury St & Kinzie St'), ('Theater on the Lake'),
        ('Canal St & Madison St'), ('Dusable Harbor')),
tgt AS (
    SELECT * FROM analysis.trips
    WHERE member_casual = 'casual' AND trip_year = 2025 AND EXTRACT(month FROM trip_month) IN (6, 7, 8)
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
), v AS (
    SELECT day_of_week AS dow, start_hour AS hr FROM tgt WHERE start_station_std IN (SELECT corner FROM corners)
    UNION ALL
    SELECT EXTRACT(dow FROM ended_at)::int + 1, EXTRACT(hour FROM ended_at)::int FROM tgt
    WHERE end_station_std IN (SELECT corner FROM corners)
)
SELECT 'day' AS by, dow::text AS value, COUNT(*) AS visits FROM v GROUP BY dow
UNION ALL
SELECT 'block', LPAD(((hr / 3) * 3)::text, 2, '0'), COUNT(*) FROM v GROUP BY (hr / 3) * 3
ORDER BY 1, 2;
