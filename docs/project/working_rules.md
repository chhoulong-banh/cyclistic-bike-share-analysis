# Working Rules — roles, gates and rules of engagement

*In force from 2026-12-08 on this branch. Full plan: [`plan.md`](plan.md). Earlier rules are archived in `docs/archive/v3/project/working_rules.md`.*

> **Simulated case study.** Analysis and deliverables by an AI analyst team (Claude); business review by AI-simulated stakeholders (GPT, tool to be confirmed); data runs, tool work and publishing by the project owner.

## 1. Roles

| Role | Who | Owns | Does not |
|---|---|---|---|
| **Simulated Lily** (Director of Marketing) | GPT | Business direction; usefulness of deliverables; acceptance at gates | Prescribe implementation; review work in progress |
| **Simulated executives** | GPT (second persona) | Final business view at G2 | Same as above |
| **Analyst team** | Claude | Method, definitions, thresholds, standards, analysis, build, QA, routine fixes, limitation reporting | Change question, scope or decision rule after G0; reopen a passed gate; add unrequested work |
| **Owner** | Project owner | Manual execution (SQL and scripts on Azure, Tableau, git); carrying review packages; repository actions (commit, tag, publish); tie-break | Direct the analysis; approve files between gates |

## 2. Gates

G0 Brief (Ask, Prepare, Process) → G1 Evidence (Analyse, draft Act) → G2 Deliverables (Share) → G3 Ship (final Act). Entry, exit and timeboxes: [`plan.md`](plan.md) §4.

- Acceptance at G0–G2 is by **simulated Lily** (and the executives at G2). Record it as *"accepted by simulated Lily (GPT)"*, never "approved by Lily".
- At most **5 must-fix items** per review; at most **2 rounds** per gate. Anything else is nice-to-have and goes to the change register.
- A passed gate is not reopened, except by reopening G0 with Lily's acceptance.

## 3. Material vs routine

| Material — reported at the gate; the gate owner decides | Routine — the analyst team fixes it and lists it at the gate |
|---|---|
| Changes a number, the recommendation, a stated limit, or what a reader would conclude | Layout, clipping, typos, label consistency, formatting, broken links |

## 4. Disputes

| About | Decides |
|---|---|
| Business: right question, usefulness, emphasis | Simulated Lily |
| Method: definitions, statistics, what the data supports | Analyst team, with a one-line reason visible to Lily |
| Unresolved after round 2, or cannot be separated | Owner, once; recorded in the change register |

## 5. Rules of engagement

1. **Relay:** the analyst team prepares a ready-to-paste package for each review; the owner pastes the reviewer's reply back unedited.
2. **Repository actions** (commit, tag, push, publish) need the owner's explicit yes. Claude never pushes.
3. **Database:** existing tables are never altered or dropped. New objects go in schema `analysis`. Read-only checks use SELECT only.
4. **Numbers:** every recorded number comes from a saved script or query the owner ran, saved in `exports/`.
5. **Thresholds** are written with a business reason before any analysis query runs.
6. **Archive:** `docs/archive/v3/` is off-limits until the G3 replication check.
7. **Backups** before overwriting any file the owner may have edited.
8. **Change register:** anything not in the plan is logged in `gate_records/change_register.md` before anyone acts on it.
9. **Owner notes:** 2–3 lines from the owner in each gate record.
10. **AI record:** material AI work is logged in `ai_log.md` the same day, with *Who* and *Gate*.
