**Status: In use (2026-12-09)** · Stage 1 Ask · plan §10

# 1 Ask — prompt templates

How the analyst used an AI assistant to prepare the Ask stage: understanding the request, asking the right questions, turning the stakeholder's words into rules that can be tested, and checking the brief before sending it. Generalised with `<placeholders>`; no chat transcripts. How the simulation itself is run (stakeholder role, relay, QA session) is in [`roleplay_setup.md`](roleplay_setup.md).

*Attribution: written by the Senior Data Analyst (Claude). Templates are generalised, not transcripts.*

## 1. Understand what the stakeholder actually needs to decide
**Used for:** reading `ASK-01` before writing questions · [stage record](../docs/project/stage_records/1_ask.md)
```
My stakeholder, <role>, sent this request: "<request>".
Before I reply, help me separate:
1. The decision they must make, and by when.
2. What they believe already (to test, not to assume).
3. What they asked for that my data can answer, and what it can't (<dataset, grain, what's missing>).
4. Anything in the request that is really someone else's job.
Don't propose an analysis yet.
```
**What to check:** the decision is stated as theirs, not mine; their belief is listed as something to test; limits of the data are named before any promise is made.

## 2. Find the questions that decide the rules
**Used for:** the seven questions in `ASK-02`
```
I have to fix my decision rules before I look at any data, so the analysis can't be bent to fit
the results. For <decision> with <dataset>, list what I need to know from <stakeholder> to set
each rule: who the audience is (and who to exclude), how big a group must be to matter, which
timing is realistic, how many locations can be covered, which channels exist, what test could
actually run, how success would be counted, and who reads the result.
For each, write one plain question and say which rule it decides. 5–7 questions, no jargon.
```
**What to check:** each question maps to exactly one rule; none asks the stakeholder for a method or a number they can't judge; "I don't know" would still be a usable answer.

## 3. Turn the stakeholder's words into a measurable definition
**Used for:** the everyday-style trip definition, brief §2
```
<Stakeholder> describes the audience as "<their words>". My data has <fields>, no <missing fields>.
Propose a definition I can measure, with a one-line reason for each limit (e.g. hours, duration).
Then tell me: what does this definition wrongly include or exclude, which fields are often
missing (<known gaps>) and would make it inconsistent, and how I should handle them.
Mark clearly which parts are their words and which are my proposal.
```
**What to check:** their words and my proposal are kept apart; any test that depends on an often-missing field is moved to a sensitivity check rather than the definition.

## 4. Set thresholds with a business reason, before the data
**Used for:** the Who / When / Where rules, brief §3
```
For each question (<who / when / where>), propose a decision rule as "if X, the recommendation
becomes Y", with the threshold and a business reason a marketing director would accept.
Constraints from the stakeholder: <their answers>. Say what would count as a close call and how
to report it. Flag any threshold I could be choosing because I've seen <data> already.
```
**What to check:** every threshold has a reason that isn't "the data showed"; prior exposure to the data is disclosed; close calls have a defined outcome.

## 5. Design a test that can show the campaign worked
**Used for:** brief §4 and appendix A6
```
<Stakeholder> wants to judge success as <their words>. They prefer <test shape>. Propose a test
design: how places are assigned, who counts as eligible, the time window, the success measure,
and how to separate the campaign's effect from differences that existed before. Then list the
tracking the company would need, and say why simpler options (e.g. promo codes alone) wouldn't
show cause.
```
**What to check:** a comparison group, an eligible population and a time window are all defined; baseline differences are handled; every tracking need is marked unknown until confirmed.

## 6. Pressure-test the brief before it goes out
**Used for:** self-review before QA (QA itself: [`roleplay_setup.md`](roleplay_setup.md))
```
Read this brief as a sceptical peer: <brief>. Find: anything attributed to the stakeholder that
they didn't say; assumptions written as facts; rules that two people could apply differently;
anything a director couldn't act on; anything longer than it needs to be. List problems only,
ranked by how much they could mislead the reader.
```
**What to check:** each problem is fixed or answered before the brief reaches the stakeholder.
