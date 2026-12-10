-- database: DB_NAME
/*
 08_station_name_map.sql — Process: the station-name mapping used by every analysis script.

 Stage:        3 Process (owner decision A, 2026-12-09: station names cleaned at query level)
 Usage:        python scripts/run_sql.py scripts/08_station_name_map.sql --allow-write | Out-File -Encoding utf8 exports/08_station_name_map.txt
 Inputs:       clean.trips (read only)
 Outputs:      schema analysis; function analysis.station_key(text); tables analysis.station_name_map
               (the decisions) and analysis.station_names (every stored name -> standard name); view analysis.trips (clean.trips + standard station names, operational names removed);
               printed checks, saved by the owner to exports/08_station_name_map.txt
 Side effects: creates or replaces objects in schema "analysis" ONLY. Never changes raw, ref or clean
               (plan §7 rule 6). One transaction: if anything fails, nothing is kept.
 Requires:     05, 06, 07 run (evidence: exports/06_station_name_evidence.txt, 07_station_rename_evidence.txt)
 Run order:    after 07; before any analysis script
 Re-run safe:  yes (the map is cleared and refilled on every run, so a decision removed here leaves the database)
 Course link:  course 4: TRIM, inconsistent strings, changelog (each row: what, why, evidence, date,
               who decided); course 3: foreign key (trip station names reference analysis.station_names.raw_name,
               which holds every stored name)
 Merge distance [A]: two names are one place only if their docks are within 75 m (accepted merges are 0-72 m;
               the widest is the LaSalle lowercase variant, 72 m). Plan rule 8: the 75 m was set AFTER the
               distances were seen, so it fits them by construction; its business reason is that a campaign is
               placed at one street corner. 07's 30 m was a search radius for renames, not a merge threshold;
               the older 200 m rule is not used.
 Judgement merges [A]: 7 (Fulton Market, LaSalle & Calhoun, Wood & Beach, Wilton, Fort Dearborn, Leavitt,
               Streeter "/"): all are probably two docks at one corner, merged per corner (QA note 2: Process).
 Result recorded in: docs/3_process/cleaning_audit.md, on <run date>
*/

-- ---- Schema (new objects only here) ----
CREATE SCHEMA IF NOT EXISTS analysis;

-- ---- Station key: the same rule used in 05–07, plus tabs and other whitespace trimmed ----
-- trim all leading/trailing whitespace (spaces, tabs) -> upper case -> remove '*' -> '/' read as ' & '
-- -> collapse repeated spaces
CREATE OR REPLACE FUNCTION analysis.station_key(station_name text) RETURNS text
LANGUAGE sql IMMUTABLE AS $$
    SELECT TRIM(REGEXP_REPLACE(
               REPLACE(REPLACE(UPPER(REGEXP_REPLACE(station_name, '^\s+|\s+$', '', 'g')), '*', ''), '/', ' & '),
               '\s+', ' ', 'g'))
$$;

-- ---- The mapping: one row per station key that is merged, renamed or excluded ----
CREATE TABLE IF NOT EXISTS analysis.station_name_map (
    name_key        TEXT PRIMARY KEY,          -- analysis.station_key(raw name)
    canonical_name  TEXT,                      -- name used in analysis; NULL when excluded
    action          TEXT NOT NULL CHECK (action IN ('map', 'exclude')),
    kind            TEXT NOT NULL CHECK (kind IN ('spelling', 'rename', 'numbered dock',
                                                  'same position, concurrent', 'operational')),
    reason          TEXT NOT NULL,
    evidence        TEXT NOT NULL,
    decided_by      TEXT NOT NULL,
    decided_on      DATE NOT NULL
);

DELETE FROM analysis.station_name_map;  -- cleared and refilled on every run (schema analysis only)
INSERT INTO analysis.station_name_map
    (name_key, canonical_name, action, kind, reason, evidence, decided_by, decided_on)
VALUES
    -- Spelling variants: same dock (0–72 m), case, '/' or '*' only -> most-used spelling, '*' dropped
    ('SOUTHPORT AVE & WAVELAND AVE',   'Southport Ave & Waveland Ave',   'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('SHEFFIELD AVE & FULLERTON AVE',  'Sheffield Ave & Fullerton Ave',  'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('WILTON AVE & DIVERSEY PKWY',     'Wilton Ave & Diversey Pkwy',     'map', 'same position, concurrent', 'Separate docks at one corner (different station IDs in the same months, 09 S1); [A] merged because a campaign is placed at a corner; both labels used all year', '06 E2: 0 m; 07 R2; 09 S1: CHI00226 vs CHI02052', 'Senior Data Analyst', '2026-12-10'),
    ('LOOMIS ST & LEXINGTON ST',       'Loomis St & Lexington St',       'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('FRANKLIN ST & CHICAGO AVE',      'Franklin St & Chicago Ave',      'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('SHEFFIELD AVE & KINGSBURY ST',   'Sheffield Ave & Kingsbury St',   'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('SEDGWICK ST & NORTH AVE',        'Sedgwick St & North Ave',        'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('HALSTED ST & DICKENS AVE',       'Halsted St & Dickens Ave',       'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('BURLING ST & DIVERSEY PKWY',     'Burling St & Diversey Pkwy',     'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('SOUTHPORT AVE & WRIGHTWOOD AVE', 'Southport Ave & Wrightwood Ave', 'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('WOOD ST & MILWAUKEE AVE',        'Wood St & Milwaukee Ave',        'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('ROCKWELL ST & ARCHER AVE\T',     'Rockwell St & Archer Ave',       'map', 'spelling', 'Stored name ends in the literal characters "\\t"; same dock (renamed Oct 2024)', '07 R1: 0 m; 08 first run M4 (1,989 vs 1,988 expected)', 'Senior Data Analyst', '2026-12-10'),
    ('MILWAUKEE AVE & WABANSIA AVE',   'Milwaukee Ave & Wabansia Ave',   'map', 'spelling', 'Same dock; "*" label Feb 2025 only', '06 E2: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('LEAVITT ST & NORTH AVE',         'Leavitt St & North Ave',         'map', 'same position, concurrent', 'Separate docks at one corner (different station IDs in the same months, 09 S1); [A] merged because a campaign is placed at a corner; "/" label used Jan–Sep 2025', '06 E2: 16 m; 07 R2; 09 S1: CHI00428 vs CHI00649', 'Senior Data Analyst', '2026-12-10'),
    ('LASALLE ST & WASHINGTON ST',     'LaSalle St & Washington St',     'map', 'spelling', 'Same dock; letter case', '06 E2: 72 m, Aug 2025 only', 'Senior Data Analyst', '2026-12-10'),
    ('WENTWORTH AVE & CERMAK RD',      'Wentworth Ave & Cermak Rd',      'map', 'spelling', 'Same dock; "*" label replaced plain name in Feb 2025', '06 E2: 15 m; 07 R2', 'Senior Data Analyst', '2026-12-10'),
    ('FORT DEARBORN DR & 31ST ST',     'Fort Dearborn Dr & 31st St',     'map', 'same position, concurrent', 'Separate docks at one corner (different station IDs in the same months, 09 S1); [A] merged because a campaign is placed at a corner; both labels used all year', '06 E2: 53 m; 07 R2; 09 S1: CHI00222 vs CHI02026', 'Senior Data Analyst', '2026-12-10'),
    -- Renames: every name -> the name in use in December 2025
    ('STREETER DR & GRAND AVE',        'Navy Pier',                      'map', 'rename', 'Renamed Navy Pier in July 2025 (same ID CHI01747). The "/" label (32 m, Jan–Jul 2025) is a separate dock (CHI00588); [A] merged because a campaign is placed at a corner', '06 E2 + 07 R1: 0 m; switch Jul 2025; 09 S1', 'Senior Data Analyst', '2026-12-10'),
    ('NAVY PIER',                      'Navy Pier',                      'map', 'rename', 'Current name (letter-case variant included)', '06 E2 + 07 R1: 0 m', 'Senior Data Analyst', '2026-12-10'),
    ('BUCKINGHAM FOUNTAIN',            'Michigan Ave & 11th St',         'map', 'rename', 'Renamed in November 2025', '07 R1: 0 m; switch Nov 2025', 'Senior Data Analyst', '2026-12-10'),
    ('MUSEUM OF SCIENCE AND INDUSTRY', 'Griffin Museum of Science and Industry', 'map', 'rename', 'Renamed in May 2024', '07 R1: 0 m; switch May 2024', 'Senior Data Analyst', '2026-12-10'),
    ('DAMEN AVE & GRAND AVE',          'Damen Ave & Ohio St',            'map', 'rename', 'Renamed in November 2025', '07 R1: 0 m; switch Nov 2025', 'Senior Data Analyst', '2026-12-10'),
    ('WABANSIA & MILWAUKEE',           'Milwaukee Ave & The 606',        'map', 'rename', 'Renamed in June 2025', '07 R1: 0 m; switch Jun 2025', 'Senior Data Analyst', '2026-12-10'),
    ('ARCHER & WENTWORTH',             'Archer Ave & Wentworth Ave',     'map', 'rename', 'Renamed in July 2025', '07 R1: 0 m; switch Jul 2025', 'Senior Data Analyst', '2026-12-10'),
    ('FRANKLIN ST & ADAMS ST (TEMP)',  'Franklin St & Adams St',         'map', 'rename', 'Temporary dock given a permanent name in April 2025 (supersedes the earlier "no permanent name" decision in ref.station_map)', '07 R1: 0 m; switch Apr 2025', 'Senior Data Analyst', '2026-12-10'),
    ('LARRABEE ST & CHICAGO AVE',      'Sedgwick St & Chicago Ave',      'map', 'rename', 'Same dock; Larrabee name used Oct 2025 only', '07 R1: 0 m; switch Oct 2025', 'Senior Data Analyst', '2026-12-10'),
    ('LOWELL AVE & ARMITAGE',          'Lowell Ave & Armitage Ave',      'map', 'rename', 'Name completed in August 2024', '07 R1: 0 m; switch Aug 2024', 'Senior Data Analyst', '2026-12-10'),
    ('RAINBOW - BEACH',                'Rainbow Beach',                  'map', 'rename', 'Renamed in June 2025', '07 R1: 17 m; switch Jun 2025', 'Senior Data Analyst', '2026-12-10'),
    -- Numbered docks (late 2025) -> base name
    ('LARRABEE ST & KINGSBURY ST 1',   'Larrabee St & Kingsbury St',     'map', 'numbered dock', 'Dock split into numbered docks, Nov 2025', '07 R1: 0–21 m', 'Senior Data Analyst', '2026-12-10'),
    ('LARRABEE ST & KINGSBURY ST 2',   'Larrabee St & Kingsbury St',     'map', 'numbered dock', 'Dock split into numbered docks, Nov 2025', '07 R1: 21 m', 'Senior Data Analyst', '2026-12-10'),
    ('ST. CLAIR ST & ERIE ST 1',       'St. Clair St & Erie St',         'map', 'numbered dock', 'Dock split into numbered docks, Dec 2025', '07 R1: 8 m', 'Senior Data Analyst', '2026-12-10'),
    ('ST. CLAIR ST & ERIE ST 2',       'St. Clair St & Erie St',         'map', 'numbered dock', 'Dock split into numbered docks, Dec 2025', '07 R1: 15 m', 'Senior Data Analyst', '2026-12-10'),
    ('KINGSBURY ST & KINZIE ST 1',     'Kingsbury St & Kinzie St',       'map', 'numbered dock', 'Dock split into numbered docks, Dec 2025', '07 R1: 18 m', 'Senior Data Analyst', '2026-12-10'),
    ('KINGSBURY ST & KINZIE ST 2',     'Kingsbury St & Kinzie St',       'map', 'numbered dock', 'Dock split into numbered docks, Dec 2025', '07 R1: 10 m', 'Senior Data Analyst', '2026-12-10'),
    -- Same position, used at the same time [A]: merged as one campaign location; flagged
    ('FULTON MARKET',                  'Halsted St & Fulton St',         'map', 'same position, concurrent', 'Probably two docks during the overlap: the main name gained a new ID in 2025 and its old ID moved to this label (09 S1, QA note 2); [A] merged because a campaign is placed at a corner; both names in use Sep–Dec 2025', '07 R1: 0 m; 09 S1: CHI02118 new on main name, CHI01880 on label', 'Senior Data Analyst', '2026-12-10'),
    ('WOOD ST & BEACH AVE',            'Wood St & Milwaukee Ave',        'map', 'same position, concurrent', 'Probably two docks during the overlap: the main name gained a new ID in 2025 and its old ID moved to this label (09 S1, QA note 2); [A] merged because a campaign is placed at a corner; both names in use Sep–Dec 2025', '07 R1: 0 m; 09 S1: CHI02119 new on main name, CHI00329 on label', 'Senior Data Analyst', '2026-12-10'),
    ('LASALLE ST & CALHOUN PL',        'LaSalle St & Washington St',     'map', 'same position, concurrent', 'Probably two docks during the overlap: the main name gained a new ID in 2025 and its old ID moved to this label (09 S1, QA note 2); [A] merged because a campaign is placed at a corner; both names in use Aug–Dec 2025', '07 R1: 0 m; 09 S1: CHI02101 new on main name, CHI01666 on label', 'Senior Data Analyst', '2026-12-10'),
    -- Operational name missed by cleaning rule C8
    ('NEW HASTINGS',                   NULL,                             'exclude', 'operational', 'Depot: about 10 m from "Hastings St Depot LWS" (excluded in C8); not a customer station', '06 E1: 42 trip ends; 09 S2 position', 'Senior Data Analyst', '2026-12-10'),
    ('HASTINGS LWS',                   NULL,                             'exclude', 'operational', 'Depot: same coordinates as "Hastings St Depot LWS" (excluded in C8), same LWS suffix; used Jun–Oct 2025, before the depot name appears', '09 S2: 796 trip ends, not caught by C8', 'Senior Data Analyst', '2026-12-10')
ON CONFLICT (name_key) DO UPDATE SET
    canonical_name = EXCLUDED.canonical_name, action = EXCLUDED.action, kind = EXCLUDED.kind,
    reason = EXCLUDED.reason, evidence = EXCLUDED.evidence,
    decided_by = EXCLUDED.decided_by, decided_on = EXCLUDED.decided_on;

-- ---- Name lookup: every distinct stored name -> standard name (computed once, ~2,000 rows) ----
-- Standard name = mapped name, else the stored name with whitespace trimmed and collapsed.
CREATE TABLE IF NOT EXISTS analysis.station_names (
    raw_name   TEXT PRIMARY KEY,     -- exactly as stored in clean.trips
    name_key   TEXT NOT NULL,        -- analysis.station_key(raw_name)
    std_name   TEXT,                 -- name used in analysis; NULL when excluded
    action     TEXT NOT NULL         -- 'keep', 'map' or 'exclude'
);
DELETE FROM analysis.station_names;  -- rebuilt in full on every run (re-run safe)
INSERT INTO analysis.station_names (raw_name, name_key, std_name, action)
SELECT n.raw_name,
       analysis.station_key(n.raw_name),
       CASE WHEN m.action = 'exclude' THEN NULL
            ELSE COALESCE(m.canonical_name,
                          REGEXP_REPLACE(REGEXP_REPLACE(n.raw_name, '^\s+|\s+$', '', 'g'), '\s+', ' ', 'g')) END,
       COALESCE(m.action, 'keep')
FROM (SELECT start_station_name AS raw_name FROM clean.trips WHERE has_start_station
      UNION
      SELECT end_station_name FROM clean.trips WHERE has_end_station) n
LEFT JOIN analysis.station_name_map m ON m.name_key = analysis.station_key(n.raw_name);

-- ---- The view every analysis script uses (joins on exact stored name: fast) ----
-- Trips starting or ending at an 'exclude' name are removed (count shown in M3).
CREATE OR REPLACE VIEW analysis.trips AS
SELECT t.*,
       s.std_name AS start_station_std,
       e.std_name AS end_station_std
FROM clean.trips t
LEFT JOIN analysis.station_names s ON s.raw_name = t.start_station_name
LEFT JOIN analysis.station_names e ON e.raw_name = t.end_station_name
WHERE COALESCE(s.action, '') <> 'exclude' AND COALESCE(e.action, '') <> 'exclude';

-- ---- Checks (printed) ----
-- M1. Every mapped key occurs among the stored names (a key with 0 names is a typo). Expected: no row with 0
SELECT m.name_key, m.kind, COUNT(n.raw_name) AS stored_names_matching
FROM analysis.station_name_map m
LEFT JOIN analysis.station_names n ON n.name_key = m.name_key
GROUP BY m.name_key, m.kind
ORDER BY stored_names_matching, m.name_key;

-- M2. Rows in the map by kind. Expected: numbered dock 6 · operational 2 · rename 11 · same position 6 · spelling 14
SELECT kind, action, COUNT(*) AS keys FROM analysis.station_name_map GROUP BY 1, 2 ORDER BY 1;

-- M3. Trips removed by the view (operational names). Expected: 42 (NEW HASTINGS, run 3) plus the kept trips at Hastings LWS (09 S2: 796 trip ends, some already removed by C3), so between 43 and 838 (a trip with both ends there counts once)
SELECT (SELECT COUNT(*) FROM clean.trips) - (SELECT COUNT(*) FROM analysis.trips) AS trips_removed_by_view;

-- M4. Distinct station names before and after standardising (both years). Expected: 2,027 before, 1,987 after (Hastings LWS removed)
SELECT COUNT(DISTINCT raw_name) AS names_before,
       COUNT(DISTINCT std_name) AS names_after
FROM analysis.station_names;
