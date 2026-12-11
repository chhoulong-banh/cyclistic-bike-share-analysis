**Final** · December 2026 · accepted by the marketing director

> **In plain words:** target casual riders who already ride like members (short weekday daytime trips), launch in summer, and test the campaign fairly: pair similar locations, pick one of each pair at random, and compare how many people buy memberships. The test tells us if the campaign works, does nothing, or does harm. Leadership approved developing it; spending comes after a second approval. The tables below give the detail.

# Final recommendations and hand-offs

**Conclusion.** About 4 in 10 casual trips (43.74% in 2025; 42.73% in 2024) already follow the member trip pattern: short, weekday, daytime. Those riders are the first target. Launch a **summer** test at **lakefront/visitor and member-busy corners**, with corners paired and the campaign corner drawn at random, and estimate the extra memberships the campaign causes. The test estimates the effect of the **combined** campaign (this audience, this season, these corners); it does not separately prove that each choice is the best one. Leadership approved developing this test (**Decision A**); launching and spending need a second approval (**Decision B**).

All figures trace to `docs/4_analyse/results.md` and `exports/`. Tags: [E] evidence · [A] assumption · [U] unknown.

## 1. The three recommendations

| | 1. Who | 2. When | 3. Where |
|---|---|---|---|
| **Recommendation** | Target riders making **everyday-style** casual trips (weekday, starting 06:00–19:59, 30 minutes or less) | **Launch in summer** (June–August) | Shortlist the **10 busiest stable corners** for these trips; draw test corners at random from a pool that **adds member-busy corners** |
| **Usage difference behind it** | 43.74% of 2025 casual trips (threshold 30%, agreed in advance; set by a team that had seen earlier figures; brief §5); the same pattern covers 63.34% of member trips [E] | Everyday-style casual trips in spring were 0.46 of summer's in 2025 (167,988 vs 364,912), below the 0.50 bar; members 0.62 [E] | Navy Pier 30,889 trips … Dusable Harbor 8,776; all 10 also in the 2024 top 20; 7 are lakefront or visitor sites [E] |
| **Test design** | Campaign corners vs paired comparison corners, same period; the campaign corner in each pair drawn at random (brief A6–A7) | Run June–August; baseline = the weeks before launch | Pool: shortlist plus member-busy corners (e.g. Kingsbury St & Kinzie St, Canal St & Madison St); merged corners never split between groups |
| **Success metric** | **Estimated campaign effect (governs the decision):** the mean, over pairs, of each pair's difference-in-differences in conversion rate (casual riders who buy a membership ÷ eligible casual riders; campaign minus comparison corner; measurement period minus baseline). The pooled campaign-vs-comparison difference is reported alongside, not used to decide | Same metric, for the summer test | Same metric; compare visitor-site and member-busy corners only if conversions are numerous enough to tell them apart |
| **Limit** | A trip pattern, not a type of person; no rider ID, so trips are not riders | Close call: 2024 was 0.5003 and would have said spring; the rules don't measure random variation | About 3 in 10 e-bike trips have no station (69.63% of casual e-bike trips have a start station, 15 B2; 79.82% of 2025 everyday-style trips), so corner results lean toward classic-bike riding |
| **Data Cyclistic needs** | A rider ID linking casual trips to a later membership purchase | Membership purchase dates by rider | Exposure proxy: each rider's first trip at a campaign corner after launch (A6) |

**Timing on site.** The five busiest stable weekday slots together hold 34.54% of everyday-style casual visits (summer 2025, the 10 corners) (starts and ends), averaged equally across corners, below the 40% planning cutoff; so hours are left to the campaign team. Starting point: Mon, Wed, Thu, Fri 15:00–18:00 and Fri 12:00–15:00.

## 2. Alternatives considered (pros and cons)

| Option | Pros | Cons | Decision |
|---|---|---|---|
| **A. Paired random test (chosen)** | Measures the campaign's own effect; honest comparison | Some busy corners are held back from the campaign | Chosen by the marketing director |
| B. Campaign at all 10 shortlisted corners; comparison at quieter corners (the other design offered) | Most exposure at the busiest corners | Comparison corners differ by design (quieter), so the effect is less comparable and harder to separate from corner differences | Not chosen by the marketing director |
| C. Target leisure-style casual riders | Larger, weekend-heavy group | Their trips look least like members'; lower expected conversion [A] | Not recommended now; a later test |
| D. Launch in spring | Earlier start; 2024 favoured it | 2025, the deciding year, says summer | Rejected under the agreed rule |

## 3. Next steps (who, what, when)

| # | What | Who | When |
|---|---|---|---|
| 1 | Tracking that links a rider's casual trips, campaign exposure and membership purchase | Lily, with Cyclistic's data owners | Before Decision B |
| 2 | Approval from the owner of rider data; analysts receive group totals only | Lily | Before Decision B |
| 3 | Priced staffing and signage plan, spending cap, number of campaign corners. Planning estimate [A]: about 15 staffed hours per corner per week (5 corners ≈ 75 hours a week); the count itself comes from item 3a | Lily, campaign team | Before Decision B |
| 3a | **Test size.** First, Lily sets the **smallest effect worth acting on** (in conversion-rate points). Then the analyst team estimates how many pairs give an 80% chance [A] that the randomisation test is significant (two-sided, 5% level) if the true effect equals the smallest effect worth acting on, using pre-launch conversion levels and pair-to-pair variation from Cyclistic's systems [A]. Method: a **randomisation test** that matches the design (within each pair, the campaign corner could have been either one, so n pairs give 2^n equally likely assignments). Under this test the smallest possible two-sided p-value is 2 ÷ 2^n: 0.0625 for 5 pairs, 0.03125 for 6, so **at least 6 pairs** are needed to reach the 5% level at all; more are usually needed to detect a small effect. The corner count in item 3 comes from this estimate. | Lily (smallest effect), analyst team (sizing) | Before Decision B |
| 4 | Pairing method: pair formation and order, ties, unmatched corners, pool size, area and minimum distance, pre-launch window; assignment recorded before launch (change register #3) | Analyst team | Before launch |
| 5 | **Uncertainty and decision rule, aligned with the metric and sizing.** Estimate: the success metric above (mean of pair-level difference-in-differences). Each rider is assigned to the pair of the corner where most of their pre-period trips were; even splits are excluded and counted. Significance: the randomisation test from item 3a on the same estimate (the mean of pair-level differences-in-differences), two-sided, 5% level. Interval: 95% confidence interval for that estimate, t value with (pairs - 1) degrees of freedom [A], for reporting; if the interval and the test disagree, the test governs. Decision: the campaign is **working** if the test is significant and the estimate is positive; **harmful** if the test is significant and the estimate is negative; **inconclusive** if the test is not significant. It is **worth scaling** if it is working and the estimate is at least the smallest effect worth acting on. The sizing in item 3a is for "working"; at a true effect exactly equal to the smallest effect worth acting on, "worth scaling" is reached only about half the time (an approximation that assumes a roughly symmetric estimate, not a guarantee for every number of pairs). | Analyst team, agreed with Lily | Rule fixed before launch |
| 6 | Re-run days and times on the corners actually drawn | Analyst team | After the draw |
| 7 | Decision B: authorise launch and spend | Executives | When items 1–3 are ready |

## 4. Additional data that would expand the findings
- **Rider-level history** (anonymised ID): turns trip shares into rider counts and lets the target be defined by how often someone rides.
- **Pass type** within "casual" (single ride vs day pass) [U]: may help distinguish one-off from repeat casual use [U].
- **Weather and events**: separates them from the seasonal pattern.
- **Newer months**: 2025 is up to 11 months older than the newest published data.

## 5. Data life cycle: archive and destroy (change register #8; owner decides)
Proposal [A]: keep the repository (scripts, records, aggregate outputs); keep the original files until the project is published, then rely on the publisher's archive; delete the scratch DuckDB file; drop or export the project's database objects (`raw`, `ref`, `clean`, `analysis`) and decide on older tables before the Azure free offer ends [U: date not recorded].
