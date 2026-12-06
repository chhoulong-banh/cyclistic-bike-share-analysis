# v3 Decision Support — Phase 3

Status: **Outcome (b) confirmed by the owner, 2026-12-06.** No campaign, location, channel or outreach is approved for implementation.
Steps: **Analyze → Act** · Hat: Senior analyst · Framework: [decision brief](v3_decision_brief.md), [Ask addendum](v3_ask_addendum.md), [Phase 1 audit](v3_phase1_audit.md)
Scope: existing evidence only; 2025 primary, 2024 for comparison as approved. **Station-level timing and seasonality: not assessed** (A2 deferred). All-system timing is never applied to particular stations.

## 1. Decision
**Outcome (b): gather prerequisites before selecting a pilot.**
- **Not (c):** traced findings support stated targeting choices (two place shortlists; all-system timing patterns).
- **Not (a):** (a) requires that no missing input could change which opportunity is selected. Several could: station access could void or narrow the place options; messaging capability could make the timing option deliverable or not; costs and economics could favour any option.

## 2. Candidate opportunities (unranked)
Each is a proxy for where or when trips labelled casual occur. None is evidence of conversion potential.

| | Opportunity | Supported by | Limits |
|---|---|---|---|
| **O1** | **Member-heavy places** — shortlist: 16 stations selected in both years (§5); 6 more selected in 2025 only | Rule: among the 50 busiest stations, member share of touches ≥ 70%. **All 22** stations selected in 2025 are touched by 226,128 distinct 2025 casual trips (11.8% of casual trips). **The 16-station shortlist's distinct-trip coverage has not been calculated.** | Counts are station touches (not summable into trips); set membership depends on the rule's thresholds (no sensitivity analysis performed); casual touches fell at 20 of the 22 stations and rose at 2 |
| **O2** | **Busiest-casual places** — shortlist: 9 stations selected in both years (§5); Navy Pier selected in 2025 only | Rule: top 10 stations by casual touches. 2025 casual touches 19,182–53,521 per station; member share 20.5–41.4% | Volume proxy, not rider identity. No distinct-trip total for this set. Eight matched stations declined 5.1–20.2%; Streeter Dr & Grand Ave's same-name touches declined 54.2% — whether this reflects comparable physical-station activity is unresolved. Navy Pier has no exact-name 2024 match |
| **O3** | **All-system timing** (no place) | Weekday rush hours: 25.4% of casual trips (start hours 7–9, 16–18) and 17.3% (7–8, 16–17); weekdays 62.8%; Jun–Aug 47.5%. H1 and H3 verdicts the same in 2024 and 2025 | All-system only; delivery without a place depends on unconfirmed capabilities |
| — | Place × time (aggregate only) | Of the 226,128 trips touching all 22 member-heavy stations, 78,598 fall in the wide rush window (78,598 / 226,128 = 34.8%) | Aggregate for the 22; not assessed per station or for either shortlist |

The two place sets share no stations in 2024 or 2025. Selection in both years is **persistence of selection, not stable activity**: counts at these stations changed.

## 3. Critical unknowns (unresolved; functions hypothetical, not consulted)
| Unknown | Would be held by | Could change the choice by |
|---|---|---|
| Membership records, baseline conversion, outcomes observable by area or time | Membership / Data | Without them, no option can be evaluated |
| Station access, rights, capacity, delivery at shortlisted stations | Operations | Voiding or narrowing O1 or O2 |
| Messaging: audience identification as the design requires, delivery capability, permission, how exposure would be recorded | Marketing / Product, Legal | Making O3 deliverable, or not |
| Costs and membership economics | Finance, Marketing | Favouring any option |
| Partner relationships near candidate places | Marketing / Partnerships | Opening a partnership route for O1 or O2 |
| `member_casual` mapping to Member / Single Ride / Day Pass (G2) | Publisher / Data | Changing who "casual" describes |
| Comparability of Streeter Dr & Grand Ave and Navy Pier across years | Operations / Data | Changing the O2 shortlist |

## 4. Recommendation and next checks
**Analyst recommendation (labelled; the owner decides): carry O1, O2 and O3 forward unranked and gather prerequisites first.** Do not choose between them on volume or member-likeness; trip data cannot show which converts.

**Hypothetical prerequisite-check plan** (an order for planning, not actual outreach):
1. **Membership / Data** — can new memberships be observed, with a baseline, at the area or time level each option would need; confirm the `member_casual` mapping. First, because if it fails no option can be evaluated.
2. **Operations** — access and capacity at the 16 + 9 shortlisted stations; the Streeter Dr & Grand Ave / Navy Pier question.
3. **Marketing / Product / Legal** — for messaging: audience identification, delivery, permission, exposure records.
4. **Finance / Marketing** — cost inputs and membership economics.
5. **Partnerships** — any existing relationships near candidate places; none assumed.

**What would change this recommendation**
- Check 1 fails → advise against proposing any pilot until measurement exists.
- One deliverable option remaining after checks 1–3 would **not alone** justify (a): costs, economics and every other choice-changing prerequisite must also be addressed before (a) can be reconsidered.
- If Operations needs station-specific time windows for its checks → A2 becomes justified and returns for owner approval; it is not run otherwise.

## 5. Shortlists (exact names; source `exports/v3_a1_station_sets.csv`)
**O1 — member-heavy, selected in both years (16):** Kingsbury St & Kinzie St · Clark St & Elm St · Canal St & Madison St · State St & Chicago Ave · Clinton St & Madison St · Desplaines St & Kinzie St · Clinton St & Jackson Blvd · Clinton St & Washington Blvd · Daley Center Plaza · Broadway & Waveland Ave · Green St & Madison St · University Ave & 57th St · Canal St & Adams St · Clinton St & Lake St · Larrabee St & Kingsbury St · Ellis Ave & 60th St.
*2025 only (6):* Wells St & Elm St · Wells St & Huron St · Orleans St & Merchandise Mart Plaza · Clark St & Lake St · Kingsbury St & Erie St · Franklin St & Monroe St.

**O2 — busiest-casual, selected in both years (9):** DuSable Lake Shore Dr & Monroe St · Streeter Dr & Grand Ave · Michigan Ave & Oak St · DuSable Lake Shore Dr & North Blvd · Millennium Park · Theater on the Lake · Shedd Aquarium · Dusable Harbor · Michigan Ave & 8th St.
*2025 only (1):* Navy Pier.

## 6. Sources
| Figure | Source |
|---|---|
| 226,128; 11.8%; 78,598 | `exports/l3_station_reach.csv` |
| 25.4%, 17.3% | `exports/l2_scorecard.csv` (2025 rows 1–2) |
| 62.8%, 47.5% | `docs/analysis_results.md` §1 (M3, M4; `sql/04_analyse_l1.sql`) |
| Shortlists, set changes, touch counts, member shares, change % | `exports/v3_a1_station_sets.csv`, `exports/v3_a1_set_summary.csv` (`scripts/09_v3_a1_station_sets.py`, run by the owner 2026-12-06; console record partial) |

## 7. Attribution (outside the analytical body)
- **Claude (analyst team):** drafted the opportunities, unknowns, recommendation and check order; prepared and synthetically tested A1; interpreted its outputs.
- **Codex (AI-generated simulated stakeholder review):** challenged drafts — e.g. the 22-vs-16 coverage distinction, that one deliverable option would not alone justify (a), wording on selection persistence and Streeter. Not independent human review.
- **Owner (actual):** ran A1 (2026-12-06); confirmed outcome (b) and approved this file (2026-12-06). No implementation approved.
