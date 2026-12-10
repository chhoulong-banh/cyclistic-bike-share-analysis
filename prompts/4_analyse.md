**Status: In use (2026-12-10)** · Stage 4 Analyse · plan §10

# 4 Analyse — prompt templates

How the analyst used an AI assistant in the Analyse stage, in the course's **TCREI** format (Task, Context, References, Evaluate, Iterate). Generalised with `<placeholders>`; no chat transcripts. Simulation set-up is in [`roleplay_setup.md`](roleplay_setup.md).

*Attribution: written by the Senior Data Analyst (Claude). Templates are generalised, not transcripts.*

## 1. Write a decision rule for a new question before any query
**Used for:** ANALYSE-01 (days and times) in the [stage record](../docs/project/stage_records/4_analyse.md) · [ai_log](../ai_log.md) rows 57–59
```
Task: Propose definitions and one decision rule for <new question> in the form "if X -> Y", with a
business reason for every threshold. It must work for every group the earlier rules could select.
Context: the frozen rules (<brief sections>); the stakeholder's exact request (<package reply>);
what the team has already seen of this data (disclosure).
References: plan rule 8 (rules before queries; disclose data seen); brief's existing rules for style.
Evaluate: can the rule fail for each possible group (no outcome fixed by the group's own definition)?
Does every share name its denominator? Does silence count as agreement anywhere?
```
**Evaluate:** QA note 1 found the rule partly restated the target group's definition, a missing denominator and a default by silence; the analyst found QA's slot count wrong (25, not about 15).
**Iterate:** scale any threshold to the options the group can actually take; check the checker's numbers against the definition too.

## 2. Apply a frozen rule in a read-only script, with a second-method check
**Used for:** `scripts/11_who.sql` … `scripts/14_days_times.sql` · ai_log rows 60–62
```
Task: Write one SELECT-only script that applies <rule> exactly as frozen: the share or ratio, the
threshold, close-call checks, the stability year, and a comparison group shown beside it, not used.
Context: <view and columns, with their coding>; the target group from <earlier output>.
References: <brief appendix>; plan §8 script header; plan rules 12 (alternatives) and 14 (grain).
Evaluate: does each query state its grain and expected value? Is the flag recomputed a second way
(e.g. from raw timestamps)? Do the parts add up to the totals of the previous stage?
```
**Evaluate:** every total reconciled with Process; one share traced by hand per run; the SQL pick matched the pick read by hand.
**Iterate:** check the runner's display limits before trusting a long table (a 100-row result was cut at 50); print one row per unit instead.

## 3. Write results from outputs without re-reading a frozen outcome
**Used for:** `docs/4_analyse/results.md` · ai_log rows 63–65
```
Task: Write the results: each rule's outcome in the rule's own words, the comparison with
<comparison group>, close calls, surprises, limits ranked by effect, and draft recommendations.
Every figure cites <export, query>; derived figures show their parts.
Context: <exports>; the frozen and accepted rules, word for word.
References: plan step 4.3, rule 14 (wording check), case Analyze questions.
Evaluate: for each rule, is the stated outcome word-for-word the rule's outcome? Is each figure
compared with a cutoff the same figure the cutoff was defined on? Do generalisations ("weekday",
"only", "each") match the output line?
```
**Evaluate:** QA and the stakeholder caught a re-worded outcome ("starting rota"), a generalisation over an unpicked day, an overclaim about the stakeholder's belief, and the same denominator mix-up twice.
**Iterate:** after seeing a result, never soften or strengthen a frozen outcome; when a number with a new denominator is added, re-read every sentence that compares it with a threshold.

## 4. Put a surprising finding to the stakeholder as a decision, not a rule change
**Used for:** ANALYSE-02 decisions A and B · ai_log row 63
```
Task: State the surprise plainly, keep the rule's answer, and offer the stakeholder one decision
that addresses it within the agreed design (<test design option>), with its trade-off.
Context: <finding and its evidence>; the stakeholder's stated preference (<earlier reply>).
References: plan §6 (material issues go to the reviewer); §5.2 (who decides).
Evaluate: does the package avoid changing a frozen rule? Is the decision answerable in one line?
```
**Evaluate:** the stakeholder decided both questions in one reply (member-busy corners in the test pool; summer).
**Iterate:** describe what each option costs the test (e.g. a spring baseline in winter) before asking.
