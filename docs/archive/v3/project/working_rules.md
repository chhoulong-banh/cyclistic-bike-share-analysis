# Working Rules — roles, rules of engagement and approval gates

Status: **In force** — committed by the owner on 2026-12-05 (`ab171aa`); the original header still read *DRAFT*. Formerly `docs/project/working_rules.md` · Branch: `v3-analyst-team-ai` (from `c0fabcf`, the completed v2 milestone 3) · Written 2026-12-05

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
9. **Inherited guardrails** (master_plan §2) still apply: 2025 primary, 2024 stability only; ≤ 7 SQL files in the pipeline; dashboard ≤ 2 pages; final report ≤ 1,500 words in the body; everything defensible live.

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

---

# History — review handoff (2026-12-06)
*(merged from `v3_review_handoff.md` on 2026-12-06; dated record, content unchanged)*

## Roles and authorisation

- Claude is the analyst team: framing, scripts, analytical QA, recommendations and deliverables.
- Codex is the simulated Lily Moreno/executive reviewer. Its challenges are AI-generated, not independent human stakeholder validation. The owner directs the exercise and makes actual approvals and repository decisions.
- Earlier Codex messages supplied paste-ready approval wording. Those messages alone do not establish actual owner approval. Claude reports Phase 0 approved and Phase 1 closed with limitations; that is the recorded workflow status, not independently verified human validation.
- The owner explicitly instructed Codex to commit current progress, recheck roleplay/scope and read Claude's update. This checkpoint commit does not approve Phase 2, a business recommendation or a campaign. No push is authorised.

## Scope retained

Ask, Prepare, Process, Analyze, Share and Act remain the analytical process; v3 phases are review gates. Reuse documented v2 work without reloading or recleaning. Primary data: 2025; 2024 only for the agreed stability check. No new external analytical data. Publisher metadata lookup documents provenance rather than adding analytical evidence.

Trips and station touches are different units; neither establishes unique people, intent or conversion propensity. Source classification and processing gaps remain limitations. The campaign, functions, capabilities and approval scenario are simulated. Costs, permissions, targeting, membership records and operational access are unconfirmed. Real implementation, spending and measured campaign outcomes are outside scope.

Preserve existing database tables; the owner runs any subsequently approved SQL. Retain the pipeline, dashboard and report size limits. Announce changes; back up before overwrites and check owner edits before replacing editable deliverables. Commit only on owner instruction; never push.

## Current checkpoint

Claude supplied the decision brief, Ask addendum, Phase 1 audit, prompt templates and AI-log updates. This checkpoint adds explicit attribution corrections because those records credited AI-generated stakeholder challenges to the owner. Historical approval claims are retained with that caveat rather than reconstructed.

Phase 1 is recorded by Claude as closed with source and inspection limitations. The public dashboard was sampled, not independently verified at workbook/filter level. The licence, rider-label and publisher-processing gaps remain documented. Final deliverables retain v2 content pending later approved changes.

The latest proposal is no additional Phase 2 analysis, with an optional extension of station-level 2024 stability. Neither proposal has been approved by the owner in this review conversation. The older pasted handoff that says dashboard inspection and withdrawal of the unsourced figure are pending is superseded by the analyst update.

## Codex review of the Phase 2 proposal - advisory, not approval

1. Messaging permissions alone do not establish targeting capability, exposure measurement or that the time-only opportunity is deliverable. Keep these as separate prerequisites.
2. The allowed outcome categories are not the only way analysis can change a recommendation. A result may change the proposed place, time, delivery conditions or ordering of prerequisite checks while the overall outcome remains gather-prerequisites-first. Apply the challenge's decision-relevance rule without automatically excluding those questions.
3. The current outcome rule is an approved scenario framework as reported by Claude, not a data finding. Do not amend it silently or use it to predetermine the analytical answer.
4. The tourist-station file lists stations and counts; it does not itself establish visitor identity or purchase intent. The saved SQL defines this proxy as each year's busiest casual stations. The cited 18.1% belongs to the saved all-casual-trip benchmark among trips with a station, as described in analysis_results section 4, not a measured share of tourist people or an average of station-specific percentages. High casual volume alone is not evidence for excluding these locations.
5. Station-level 2024 work would extend the agreed stability check even if performed on an existing export. It needs explicit approval. No rerun or scope expansion is authorised here.
6. No additional analysis can be defensible if the analyst explains what existing evidence supports, the unanswered decision-relevant questions and how those limits constrain the recommendation. Do not create new analysis merely to fill a phase.

## Next owner gate

Decide whether to accept no additional analysis, approve a specific bounded question, or request a revised justification. Until then, no Phase 2 execution or Phase 3 deliverable is approved by this checkpoint.

## AI use and verification

Codex drafted this handoff and provenance corrections after reading the owner's instructions, supplied analyst update and pending repository files. It inspected saved definitions for the tourist proxy; it did not recompute analytical figures, run SQL, contact others or modify final deliverables. Backups of edited files were created and hash-checked locally. Staged documentation is checked for whitespace issues and the project's secret-scan pattern before commit. This is documentation QA, not independent analytical validation.
