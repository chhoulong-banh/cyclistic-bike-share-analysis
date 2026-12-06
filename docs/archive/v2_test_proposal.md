# v2 test proposal (superseded)

*Moved here from `docs/4_analyse/analysis_results.md` §5 on 2026-12-06. Superseded by outcome (b) in [`decision_support.md`](../6_act/decision_support.md). Kept unchanged as a record.*

## 5. [Historical v2] Level 3 — How Moreno could test it [A]

> **Historical v2 test proposal — superseded as the current decision basis.** It made choices that belong to Moreno (timing, station split, offer, channel) and assumed station control. It is not a current recommendation. Current decision: [`v3_decision_support.md`](../6_act/decision_support.md).

Everything in this section is a **proposal to Moreno**: design choices and assumptions, not results. She decides whether, when and how to run it. No new numbers: every figure is from §1–§4.

### 5.1 What the test must answer
*Does a conversion offer turn more casual riders into annual members than no offer?* §4 shows **where** member-like casual riding happens. It cannot show who would **buy** — that is why a test is needed.

### 5.2 Step 1 — one question before anything else
Ask the product team: **can the app message riders by time of day, and link trips to accounts (internally, anonymised)?** It costs one question, and the answer decides whether a later app test (§5.4) is possible at all. It does not delay Test 1.

### 5.3 Test 1 — stations first
**Why stations first:** Cyclistic controls its stations, so this test can start now without waiting on any other capability. [A] A physical presence where riders already ride may also build loyalty better than a digital message — a belief this test helps check, not a finding.

| Element | Proposal [A] | Why |
|---|---|---|
| **Unit** | Stations, not riders | Trip data has no rider IDs, so riders can't be randomised; stations can |
| **Where** | The 22 member-heavy stations — they reach 226,128 casual trips (11.8%; §4.2) | The top-ranked pieces (Station-only, Core) share this channel |
| **Groups** | Stations split into **matched pairs** (similar casual volume, same area); one of each pair chosen at random for the offer | Only 22 stations, so pairing reduces luck in the split; area matching keeps West Loop / River North and Hyde Park balanced (§2.5) |
| **Offer** | Signage + in-app message at treatment stations (channel [A], §4.1) | The channel the scoring assumed |
| **Timing** | Within **Jun–Aug** | 47.5% of casual trips happen then (§1) |
| **Periods** | A pre-period with no offer, then the offer period of the same length, compared as **difference-in-differences** | Removes seasonal trends that hit both groups |
| **Spillover** | Pairs far enough apart that riders are unlikely to pass both | A control station that sees the offer weakens the test |

### 5.4 Test 2 — app, later and only if Step 1 says yes
If the app can message by time of day and link trips to accounts, the **Time-only** piece (21.1%, the biggest; §4.2 point 3) becomes reachable, and riders can be randomised at account level — a stronger test than 22 stations. Run it in a **later period**, never at the same time as Test 1.
**Never run both at once on the same riders:** a rider who sees the sign *and* gets the app message can't be credited to either offer, and splitting 22 stations into four groups leaves too few to trust. The two tests answer different questions — *does place work?* and *does timing work?* — so run them one after the other.

### 5.5 Success metric — fixed before launch
- **Primary:** new annual memberships from casual riders whose recent trips started at treatment stations, compared with control stations. **This needs Cyclistic's account data (§5.6); the trip data can't measure it.**
- **Guardrail:** casual trips at treatment stations must not fall by more than an agreed amount relative to controls — pushing conversion could put off riders who don't want to commit.
- **Decision rule:** the minimum lift worth paying for, the guardrail limit, and the test length needed to detect them are **set by Moreno with finance before launch** — they depend on today's conversion rate and the value of a member, which this analysis doesn't have. They are not changed after results are seen (same rule as the hypotheses).

### 5.6 Data Cyclistic needs (this analysis doesn't have it)
| Data | Why it's needed | Unlocks |
|---|---|---|
| Casual-to-member conversion events, with date | No primary metric without it | Both tests |
| Link between trips and accounts (internal, anonymised) | Trips → riders: is 11.8% of trips many riders or a few frequent ones? | Size in riders, not trips |
| App messaging by time and place | Decides whether Time-only is reachable | Test 2; may change the ranking |
| Records of who saw the offer | Shows who was actually exposed | Cleaner effect estimate |
| Current conversion rate and member value (finance) | Sets the minimum lift and test length | §5.5 decision rule |

### 5.7 Limits
- Test 1 measures conversions **near** the offer, not caused by seeing it; without exposure records the effect will look smaller than it is.
- 22 stations make a small test. If pairs can't be matched well, the result may be inconclusive — report that rather than stretch it.
- Trips, not riders, until the account link exists.
