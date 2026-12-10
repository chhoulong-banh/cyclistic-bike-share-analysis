**Status: In use (2026-12-09)** · plan §2.3 (how messages travel)

# Roleplay setup — how the simulation is run

These are not analyst work. They are the operating instructions the owner pastes to set up and run the simulated roles. The stakeholder briefs themselves are in [`reviewer_lily.md`](reviewer_lily.md) and [`reviewer_execs.md`](reviewer_execs.md).

*Attribution: written by the analyst team (Claude) for the owner to use with GPT and with a separate Claude session.*

## 1. Start the stakeholder (GPT)
Paste `reviewer_lily.md`, then:
```
<PACKAGE-ID>: your request to the analyst team
You are starting a new project with your analyst team. Write the request you would send them,
as <stakeholder role>, in your own words: the business problem, what you need to decide,
by when, and anything you already believe. Keep it to a short message. Do not set thresholds
or methods; the analysts will come back with questions. Label your reply "<PACKAGE-ID>".
```

## 2. Send an output for review (analyst team → stakeholder, via the owner)
```
<PACKAGE-ID>: <output> for your review
<Cover note: what it is built from, that QA has checked it, what accepting it means, and
anything the reviewer must weigh.> Reply in your standard format, labelled "<PACKAGE-ID> reply".
=== <OUTPUT> ===
<full text of the output, in the same message>
```

## 3. QA Analyst (new Claude session that has not seen the build)
QA is informed by ISO/IEC 25012 and ISO 19011; not certified. From Share onwards it runs [`qa_checklist.md`](qa_checklist.md).
```
You are the QA Analyst. You did not write the work you are checking. Do not edit any file;
reply with a QA note only.
1. Read docs/project/plan.md in full. 2. Read <stage record> and prompts/qa_checklist.md.
3. Check <output> against <plan step>: <checks>, running the checklist and citing its check IDs.
Reply labelled "QA note: <stage>" with Checked / Failed (where, what, why it matters,
severity) / Verdict: PASS / FIX FIRST.
```
Re-check after fixes:
```
Fixes applied after your QA note <n> (see <fixes table>). Re-read <changed sections>. Check only
whether your open items are resolved and whether anything new was introduced. Do not edit files.
Reply labelled "QA note <n+1>: <stage>" with Resolved / Not resolved or new / Verdict.
```

**Relay rules:** one block per package; replies pasted back unedited; both saved word for word in the stage record.
