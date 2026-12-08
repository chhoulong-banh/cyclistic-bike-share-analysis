# Decision Brief (Ask)

> Attribution correction (2026-12-06): Claude drafted the analyst work. Codex drafted the Lily Moreno/executive roleplay responses in the review conversation; the owner supplied direction and relayed analyst updates. Earlier references to owner-authored challenges must be read with this correction. Simulated approval messages are not independent evidence of owner review or business authorisation. The owner explicitly authorised committing this checkpoint; Phase 2 remains pending. See [review handoff](../project/working_rules.md).

Status: **Approved by the owner (as Lily Moreno), 2026-12-05** — approves the framework only, not any finding, pilot or campaign.
Context: simulated stakeholder engagement for a portfolio case study. Directions are scenario choices, not facts about Cyclistic.
Hat: Senior analyst · Drafted by Claude; revised twice on owner review; approved by the owner.
Related: [Ask addendum](decision_brief.md) (approved 2026-12-06) · [Phase 1 audit](../4_analyse/audit.md).

## 1. Decision question (scenario choice)
Does the evidence justify **proposing** a conversion pilot; if so, which opportunity should be considered first, and what must be confirmed before proceeding?

Outcomes:
- **(a)** Propose a pilot, explicitly conditional on named prerequisites.
- **(b)** Gather prerequisites before selecting a pilot.
- **(c)** Insufficient evidence to choose.

Out of scope: rollout, spending, costing, offers, launch dates.

## 2. Structure
- **Opportunities** — where and when casual activity occurs. Place and time are analytical dimensions, not rivals. An opportunity may combine a location and a time window only where existing evidence measures that intersection; separate place and time summaries do not establish it.
- **Delivery mechanisms** (hypothetical, combinable, none approved) — direct messaging, station-based promotion, partnerships.
- **Formal alternative: gather prerequisites first** — an active step: named inputs from each function, ordered by what would unblock a choice.

## 3. How findings and options are judged (qualitative reasons; no weights or scores)
| Question | Recorded as |
|---|---|
| **Verification** — traceable, correctly calculated, clearly defined (unit: station visits vs distinct trips; denominator)? | Verified / rework / unverified |
| **Opportunity relevance** — which targeting choice could it support, within what limits? Concentration shows where activity is, not a better conversion opportunity. | Stated choice + limits |
| **Stability** — does the existing 2024 check cover this finding? | Supported / not supported / **not assessed** (does not exclude or downgrade a valid 2025 finding) |
| **Critical prerequisites** (per mechanism) — what would block it if false, and the consequence | Prerequisite, consequence (void / narrowed / unaffected), holding function |
| **Measurability** | **Unresolved** unless evidence shows otherwise. A hypothetical capability can support a conditional scenario; it does not establish feasibility. |

### Choosing an outcome
- A verified activity pattern alone does not justify proposing a pilot.
- **(a) conditional pilot** — only if the missing inputs could stop, narrow or delay delivery of the selected opportunity **but could not change which opportunity is selected**.
- **(b) gather prerequisites first** — if any missing input (cost, access, permissions, measurement) **could change which opportunity is selected**.
- **(c)** — if no verified finding supports a stated targeting choice.
- Ties: report side by side with reasons; do not force a winner.

## 4. Evidence status
Inherited v2 findings are **pending source verification in Phase 1**. This brief cites no statistics.

## 5. Scope choice and assumption
- Scope: 2025 descriptive; 2024 only for the agreed stability check. Limitation: past behaviour may not represent a future launch period; the stability check does not remove that uncertainty.
- **A1:** trip starts/ends at a station indicate casual activity there, not where riders could be reached.

## 6. Measurement (hypothetical; needs further assessment)
An exposed vs unexposed comparison of areas or periods does not by itself establish attribution — selection, seasonality and spillover could explain a difference. Requirements depend on the design; at minimum membership records and an agreed comparison approach (hypothetical Membership/Data and Marketing functions, not consulted).

## 7. Unknowns (unresolved; functions hypothetical, not consulted)
- Membership records, baseline conversion — Membership/Data
- Costs and economics — Finance, Marketing (could favour any option)
- Contact permissions — Marketing, Legal
- Station access, capacity, delivery — Operations
- Partner relationships — Marketing
- Future-period behaviour — not resolvable from this data

## 8. Phase 1 — full audit from existing files and outputs
Deliverable: keep / rework / drop table with reasons — pipeline, results, Level 3 scoring, deliverables — plus a QA note.
Required checks (not exhaustive): top ten drawn from the 22 member-heavy stations or all stations; visits vs distinct trips; weekday 5 pm denominator; source of the member-like range; a saved source for every figure (incl. e-bike share); what `member_casual` represents and what existing QA establishes.
Any check needing a fresh query or rerun is named and approved first. Later questions state the result that would move the outcome between (a), (b) and (c).

**AI use:** Claude drafted all three revisions; the owner set the scenario, challenged each draft and approved revision 3.

---

# Part 2 — Ask addendum
*(merged from `v3_ask_addendum.md` on 2026-12-06; content unchanged)*

> Attribution correction (2026-12-06): Claude drafted the analyst work. Codex drafted the Lily Moreno/executive roleplay responses in the review conversation; the owner supplied direction and relayed analyst updates. Earlier references to owner-authored challenges must be read with this correction. Simulated approval messages are not independent evidence of owner review or business authorisation. The owner explicitly authorised committing this checkpoint; Phase 2 remains pending. See [review handoff](../project/working_rules.md).

Status: **Approved by the owner (as Lily Moreno), 2026-12-06.** Supplements [`decision_brief.md`](decision_brief.md); does not change its core.
Step: **Ask** · Hat: Senior analyst · Drafted by Claude; approved by the owner.

## 1. Business task and how v3 serves it
- **Original task (case brief):** how do annual members and casual riders use the bikes differently, so Marketing can design strategies to convert casual riders into annual members?
- **v3 decision question:** does the evidence justify proposing a conversion pilot; which opportunity first; what must be confirmed first?
- It turns the observed differences into a testable decision. It does not replace the task: the descriptive answer (Levels 1–2) stays the foundation, and the decision outcome must trace back to it.

## 2. Success criteria for this analysis (checked at Phase 5)
1. Every recorded figure traces to a saved query or export, with unit (trips / station touches), denominator and year.
2. Each finding carries the brief's verification, opportunity-relevance and stability labels ("not assessed" allowed).
3. Outcome (a) / (b) / (c) chosen by the brief's stated rule; ties reported as ties.
4. No invented costs, targets, sample sizes, durations or dates; decisions stay with their owners.
5. Every claim carries its limits: trips not riders, behaviour not intent, open source-documentation gaps.
6. Deliverables meet the guardrails and pass the red-team questions and the 5-minute dry run.
7. The AI record states who did what; anything unrecorded is marked "not recorded".

**Campaign success (separate, hypothetical, not measurable here):** additional annual memberships attributable to a campaign, at acceptable economics and service impact. Never used to judge this analysis.

## 3. Charter hypotheses — historical evidence
H1–H3 and their v2 verdicts stand as the record of v2's framing. v3 does not re-test or re-score them.

**Original criteria** (charter approved 2026-11-30): H1 ≥ 20% of casual trips in weekday 07:00–09:00 / 16:00–18:00 · H2 ≥ 15% of casual trips at member-heavy stations · H3 weekends ≥ 33% and Jun–Aug ≥ 30% (each gap ≥ 10 pts) and median ride ≥ 5 min longer.

**Later amendments (disclosed):**
| Date | Amendment | Relevant data already seen? |
|---|---|---|
| 2026-12-02 | H1 window set to start hours 7–9 and 16–18; literal reading (hours 7–8, 16–17) always reported beside it. H1 passes on the decided window, fails on the literal | **Yes** — Level 1 hour profile seen |
| 2026-12-02 | H2 denominator = all casual trips (stricter reading) | No — before the Level 2 run |
| 2026-12-03 | Test year 2025 confirmed; Level 3 criteria added | No — before Level 3 scoring |

**Disclosure rule:** any later use states the original criterion, the amendment, its date and whether the data had been seen. New hypotheses only through approved Phase 2 questions written as "if X → the outcome moves".
