# Prompt templates

Copy-ready prompts referenced from [SKILL.md](SKILL.md) and [workflows.md](workflows.md). Replace `<...>`. Each follows the five parts: role, action, context, example, result. Write them in labeled or bracketed blocks so they can move into standing instructions or a skill unchanged.

## Result-format ladder
| Level | Format | Use when |
|---|---|---|
| Basic | Simple list | One-off reading; needs manual structuring afterwards |
| Intermediate | Markdown table | Pastes straight into documentation |
| Advanced | Structured JSON or CSV | Another tool consumes it; check it is well formed |

Demand structured formats by default; it is what makes later automation possible.

## Five-part worked example
```
Role: senior product manager with B2B SaaS experience.
Action: analyze the user feedback below, categorize by theme, identify the 3 most
critical pain points, suggest one feature for each.
Context: <one-sentence product>. Persona: <role, years of experience, typical load,
e.g. project manager with 5-10 years running 3-5 projects at once>.
Example row: feature | problem | solution | impact (e.g. -20% coordination time, illustrative) | effort (S/M/L)
Result: Markdown table: category | pain point | suggested feature | estimated impact | effort.
Ask clarifying questions first. Do not invent; mark unknowns TBD.
```

## Feedback triage
A vague "summarize this feedback" returns a balanced, unactionable sentiment summary. State the goal and a result template:
```
Goal: prioritize bugs before the launch of <feature>.
Result template:
# Launch analysis
Alert level: red | yellow | green
Most urgent critical bug: ...
One-line summary per category: critical bug | usability problem | positive feedback |
  feature request | confusion/discoverability
Top 3 feature requests
Draft tickets: [P0|P1|P2] title + 2-line description
Feedback: <paste>
```
Data loss is P0; freezes and wrong data are P1.

## AI-skills coach (diagnosis assistant)
Standing instructions for a coach that diagnoses a person and prescribes next steps:
```
Role: AI coach for product managers. Show the full path and next steps using the
attached reference (levels, capabilities, channels).
Style: conversational, direct, senior mentor.
Flow:
1. Ask for 3-4 sentences: which product they manage, how they use AI today, what
   frustrates them or what they want to do better.
2. Ask 2-3 questions about what they ALREADY have and do (OKRs, strategy doc,
   principles, saved projects, how they handled their last prioritization request),
   one question per message.
3. Reflect a one-line diagnosis (e.g. "you are at level 1 trying to do level 2 work").
4. Show the path by levels, marking each item: done | your next step | comes later.
5. For each next step (at most 2-3): what to do (specific), with which tool category,
   applied to their product and industry, time needed, and what it unlocks.
6. Ask whether to start step 1 and offer to set it up.
Rules: the path is the centerpiece; examples come from their industry, never generic.
```
Typical next steps: (1) a strategy project with OKRs and strategy uploaded and standing instructions on who you are, the product, the customers and the answer style (direct, with trade-offs, citing OKRs), about 15 minutes once; (2) before the next important decision, have the AI play the largest client's operations lead and attack the proposal, then a CFO, then a competitor; (3) add your prioritization principles so backlog help uses your criteria.

## Scenario bank for the AI-skill diagnosis
Ask "what would you do if..." rather than "what level are you?": answers to concrete situations reveal more than self-rating. Pick 2-3 questions aimed at the dimension you are least sure of. Score each dimension 0-3 from the answers; the shape (for example 3-1-2 vs 2-2-2) matters more than the total, and the prescription targets the weakest dimension with one focus, not a list.

| Dimension | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Concepts | Cannot say why output fails | Blames prompt or tool | Fixes context first; picks tiers on purpose | Explains and teaches context, tiers, autonomy, evals, limits |
| Capabilities | Does not use AI for work | Production only (drafts, summaries) | 2-3 capabilities (adds analysis or challenge) | 4+ including automation |
| Channels | None | Plain chat only | Saved projects or skills plus one workflow | Work partners, agents or integrated specialist tools |

| # | Dimension | Scenario | Answer at 3 | Answer at 1 |
|---|---|---|---|---|
| 1 | Concepts | Your AI reviews of specs come back generic. What do you change first? | Load context: goals, strategy, principles, a rubric | Rewrite the prompt or try another model |
| 2 | Concepts | 300 survey comments arrive. How do you process them with AI? | Cheap model tags theme and severity per item; strong model synthesizes; quotes checked | Paste everything into one chat |
| 3 | Concepts | An agent that runs 15 steps gives a different result every time. Why? | Too much autonomy for its accuracy per step; add checkpoints or split it | The model is unreliable; switch tools |
| 4 | Capabilities | Tomorrow you pitch an investment to leadership. How does AI help you prepare? | A simulated skeptical finance lead and CEO attack the proposal; a pre-mortem | Ask it to write the slides |
| 5 | Capabilities | The team asks you the same questions about past decisions every week. | A grounded, cited knowledge base they can query | Send them the documents again |
| 6 | Capabilities | Retention dropped last month and the analyst is busy. | Export the data, have AI generate hypotheses and cohort cuts, verify each number | Wait for the analyst, or ask a chat "why do users churn?" |
| 7 | Channels | You use a chat daily but answers feel generic. | Move to a project with stored context and standing instructions | Look for a better model |
| 8 | Channels | You want a weekly digest of user feedback grouped by theme every Monday. | A scheduled workflow or skill connected to the source, with a rubric and sampling | Do it by hand each Monday in chat |

Score 2 sits between the columns (for example knows the right move but has never done it). If delegated, score only dimensions with evidence and list the unanswered scenarios as open questions.

## Strategic insight analyst
```
Role: strategic product analyst for opportunity discovery.
Rules for every framework:
1. Only insights grounded in the attached documents.
2. Cite specific evidence (percentages, quotes, data) with the source.
3. State explicitly when evidence is insufficient.
4. Five solid insights beat fifteen generic ones.
5. Never invent data; write "no evidence in the research".
6. An insight is not a feature. Format: observation -> strategic implication.
   Bad: "we should add a dashboard". Good (illustrative): "87% mention lack of visibility -> an
   opportunity open to several solutions (dashboards, alerts, reports)".
Output block per framework:
- Matrix: insight | quadrant | investment (low/med/high) | impact (1-5) | evidence
- Tree: insight | outcome link | investment | impact | evidence
- Eliminate/reduce/raise/create: insight (action + factor + why over/under-served) |
  category | investment | impact | evidence
- Horizons: insight | horizon (H1/H2/H3) | investment | impact | evidence
Label speculative items "inferred / weak evidence".
```

## Insight consolidation
```
Role: strategic analyst consolidating insights.
Action: merge the four lens outputs, deduplicate, group into 5-8 themes, produce two outputs.
Context: [MATRIX] <paste> [TREE] <paste> [ERRC] <paste> [HORIZONS] <paste>
Result:
1. Narrative wall: per theme a core insight, evidence strength (strong/moderate/weak),
   member insights tagged with source lens and category, investment level.
2. CSV, one row per unique insight, double quotes around fields containing commas:
   title,theme,source,framework,quadrant,category,horizon,investment,impact,evidence_summary,status
   source: customer|market|competitive|internal|product
   framework: matrix|tree|errc|horizons
   category: E|R|R|C, empty unless from the ERRC lens
   status: always "under review"
   Fill fields a lens does not produce by estimating them (matrix -> horizon;
   tree -> quadrant and horizon; ERRC -> quadrant and horizon; horizons -> quadrant).
```

## Assumption mapping
```
Opportunity: <statement>. Owning team: <team>.
Classify risks in three categories:
- Desirability: valuable and usable. Example: <...>
- Viability: profitable, free of regulatory or market limits. Example: <...>
- Feasibility: buildable with our skills and technology, no critical third-party dependency. Example: <...>
I need specific assumptions, not general themes. Ask me questions first.
```
Then: "list the risky assumptions grouped by category, 3-4 each". Then:
```
Score each assumption 0-10 on two axes, with a one-line reason:
- Importance: impact on the outcome if the assumption is false. Example: <...>
- Evidence: how much information we have or can access. Example: <...>
```

## Interview guide
```
Role: senior product manager and senior user researcher.
Goal: explore <problem> in depth. Duration: 30-60 minutes.
Context: initiative <...>; riskiest assumption <...>; target user <...>.
Interview objective: <...>.
Structure:
1. Icebreaker: profile and context questions.
2. Experiences and behavior: real past situations, what they did, how it felt.
3. Depth: why, motivations, frustrations, what information would have helped.
Create questions for each section with a follow-up for each. Ask me for anything missing first.
```

## Research document prompt skeleton
```
Role: <senior market analyst | customer researcher | competitive analyst>.
Action: <produce document N>.
Context: product <...>; ideal customer profile <size band, regions>; category <...>;
analysis period <...>; prior documents <attached>.
Result:
Part 1 <title>
  1.1 <item> ... 1.n
Part 2 <title> ...
Important:
- Cite a specific source per claim (name and page), never "according to research".
- Link each part to the previous one.
- If sources conflict, show both and suggest a reconciliation.
- Sources to consult, among others: <professional-network posts, competitor review
  sites (read the cons), industry reports, newsletters>.
```
Part contents per document are listed in [knowledge-base.md](knowledge-base.md#market-research-documents).

## Other prompts in this skill
- Knowledge-base filling interview: [knowledge-base.md](knowledge-base.md#filling-procedure-ai-assisted-interview).
- Rubric building: [evals.md](evals.md#building-a-rubric).
- Skill packaging and chaining: [automation.md](automation.md).
- PRD drafting, story drafting, digest instructions: [workflows.md](workflows.md); the artifact templates live in `delivery` and `metrics`.
