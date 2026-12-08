**Status: In use (2026-12-09)** · Stage 1 Ask · plan §10

# 1 Ask — prompt templates

How the analyst used an AI assistant to prepare the Ask stage, written from the analyst's point of view in the course's **TCREI** format: **T**ask, **C**ontext, **R**eferences, **E**valuate, **I**terate. Generalised with `<placeholders>`; no chat transcripts. How the simulation itself is run (stakeholder role, relay, QA session) is in [`roleplay_setup.md`](roleplay_setup.md).

*Attribution: written by the Senior Data Analyst (Claude). Templates are generalised, not transcripts.*

## 1. Understand what the stakeholder needs to decide
**Used for:** reading `ASK-01` · [stage record](../docs/project/stage_records/1_ask.md) · [ai_log](../ai_log.md) row 3
```
Task: Separate my stakeholder's request into (1) the decision and its deadline, (2) what they
already believe, (3) what my data can and can't answer, (4) anything that is someone else's job.
Don't propose an analysis yet.
Context: I'm a data analyst on <team>. <Stakeholder role> sent: "<request>". Data: <dataset,
grain, fields, what is missing>.
References: <case brief or project charter>.
Evaluate: is the decision stated as theirs, not mine? Is their belief listed as something to test?
```
**Evaluate:** the decision is the stakeholder's; their belief is a hypothesis, not a finding; data limits are named before anything is promised.
**Iterate:** if the answer jumps to methods, re-ask for the decision only.

## 2. Find the questions that decide the rules
**Used for:** the seven questions in `ASK-02` · ai_log row 3
```
Task: Write 5–7 clarifying questions, one per decision rule I must fix before seeing data
(audience and exclusions, minimum size, timing, locations, channels, a test that can run,
how success is counted, who reads the result). Say which rule each question decides.
Context: <decision>, <dataset>, <stakeholder's request>.
References: course guidance on SMART questions and fairness (avoid leading questions).
Evaluate: is any question leading, vague, or asking the stakeholder for a method?
```
**Evaluate:** each question maps to one rule; none suggests its own answer (in this project, an example of who to exclude leaned toward an answer: recorded in the course mapping).
**Iterate:** rewrite any question that offers an example answer as an open question.

## 3. Turn the stakeholder's words into a measurable definition
**Used for:** the everyday-style trip definition, brief §2
```
Task: Propose a measurable definition of "<their words>" with a one-line reason for each limit.
Then list what it wrongly includes or excludes, which fields are often missing and would make it
inconsistent, and how to handle them.
Context: fields available <fields>; known gaps <gaps, e.g. a third of e-bike trips have no station>.
References: the stakeholder's answers; raw-check results.
Evaluate: keep their words and my proposal visibly separate.
```
**Evaluate:** a test that depends on an often-missing field becomes a sensitivity check, not part of the definition.
**Iterate:** tighten any limit whose reason is "it looked right".

## 4. Set thresholds with a business reason, before the data
**Used for:** Who / When / Where rules (brief §3) and appendix thresholds A1–A5
```
Task: For each question, propose a rule "if X, the recommendation becomes Y" with a threshold
and a business reason a marketing director would accept; define what counts as a close call and
what happens then. Give a reason for every secondary threshold too (coverage, windows, ranks).
Context: stakeholder constraints <answers>; I have already seen <data>, so flag any threshold
that could be influenced by it.
References: the brief; course guidance on measurable, action-oriented questions.
Evaluate: does any reason claim more than the rule does (e.g. "most trips lost" for a 60% cutoff)?
```
**Evaluate:** every threshold, including appendix ones, has a reason that isn't "the data showed"; prior exposure is disclosed by naming what was seen.
**Iterate:** recheck each reason against the arithmetic of its own threshold (the stakeholder caught one that didn't hold).

## 5. Design a test that can show the campaign worked
**Used for:** brief §4, A6, A7
```
Task: Propose a test: how places are assigned (and by what rule, e.g. random draw), who is
eligible, time windows, the success measure, and how to separate the effect from differences
that existed before. List the tracking the company needs and who would compute it.
Context: the stakeholder prefers <test shape>; places come from <shortlist rule>; privacy rules
<limits on analysts' access to personal data>.
References: case-study privacy note; the stakeholder's answer on testing.
Evaluate: does the place-selection rule conflict with a fair comparison? If so, present the
trade-off as options for the stakeholder to choose.
```
**Evaluate:** comparison group, eligibility, windows and baseline are defined; conflicts between "reach" and "fair test" go to the stakeholder as options; detailed mechanics belong in the stage that owns them.
**Iterate:** if each fix exposes another gap, stop and move the method to its own stage.

## 6. Check the stage against the course and case requirements
**Used for:** the course and case mapping in the stage record (Ask reopened)
```
Task: List the required tasks and deliverables for the <stage> stage from these sources, and for
each one say where my output meets it or that it is missing.
Context: my output: <brief>. Course: <course document for the stage>. Case: <case roadmap>.
References: <file names>.
Evaluate: quote both halves of any fact I use from the case; don't map an item as met if the
reference can't be checked.
```
**Evaluate:** every required item (here: business task statement, key stakeholders, SMART questions, problem type, scope of work) is met or recorded as missing.
**Iterate:** read the course material **before** the stage starts next time, not after.

## 7. Pressure-test the brief before it goes out
**Used for:** self-review before each QA round
```
Task: Read this brief as a sceptical peer and list problems only, ranked by how much they could
mislead: things attributed to the stakeholder that they didn't say, assumptions written as facts,
rules two people could apply differently, reasons that don't match their numbers, anything a
director couldn't act on, anything longer than needed.
Context: <brief>; the stakeholder's own words <request and answers>.
References: plan done-definition for the brief (one page; tags; reasons).
Evaluate: render the page; don't judge length by word count.
```
**Evaluate:** each problem is fixed or answered before the stakeholder sees the brief.
**Iterate:** compare against the last backup after every edit so unlogged rewording is caught.
