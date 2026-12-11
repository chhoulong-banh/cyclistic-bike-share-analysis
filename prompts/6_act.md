**Status: In use (2026-12-12)** · Stage 6 Act · plan §10

# 6 Act — prompt templates

How the analyst used an AI assistant in the Act stage, in the course's **TCREI** format (Task, Context, References, Evaluate, Iterate). Generalised with `<placeholders>`; no chat transcripts.

*Attribution: written by the Senior Data Analyst (Claude). Templates are generalised, not transcripts.*

## 1. Assemble final recommendations from accepted material only
**Used for:** `docs/6_act/recommendations.md` · [ai_log](../ai_log.md) row 81
```
Task: Write the final recommendations: conclusion; for each recommendation the usage difference, test
design, success metric, limit and data needed; alternatives with pros and cons; next steps (who, what,
when); additional data; archive and destroy.
Context: accepted results, brief, stakeholder decisions (<reply ids>), executive decision scope.
References: plan stage done-definition; case Act roadmap; portfolio and case study checklist.
Evaluate: is every figure copied from an accepted source? Is anything new tagged [A]? Does the ask
match what was actually approved?
```
**Evaluate:** every figure traced; QA found an unrecordable data item, an overclaim and a missing disclosure.
**Iterate:** new content (alternatives, methods) gets the most scrutiny; copied content the least.

## 2. Design a test's decision rule before its wording
**Used for:** §3 items 3a and 5 · ai_log rows 82–86
```
Task: Specify the test's estimate, sizing, significance test, interval and verdicts as one design.
Context: assignment design (<randomisation within pairs>), the stakeholder's smallest effect worth acting on.
References: <brief test section>.
Evaluate: write the decision table first — significant positive / significant negative / not significant,
× above / below the smallest effect. Does the test match the assignment (e.g. randomisation test:
smallest p = 2 ÷ 2^n)? Is sizing (power) for the same verdict the rule uses? Can a harmful result pass?
Which estimate governs if two disagree?
```
**Evaluate:** five successive errors, each caught by QA or Lily; one introduced by QA's own replacement text.
**Iterate:** walk sizing → estimate → test → verdict end to end, including the harmful case, before sending.
