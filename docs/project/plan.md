# Cyclistic Bike-Share — Project Plan

*Draft for review, 2026-12-08. Prepared by the analyst team (Claude). Takes effect when simulated Lily (GPT) accepts it at G0. This branch is a fresh, standalone run of the project; the earlier version is closed and archived (see §7).*

> **Simulated case study.** Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT, tool to be confirmed); data runs, tool work and publishing by the project owner.

---

## 1. Purpose

Answer case question **Q1** (how casual riders and annual members ride differently) so that Lily Moreno, Director of Marketing, can brief her campaign team on:

- **Who** to target first,
- **When** to launch,
- **Where** to reach riders.

**Output:** three recommendations, each tied to a usage difference, with limits stated in proportion to how much they would change the recommendation.

**Success test (both must be true):**
1. Simulated Lily answers **"yes"** to *"Can I brief my campaign team with this on Monday?"*
2. Simulated Lily and the executives find **nothing claimed that the data does not show**.

**Why this run exists:** the previous version answered a different question (whether the evidence justified a pilot) and withheld the recommendation Lily needed. See `docs/project/v3_closing_note.md`.

---

## 2. Scope

| In scope | Out of scope (handed to Lily's team or other analysts) |
|---|---|
| Q1: usage differences and what they mean for Lily's first campaign | Q2: why casual riders would buy a membership |
| Who / When / Where, from 2025 trips; 2024 for stability only | Q3: digital media, app and checkout channels |
| Three recommendations with proportionate limits | Pricing, the savings message, seasonal plan design |
| Report, deck, dashboard | Proving that a campaign will convert riders |
| | Rider-level counts (the data has trips, not riders) |
| | Re-downloading or re-cleaning data |
| | Revenue, weather, demographics or other external data |

**Starting hypothesis (main bet, set by the analyst team from the owner's view):**
Target casual riders making **everyday-style trips**, launch in **spring**, and reach them at the **stations where those trips concentrate**.
**Switch** to leisure riders with a summer launch if the decision rule in §6 fires.

---

## 2A. The six phases

This project is **standalone**: every phase is documented in its own current files, so a reader never needs an earlier version to follow it. Two phases **reuse** existing work. Reuse is stated openly and backed by a fresh read-only check, not by a link to an older version.

| Phase | Status | What happens | What is **not** done | Output | Gate |
|---|---|---|---|---|---|
| **1 Ask** | New | Lily's decision, her questions, scope, hypothesis, decision rule, done-definitions | — | `docs/1_ask/stakeholder_brief.md` | G0 |
| **2 Prepare** | **Reused + checked** | Restate in full: data source, licence and credit wording, period (2025 primary, 2024 for stability), raw tables, fields used, known source gaps G1–G3 (licence, rider-type label mapping, very short trips). **Read-only check:** raw tables exist and row counts match the recorded counts | No re-download, no re-upload | `docs/2_prepare/data_source.md` | G0 |
| **3 Process** | **Reused + audited** | Restate in full: every cleaning rule, what it removed, and its effect on casual vs member trips. **Read-only check:** cleaned table exists, row counts match, rule effects reproduce. **Audit:** is the cleaned data fit for Who/When/Where? | No re-cleaning, no changes to existing tables. Loading and cleaning scripts stay in `scripts/` with their numbers | `docs/3_process/cleaning_audit.md` | G0 |
| **4 Analyse** | New | Who / When / Where; decision rule applied | Earlier results not consulted | `docs/4_analyse/results.md`, new numbered scripts in `scripts/`, outputs in `exports/` | G1 |
| **5 Share** | New | Report, deck, dashboard | — | `docs/5_share/` (report, deck, dashboard spec) | G2 |
| **6 Act** | New | Three recommendations, hand-offs to Lily's team, next steps; replication check against the archived earlier results | — | `docs/6_act/recommendations.md` | G1 (draft), G3 (final) |

**Verification wording for reused phases:** *reused, not re-run; checked read-only on <date>* (counts and rule effects matched, or the difference stated). If a check fails, it is a material issue at G0 and the plan's fallback (§10) applies.

**Read-only checks:** the analyst team writes the queries (SELECT statements only, the first new numbered script in `scripts/`); the owner runs them; results are saved to `exports/`.

---

## 3. Roles and responsibilities

### 3.1 Who does what

| Role | Who | Owns | Does not |
|---|---|---|---|
| **Simulated Lily** | GPT | Business direction: what must be answered, whether a deliverable is useful, acceptance of recommendations | Prescribe implementation (wording, layout, code) or review work in progress |
| **Simulated executives** | GPT (second persona) | Final business view at G2: is it clear, convincing and honest enough to approve? | Same as above |
| **Analyst team** | Claude | Method, definitions, thresholds, standards, analysis, build, quality checks, routine fixes, reporting limitations | Change the question, scope or decision rule after G0; reopen a passed gate; add unrequested work |
| **Owner** | You | Manual execution (SQL and script runs on Azure, Tableau, git), carrying review packages between Claude and GPT, repository actions (commit, tag, publish), tie-break when Claude and GPT cannot be separated | Direct the analysis or approve individual files between gates |

### 3.2 RACI by activity

R = does it · A = accountable for the outcome · C = consulted · I = informed

| Activity | Analyst team (Claude) | Simulated Lily (GPT) | Simulated execs (GPT) | Owner |
|---|---|---|---|---|
| Stakeholder brief (G0) | R | A | I | I |
| Definitions and thresholds | R, A | C | — | I |
| Cleaning audit | R, A | I | — | R (runs queries) |
| SQL / Python analysis | R, A | — | — | R (runs) |
| Recommendations (G1) | R | A | I | I |
| Report, deck, dashboard build | R, A | C | — | R (Tableau) |
| Deliverable acceptance (G2) | R (fixes) | A | C | I |
| Commit, tag, publish | Prepares | — | — | R, A |
| Tie-break (business vs method dispute) | C | C | — | A |

### 3.3 Expectations of each role

**Analyst team (Claude)**
- Fixes routine defects without asking; lists them at the gate.
- Reports every material limitation at the gate, in one place, sized to its effect.
- Gives a business reason for every threshold, written before any analysis query runs.
- Prepares a ready-to-paste review package for each gate (deliverable + reviewer prompt).
- Prepares exact steps for every manual task; states which steps are unverified.
- Logs material AI work in `ai_log.md` the same day.

**Simulated Lily and executives (GPT)**
- Judges usefulness first, evidence second.
- Returns: **accept / revise / reject**, plus at most **5 must-fix items**, each tied to usefulness or evidence.
- Anything else goes on a *nice-to-have* list (not actioned unless promoted, see §8).
- Gives no implementation instructions.

**Owner**
- Runs manual steps as written; sends a screenshot when a step does not match the screen.
- Pastes reviewer replies back **unedited**.
- Says yes or no to repository actions.
- Writes 2–3 lines of **owner notes** at each gate (what happened, what you noticed).

### 3.4 Dispute rule

| Disagreement about… | Who wins | Condition |
|---|---|---|
| Business: right question, usefulness, emphasis | Simulated Lily | — |
| Method: definition, statistic, what the data supports | Analyst team | Must state the reason in one line, visible to Lily |
| Cannot be separated, or still unresolved after 2 rounds | Owner | Decides once; recorded in the decision log |

### 3.5 What "material" means

| Material — reported, decided by the gate owner | Routine — fixed by the analyst team, listed at the gate |
|---|---|
| Changes a number, the recommendation, a stated limit, or what a reader would conclude | Layout, clipping, typos, label consistency, formatting, broken links |

---

## 4. Gates

| Gate | Entry | Analyst team delivers | Reviewer judges | Exit (pass) | Timebox |
|---|---|---|---|---|---|
| **G0 Brief** (Ask, Prepare, Process) | Branch set up; this plan, working rules, reviewer briefs in place | 1-page stakeholder brief (Lily's decision, her questions, what a useful answer looks like, scope, done-definitions, decision rule with thresholds); data source record and cleaning audit, each with its read-only check | Lily: *"If you answer these, can I act?"* | Lily accepts; **scope and thresholds frozen** | 1 session |
| **G1 Evidence** | G0 passed | Who/When/Where results, decision rule applied, three draft recommendations, limits | Lily: *"Do I believe it, and can I use it?"* | Lily accepts the recommendations | 2 sessions |
| **G2 Deliverables** | G1 passed | Report, deck, dashboard spec + independent QA record | Lily, then executives: *"Would I present / approve this?"* | Both accept | 2–3 sessions |
| **G3 Ship** | G2 passed | Fixes, replication check against the archived earlier results, README, AI log, owner notes | — | Owner commits, tags the final commit, publishes dashboard | 1 session |

**Review limits:** at most 5 must-fix items per review; at most **2 review rounds per gate**. After round 2, the dispute rule (§3.4) applies.

**Independent QA at G2:** a fresh Claude session that has not seen the build checks figures against `exports/` and the done-definitions. Its findings go into the G2 package.

---

## 5. Analysis outline

Definitions start from **how a marketer would describe the rider**, then translate into trip features. Thresholds are set at G0, with a business reason, before any query runs.

| Question | Answer for Lily | Analysis | Decision rule (values fixed at G0) |
|---|---|---|---|
| **Who** | Which casual group to target first | Define *everyday-style* and *leisure-style* casual trips; size each; compare | If everyday-style trips are **below X%** of casual trips → main target becomes leisure riders |
| **When** | Launch in spring or summer | Seasonal and weekly profile of each group, 2025; 2024 for stability | If everyday-style trips **peak in summer as sharply as** leisure trips → summer launch; otherwise spring |
| **Where** | Where to reach riders | Stations where the target group's trips concentrate; stability 2024→2025 | Recommend the **top N** stations that hold up in both years; unstable stations reported, not recommended |

**Handed to Lily's team (stated, not analysed):** pricing and the savings message; seasonal plan design; the app and checkout channel (Q3); whether regular casual riders have already rejected membership (Q2).

**Data rules:** trips, not riders; 2025 primary, 2024 for stability; frozen cleaned tables (read-only); all new database objects in a separate schema, `analysis` (the database is shared with earlier versions, so the schema name is the one place a separation is still needed).

---

## 6. Deliverables and done-definitions

Fixed at G0. Once a gate passes, anything not in a done-definition goes on the limitations line, not into more work.

| Deliverable | Gate | Done means |
|---|---|---|
| Stakeholder brief (Ask) | G0 | 1 page; accepted by Lily |
| Data source record (Prepare) | G0 | Source, licence credit, period, tables, fields, gaps G1–G3 stated in full; read-only row-count check passed or difference explained |
| Cleaning audit (Process) | G0 | Every cleaning rule and its effect on casual vs member trips stated in full; read-only check passed; fit-for-purpose verdict for Who/When/Where |
| Results | G1 | Who/When/Where with the decision rule applied; every figure from a numbered script output saved in `exports/` with a check |
| Recommendations | G1 | Three, each tied to a usage difference, each with its proportionate limit |
| Report | G2 | ≤ 2 pages of body; opens with the three recommendations; one section each for Who/When/Where; one limits section |
| Deck | G2 | ≤ 8 main slides (recommendation first, Who, When, Where, three recommendations, the ask, limits); appendix for definitions; exported PPTX checked |
| Dashboard | G2 / G3 | 1–2 pages answering Who/When/Where; no cut-off text on desktop or phone; licence credit visible; one live check |
| Replication check | G3 | Overlapping figures compared with the archived earlier results; matches and differences explained |

Each deliverable carries the disclosure footer at the top of this plan.

---

## 7. Repository structure (this branch)

The branch marks the version, so current files carry no version prefix. One commit at set-up moves the earlier version's analysis into `docs/archive/v3/` (kept, off-limits until G3), so the step folders hold only current work.

```
README.md                          status table; "How this project was run"; link to the closing note
ai_log.md                          continues after a divider row; adds Who and Gate columns
docs/
  project/
    plan.md                        this plan
    working_rules.md               rewritten: roles, gates, material vs routine, disputes
    standards.md                   §4 attribution rewritten for the current roles; rest unchanged
    v3_closing_note.md             why the previous version was closed (name kept: it is about that version)
    setup.md                       carried over
    gate_records/                  one file per gate (package sent, reviewer reply, outcome, owner notes)
                                   + change_register.md
  1_ask/stakeholder_brief.md       G0  Ask
  2_prepare/data_source.md         G0  Prepare (reused + read-only check)
  3_process/cleaning_audit.md      G0  Process (reused + read-only check + audit)
  4_analyse/results.md             G1  Analyse
  5_share/report.md, deck.pptx, dashboard_spec.md      G2  Share
  6_act/recommendations.md         G1 draft, G3 final  Act
  archive/v3/                      earlier analysis, share and act files, exports, analysis scripts
                                   (moved, not deleted; opened only for the G3 replication check)
prompts/
  reviewer_lily.md, reviewer_execs.md   GPT briefs (kept in full)
  step templates, added as work happens
scripts/   loading and cleaning scripts kept with their numbers; new scripts continue the numbering
exports/   new outputs only
```

**Stays in place:** data loading and cleaning scripts, `docs/2_prepare/data_notes.md` (source material for the Prepare record), `setup.md`, `standards.md`.
**Moves to the archive:** earlier analysis, share and act documents, earlier exports, and analysis scripts beyond cleaning.

---

## 8. Change control (out of scope)

Any new idea, request or issue that is not in this plan goes to the **change register** (`docs/project/gate_records/change_register.md`) before anyone acts on it.

| Type | Example | Handling |
|---|---|---|
| **Routine defect** | Label clipped, typo | Analyst team fixes; listed at the gate |
| **Material issue inside scope** | A figure looks wrong; a limit changes a recommendation | Reported at the next gate; gate reviewer decides |
| **Nice-to-have** | "Could we also show…" | Logged; actioned only if Lily promotes it at a gate **and** it fits the timebox |
| **Out of scope** | Pricing analysis, Q2/Q3 work, new data | Logged as a hand-off or a future item; not actioned in this project |
| **Change to question, scope or decision rule** | "Let's target tourists instead" after G0 | Only by reopening G0 with Lily's acceptance; resets the timebox for G1 |

Each register entry records: date, raised by, type, decision, who decided.

---

## 9. Tracking progress and staying on track

### 9.1 Status

The README status table is the single source of status: each gate shows *not started / in progress / in review / passed*, with the date and the number of review rounds used.

### 9.2 Off-track signals and responses

| Signal | Threshold | Response |
|---|---|---|
| **Gate overruns** | A gate takes longer than its timebox + 1 session | Stop. Analyst team writes a ½-page status: what's done, what's blocking, options. Owner picks: cut scope, extend once, or stop |
| **Review loop** | Round 2 of a gate ends with must-fix items still open | Dispute rule (§3.4). No round 3 |
| **Polish creep** | Analyst team proposes work not in a done-definition | Goes to the change register; not done |
| **Scope drift** | Work starts answering a question not in the G0 brief | Stop that work; check against G0; register it |
| **Earlier framing returning** | Definitions or language from the archived version (e.g. "member-like rules", segments) without a fresh business reason | Reviewer rejects; analyst team restates from marketing logic |
| **Evidence weaker than expected** | The decision rule cannot be applied, or results are unstable across years | Use the fallback in §10, not a softer conclusion |
| **Manual step blocked** | Owner cannot complete a step after one retry | Screenshot to analyst team; one alternative route; if still blocked, record as a limitation |

### 9.3 Overall stop rule

If **G1 is not passed within 3 sessions of G0 passing**, stop and reassess with Lily. Do not continue by polishing.

---

## 10. Alternatives and fallbacks

| If… | Then… |
|---|---|
| **Main bet fails** (everyday-style share below threshold, or it peaks in summer) | Switch to the alternative bet: leisure riders, summer launch. This is a finding, not a failure. Recommendations still due at G1 |
| **"Everyday-style" cannot be defined cleanly from trip features** | Use the simplest defensible proxy (e.g. weekday, non-leisure hours), state it as a proxy, and recommend Lily's team validate it with survey or app data (hand-off) |
| **Cleaning audit finds the frozen data unfit for a question** | Drop or narrow that question at G0 (e.g. Where at area level instead of station level). No re-cleaning |
| **Station results unstable across years** | Recommend at area level, or recommend the stable subset only; report the rest as context |
| **Lily rejects the G0 brief twice** | Owner tie-break on the question; if still unresolved, the project stops at G0 and the brief itself is the record |
| **Dashboard cannot be completed cleanly** | Ship the report and deck; dashboard reduced to one page answering Who/When/Where; remaining issues listed as limitations |
| **Timebox exhausted at G2** | Ship the report (minimum viable deliverable); deck and dashboard listed as not done |

**Minimum viable result:** an accepted stakeholder brief, accepted Who/When/Where results, three recommendations and the report. Deck and dashboard are valuable but come after these.

---

## 11. Risks

| Risk | Likelihood | Effect | Mitigation |
|---|---|---|---|
| Analyst team anchors on earlier results it remembers | Medium | Thresholds drift towards known results | Thresholds set from marketing logic before any query; reviewer rejects thresholds without a business reason |
| Reviewer drifts back to rigour-only reviewing | Medium | The previous failure repeats: work says less each round | Reviewer brief puts usefulness first; "rigorous but unusable" is a reject |
| Relay through the owner adds delay or distortion | Medium | Slow gates; edited reviews | Ready-to-paste packages; replies pasted unedited |
| Trip data cannot distinguish everyday vs leisure riders well | Medium | Weak Who answer | Fallback proxy (§10); hand-off for validation |
| Owner's contribution invisible in a portfolio | High | Project reads as AI-only | Owner notes at each gate; "How this project was run" section |
| Simulated approval read as real | Low | Misleading record | Always "accepted by simulated Lily (GPT)"; disclosure footer |

---

## 12. AI use and attribution

- **Attribution (standards §4, rewritten):** Claude = analyst team; GPT = simulated Lily and executives; owner = manual execution and repository actions.
- **Approvals:** recorded as *"accepted by simulated Lily (GPT)"*, never *"approved by Lily"*. Repository actions recorded as *"owner"*.
- **AI log:** continues numbering after a divider row marking this run; adds *Who* and *Gate* columns; logs reviewer verdicts and must-fix items.
- **Prompts:** reviewer briefs kept in full; step templates generalised, each with an attribution line.
- **Verification wording:** *reused, not re-run* (with the read-only check), *traced*, *newly computed*, and **replicated** (a result matching a separately computed earlier result, compared at G3).
- **Disclosure footer** on every deliverable (top of this plan).

---

## 13. Start-up steps

| # | Step | Who |
|---|---|---|
| 1 | Commit the v3 closing files (README, master plan, v3 closing note) | Owner approves; Claude runs or owner runs |
| 2 | Tag `v3-closed`; create the new branch | Owner approves |
| 2a | On the new branch: move the earlier analysis, share and act files, exports and analysis scripts to `docs/archive/v3/` in one commit | Claude prepares the move list; owner approves |
| 3 | Add this plan, working rules, standards §4, reviewer briefs, gate-record folder, AI log divider | Claude |
| 4 | Confirm which GPT tool is used (for attribution) | Owner |
| 5 | Start a GPT session with the Lily brief | Owner |
| 6 | Begin G0: stakeholder brief (Ask), data source record (Prepare), cleaning audit (Process) | Claude writes; owner runs the read-only check queries |
