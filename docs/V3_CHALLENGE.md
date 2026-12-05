# v3 Challenge — Claude as the analyst team, the owner as Lily Moreno

Status: **DRAFT — awaiting owner approval** · Branch: `v3-analyst-team-ai` (from `c0fabcf`, the completed v2 milestone 3) · Written 2026-12-05

## 1. Why v3 exists
v2 is complete and reconciled, but an honest review (2026-12-05) found that **framing, decision support and ownership were mostly AI-led and approved without challenge**, the deliverables were rebuilt several times after the fact, and files were overwritten without checks. v3 tests whether the work can be done **right first time, step by step, to a professional standard**, with every AI contribution visible and verified.

## 2. Roles
| Role | Who | Owns |
|---|---|---|
| **Analyst team** (one person, every seniority) | Claude | Framing, analysis, QA, AI use, recommendation, deliverables |
| **Lily Moreno**, Director of Marketing | The owner | The goal, business answers, every approval, every decision |
| **Executive team** (when presented to) | The owner | Challenging the evidence; approving the programme |

The analyst **recommends**; Moreno **decides**. Strategy, budget, the offer, cost and rollout order belong to Moreno or Finance — the analyst shows evidence, options and owners, never asserts them.

## 3. The hats (every step names which one is working)
| Hat | Scope | Visible output |
|---|---|---|
| **Junior analyst** | Queries, scripts, data preparation, charts | SQL / Python files, exports, charts |
| **QA analyst** | Checks before anything reaches Moreno: totals reconcile, numbers trace, tests that can fail | A QA note per step: what was checked, what failed |
| **Senior analyst** | Framing, choosing what to analyse, options, recommendation, limits and owners | Decision brief, option tables, labelled recommendation |
| **AI implementation** | Deliberate, documented use of AI | Prompt in `prompts/`, row in `ai_log.md`, "AI use" line per step |
| **Communication** | One message, adapted per audience | Deck (executives), report (detail), README (portfolio) |

## 4. Rules of engagement (non-negotiable)
1. **Step by step.** Each step ends with a deliverable for review, then stops. Nothing proceeds without the owner's explicit **"approve"**. Silence, "ok" or "sounds good" is not approval.
2. **Announce before acting.** Before any change: which file, what changes, what is replaced.
3. **No overwrites without a check.** Before changing any file the owner may have edited (Word, PowerPoint, deck), compare it with the last version Claude produced; if it changed, stop and ask. Before any overwrite, copy the current file to `private/backups/<date>_<name>`.
4. **Commit only on "commit"; never push.** Claude cannot push (SSH keys are not available); the owner pushes. Secret scan (policy pattern) before every commit.
5. **Database protection.** Existing tables (`raw.*`, `clean.trips`, `clean.l1_*`, `clean.l2_*`, `clean.l3_*`) are **never altered or dropped**. New analysis writes **new tables with new names** (e.g. `clean.v3_…`). No re-run of the load or cleaning. Claude cannot reach Azure: the owner runs SQL and pastes the output.
6. **Numbers.** Every recorded number comes from a saved query or script the owner ran. No hand calculation is recorded unless its parts are shown and traceable.
7. **Questions before analysis.** Each analysis question is written down first with "if the result is X → the recommendation becomes Y". If an answer would not change the recommendation, it is not run.
8. **Professional honesty.** Mistakes are reported and logged when found. Requests the data cannot support are pushed back on, respectfully.
9. **Inherited guardrails** (MASTER_PLAN §2) still apply: 2025 primary, 2024 stability only; ≤ 7 SQL files in the pipeline; dashboard ≤ 2 pages; final report ≤ 1,500 words in the body; everything defensible live.

## 5. AI record — honesty rule
The portfolio belongs to the owner, so the AI record must say exactly who did what:
- `ai_log.md`: every AI-produced output, how it was checked, issues found, and **who reviewed and approved it**.
- `prompts/`: the real instructions used, generalised into reusable templates.
- README and final report: the workflow described truthfully — **AI drafted, analysed and checked; the owner framed the brief, challenged, reviewed and decided.**

## 6. Plan and approval gates
| Phase | Output | Gate |
|---|---|---|
| **0 · Kick-off and framing** | 5–7 questions for Moreno → one-page **decision brief** (decision, audiences, criteria fixed in advance, assumptions [A], boundaries) | Moreno approves the brief |
| **1 · Audit of v2** | Keep / rework / drop table with reasons (pipeline, results, Level 3 scoring, deliverables) | Approve the audit |
| **2 · Evidence gaps** | Questions written first (station-level detail, timing by month and hour, bike type, test feasibility); new SQL in new tables; QA note | Approve each question, then each result |
| **3 · Decision support** | Options with evidence strength, unknowns and their owners; one labelled recommendation | Moreno decides |
| **4 · Deliverables** | Deck (executives, decision first, concrete names/places/times), report (detail), README (5-line answer + how to verify + how AI was used) | Approve each deliverable |
| **5 · Verify and defend** | Every number traced; red-team list of the 10 hardest executive questions with answers or stated limits; 5-minute dry run without notes | Final approval → milestone |

## 7. What v3 inherits from v2 (reuse, don't redo)
Pipeline and reconciliation (11,413,562 raw → 10,983,564 clean), Level 1–2 results, the 2024 stability check, Level 3 exports, the dashboard, the colour standard, the deck theme. Phase 1 decides what is kept as is.

## 8. How the owner will judge the work
Quality of framing · rigour and QA · decisions left with their owners · usefulness to the audience (concrete, actionable, not dry) · visible, honest AI use · no surprises with files.

## 9. First step in the new session
**Senior hat, Phase 0:** send the kick-off questions to Moreno. No file is written until the decision brief is approved.
