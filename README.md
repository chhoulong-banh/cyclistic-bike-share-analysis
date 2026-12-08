# Cyclistic Bike-Share: Who, When and Where to Convert Casual Riders | AI-Augmented Workflow

**How do casual riders and annual members ride differently, and what does that mean for Lily Moreno's first conversion campaign: who to target, when to launch, and where to reach riders?**

> **Simulated case study.** Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT, tool to be confirmed); data runs, tool work and publishing by the project owner.

## Status — the single source of current status (2026-12-08)

| Gate | Phases | State |
|---|---|---|
| G0 Brief | Ask · Prepare (reused) · Process (reused) | ✅ Passed 2026-12-08 (2 rounds; accepted by simulated Lily, GPT) |
| G1 Evidence | Analyse · Act (draft) | ✅ Passed 2026-12-08 (2 rounds + confirmation; accepted by simulated Lily, GPT) |
| G2 Deliverables | Share | ⬜ Not started |
| G3 Ship | Act (final) | ⬜ Not started |

**Plan:** [`docs/project/plan.md`](docs/project/plan.md) · **Rules:** [`docs/project/working_rules.md`](docs/project/working_rules.md) · **Why this run:** [`docs/project/v3_closing_note.md`](docs/project/v3_closing_note.md)

**Data:** Divvy trips Jan–Dec 2025 (primary), Jan–Dec 2024 (stability only), loaded and cleaned earlier and reused here, not re-run ([`docs/2_prepare/data_notes.md`](docs/2_prepare/data_notes.md)). Data: Divvy / Lyft Bikes and Scooters, LLC (Divvy Data License Agreement). Raw data is not republished.

## How this project is run

| Role | Who | Owns |
|---|---|---|
| Simulated Lily Moreno and executives | GPT | Business direction and acceptance at gates |
| Analyst team | Claude | Method, standards, analysis, deliverables, QA |
| Owner | Project owner | Data runs, Tableau, git, carrying reviews between Claude and GPT, repository actions |

Work moves through four gates; acceptance is recorded as *"accepted by simulated Lily (GPT)"*. AI work is logged in [`ai_log.md`](ai_log.md); reviewer briefs are in [`prompts/`](prompts/).

Earlier versions: tag `v3-closed` (v3, archived on this branch in `docs/archive/v3/`), branch `v2-junior-to-senior-ai` (v2), `archive/v1-guided-junior` (v1).

## Repository map

| Path | What | Phase |
|---|---|---|
| [`docs/project/plan.md`](docs/project/plan.md) | Project plan: scope, roles, gates, analysis outline, change control, fallbacks | All |
| [`docs/project/working_rules.md`](docs/project/working_rules.md) | Roles, gates, material vs routine, disputes, rules of engagement | All |
| [`docs/project/standards.md`](docs/project/standards.md) | Writing, attribution and code standards | All |
| [`docs/project/setup.md`](docs/project/setup.md) | Machine and database setup | All |
| [`docs/project/v3_closing_note.md`](docs/project/v3_closing_note.md) | Why the previous version was closed | — |
| [`docs/project/gate_records/change_register.md`](docs/project/gate_records/change_register.md) | Changes and out-of-scope items | All |
| [`docs/2_prepare/data_notes.md`](docs/2_prepare/data_notes.md), [`raw_checks_results.md`](docs/2_prepare/raw_checks_results.md) | Source and load record (reused) | Prepare |
| [`prompts/reviewer_lily.md`](prompts/reviewer_lily.md), [`reviewer_execs.md`](prompts/reviewer_execs.md) | GPT reviewer briefs | All |
| `scripts/00`–`03`, `db.py`, `run_sql.py`; `sql/00`–`03`, `sql/checks/` | Database setup, load and cleaning (reused, not re-run) | Prepare · Process |
| `docs/archive/` | Earlier versions; `docs/archive/v3/` is off-limits until the G3 replication check | — |
| [`ai_log.md`](ai_log.md) | AI usage log | All |

Every new file is added here in the same change.
