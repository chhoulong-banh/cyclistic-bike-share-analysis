-- database: DB_NAME
/*
 12_when.sql — Analyse: the When rule for the target group (everyday-style trips, from 11_who: 43.74% in 2025).

 Stage:        4 Analyse (plan step 4.1; brief §3 When, appendix A3)
 Usage:        python scripts/run_sql.py scripts/12_when.sql | Out-File -Encoding utf8 exports/12_when.txt
 Inputs:       analysis.trips (read only)
 Outputs:      printed results, saved by the owner to exports/12_when.txt
 Side effects: none. SELECT only.
 Requires:     scripts/08 run; target group fixed by exports/11_who.txt (everyday-style)
 Run order:    after 11
 Re-run safe:  yes
 Target group (brief §2): labelled casual, day_of_week 2-6, start_hour 6-19, ride_length_min <= 30.
 Rule (frozen, A3): ratio = target trips starting March-May / starting June-August (trip_month from started_at,
               Chicago time). 2025 ratio >= 0.50 -> spring; otherwise summer. 2024 on the other side -> close call;
               2025 decides.
 Alternatives covered (rule 12): one unusual month driving a season (N2 by month); one year only (2024 beside
               2025); a pattern shared by all trips rather than the target group (N2: leisure-style casual and
               members beside it). Not covered, stated as limits: weather, events, price changes.
 Result recorded in: docs/4_analyse/results.md, on <run date>
*/

DO $$
BEGIN
    IF to_regclass('analysis.trips') IS NULL THEN
        RAISE EXCEPTION 'analysis.trips missing in database "%": run scripts/08 first.', current_database();
    END IF;
END $$;

-- ---- N1. The When rule, by year (grain: year) ----
WITH t AS (
    SELECT trip_year, EXTRACT(month FROM trip_month)::int AS m
    FROM analysis.trips
    WHERE member_casual = 'casual'
      AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
)
SELECT trip_year,
       COUNT(*) FILTER (WHERE m IN (3, 4, 5))                                   AS mar_may,
       COUNT(*) FILTER (WHERE m IN (6, 7, 8))                                   AS jun_aug,
       ROUND(COUNT(*) FILTER (WHERE m IN (3, 4, 5))::numeric
             / NULLIF(COUNT(*) FILTER (WHERE m IN (6, 7, 8)), 0), 3)           AS ratio,
       CASE WHEN COUNT(*) FILTER (WHERE m IN (3, 4, 5))::numeric
                 / NULLIF(COUNT(*) FILTER (WHERE m IN (6, 7, 8)), 0) >= 0.50
            THEN 'spring' ELSE 'summer' END                                     AS season_by_rule
FROM t
GROUP BY 1
ORDER BY 1;

-- ---- N2. Trips by month: target group beside leisure-style casual and members (grain: year x month) ----
-- Information for the comparison with members; not used by the rule.
SELECT trip_year, EXTRACT(month FROM trip_month)::int AS month,
       COUNT(*) FILTER (WHERE member_casual = 'casual'
                          AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19
                          AND ride_length_min <= 30)                            AS everyday_casual,
       COUNT(*) FILTER (WHERE member_casual = 'casual'
                          AND NOT (day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19
                                   AND ride_length_min <= 30))                  AS leisure_casual,
       COUNT(*) FILTER (WHERE member_casual = 'member')                         AS member
FROM analysis.trips
GROUP BY 1, 2
ORDER BY 1, 2;

-- ---- N3. Check and recheck: the target group's 12 months sum to 11 W1 (grain: year) ----
-- Expected: 2024 853,920; 2025 837,991
SELECT trip_year, COUNT(*) AS everyday_trips
FROM analysis.trips
WHERE member_casual = 'casual'
  AND day_of_week BETWEEN 2 AND 6 AND start_hour BETWEEN 6 AND 19 AND ride_length_min <= 30
GROUP BY 1 ORDER BY 1;
