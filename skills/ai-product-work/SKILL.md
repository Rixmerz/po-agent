---
name: ai-product-work
description: "Product management: how a PO uses AI for product work and owns AI features. Not for prompt, model or eval questions in coding sessions."
user-invocable: false
---

# AI product work

Treat AI as a system grounded in your own product context, not a bag of prompts. Output quality is set mostly by the information the model sees; the product owner's job shifts from writing every artifact to feeding, directing and reviewing the system that drafts them. Automation replaces execution, never judgment or accountability.

Scope: how AI executes product methods and how to keep it honest. The methods themselves live in the owning skills (discovery, evaluation, delivery, metrics, communication, strategy). Team conventions in `product-context.md` win over any scale, cadence or term here; the canon is the default.

Mode rule for every procedure: where a step says to confirm or wait for approval, if interactive, confirm; if delegated, return the draft with its open questions and write nothing outside the draft.

## Files

| File | Read when |
|---|---|
| [knowledge-base.md](knowledge-base.md) | Growing `product-context.md` into a multi-file knowledge base; research documents |
| [workflows.md](workflows.md) | Having AI run a stage of the loop: feedback synthesis and signal reconciliation, insight lenses, assumptions, coaching, PRD drafting and red team, stories, analysis and digests |
| [prompts.md](prompts.md) | You need a copy-ready prompt, or the scenario bank for an AI-skill diagnosis |
| [evals.md](evals.md) | Building a rubric or critic step, testing a skill, diagnosing a workflow from its failures |
| [ai-features.md](ai-features.md) | Owning an AI feature in the product: evals as acceptance criteria, pricing and cost sheet, guardrails, monitoring, mutating use cases |
| [automation.md](automation.md) | Packaging a recurring flow as a skill, connecting a source, scheduling, chaining a few skills |
| [rollout.md](rollout.md) | Bringing a peer or team along; adoption tracker |

## Agent procedures

### A. Assess an AI skill gap
- **Inputs:** 3-4 sentences on the product, current AI use, frustrations; what exists (goals, strategy doc, saved projects or skills).
- **Steps:** 1. Ask 2-3 scenario questions from the bank in [prompts.md](prompts.md#scenario-bank-for-the-ai-skill-diagnosis), one per message, rather than asking for a self-rating. If delegated, score from what the inputs show and list the questions that would settle the uncertain dimension. 2. Score concepts, capabilities and channels 0-3 with the anchors there; the shape matters more than the total. 3. State a one-line diagnosis as a mismatch. 4. Map the profile below. 5. Prescribe one focus, with at most 2-3 next steps, each with what, which tool category, time needed and what it unlocks.
- **Output skeleton:**
  ```
  Shape: concepts n/3 | capabilities n/3 | channels n/3
  Diagnosis: <one line, as a mismatch>
  Profile: <from the table>
  Level path: 1 <done|next|later> ... 5 <done|next|later>
  Next steps: <what> | <tool category> | <time> | <what it unlocks>
  ```
- **Stop when:** the person has one next step they can do this week.

| Profile | Shape | Prescription |
|---|---|---|
| Tool collector | High channels, low concepts | One tool, real context loaded, standing instructions, only that for a week |
| Knows but has not applied | High concepts, low capabilities | The most painful task this week with a capability never used, ideally challenge |
| Single use | One capability, daily | A new capability on a real problem: dataset analysis, research, synthesis |
| Balanced builder | Even, mid-level | Automate one flow: feedback classifier, competitor monitor, weekly digest |

### B. Ground the AI in product context
- **Inputs:** `product-context.md` (written by `po-init`), existing documents.
- **Steps:** 1. Load `product-context.md` as standing context. 2. When it outgrows two pages or several assistants need it, scale it into the knowledge base ([knowledge-base.md](knowledge-base.md)) and record the base's `overview.md` path in `product-context.md`. 3. Validate with a with/without test on a real question.
- **Output:** a loaded context and a list of missing files.
- **Stop when:** the with-context answer is specific, actionable and aligned with strategy, and the without-context answer is not.

### C. Use AI for one stage of product work
- **Inputs:** the stage, the method's template from the owning skill, the context.
- **Steps:** 1. Pick the workflow in [workflows.md](workflows.md). 2. Put role and conventions in standing instructions. 3. Run; show proposals before writing (mode rule above). 4. Run the critic or rubric check. 5. Verify numbers and quotes against sources.
- **Output:** the artifact in the owning skill's format, marked as an AI draft until a human validates it.
- **Stop when:** the rubric passes or open points are listed with a question each.

### D. Automate a recurring flow
- **Inputs:** a repetitive task with clear input and output that already produced good output manually.
- **Steps:** 1. Write the spec (skeleton below). 2. Package as a skill. 3. Connect the source read-only. 4. Run manually, then schedule. 5. Sample results.
- **Spec skeleton:**
  ```
  Trigger: <event or schedule>      Input: <source, read-only>
  AI decision: <what the model judges>
  Output: <file or message> -> Recipient: <who>
  Rubric: <path>                    Sampling: <cadence, share of runs>
  Human gate: <where, until which eval result>
  ```
- **Stop when:** two scheduled runs pass the rubric with no human edits ([automation.md](automation.md)).

### E. Own an AI feature
Use [ai-features.md](ai-features.md): evals written as acceptance criteria, a cost sheet before pricing, guardrails per failure mode, two-track production monitoring.

Roll-out to a team: personal -> one peer -> whole team; show results, not tooling ([rollout.md](rollout.md)).

## Decision rules

### Diagnose before prompting
- Generic output means missing context, not a bad prompt or weak model. Ask "what would a new senior hire need to know?" before rewriting a prompt or switching models.
- Read the failure: invented facts = missing context; shallow analysis = a stronger model; high variance between runs = too much autonomy ([evals.md](evals.md#diagnosing-a-workflow-from-its-failures)).
- Hours spent editing AI output mean the missing piece should be stored as context.
- If the AI keeps rejecting your idea or flags a problem that does not exist, it lacks business context only you hold.
- Place a new tool on the map (channel, capability, level) before learning it. If you cannot, ignore it. Do not replace a strong specialist tool with a generic chat prompt.

### Prompt structure
Five parts for anything recurring, saved or automated: **Role** (a worldview, not a title: skeptical finance lead, red team whose only job is to find flaws); **Action** (ordered steps); **Context** (reusable briefing files); **Example** (one filled sample); **Result** (format chosen by destination; JSON when a tool consumes it). Add: "ask clarifying questions first", "do not invent; mark unknowns TBD", "cite the source file for each claim". Templates: [prompts.md](prompts.md).

### Model tier and cost
Vendor prices and speeds change often; check current rates before quoting any ratio.

| Task profile | Tier |
|---|---|
| Short input, high frequency, low risk (notes, first-draft stories, feedback tagging) | Fast, cheap tier |
| Everyday work | Efficient general tier; escalate only when output falls short |
| Very long input, cross-source patterns, high impact and infrequent (quarterly synthesis, deep research) | Frontier or deep-reasoning tier |
| Image, audio, video or code generation inside an automation | The specialist model directly |
| Strict privacy or heavy customization | Self-hosted open model |

- At volume: a cheap model classifies each item, a strong model synthesizes the aggregate.
- Break the rule for critical one-offs, first runs of unknown complexity, and while prototyping a workflow. A strong model that succeeds in one pass is often cheaper than a cheap one needing several.
- Cost levers: load only needed context, batch jobs that need no real time, cache repeated context.
- Keep instructions, rubrics and context in plain files any tool can read, so you can switch vendors.

### Context engineering
- Context = prompt + reference documents + tools + memory + standing instructions. The prompt is a small part.
- Retrieval beats fine-tuning for nearly all product work. Organized context beats more context: prefer many small files with a described index.
- Do not dump raw logs or a whole code repository; process first, store insights.
- Give a dated metrics snapshot so the model does not invent numbers, and cross-check every number it produces.
- Niche domains need more of your own context; biased input gives biased analysis.
- Check what personal, financial or proprietary data may leave the company; anonymize; use organization accounts. High-risk uses (hiring, credit) in regulated markets need documented human oversight.

### Agents and autonomy
- Ladder: answer -> copilot -> agent (multi-step, returns a result) -> autonomous system (monitors, decides, acts).
- Errors compound: at 95% accuracy per step, 20 steps succeed about 36% of the time (0.95^20). More autonomy needs more checkpoints and narrower subagents.
- Build a fixed-trigger workflow first, run and evaluate it, then grant discretion. Widen autonomy as evals justify it.
- Generation is cheap; human review is the bottleneck. Plan review capacity.

### Evaluating output
- Define "good" before prompting. A vibe check is not an eval.
- Acceptance criteria become rubric criteria; success metrics become eval criteria; A/B tests become prompt-variant comparisons.
- Rubric: 5-7 atomic pass/fail criteria checkable from evidence in the artifact.
- Creator and critic are separate (fresh context, ideally another model); the critic judges, never rewrites. Sample what passed; re-run evals after model updates ([evals.md](evals.md)).

## Reference

### Core model
Three dimensions, each useless without the others:

| Dimension | What it covers | Symptom when it is the weak one |
|---|---|---|
| Concepts | Model tiers, context window and memory, context engineering, autonomy levels, evals, limits and ethics | Tries many tools, blames each for generic output |
| Capabilities | Production, data analysis, verification and challenge, research and synthesis, prototyping, automation, knowledge sharing | Uses AI only for drafting |
| Channels | Plain chat; a project with stored context; a knowledge base; a no-code workflow; a work partner with file access; an autonomous agent; specialist tools beside these | Can explain models, has automated nothing |

Five levels; climb one at a time:

| Level | What it looks like | Unlocked by |
|---|---|---|
| 1 Fundamentals | Drafts, summaries, quick analysis in chat | A prompt structure |
| 2 Context | A persistent project or knowledge base with strategy, goals, principles | Context engineering; usually the highest return on time |
| 3 Automation | Flows with reasoning inside that run without you | Evals and sampling instead of reviewing everything |
| 4 Integration | Automations share one context and feed each other | Shared files as the hand-off between them |
| 5 Autonomy | Agents plan and act within rules you set and ask you for decisions | A fixed-trigger version that ran for weeks and was evaluated |

Tool names change monthly; categories persist. Same model, same PRD: with strategy, goals, principles and a rubric loaded, the review says "you propose three integrations but your principle is one at a time; the retention key result lacks a baseline" instead of "add detail to acceptance criteria".

### Anti-patterns (with the symptom that reveals them)

| Symptom | Anti-pattern | Fix |
|---|---|---|
| The fifth prompt rewrite still gives generic output | Prompting around missing context | Find the missing context and store it |
| "This tool is useless" after one empty session | Judging a tool without context | Load context, retest |
| Two assistants give conflicting facts | Assistants that do not share context | One knowledge base, connected skills |
| The review agrees with everything | Sycophantic review | Adversarial role; richer stakeholder profiles; ask for a harsher run |
| Nobody can say what share of runs passed | Automation shipped on a vibe check | Rubric, sampling, separate critic |
| A quote or number cannot be found in the source | Trusting fluent output | Verify against source; numerator and denominator |
| Simulated user answers appear in an evidence field | Rehearsal treated as evidence | Rehearsal only; mark it |
| AI productivity reported only as hours saved | Self-reported gains | Track lead time from idea to production, and quality |

### Questions a product owner should ask
- What context is the AI missing to be specific to our case?
- Is this answer traceable to my sources or to general knowledge?
- How much autonomy am I granting, and where are the human checkpoints?
- If this vendor changed price or policy tomorrow, what breaks?
