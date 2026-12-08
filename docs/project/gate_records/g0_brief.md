# Gate record — G0 Brief (Ask · Prepare · Process)

| Item | Value |
|---|---|
| Opened | 2026-12-08 |
| State | **Passed 2026-12-08**: accepted by simulated Lily (GPT), round 2. Scope and thresholds frozen |
| Round | 2 of 2 (round 1 REVISE, round 2 ACCEPT) |

## Package contents
- `docs/1_ask/stakeholder_brief.md`
- `docs/2_prepare/data_source.md`
- `docs/3_process/cleaning_audit.md`
- `scripts/04_g0_readonly_check.sql` → `exports/04_g0_readonly_check.txt`

## Routine fixes made by the analyst team
1. Check script placed in `scripts/` as plan §2A says (earlier checks live in `sql/checks/`); runs with `scripts/run_sql.py` unchanged.
2. Credit wording fixed for this run (Lyft Bikes and Scooters, LLC; City of Chicago) so gap G1 has no effect on new deliverables.
3. Earlier-run labels in `data_notes.md` (hypothesis codes, "Level" tables) not carried into the new records; `data_notes.md` itself left unchanged as source material.

## Material items for the gate
1. **Check passed** 2026-12-08: all recorded counts and rule effects reproduced. New finding: about 32% of 2025 casual trips cannot take the round-trip test (no station at one end); the everyday share will be reported both ways.
2. **Everyday-style is a proxy** (weekday, 06:00–19:59, ≤ 30 min, not a round trip). Validation handed to Lily's team.
3. **Cleaning removed casual trips at twice the member rate** (5.7% vs 2.7%). Bounded effect on the Who share; handled with a ±3-point close-call band.
4. **Where coverage:** casual start-station coverage ≈ 80% (2025), above the 60% rule; casual e-bike share rose 52% → 65% between years, so stability uses ranks.
5. **Rider-type label unconfirmed** by the publisher (G2): figures are of trips labelled casual.

## Review package (paste into GPT after the reviewer brief)
See the owner's chat for the paste-ready text; stored below once sent.

## Reviewer reply — round 1 (pasted unedited by the owner, 2026-12-08 17:44)
Verdict: REVISE. Questions and useful-answer criteria accepted; 30% cutoff accepted as a business rule; top-10 stable stations accepted.
Must-fix: (1) When: a 5-point summer-share gap does not show a spring opportunity; (2) Who: how trips with missing stations are classified; (3) rationale: weekly repeat riding unproven; (4) Where: area fallback needs its own coverage evidence; (5) cleaning sensitivity: support the 3–4 point bound and make the close-call rule cover it.
Nice-to-have: replace [DATE] placeholders.

## Response to round 1
| # | Fix | Type |
|---|---|---|
| 1 | When rule replaced: spring if the target group's Mar–May trips ≥ 50% of its Jun–Aug trips; 2024 disagreement = close call. **Disclosed:** the Q1 check output showed overall casual monthly counts before this threshold was set | Material: decision rule |
| 2 | Round-trip test removed from the definition; every trip classified on day, hour and length only; round trips used only as a sensitivity check | Material: definition |
| 3 | Weekly-repeat claim removed; reason restated as fit with the membership use pattern, not evidence of repeat riders | Material: wording of a stated reason |
| 4 | Area fallback given its own test (≥ 95% start coordinates; ~1 km grid); otherwise Where reported as not answerable at that level | Material: decision rule |
| 5 | Cleaning band defined as a worst-case bound (C2, C3, C8 only), computed for 2025 before the share; band = max(bound, 3 points) | Material: decision rule |
| NTH | Dates filled: check recorded as 2026-12-08 in both records | Routine |

## Reviewer reply — round 2 (pasted unedited by the owner, 2026-12-08 17:46)
Verdict: ACCEPT. The full revised brief supports an actionable G1 analysis and resolves the round-1 must-fix items. Scope and thresholds frozen for G0.
Must-fix: none.
Nice-to-have: distinguish the effect of restricting the round-trip sensitivity to trips with both stations from the effect of reclassifying round trips (change register #3).
Line to the campaign team: identify one trip-defined casual audience, choose spring or summer based on its activity, and recommend stable locations with coverage and close calls clearly stated.

## Outcome
G0 passed 2026-12-08 in 2 rounds, within the 1-session timebox. Frozen: `docs/1_ask/stakeholder_brief.md` (round-2 text). G1 timebox (2 sessions) and the stop rule (G1 within 3 sessions) start now.

## Owner notes
*(2–3 lines)*

## Routine (check run)
- Export saved as UTF-16 (PowerShell `>` redirect). Readable; next runs: `... | Out-File -Encoding utf8 exports/<name>.txt`.
