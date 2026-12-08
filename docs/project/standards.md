# Project Standards

One page of rules for every file in this repo: words, statuses, attribution, file names (§1–§5), then code (§6, formerly `standards.md`).
**Scope:** apply to current text. Records of what happened at the time — decision-log rows, `ai_log.md` rows, files in `docs/archive/` and sections marked *Historical (v2)* — keep their original wording.

## 1. The six steps
Ask · Prepare · Process · **Analyse** · Share · Act. (Google's course spells it *Analyze*; this project uses *Analyse*.)
Folders under `docs/` follow the steps: `1_ask/`, `2_prepare/`, `4_analyse/`, `5_share/`, `6_act/`. Process results live in `2_prepare/data_notes.md` §8–§10, so there is no `3_process/` folder. Project-wide files are in `docs/project/`; superseded material in `docs/archive/`.

## 2. Words for readers
| Use | Meaning | Don't use (for readers) |
|---|---|---|
| **trips labelled casual / member** | Counts and shares of trips by the data's rider label | "casual riders" for a count; "customers" |
| **trips starting or ending here** | Per station: casual trips that start or end at that station; a trip that starts and ends at the same station counts once | trips, visits. *station touches* only in technical notes explaining why station counts can't be added into trips |
| **rule** — rush hours, member-heavy station, member-heavy route | The three tests a trip can meet; "any of the three rules" counts each trip once | segment, piece, S1–S4 (v2 terms; historical text only) |
| **rush-hour window, wide / narrow** | Weekday trip start 7:00–9:59 or 16:00–18:59 / 7:00–8:59 or 16:00–17:59, Chicago time | decided / literal; 7–9 without times |
| **member-heavy station** | One of the 50 busiest stations, at least 70% member use | H2 set |
| **member-heavy route** | Station pair with at least 1,000 trips a year and at least 70% member trips | corridor (technical text only) |
| **busiest casual stations** | The 10 stations with the most casual trips starting or ending there (a volume proxy) | tourist stations |
| **member-heavy places · busiest casual places · system-wide timing** | The three candidate opportunities, unranked | O1–O3 outside `decision_support.md` |
| **same verdict in both years** | The 2024 and 2025 test results agree, for the tests assessed | held, lasting, stable |

Always: trips, not riders; behaviour, not intent. Percentages state their denominator ("of that rider type's 2025 trips").

## 3. Status labels (first lines of a file or section)
| Label | Use |
|---|---|
| **Approved (YYYY-MM-DD, by the owner)** | The owner gave an actual instruction. Not for AI-drafted approval wording |
| **Draft** | Not yet approved |
| **Historical (v2)** | Kept as a record; not the current basis |
| **Superseded by …** | Replaced; link to the replacement |
**The current project status lives only in the README.** Other files link to it instead of repeating it.

## 4. Attribution
- **Claude (AI), analyst team:** method, definitions, thresholds, standards, SQL and Python, QA, analysis, deliverables.
- **GPT (AI), simulated Lily Moreno and executives:** business direction and acceptance at gates. Record as *"accepted by simulated Lily (GPT)"*; never "approved by Lily". Never "independent" or "human" review. Tool name to be confirmed by the owner.
- **Owner:** manual execution (SQL and script runs, Tableau, git), carrying review packages, repository actions (commit, tag, publish), tie-break.
- **Footer on every deliverable:** *Simulated case study. Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT); data runs, tool work and publishing by the project owner.*
- Verification wording: *reused, not re-run* (with the read-only check and date) · *traced* (matched to saved output, not recomputed) · *newly computed* (saved script, owner-run) · *replicated* (matches a separately computed earlier result; compared at G3 only).
- Earlier attribution rules: `docs/archive/v3/project/master_plan.md` §7.4.

## 5. Files, tags and dates
- Documents: lower-case `snake_case.md` in the step folder (README.md excepted). Superseded files move to `docs/archive/` with a `v2_` prefix where they are version-specific.
- Code keeps its numbered names (`00_` … `09_`) and stays in `scripts/` and `sql/`.
- Tags: **[E]** evidence · **[A]** assumption · **[U]** unknown.
- Dates: `YYYY-MM-DD`. Times: Chicago local for trips; owner's time zone for project events.
- Every new file is added to the README repository map in the same change.

---

## 6. Code standards
Every script and SQL file in this repo follows these rules, so a reader can understand
what it does, why, and how to run it without asking.

### File header (required)
Python — module docstring at the top:
```
<file name> — <one-line purpose>

Phase:        Ask / Prepare / Process / Analyse / Share / Act
Usage:        <exact command>
Inputs:       <files, settings, tables read>
Outputs:      <files, tables, messages produced>
Side effects: <what it changes; "none" if read-only>
Requires:     <setup steps that must run first>
```
SQL — the same fields in a `/* ... */` block, plus **Run order** and **Re-run safe**.
Check queries (`sql/checks/`) also state **Expected** and **Result recorded in: <doc §> on <date>**.

### Evidence rule
Every number recorded in the docs must come from a saved query or script — never from a query that exists only in a chat. Ad-hoc queries that produce recorded evidence go into `sql/checks/`.

### Inside the code
| Rule | Example |
|---|---|
| Section dividers for each part | `# ---- Constants ----`, `-- ---- raw.trips ----` |
| A comment on each step, saying **why** more than what | `# error type only: full messages can contain the host name` |
| Docstring on every function: purpose, Args, Returns, Raises | see `scripts/db.py` |
| Type hints on function arguments | `def load_file(csv_path: str) -> None:` |
| Constants in UPPER_CASE at the top, no values buried in code | `EXPECTED_HEADER = [...]` |
| User-facing errors say what to do next | `Run first: python scripts/00_setup_db.py` |
| Never print secrets or full connection errors | print `type(exc).__name__` only |

### Style
- Python: PEP 8, lines ≤ 100 characters, `snake_case` names.
- SQL: UPPERCASE keywords, one column per line in `CREATE TABLE`, a comment per column group.
- File names numbered in run order: `00_`, `01_`, `02_` …

### Before committing
- **Every new file or folder is added to the [Repository map](../../README.md#repository-map)** with a one-line purpose, in the same change.
- Behaviour re-tested after any rewrite (same output as before).
- Secret scan run (`private/` and `.env` never staged).
