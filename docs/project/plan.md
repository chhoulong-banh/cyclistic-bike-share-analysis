# Cyclistic Bike-Share — Project Plan

**Status: Approved by the owner, 2026-12-09; amended 2026-12-09 (course inputs, stage close-out checklist; working rules 12–14 and analyst reflection, from the Prepare reflection; course 1 for all stages, five whys, data strategy; rule 12 alternative explanations, from the Process reflection; rule 13 read superseded records first, rule 14 wording checks, §13 run count, from the Process final reflection 2026-12-10; QA checklist adopted from Share: §2.2, §4, §10, 2026-12-10, change register #10; rules 14 and 16, §13 relays and step 5.4, from the Analyse reflection, 2026-12-10, change register #11)** · written by the analyst team (Claude) · changes only with the owner's yes and a `plan:` commit (§12).

> **Read this whole plan before doing any work in this repository.** Every role, rule, stage step and standard is here, and only here. Do not rely on memory, earlier chats, other branches or git history: if something is not in this plan, it is not agreed. If anything is unclear or two rules seem to conflict, stop and ask the owner; do not assume.

> **Case study note.** Cyclistic, Lily Moreno and the executive team are fictional (Google Data Analytics capstone). The work was AI-assisted: Claude drafted the analysis under the project owner's direction, a separate Claude session did QA, and ChatGPT played Lily and the executives as reviewers. The owner ran the data work and tools, made the decisions and published the work. Records below use role names (analyst team, QA, Lily, executives).

---

## 1. Purpose
Lily Moreno, Director of Marketing, wants to convert casual riders into annual members. She has asked the analyst team one question:

> **How do casual riders and annual members ride differently, and what does that mean for the first conversion campaign: who to target first, when to launch, and where to reach riders?**

**Output:** three recommendations (Who, When, Where), each tied to a usage difference in the data, each with a test design, a success metric and a limit sized to how much it could change the recommendation.

**Success test (both must be true):**
1. Lily answers yes to *"Can I brief my campaign team with this on Monday?"*
2. Lily and the executives find nothing claimed that the data does not show.

**Project quality criteria:**
| Criterion | Target |
|---|---|
| Reconciliation | Raw rows = clean rows + every exclusion; 0 unexplained |
| Traceability | 100% of numbers in the report, deck and dashboard trace to a saved script output |
| Actionability | Each recommendation names who, when, where, a test and a success metric |
| Stability | 2024 shown beside 2025 for every decision rule |
| Portfolio | A reviewer understands the project in 2 minutes (README), sees the insight in 5 (dashboard), can verify it in 20 (scripts, records, AI log) |

---

## 2. Roles and responsibilities

### 2.1 Who plays whom
Everyone acts as a real employee would in their job. Each AI stays in its role for the whole project and does not do another role's work.

| Role (in the story) | Played by | Reports to |
|---|---|---|
| **Lily Moreno**, Director of Marketing | GPT | Executive team |
| **Executive team** (approves the marketing programme) | GPT, second persona | — |
| **Senior Data Analyst** (leads the analyst team) | Claude | Lily Moreno |
| **Data Analyst** | Claude | Senior Data Analyst |
| **QA Analyst** | Claude, in a **separate session** that has not seen the build | Senior Data Analyst |
| **Project owner** (operator and relay) | You | — |

### 2.2 What each role does
**Lily Moreno (GPT)**
- Starts the project with a request and answers the analyst team's clarifying questions.
- Reviews at the stages she would review as a director (§3): Ask, Analyse, Act, Share.
- Judges usefulness first (*can I act on this?*), evidence second (*is anything overstated?*).
- Replies: **ACCEPT / REVISE / REJECT**, at most 5 must-fix items, a nice-to-have list, and one line she would tell her campaign team.
- Does not tell the analysts how to do their work (wording, layout, code).

**Executive team (GPT)**
- Reviews the final deliverables only (Share).
- Judges clarity (*do I know what is recommended in one minute?*), credibility, and whether the ask is specific enough to approve.
- Replies in the same format, plus the one question they would ask Lily in the meeting.

**Senior Data Analyst (Claude)**
- Owns the method: definitions, decision rules and their business reasons, what the data can and cannot support.
- Writes the stage documents, the recommendations and the deliverables.
- Prepares every message to Lily or the executives as a complete, ready-to-paste package.
- Fixes routine issues; reports material ones (§6) to the reviewer.
- Does not change the question, scope or decision rules after Ask, and does not decide what belongs to Lily.

**Data Analyst (Claude)**
- Writes the SQL and Python scripts, read-only unless a stage requires a new table.
- Gives the owner the exact command for each script and says what output to expect.
- Builds charts and the deck; writes the dashboard specification.

**QA Analyst (Claude, separate session)**
- Checks each stage's output before it goes to a reviewer: totals reconcile, every number traces to a saved output, rules were applied as written.
- Writes a QA note: what was checked, what failed, what was fixed.
- From Share onwards, runs `prompts/qa_checklist.md` and cites its check IDs in every QA note.
- Has not built the work it checks.
- QA is informed by ISO/IEC 25012 and ISO 19011; not certified.

**Project owner (you)**
- **Runs** every script and query on the database and saves the output to `exports/`.
- **Builds** the dashboard in Tableau from the specification.
- **Relays every message between the roles:** pastes the analyst team's packages to GPT and pastes GPT's replies back, **unedited**, in both directions.
- **Commits, tags and publishes** when you say yes. Nothing is pushed by the AI.
- **Decides** only where two roles cannot agree after two review rounds (§5.3), or when asked to choose between options the analyst team lays out with a recommendation.
- Writes 2–3 lines of owner notes at the end of each stage (optional; recorded as "none" if skipped).

### 2.3 How messages travel
```
Lily / Executives  ⇄  Project owner (copy, paste, save)  ⇄  Analyst team (Claude)
                                       ⇅
                        Database, Tableau, git (owner runs)
```
- Every message is a **numbered package** (e.g. `ASK-01 request`, `ASK-02 questions`, `ANALYSE-03 review package`).
- The analyst team writes each outgoing package as **one block** that contains everything the reader needs; nothing is pasted separately.
- The owner pastes it, then pastes the reply back unedited.
- Both the package and the reply are saved, word for word, in that stage's record (§4).

### 2.4 RACI by stage
R = does it · A = accountable · C = consulted · I = informed

| Stage | Senior Analyst | Data Analyst | QA Analyst | Lily | Executives | Owner |
|---|---|---|---|---|---|---|
| 1 Ask | R | — | C | A | I | R (relay) |
| 2 Prepare | A | R | R | I | — | R (runs, relay) |
| 3 Process | A | R | R | I | — | R (runs, relay) |
| 4 Analyse | A | R | R | A (findings) | — | R (runs, relay) |
| 5 Share | A | R | R | A | A | R (Tableau, relay) |
| 6 Act | R | — | R | A | I | R (commit, tag, publish) |

---

## 3. The six stages, step by step
Each stage ends with **its own output, its own record and its own review**. The next stage starts only when the current one has passed. This keeps a visible trail of progress.

### 3.0 Required reading before each stage
Before a stage starts, the analyst team reads the stage's course document and the case study's roadmap for that stage (guiding questions, key tasks, deliverable), and lists in the stage record which of them apply. These files are the owner's course material, kept on the owner's machine and **never copied into the repository** (paid course material).

| Stage | Case study (`Case Study 1 - Cyclistic bike/Case Study 1_ How does a bike-share navigate speedy success.pdf`) | Course material (`Study Material/`) |
|---|---|---|
| 1 Ask | Scenario, characters, Ask roadmap (business task statement, key stakeholders) | `02 - Ask Questions to Make Data-Driven Decisions` (SMART questions, problem types, structured thinking, scope of work, stakeholders) |
| 2 Prepare | Prepare roadmap | `03 - Prepare Data for Exploration` |
| 3 Process | Process roadmap | `04 - Process Data from Dirty to Clean` |
| 4 Analyse | Analyze roadmap | `05 - Analyze Data to Answer Questions`; `07 - Introduction to Data Analysis Using Python`; `Your-Intermediate-Guide-to-SQL.pdf` |
| 5 Share | Share roadmap | `06 - Share Data Through the Art of Visualization`; `How to choose a data visualization.pdf`; `Sharing your data findings in presentations _ Tips and Tricks.pdf` |
| 6 Act | Act roadmap; the six report deliverables | `08 - Google Data Analytics Capstone Complete a Case Study`; `Your portfolio and case study checklist.pdf` |
| All (prompts) | — | `08` capstone: prompting framework **TCREI** (task, context, references, evaluate, iterate) |
| All stages | — | `01 - Foundations Data, Data, Everywhere`: the **data life cycle** (plan, capture, manage, analyse, archive, destroy); the five analytical skills (curiosity, context, technical mindset, data design, **data strategy**); **five whys** for root causes; gap analysis |

### Stage 1 — Ask
**Goal:** agree what Lily needs to decide and what a useful answer looks like.
| Step | Who | What |
|---|---|---|
| 1.1 | Lily → owner → analysts | `ASK-01` Lily's request: the business problem in her words |
| 1.2 | Senior Analyst | `ASK-02` clarifying questions (5–7): the decision, audiences, constraints, what she already believes |
| 1.3 | Lily | Answers `ASK-02` |
| 1.4 | Senior Analyst | Writes the **stakeholder brief**: decision, Who/When/Where questions, what a useful answer looks like, scope, the main bet and its alternative, definitions, **decision rules with thresholds and a business reason for each**, done-definitions |
| 1.5 | QA Analyst | Checks: every threshold has a reason; no rule depends on data already seen; terms defined |
| 1.6 | Lily | Reviews `ASK-03` (the brief) |
**Output:** `docs/1_ask/stakeholder_brief.md` · **Exit:** Lily accepts; scope and thresholds are frozen.

### Stage 2 — Prepare
**Goal:** know exactly what data we have, where it comes from and what it can't tell us.
| Step | Who | What |
|---|---|---|
| 2.1 | Data Analyst | Raw checks on all files, read-only: row counts, columns, duplicates, timestamps, categories, durations, daylight saving, missing stations, name↔ID consistency, month edges |
| 2.2 | Owner | Downloads the data, runs the checks and the load; saves outputs |
| 2.3 | Senior Analyst | Writes the **data source record**: source, licence and credit wording, period, tables, fields used, known gaps, data-quality assessment |
| 2.4 | QA Analyst | Checks loaded rows = file rows for every file; licence wording matches the licence page |
| 2.5 | Lily | Informed: a one-paragraph summary (`PREPARE-01`), no review |
**Output:** `docs/2_prepare/data_source.md` · **Exit:** QA note passed.

### Stage 3 — Process
**Goal:** a clean table that is fit to answer Who, When and Where, with every removal counted.
| Step | Who | What |
|---|---|---|
| 3.1 | Senior Analyst | Proposes every cleaning rule, each traced to a raw-check finding, with its expected effect on casual vs member trips |
| 3.2 | Data Analyst | Writes the cleaning script; raw data is never changed; excluded rows stay inspectable with their reason |
| 3.3 | Owner | Runs it; saves the reconciliation |
| 3.4 | Senior Analyst | Writes the **cleaning audit**: each rule, what it removed, effect by rider type, fit-for-purpose verdict for Who/When/Where |
| 3.5 | QA Analyst | Checks: raw = removed + kept, in total and per rider type; 5 random rows traced back to raw |
| 3.6 | Lily | Informed: one-paragraph summary (`PROCESS-01`) |
**Output:** `docs/3_process/cleaning_audit.md` · **Exit:** QA note passed.

### Stage 4 — Analyse
**Goal:** apply the frozen decision rules and find out how the target group rides compared with members.
| Step | Who | What |
|---|---|---|
| 4.1 | Data Analyst | Writes the analysis scripts (read-only), numbered |
| 4.2 | Owner | Runs them; saves outputs to `exports/` |
| 4.3 | Senior Analyst | Writes **results**: each rule applied exactly as frozen; the comparison with members; close calls stated; every figure with its source line |
| 4.4 | QA Analyst | Checks every figure against `exports/`; totals reconcile with Process |
| 4.5 | Lily | Reviews `ANALYSE-0n` (results + what they mean for her decision) |
**Output:** `docs/4_analyse/results.md`, scripts, `exports/` · **Exit:** Lily accepts the findings.

### Stage 5 — Share
**Goal:** deliverables Lily can present and the executives can approve.
| Step | Who | What |
|---|---|---|
| 5.1 | Senior + Data Analyst | Report, deck, dashboard specification |
| 5.2 | Owner | Builds the dashboard in Tableau; sends screenshots of desktop and phone layouts |
| 5.3 | QA Analyst | Every number traced; done-definitions checked |
| 5.4 | Senior Analyst | **Verify and defend:** the 10 hardest questions the executives could ask, each answered or stated as a limit, always including whether small differences are real (no measure of noise in the rules) and what the trip-pattern definition cannot show about riders; a 5-minute run-through of the deck |
| 5.5 | Lily | Reviews `SHARE-0n` |
| 5.6 | Executives | Review after Lily accepts |
**Output:** `docs/5_share/` · **Exit:** Lily and the executives accept.

### Stage 6 — Act
**Goal:** final recommendations and hand-offs, and a finished, published project.
| Step | Who | What |
|---|---|---|
| 6.1 | Senior Analyst | Three recommendations, each with: the usage difference behind it, **a test design** (what is tested, against what comparison group), **a success metric** (casual → member conversion), its limit, and **the data Cyclistic needs** to measure it |
| 6.2 | QA Analyst | Every figure traced; nothing claimed beyond the data |
| 6.3 | Lily | Reviews `ACT-0n` |
| 6.4 | Senior Analyst | README, AI log, prompt library completed |
| 6.5 | Owner | Commits, tags the final commit, publishes the dashboard |
**Output:** `docs/6_act/recommendations.md`, README · **Exit:** Lily accepts; owner publishes.

> The draft recommendations are written at the end of Stage 4 so Lily can judge the findings in context; they are finalised in Stage 6.

---

## 4. Stage records (the progress trail)
One file per stage in `docs/project/stage_records/` (`1_ask.md` … `6_act.md`), each with:
1. **Opened / closed** dates and the README status at each.
2. **Packages sent and replies received**, numbered, word for word.
3. **QA note**: what was checked, what failed, what was fixed.
4. **Routine fixes** made by the analyst team.
5. **Material issues** and how the reviewer decided them.
6. **Outcome**: accepted / not, rounds used.
7. **Owner notes**.

8. **Course and case mapping**: a short table of the stage's course and case deliverables (§3.0) and where each is met.
9. **Analyst reflection** (at close): what went well, what went wrong, the root cause found with the **five whys** (course 1), and what changes next.

**Stage close-out checklist** (at the end of every stage record; a stage is not marked passed while a box is empty):
- [ ] Course and case deliverables for this stage mapped and met (§3.0)
- [ ] QA note passed
- [ ] Review reply saved word for word (or summary sent, for Prepare and Process)
- [ ] Outcome written
- [ ] Prompt library for the stage written (`prompts/<n>_<stage>.md`, TCREI format)
- [ ] AI log up to date
- [ ] README status and repository map updated
- [ ] Analyst reflection written
- [ ] Owner notes asked for
- [ ] Owner spot check of one QA finding (from Share onwards; `prompts/qa_checklist.md` §3)
- [ ] Commit checklist run (§11)

The README status table shows each stage: *not started / in progress / in review / passed*, with date and rounds. It is the only place current status lives.

---

## 5. Reviews

### 5.1 Limits
At most **5 must-fix items** per review; at most **2 review rounds** per stage. Anything else goes on the nice-to-have list.

### 5.2 Who decides a disagreement
| About | Decides |
|---|---|
| Business: the right question, usefulness, emphasis | Lily |
| Method: definitions, statistics, what the data supports | Senior Analyst, with a one-line reason Lily can see |
| Unresolved after round 2 | Owner, once (§5.3) |

### 5.3 After two rounds
The owner chooses one of: accept on the analyst team's recommendation; or send Lily **one closing question** (are the round-2 items resolved, yes/no, no new must-fix items). Recorded in the change register.

---

## 6. Material vs routine
| Material — reported to the reviewer, who decides | Routine — fixed by the analyst team and listed in the stage record |
|---|---|
| Changes a number, a recommendation, a stated limit, or what a reader would conclude | Layout, clipping, typos, label consistency, formatting, broken links |

---

## 7. Working rules
1. **One step per turn.** Each step ends with its output, then the analyst team stops until the owner replies.
2. **Announce before acting:** which file, what changes, what is replaced.
3. **Backups** before overwriting any file the owner may have edited, to `private/3_archive/old_versions/<date>/<name>` (layout in `private/READ_ME_FIRST.md`; amended 2026-12-12, change register #14). For Word or PowerPoint files, compare with the last version the analyst team produced and stop if it changed.
4. **Commit only on the owner's word; never push.**
5. **Before every commit:** the commit checklist (§11).
6. **Database:** existing tables are never altered or dropped; new objects go in schema `analysis`; checks are SELECT only; the owner runs all SQL.
7. **Numbers:** every recorded number comes from a saved script the owner ran, saved in `exports/`. A derived figure shows its parts.
8. **Questions before analysis:** every decision rule is written as "if X → the recommendation becomes Y", with a business reason, before any query that could answer it. If data was seen before a rule was set, the record says so.
9. **Honesty:** mistakes are reported and logged when found; requests the data can't support are pushed back on.
10. **Change register** (`docs/project/change_register.md`): anything not in this plan is logged before anyone acts on it.
11. **Pace:** no more than one stage's work in one owner sitting. If it happens, stop and summarise.
12. **Map before making:** before a script or document is shown to the owner, the analyst team lists the course and case items that apply to it (§3.0) and how the output covers each, and shows that list with the output. Not after being asked. **Before any evidence or check script**, it also lists the other possible explanations for what is being checked (course 1: "what did we not consider before?"), and covers them in one run where it can: all years in scope, positions as well as names, unusual characters as well as visible text.
13. **Side effects before changes:** before any delete, move, rename or clean-up, the announcement (rule 2) states what else it affects: folders, links, the README map, other scripts, found by **searching the whole repository** for references, not only the obvious file. When a record replaces or supersedes another, the old one is read in full for open items **before** the new one is written, not at retirement.
14. **Check the checker:** any script that compares results with expected values is itself checked before its verdict is trusted: one value is traced by hand to the right source table. **Wording too:** before a record is shown, every [E] tag and every superlative or generalisation ("widest", "all", "only", "same months", "none") is checked against the exact output line it cites; every query's comment states its grain (per year, month, name), and no claim is finer than that grain. **Outcomes and comparisons too:** before results are shown, each decision's stated outcome is checked word for word against the frozen rule's outcome; every comparison with a threshold uses the figure the threshold was defined on; after any edit that adds or changes a figure, every sentence comparing figures is re-read.
15. **Data strategy for recommendations:** any recommendation that adds work states its cost as tools, time and effort for whoever does it (course 1, data strategy), before the owner or Lily decides.
16. **Promises tracked:** every "we will" in a package to Lily or the executives is added to the stage record's carried items when the package is sent, and closed there when done or withdrawn.

---

## 8. Standards
**Words.** "Trips labelled casual / member", never "riders" for a count. Stations: "trips starting or ending here". Every percentage names its denominator. Casual figures are shares of **valid casual bike trips**.
**Tags.** [E] evidence · [A] assumption · [U] unknown, on every assumption.
**Status labels** on the first line of every document: *Draft* · *Accepted by Lily, date* · *Approved by the owner, date* · *Superseded by …*.
**Attribution.** "Accepted by Lily", never "approved by Lily". Never "independent" or "human" review for AI reviews. Owner actions recorded as "owner".
**Footer** on every deliverable: the simulated-case-study line above, plus the licence credit: *Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
**Colours** (one meaning each, in every output): casual `#257DE0` · member `#F47230` · everyday-style casual *(shade to be set and checked for contrast)* · pass `#1B6E3A` / fail `#B3261E`, always with the word · ink `#14213D` · soft text `#4A5568`.
**Verification words.** *Newly computed* (saved script, owner run) · *traced* (matched to saved output) · *checked read-only* (with date).
**Files.** Step folders `docs/1_ask` … `docs/6_act`; `snake_case.md`; dates `YYYY-MM-DD`; trip times in Chicago local time. Every new file is added to the README repository map in the same commit.
**Code.** Every script starts with: purpose, Stage, Usage (exact command), Inputs, Outputs, Side effects, Requires; SQL adds Run order and Re-run safe; checks add Expected and *Result recorded in: <doc §> on <date>*. Section dividers; comments say why; SQL keywords uppercase; files numbered in run order; never print secrets.

**Size limits.** Report ≤ 2 pages of body · deck ≤ 8 main slides + appendix · dashboard ≤ 2 pages · pipeline ≤ 7 SQL files (read-only check and analysis scripts not counted).

---

## 9. Deliverables and done-definitions
| Deliverable | Stage | Done means |
|---|---|---|
| Stakeholder brief | Ask | 1 page; accepted by Lily |
| Data source record | Prepare | Source, licence, period, tables, fields, gaps; QA passed |
| Cleaning audit | Process | Every rule and its effect by rider type; reconciliation exact; fit-for-purpose verdict; QA passed |
| Results | Analyse | Every rule applied as frozen; comparison with members; every figure traced; accepted by Lily |
| Report | Share | Covers the case study's six deliverables: business task statement, data sources, cleaning documentation, analysis summary, visualizations and key findings, top three recommendations; ≤ 2 pages body; opens with the three recommendations and the ask; standalone (terms defined, no file names in the body, sources in an appendix); limits ranked; closes with a short **AI reflection**: where AI helped, where it failed, what would be done differently |
| Deck | Share | ≤ 8 main slides; recommendation first; definitions appendix; exact figures in notes; PPTX checked |
| Dashboard | Share | 1–2 pages; only numbers from `results.md`; a check value per chart; headline = number + fact, ≤ 12 words; no internal codes; no cut-off text on desktop or a real phone; licence credit visible; one fixed workbook name, saved with Save only |
| Recommendations | Act | Three; each with usage difference, test design, success metric, limit, data needed; accepted by Lily |
| README | Act | The answer in the first 5 lines; the question; how the project was run (roles); how to verify; repository map |

---

## 10. AI workflow
| Stage | AI drafts | The responsible role checks |
|---|---|---|
| Ask | Challenges the question; lists hidden assumptions | Senior Analyst; Lily accepts |
| Prepare | Raw-check design; data notes | QA Analyst checks every count against saved output |
| Process | Cleaning rules and script | QA Analyst checks reconciliation |
| Analyse | Queries; results wording | QA Analyst traces every figure |
| Share | Charts, deck, wording | QA Analyst; Lily and executives |
| Act | Recommendations, test design | QA Analyst; Lily |

- **AI log** (`ai_log.md`): every material AI output, the same day: stage, who (role and tool), task, output, how it was checked, issue found, time saved/lost (filled by the owner), **severity** (material / routine / not blocking, as in `prompts/qa_checklist.md` §1) and **escaped QA (yes/no)**: an error found after QA passed the work (from Share onwards; earlier rows "—", not assessed).
- **Prompt library** (`prompts/1_ask.md` … `6_act.md`): how the analyst used AI to do the stage's work, written from the employee's point of view, generalised with `<placeholders>`, in the course's **TCREI** format (task, context, references, evaluate, iterate), each with *Used for* (file and AI-log row). Written at the end of each stage. How the simulation is run (stakeholder set-up, relay, QA session) is kept separately in `prompts/roleplay_setup.md`.
- **Target:** at least 3 logged cases where an AI was wrong and it was caught.
- **Private handling:** no chat transcripts, credentials, host names or personal details published; raw data never republished.

---

## 11. Commit checklist (before every commit)
1. Which stage does this serve? None → don't commit.
2. Does it break a size limit or a working rule?
3. AI touched it → AI-log row added.
4. Secret scan clean (pattern in the private handling policy).
5. New files added to the README repository map.
6. Message is specific, with a stage prefix: `ask:`, `prepare:`, `process:`, `analyse:`, `share:`, `act:`, `plan:`, `record:`.

---

## 12. Change control
| Type | Handling |
|---|---|
| Routine defect | Fixed; listed in the stage record |
| Material issue in scope | Reported at the next review; reviewer decides |
| Nice-to-have | Logged; done only if Lily promotes it and it fits the time |
| Out of scope | Logged as a hand-off |
| Change to the question, scope or decision rules | Only by reopening Ask with Lily's acceptance |
| Change to this plan | Owner's yes; `plan:` commit |

---

## 13. Tracking and staying on track
| Signal | Response |
|---|---|
| A stage takes 1 session longer than planned | Stop; ½-page status; owner picks: cut scope, extend once, or stop. At every owner run the analyst states the running count of runs, relays (packages and QA notes the owner carries) and sittings against the plan, so the signal is raised when reached |
| Drift from the purpose (§1) | At the start and close of every stage, and whenever the owner asks: a 5-line **goal check** in the stage record: does the work still answer the §1 question; would Lily say yes to the success test today; is each recommendation getting stronger or weaker; is process time growing faster than insight; what the owner did that builds their own skill. Any "no" or "weaker" → one corrective action named before the next step |
| Round 2 ends with must-fix items open | §5.3 |
| Work proposed that is not in a done-definition | Change register; not done |
| Work answers a question not in the brief | Stop; check against the brief |
| A decision rule can't be applied | Fallback (§14) |
| A manual step is blocked after one retry | Screenshot; one alternative route; else a stated limit |
| More than one stage in one sitting | Stop and summarise (§7.11) |

Planned time: Ask 1 session · Prepare 1 · Process 1 · Analyse 2 · Share 2–3 · Act 1.

---

## 14. Fallbacks
| If… | Then… |
|---|---|
| The main target group is below its threshold | Switch to the alternative group; this is a finding, not a failure |
| A trip style can't be defined cleanly | Simplest defensible proxy, stated as a proxy; validation handed to Lily's team |
| The clean data is unfit for a question | Narrow that question at Ask (e.g. areas instead of stations) |
| Stations unstable across years | Recommend the stable subset only |
| Lily rejects the brief twice | Owner decides; if unresolved, the project stops at Ask |
| Dashboard can't be completed cleanly | Ship report and deck; dashboard reduced to one page |
| Time runs out at Share | Ship the report; deck and dashboard listed as not done |

**Minimum result:** an accepted brief, accepted results, three recommendations and the report.

---

## 15. Risks
| Risk | Mitigation |
|---|---|
| The analyst team anchors on results it expects | Rules and thresholds set and accepted before any query |
| The reviewer drifts to rigour only, and the work says less each round | Reviewer brief puts usefulness first; "rigorous but unusable" is a reject |
| Relay adds delay or distortion | One-block packages; replies pasted unedited; both saved |
| The analyst team marks its own work | QA Analyst in a separate session |
| AI work goes faster than the owner can follow | One step per turn; one stage per sitting |
| The owner's part is invisible in the portfolio | Owner notes; roles in the README; owner-run outputs |
| Simulated acceptance read as real | Attribution wording; footer |

---

## 16. Definition of done (whole project)
- [ ] All six stages passed, each with its stage record
- [ ] The answer in the README's first 5 lines and in the report
- [ ] 100% of report, deck and dashboard numbers traced to saved outputs
- [ ] Verify and defend done (10 hardest questions, 5-minute run-through)
- [ ] 2-minute and 20-minute tests passed
- [ ] Dashboard live; checked on desktop and a real phone
- [ ] AI log complete with ≥ 3 caught AI errors; prompt library for every stage
- [ ] Presented out loud in ≤ 5 minutes to one real person

---
*Case study: Cyclistic and its staff are fictional (Google Data Analytics capstone). AI-assisted; see the README. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago.*
