# v3 Phase 1 — Audit of v2

> Attribution correction (2026-12-06): Claude drafted the analyst work. Codex drafted the Lily Moreno/executive roleplay responses in the review conversation; the owner supplied direction and relayed analyst updates. Earlier references to owner-authored challenges must be read with this correction. Simulated approval messages are not independent evidence of owner review or business authorisation. The owner explicitly authorised committing this checkpoint; Phase 2 remains pending. See [review handoff](../project/working_rules.md).

Status: **Closed 2026-12-06 by the owner (as Lily Moreno), with the limitations in §5.** Keep / rework / drop direction approved 2026-12-06.
Hats: Junior + QA + Senior (Claude) · Method: existing files and outputs only; nothing reloaded, recleaned or re-run.
Verification wording: **"traced to saved output"** = matched to a saved query/export and run date, not independently recomputed. Agreement between two documents is **consistency evidence**, not an independent check.

## 1. Six-step working structure (accepted 2026-12-06)
v3 phases are approval gates; the six steps remain the analysis process. Phase 0 → Ask · Phase 1 → audits Prepare, Process, Analyse, Share · Phase 2 → Analyse (only if a gap justifies it) · Phase 3 → Analyse → Act · Phase 4 → Share · Phase 5 → Share / Act verification.

| Step | Purpose | v2 evidence reused | v3 reviewed / changed | Unresolved → gate | Status |
|---|---|---|---|---|---|
| **Ask** | Business task, stakeholders, success criteria, scope, limits | `project_charter.md` — H1–H3 thresholds approved 2026-11-30; the H1 window used was set 2026-12-02 **after** the hour profile was seen (literal window reported beside it) | [Decision brief](../1_ask/decision_brief.md) (2026-12-05) + [Ask addendum](../1_ask/decision_brief.md) (2026-12-06): task, analysis success criteria, hypothesis history | None open | v2-done · **v3 complete (approved)** |
| **Prepare** | Provenance, licence, ROCCC, suitability | `data_notes.md` §1–8, raw checks R1–R10, load reconciliation (11,413,562 rows) | Traced; publisher pages checked read-only (§4) | Three source-documentation gaps (§4) — recorded as **limitations**; implications stated in §5 | v2-done · v3-audited · gaps open as limitations |
| **Process** | Cleaning decisions and QA | `data_notes.md` §9–11: C1–C8 counted, exact reconciliation overall and per rider type, post-clean checks, station decisions as reference data | Traced, nothing re-run. Kept, including the stated bias (cleaning removed 5.7% of casual vs 2.7% of member trips) | Cleaning applies its specified exclusions; it does not resolve the publisher's own processing history (§4 G3) | v2-done · v3-audited · **Keep** |
| **Analyse** | Describe differences; evidence for the v3 decision | Level 1 (`sql/04`), Level 2 + 2024 check (`sql/05`, `exports/l2_scorecard.csv`), Level 3 sizes and reach (`sql/06`, exports) | Labels corrected (§2); Level 3 ranking dropped; one figure withdrawn (§3) | v3 analysis against the brief → **Phase 2** (questions first), **Phase 3** | v2-done · **Rework** (labels) · v3 analysis **not done** |
| **Share** | One message per audience | Dashboard (2 pages), report (.md/.docx), deck, README | Dashboard inspected read-only (§3): **inspected values matched saved outputs; underlying filters and calculations were not verified**. Report, deck, README contain claims beyond evidence (§2) | Rebuild → **Phase 4**; verify → **Phase 5** | v2-done · v3-audited · **Rework** |
| **Act** | Decision support for a simulated decision | v2 §5 test plan — dropped as a recommendation; its data-needs list reused as input | — | Simulated decision (a)/(b)/(c) + proposed evaluation approach → **Phase 3**; defend → **Phase 5**. Real implementation and measured outcomes are **outside this project** | **Not done** |

## 2. Keep / rework / drop
| Item | Verdict | Reason |
|---|---|---|
| Raw checks, load, reconciliation | Keep | Reconciles per file; independent row counts (DuckDB vs loader) |
| Cleaning C1–C8 | Keep | Every removal counted; casual/member removal asymmetry stated with casual metrics |
| `member_casual` | Limitation (unresolved) | QA shows two valid values, no nulls — not the publisher's definition (§4 G2) |
| Station keys, spelling variants | Keep | Documented; no effect on the H2 set |
| Level 1 metrics (62.8% weekday, 47.5% Jun–Aug, 65.1% e-bike) | Keep | Traced to `sql/04` (M3, M4, M6) |
| 11.0% at 5 pm | Rework (label) | = share of **casual weekday trips** starting 17:00–17:59 (M5) |
| H1 windows | Keep both | Decided window chosen after the hour profile; valid only beside the literal window |
| H2 set and 11.8% (226,128) | Keep | Distinct trips starting or ending at the set; set = 50 busiest by all trips with member share ≥ 70% |
| "Top-10 stations" | Rework (label) | Top 10 **within the 22 member-heavy stations** by casual station touches; top casual stations overall are lakefront/tourist |
| Station counts (unit) | Rework (label) | `clean.l2_station_stats` counts a trip at its start and at its end station, a same-station round trip once → **station touches**. Summable as touches, never as distinct trips; not called "visits" |
| "≈56% of 245,747 casual station visits" | **Withdrawn** 2026-12-06 | No saved source; not recomputed; no decision depends on it |
| Member-like 26.6–33.5% | Keep, relabel | Union of overlapping segments; range comes only from the window choice; trips, not intent |
| Segments S1–S4 | Keep | Built-in checks passed |
| 2024 stability table | Keep data, rework wording | Same six verdicts in two years ≠ "lasting". Covers H1–H3 verdicts and H2 set overlap (16 of 22); station ranks, hour peaks, e-bike share **not assessed** |
| Level 3 pieces, sizes, tourist share, reach (147,530 + 78,598 = 226,128) | Keep as description | Traced to `l3_scoring.csv`, `l3_station_reach.csv` |
| Level 3 channel scores, floors, ranking | Drop as decision basis | Numeric scores on assumed reachability ("Cyclistic owns the stations"); kept as v2 history |
| v2 §5 test plan | Drop as recommendation | Made Moreno's choices (timing, 11/22 split, offer, channel); data-needs list reused |
| Report, README, deck | Rework (Phase 4) | Claim locations below |
| `ai_log.md` | Rework | "Time saved/lost" blank in rows 1–34 → left as is, not reconstructed; v3 rows use "not recorded" |
| Charter hypotheses | Keep as history | See [Ask addendum](../1_ask/decision_brief.md) §3 |

**Claim locations (exact):**
| Claim | Where |
|---|---|
| Approve a test at 11 of 22 stations | Report: The Answer; §5 "Decision requested" · README: The Answer · Deck: slide 7 title |
| Cyclistic controls / runs the stations | Report §5 item 1 · Deck slide 4 footer, slide 6 item 1 · `analysis_results.md` §5.3 · `l3_scoring.csv` `channel_reason` |
| 2024 as lasting / repeating | "Lasting patterns": report §3 bullet 3; `analysis_results.md` §3 · "Held": README Answer; deck slide 11 · "Same pattern appeared": deck slide 2 |
| Summer campaign at the 22 stations | Deck slide 1 title, slide 6 item 2 · Report §5 item 2 |

## 3. Dashboard inspection (2026-12-06, read-only)
**Limits:** published view only (embed render); workbook, filters and calculated fields not visible; 6 marks sampled via tooltips; charts read from screenshots. Nothing edited or republished.
- **Page 1:** title "63%" (= 62.8 rounded); casual weekday 5 pm 11.0% (axis "% of weekday trips", tooltip "Share within day type"); Saturday 20.6%; August 16.9% — match saved outputs. Rework: tooltips show raw field names. No recommendation wording.
- **Page 2:** all 12 test-table values match `exports/l2_scorecard.csv`; "Any of these (wide)" 33.5%; Kingsbury St & Kinzie St 17,634; 22 stations. Rework: title "27–34% … when and where members ride" overstates (some segments are time-only; range comes from the window choice); window labels "7–9 & 16–18" are start hours while report §1 calls the narrow window "7–9 am"; station chart titled "Casual trips" counts station touches; trailing zeros dropped ("17", "35"). No recommendation wording.

## 4. Source-documentation gaps (publisher pages checked read-only, 2026-12-06)
**G1 — Licence attribution.** The current [Divvy Data License Agreement](https://divvybikes.com/data-license-agreement) names Lyft Bikes and Scooters, LLC ("Bikeshare") as licensor and the City of Chicago as data owner; it does not mention Motivate International. The final report's appendix attributes the licence to Motivate International Inc.; `data_notes.md` and both dashboard footnotes name Lyft Bikes and Scooters. The agreement permits including the data as source material in analyses, reports or studies published or distributed **for non-commercial purposes**, and prohibits stand-alone redistribution. **Unresolved:** whether an earlier agreement or attribution applied historically. No compliance conclusion is drawn from the absence of an attribution clause.

**G2 — Rider classification.** The [Divvy system data page](https://divvybikes.com/system-data) lists rider types Member, Single Ride and Day Pass; it does not map them to the files' `member_casual` values and does not say whether the label reflects the rider's status at trip time. **Unresolved:** the mapping and trip-time status. Mixed pass types would not invalidate the analysis; they limit interpretation. If classification differs from our understanding, the interpretation of where and when the intended target group rides could also change.

**G3 — Publisher processing.** The same page states that staff servicing trips and trips under 60 seconds were removed. The saved raw checks found 277,923 trips under 1 minute (R6) and depot/warehouse-named stations (5 excluded under C8). **Discrepancy recorded.** An outdated page or changed processing is one possible explanation, not an established or necessarily most likely one. Depot-like names do not prove the trips were staff activity, and removing those stations does not establish that all staff trips were removed. Existing cleaning applies its specified exclusions; it does not resolve the publisher's processing history.

## 5. What remains defensible with these limitations
- **Defensible:** counts and shares of valid 2025 bike trips by `member_casual` label, time and station (traced figures with units and denominators); the H1–H3 verdicts with their amendment history; the 2024 comparison for the measures it covers.
- **Qualified:** any statement about "casual riders" as a customer group — the label's meaning (G2) is unconfirmed; state it as "trips labelled casual". Staff or test activity may remain in the data (G3); its size is unknown.
- **Not supported:** unique riders, purchase intent, conversion propensity, compliance status of past attributions (G1), and any claim that 2025 patterns will hold in a future launch period.
- **Proposed for Phase 4 (needs approval):** correct the report's licence line to match current documentation while noting G1, and carry G2–G3 into the limits of every deliverable.
