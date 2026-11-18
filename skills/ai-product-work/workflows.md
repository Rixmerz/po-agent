# AI-assisted workflows across the product loop

Read before having AI run any stage below. The method and the artifact format for each stage live in the owning skill; this file covers only how AI executes it and how to keep it honest. Every workflow reads from and writes to the product context: `product-context.md`, or the knowledge base it scales up into ([knowledge-base.md](knowledge-base.md)). Paths below use the knowledge base's numbered folders.

House rules for every workflow:
- Put role and conventions in standing instructions, not in chat. Trigger with one line ("process this new batch") so the flow can later become a skill ([automation.md](automation.md)).
- Show the proposal in chat and say that nothing is written yet. If interactive, wait for an explicit OK, then write, edit in place, and register new files in the overview's file map; if delegated, return the proposal as a draft with its open questions.
- Never invent numbers or quotes. Unknowns are TBD.

## Discovery (method: `product-discovery`)

### Feedback synthesis
1. Collect all sources: support tickets, community messages, interview and usability notes, sales requests, survey comments.
2. Prompt with the five parts ([prompts.md](prompts.md#feedback-triage)): let themes emerge, cluster, count mentions, set severity, rank by reach times severity. Each insight = observation + frequency + severity + verbatim quotes + implication, not a feature. Do not fix the number of insights; a fixed count makes the model pad.
3. Read everything you can rather than a sample. At volume: a cheap model tags items, a strong model synthesizes clusters.
4. Check every quote against its source. Translate insights into opportunities, never straight into features.

### Running feedback file
One primary file (`06-feedback/feedback-intelligence.md`) edited in place on every batch, never regenerated:

```
Last update: <date> | Batch: <n> | Pieces processed: <total> | Last processed timestamp: <ts>
Sources: <n> survey responses, <n> tickets, <n> interview notes

## Current state (ranked by frequency x severity)
### <Cluster>
- Mentions: <count>/<total> (previous <count>)
- Severity: <High / Medium / Low> (<change>)
- Trend: new | stable | growing (<old share> -> <new share>)
- New quotes: "<q1>" "<q2>"
- Linked goal: <key result or metric>
- Implication: <what this changes>
## Changes in this batch   (overwritten each run)
## Gaps and contradictions
```

Run: read the batch, this file and the opportunities file; cluster and count; separate signal (several independent mentions) from noise (a single request); update in place; propose changes to other files as numbered, exact replacements following the reconciliation rules below; apply only confirmed ones. A new cluster with no opportunity is a signal to watch, not to score automatically.

### Signal reconciliation
Reconcile, do not summarize: every incoming signal (feedback item, meeting note, sales request) is checked against what the base already holds before anything is written. Duplicates are never accumulated.

| The signal... | Action |
|---|---|
| Reinforces an existing cluster or opportunity | Add it as evidence (count, source, date, quote); raise confidence only if the source is independent |
| Contradicts an existing item or a key assumption | Add a dated warning block beside the original thesis; never delete or rewrite the thesis, the score table or decision history; suggest a re-score |
| Matches nothing and is strong (at least about three independent mentions, or one severe case) | Propose a new item to the product owner; do not create or score it automatically |
| Matches nothing and is weak (below the floor) | Record it as a signal to watch in the inbox |
| Is a positive or demand signal (praise, "we would pay for X") | Record as input on the related item; no new item |

- Count independent sources, not messages: one meeting or one account counts once however many times it repeats the point. The mention floor is a default; the team's threshold in `product-context.md` wins.
- Edits to other files are narrow: status, evidence, confidence and an appended dated note. Propose each as file, item, before/after, supporting data and an urgency tag (urgent, backlog, monitor) so it can be approved item by item.
- Mark each processed signal (new -> processed) and each touched opportunity as needing re-prioritization, so a later run or scheduled flow picks it up.

### Strategic insight lenses (quarterly)
1. Load the research documents ([knowledge-base.md](knowledge-base.md#market-research-documents)).
2. Run four lenses, one prompt each: internal vs external by customer vs business quadrant (flag empty quadrants); opportunity tree from a stated target outcome; eliminate / reduce / raise / create against named competitors; three horizons (label speculative items as weak evidence).
3. Consolidate in a fresh prompt: deduplicate, group into themes, rate evidence strong / moderate / weak, output a narrative per theme plus a CSV ([prompts.md](prompts.md#insight-consolidation)).
4. Review every rating and category by hand.

### Opportunity cards and assumptions
- Load company, product and strategy context and the opportunity tree first.
- Card: one prompt refines the statement and lets the model ask questions; a second fills your card template. Delete or flag every invented number.
- Assumptions: prompt in [prompts.md](prompts.md#assumption-mapping). Answer the clarifying questions ("not sure" marks an evidence gap), then ask for 3-4 specific assumptions per risk category. Drop generic items.
- Rate importance and evidence with the scales in `product-discovery`, then correct the model: it tends to over-rate recoverable risks.
- Opportunities not born from feedback (stakeholder ideas, benchmarks) carry an explicit "no user evidence yet" field.

### Interviews and prototypes
- Draft the guide with the prompt in [prompts.md](prompts.md#interview-guide); rewrite hypotheticals as past stories.
- Rehearse with the AI in character (a short persona; tell it not to ask questions back), then ask it to critique your interviewing. Simulated answers are never evidence.
- For recorded interviews, open the source clip before trusting any tagged finding.
- Prototype: generate a spec (goal, rules, interface, behavior, metric, risks), review the interface section, give it to an app builder, check its plan before it builds, iterate with one specific change per prompt.

## Strategy and prioritization (method: `opportunity-evaluation`, `vision-and-strategy`)

### Coaching session
1. Load 2-3 context layers, add more over time: opportunities with metric and confidence; product data; business goals; team constraints; your prioritization principles.
2. Instruct: a senior coach who challenges, flags unvalidated assumptions and contradictions with stated principles, and never validates by default.
3. Add hidden context the AI cannot know (politics, a key person leaving).
4. Defend or adjust until the reasoning is clear. Record the decision (choice, why now, confidence, expected impact, alternatives rejected, plan B, review date) in `decision-log.md`.

### Delta rerun
When evidence changes, ask for deltas, not a fresh analysis: which feedback clusters changed, which scores are now wrong and why, which checkpoints are due. Approve a summary of proposed actions, then update dependent files together. Scores use the team's ICE or RICE scale (canon: scoring scales); do not let the model invent another scale.

## Execution (method and templates: `delivery`)

### Drafting a PRD from context
1. Standing instructions: a senior delivery product owner with read access to the context.
2. Load, do not paste: the top opportunity, strategy brief, roadmap snapshot, current product, KPI tree, metrics snapshot, competitors, decision log.
3. Draft in chat using the PRD template in `delivery`; each number cites its source file; weak spots declared.
4. Review like a code review, with surgical fixes. Add the critic step from [evals.md](evals.md#critic-step-wired-into-a-generating-skill) for an automatic gate.
5. On approval, write to `07-execution/prds/` and register the file.

### Stakeholder red team
Self-critique finds holes inside what the context knows; a red team simulates people whose context is not there. It rehearses; it does not predict.
1. Keep a stakeholder roster in `05-team/stakeholders.md` (what each person cares about, usual questions, what persuades them).
2. Simulate each named person: objections in first person with the evidence that would settle them, what is well argued, a verdict. Write the pack to `07-execution/adversarial-review/`; never edit the PRD in this step.
3. Run at least two different seats (for example finance and sales).
4. Per objection, propose one response type: incorporate (a real gap), explicit trade-off (decision stands, reasoning written), or defend with evidence. Each with the exact change to a named PRD section.
5. Approve per objection; write PRD v2 and annotate the pack.
- Mostly "defend" or enthusiastic approval means an echo chamber: enrich the profiles.
- Use the full pass only for costly, hard-to-reverse or visible decisions.

### Drafting stories
1. Standing instructions with a few of the team's good stories, a product brief and an architecture note. Attach the final PRD to the message.
2. Ask for an epic and stories in the format in `delivery`, plus a dependency order and size table.
3. Review: scope matches the PRD, stories are atomic and testable. Reject faceless users, tasks disguised as stories and decorative "so that".
4. Push through a tracker connector if one exists (epic first, then child stories) and verify in the tracker.
5. Ask for the refinement agenda in the three-block format from `delivery`.

### Source-grounded team Q&A
Per feature, a read-only notebook with dated sources: final PRD, research that informed decisions, design decisions, the red-team pack rewritten as an FAQ, a glossary. Test one question per role and click every citation. "Not in sources" is a PRD gap: fix the PRD, re-upload, update the date.

### Reconciliation rerun
Trigger when refinement descopes a story, new feedback arrives or a metric fails to move: read the context and the epic, list what shipped, was descoped or moved, compare metrics to targets (method in `metrics`), list PRD sections now wrong, and propose confirmable updates (PRD changelog, story changes, decision-log entry, evidence added to the opportunity).

## Measurement (method and templates: `metrics`)

### Analyst standing instructions
- Role: skeptical product analyst; doubts vanity metrics; demands numerator, denominator and window; verifies a number before stating it.
- Numbers come from running queries, never estimated or read from files unless the file is the designated source.
- Paths of the metric dictionary, launch registry and findings file are stated once in the instructions.
- Connect read-only with timeouts, or use a periodic CSV export placed in `03-metrics/`.

### Querying with AI
- Ask a specific question with the definition inside ("7-day invoice activation of March sign-ups = sent at least one invoice to a real client within 7 days").
- Give the metric dictionary as context.
- Spot-check: list 5 counted and 5 not-counted records with their columns.
- A window not yet elapsed is "not computable yet"; an untracked driver is "not instrumented".

### Driver hunting
Ask the AI to compare retained and churned users, classify variables (early and actionable, circular, non-actionable), search thresholds ("did X at least once in week 1"), quantify lift with raw n per group, control for confounders, and flag red herrings (assumed drivers with no lift, which should stop being funded). Rules:
- Show the queries and n per group; a big lift on a dozen users is not signal.
- Findings that shrink after control get lower confidence.
- Beware survivorship bias, Simpson's paradox and multiple testing: at 95% confidence, 20 independent tests give about a 64% chance of at least one false positive (1 - 0.95^20).
- Rank actionable findings with ICE on the `product-foundations` scale; each finding gets a mechanism hypothesis and an experiment.
- Wait for approval before writing to the findings file and the opportunity map.

### Experiment analyst
A dedicated assistant with two modes that writes and runs throwaway analysis code. Pre-test: the sizing table and viability verdict defined in `metrics`. Post-test: the readout order in `metrics` (sample ratio, primary, guardrails, segments, opposite-direction check, call, log line). The AI computes; the product owner makes the call.

### Scheduled weekly digest
Instructions in labeled blocks: role (rigorous about causality); files to read and what each answers (launch registry, metric dictionary, previous digest, opportunity map); database access rules (read-only, numbers from queries only); the north star definition; steps (delta vs last digest, launches of the last few weeks vs baseline and target, flags only for crossed thresholds, at most two actions). Output uses the weekly review format in `metrics`, overwritten each week so the next run can compute deltas. Run it manually once before scheduling.
