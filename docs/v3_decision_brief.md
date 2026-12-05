# v3 Decision Brief — Phase 0

> Attribution correction (2026-12-06): Claude drafted the analyst work. Codex drafted the Lily Moreno/executive roleplay responses in the review conversation; the owner supplied direction and relayed analyst updates. Earlier references to owner-authored challenges must be read with this correction. Simulated approval messages are not independent evidence of owner review or business authorisation. The owner explicitly authorised committing this checkpoint; Phase 2 remains pending. See [review handoff](v3_review_handoff.md).

Status: **Approved by the owner (as Lily Moreno), 2026-12-05** — approves the framework only, not any finding, pilot or campaign.
Context: simulated stakeholder engagement for a portfolio case study. Directions are scenario choices, not facts about Cyclistic.
Hat: Senior analyst · Drafted by Claude; revised twice on owner review; approved by the owner.
Related: [Ask addendum](v3_ask_addendum.md) (approved 2026-12-06) · [Phase 1 audit](v3_phase1_audit.md).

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
