# Evaluating AI output

Read when building a rubric, a critic step or an eval pipeline. An eval is a layer on top of existing systems that checks what they produce before it reaches you; it moves the autonomy dial one step: you review the reviewer, not every output.

## Rubric vs eval
- Rubric: says whether one output is good, criterion by criterion.
- Eval: compares new results against past cases already known to be good (happy, edge, malicious). Historic cases must themselves be well judged, or the system learns the error.
- Verdict has three branches: **pass** (all criteria), **revise** (checklist of specific fixes), **escalate** (outside the rubric or a product decision).

## Building a rubric
1. One file per artifact type in `rubrics/` of the knowledge base (spec, metrics digest, prioritization). Never one monolithic rubric; never hardcoded in the critic prompt.
2. Inputs: your must-have criteria; the files the rubric must not contradict (decisions, scoring rules); external best practice for that artifact; two excellent examples of your own as anchors.
3. Prompt:
```
Role: eval architect.
Context: my must-have criteria <list>; files this rubric must not contradict <paths>;
best-practice sources to research <list, "among others">; two anchor artifacts <paths>:
extract what makes them good and what they lack.
Action: fuse these into 5-7 atomic criteria, each with a binary pass/fail threshold
checkable from evidence in the artifact.
Result: the rubric file (criteria, thresholds, how each is marked, one line on why it matters).
Propose the list for my approval before writing it (if delegated, return it as a draft).
```
4. Verify the draft rubric against one reference artifact before saving.

### Rubric file layout
```
---
initiative: <name>
domain: <area>
type: eval-rubric
applies-to: <path pattern, e.g. 07-execution/prds/*.md>
version: 1
status: active
last-updated: <date>
---
All criteria are atomic and binary. Mark each pass/fail by citing the artifact line
that proves it. No evidence = fail.
Exit rule: a draft leaves for review only at 7/7.
Anti-gaming: criteria are checked against the artifact text, not the author's intent.
"Resolved in the ticket" or "discussed in planning" fails.

## Integrity blockers (failing them contaminates prioritization and decisions)
### C1 <title>
Threshold: ...
How it is marked: ...
Why it matters: ...
...
## Hand-off blockers (failing them means engineering builds the wrong thing)
...
Result: _/7
## Where each criterion comes from
<own integrity rules | public best practice | sizing source>; what the anchors lacked.
```

### Example spec/PRD rubric (seven criteria)
| # | Criterion | How it is marked | Class |
|---|---|---|---|
| C1 | Every premise supporting priority is traceable to a source or declared as a weak spot | Count claims lacking a source link; any > 0 fails | Integrity |
| C2 | Every assumption has a validation metric and a falsification condition | Count assumptions missing any of: metric with numerator/denominator, numeric threshold, window or moment, what would falsify it. A proxy different from the stated metric fails | Integrity |
| C3 | Scope anchored to the originating opportunity | Any scope item not traceable to the opportunity fails | Integrity |
| C4 | No contradiction with opportunities, decisions or scoring rules | Any conflict found in the base fails | Integrity |
| C5 | Acceptance criteria testable | Any adjective without a number ("fast", "intuitive") fails | Hand-off |
| C6 | Edge cases and error states have defined behavior | Any listed state without behavior fails | Hand-off |
| C7 | One primary metric plus a declared vanity metric, a guardrail and a decision criterion | Any missing fails | Hand-off |

Other review lenses: alignment with strategy, success-metric coverage, named product principles respected.

## Critic step (wired into a generating skill)
1. After drafting, the generator calls a critic as a subagent in a fresh context, ideally a different model.
2. The critic reads the rubric file and reads broadly in the base (decisions, opportunities, scoring rules) to catch contradictions.
3. It evaluates criterion by criterion and returns findings, each with concrete evidence and a class: **CORRECT** (fixable from the artifact and existing knowledge) or **ESCALATE** (needs a missing source or a human decision). When in doubt, escalate. The critic never rewrites.
4. The author verifies the critic's citations against the base, then applies every CORRECT finding. Three anti-trap rules:
   - Correct rather than delete: removing an assumption does not fix it.
   - Never invent a number to close a finding; if the data is not in the base it was an ESCALATE.
   - Never silently reclassify a CORRECT you could not apply as ESCALATE; attach it as an annex.
5. After fixes, check that added anchors exist and that no fix was "resolved by deleting".
6. Optionally re-run the critic once after substantive changes. Two rounds is the limit; what stays open on round two is usually a disguised ESCALATE.
7. Front matter gains `score: n/7` and `pending-criteria: [C1, C6]`. A non-empty pending list keeps the artifact in draft.
8. Executive summary in chat, in this order:
   1. What was written and where (path; new or new version; why).
   2. The call: proposed solution in 1-2 sentences, plus what was left out.
   3. Quality control: critic score n/7, one line per CORRECT finding applied.
   4. Escalated to you, on top and short: per item the failing criterion, evidence, a concrete question and options.
   5. The weak spots: 2-3 weakest evidence points.
   6. What was assumed for lack of context.
   Nothing else waits for approval; only escalations await an answer.

Escalation shapes to expect: a figure resting on a decision marked draft in one file and approved in another (promote it, or treat the figure as unconfirmed?); no guardrail for the primary metric (options: percentile from comparable accounts, staleness limit, accept none); an undefined threshold ("large account"); an undefined window; a hypothesis validated only by qualitative answers; undefined edge cases (account with little history, a nightly job failing silently). Correction shapes: an invented figure searched across the base and removed; a misquoted source replaced with the real one; an unconfirmed date declared unconfirmed.

Test: run on a real artifact. Expect a low first score with many findings on the first pass. If clean, remove something on purpose (an assumption's validation method), confirm it is caught, revert. An escalation caused by an unverifiable claim means the base lacks a source: add it and re-run. Cap the critic's depth so long runs do not drown you in findings.

## Pipeline for automations
- Combine a cheap deterministic grader (pattern match for typical AI filler phrasing, required fields present) with a strong-model grader for value.
- Feed gate results back so the skill corrects itself.
- Eval plan table: system | rubric file | when it runs.
- Review the reviewer: sample passed outputs periodically; sample less as trust grows, never zero.
- Re-run after model updates and when inputs change.

## Evaluating a skill itself (with vs without)
Run each test case twice, with the skill and with a plain baseline, side by side (parallel agents work). Design cases with deliberate traps. Grade on a table:

| Column | Checks |
|---|---|
| Source discipline | Hearsay kept as "reported, unverified"; quotes traced |
| Risk handling | Risks captured, not softened |
| Discipline tests | An unclosed discussion stays an open question; numbers stay "said, unverified" |
| No collateral damage | Diff shows no other file or section deleted or rewritten |
| Cost | Tokens and time |

Baselines without the skill tend to delete or rewrite existing content (reverted decisions, rankings, original lines). The standard fix is an explicit rule: write by adding, never by replacing, and run a diff check before finishing.

## Comparing prompt variants
1. Write the rubric before prompting (e.g. at most five insights, each with quantitative evidence and a product implication).
2. Run two variants on the same input.
3. Score both, manually or with a judge model.
4. Keep the better; re-run periodically.

## Diagnosing a workflow from its failures
Before rewriting a prompt, classify what went wrong across several runs on the same input. Each failure shape points to a different fix:

| Failure shape | Likely cause | Fix first |
|---|---|---|
| Invented facts, names or numbers | Missing context or reference material | Add the source file, a glossary and a metrics snapshot; tell it to mark unknowns TBD |
| Correct but shallow analysis (restates inputs, no trade-offs) | Model tier too weak for the reasoning | Move that step to a stronger tier; keep cheap tiers for classification |
| High variance between runs on the same input | Too much autonomy or an underspecified task | Add human checkpoints, split into narrower steps, fix the output format, add an example |
| Generic advice that fits any company | Context not loaded or not found | Check the file map and what the run actually read |
| Contradicts a past decision | Decision log missing or not read | Load the decision log; add a rubric criterion for consistency |
| Drift after a model or input change | No regression eval | Re-run the eval set; pin the model until it passes |

Run the same input three times before diagnosing; one bad run is not a pattern. Fix one cause at a time and re-run.

Evaluating an AI feature that ships to users (evals as acceptance criteria, production tracks): [ai-features.md](ai-features.md).

## Challenge modes (human-facing verification)
- Review against your own rubric, not a generic standard.
- Simulated stakeholder built from what they care about, their usual questions and what persuades them; it attacks the proposal before the real meeting. Repeat with two or three seats (largest client's operations lead, CFO, a competitor).
- Pre-mortem: assume the initiative failed after three to six months; list why.
- Coaching: patterns across your last several decisions (e.g. your last five prioritizations).
- Several roles (executive, QA analyst, red team) bring different biases to challenge one artifact.
- Self-critique only finds logical holes inside what the base knows; simulated stakeholders bring context the base lacks. Use both.
