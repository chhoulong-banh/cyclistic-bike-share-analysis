**Status: Approved by the owner, 2026-12-10** (in use from Share; plan §2.2, §4, §10; change register #10) · drafted by the QA Analyst (Claude, separate session) at the owner's request.

# QA checklist

**Use:** every QA note cites the check IDs below that it ran, and marks each "pass", "fail" or "not applicable". A check that wasn't run is listed as "not run", never left out.
**Basis:** informed by ISO/IEC 25012 (data quality characteristics) and ISO 19011 (audit principles), from general knowledge of those standards, not a reading of the current text. **Not certified, not an audit under either standard.**

## 1. Severity (plan §6)
| Level | Meaning | Effect on verdict |
|---|---|---|
| **Material** | Changes a number, a recommendation, a stated limit or what a reader would conclude | FIX FIRST; goes to the reviewer (Lily) if it changes what she accepted |
| **Routine** | Wording, tags, labels, formatting; no change in meaning | Fixed and listed in the stage record; no re-check needed |
| **Not blocking** | Improvement; no error | Listed; the analyst team decides |

## 2. Checks
| ID | Check | 25012 / 19011 | How |
|---|---|---|---|
| D1 | **Accuracy:** figures match their source line | Accuracy | Spot-check ≥ 5 figures per document, including every headline figure and every percentage |
| D2 | **Reconciliation:** totals add up across stages, in total and per rider type | Consistency | Recompute from the export; compare with the previous stage's totals |
| D3 | **Completeness:** counts of missing or excluded data are stated, with their effect | Completeness | Check each exclusion has a count and a "lean" statement |
| D4 | **Consistency of definitions:** each term means the same everywhere (brief, scripts, results) | Consistency | Compare the script's WHERE clauses with the brief's definitions |
| D5 | **Currentness:** data age stated against the newest available | Currentness | Check the limit is present in the document |
| D6 | **Credibility:** source, licence, publisher's statements | Credibility | Check against the data source record |
| D7 | **Precision:** rounding, grain and units don't change a result | Precision | Check rounding at thresholds; query grain stated (plan rule 14) |
| D8 | **Traceability:** every [E] cites an export and query; derived figures show their parts | Traceability | Check every tag in the document |
| D9 | **Rules as frozen:** each decision rule applied exactly as accepted; outcome stated in the rule's own words | — (project) | Compare the result text with the frozen rule, word by word, for the outcome |
| D10 | **Claims within the data:** no claim about people, causes or conversion that trip data can't show; superlatives and generalisations ("only", "all", "each", "mostly") match the output | Understandability | Read every sentence with such a word against its line |
| D11 | **Disclosure:** data seen before a rule was set is stated (plan rule 8) | — (project) | Compare with brief §5 |
| D12 | **Course and case items:** mapped and met (plan §3.0, rule 12) | — (project) | Compare with the stage's mapping table |
| A1 | **Evidence-based:** each finding cites the line it rests on | 19011: evidence-based | Self-check before sending |
| A2 | **Fair presentation:** each finding says why it matters; QA's own errors corrected openly | 19011: fair presentation | Self-check |
| A3 | **Risk-based:** findings ordered by effect on Lily's decisions | 19011: risk-based | Self-check |
| A4 | **Independence:** QA session hasn't built the work it checks; same-model limit stated | 19011: independence | Stated in each note |

## 3. QA of the QA
- **Owner spot check, once per stage (about 10 minutes):** the owner takes one QA finding and confirms it against the export, and records "confirmed" or "not confirmed" in the stage record.
- **Escaped defects:** any error found after QA passed the work is logged in the AI log with "escaped QA: yes", the check ID that should have caught it, and the fix to this checklist.
- **QA's own errors:** logged the same way (example: QA note 1 Analyse counted about 15 usable slots; correct is 25, caught by the analyst).

## 4. Note format
"QA note n: <stage>" · Read (files and sources) · Checked (check IDs) · Failed (where, what, why it matters, severity) · Not blocking · Verdict: PASS / FIX FIRST.
