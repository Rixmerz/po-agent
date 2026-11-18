# Discovery templates

Keep records light: a full card for important steps, one line for small checks. Product facts (users, goals, metrics, evidence sources) come from `product-context.md`; do not keep a second context brief here.

Confidence uses the canonical 1-5 ladder, risks the four canonical names (value, usability, feasibility, viability), ICE 1-5 factors (canon; team conventions in `product-context.md` win). Experiment templates (assumption list, step card, step log, step ROI, prototype plan, results grids) live in `discovery-experiments` templates.md.

## Feedback pool (input to synthesis)

```
## Survey (NPS)
### Promoters (9-10)
- [S01] score 10: "verbatim quote"
### Passives (7-8)
### Detractors (0-6)
## Support tickets
- [T01] "verbatim text"
## Chat messages
- [C01] "verbatim text"
## Interview notes
- [I01] participant, date: "verbatim text"
```

## Synthesis output

1. Summary: total entries analyzed, source types, product stage, goals considered.
2. Pain-point table, ranked by reach x severity:

| Pain point (descriptive name) | Frequency (n of N, %) | Severity (blocks activation / churn risk / nice-to-have) | Description | Quotes with ids |
|---|---|---|---|---|
| | | | | |

3. Why #1 is #1; fit with current goals; strategic gaps.

Instructions for an AI assistant, as labeled blocks: Role; Goal; Steps (1) verify inputs (feedback file and `product-context.md` both present, else stop and ask), (2) count entries, (3) group emergent themes, (4) compute frequency and severity, (5) write insights with verbatim quotes; Output format (the table above).

## Insight record

| Field | Content |
|---|---|
| Insight (pattern + why) | |
| Frequency | n of N total (%) |
| Severity + justification | blocks / churn risk / nice-to-have |
| Verbatim quotes (2-3) | with source ids |
| Implication | |
| Linked opportunity / assumption | |

## Opportunity card (single home)

This is the one opportunity card for the plugin. Other skills (discovery-experiments, opportunity-evaluation, operating-model, ai-product-work) link here instead of keeping their own copy.

**Overview**
- Name
- Statement: If we solve [pain] for [segment], we will achieve [outcome] measured by [metric].
- Tree position: L1 outcome > L2 opportunity area > L3 opportunity
- Current score: ICE impact / confidence (ladder level 1-5) / ease, each with a one-line rationale
- Status: one value from the lifecycle table below

**User**
- Target segment and size or share of base
- Current pain and how they cope today
- Outcome they want
- Evidence: data, survey themes, interview findings, each with its ladder level
- Direct quotes with dates and source ids

**Market**
- How competitors or substitutes handle it
- Relevant trends

**Hypothesis and goal**
- Hypothesis: if we act on this, we expect [lagging metric] from [baseline] to [target] by [date]; leading indicator [metric]
- Definition of success, matching the opportunity size in reach and impact
- Guardrail metrics to watch besides the target
- Risks by type: value, usability, feasibility, viability (put privacy, trust, legal and ethics under viability)
- Open gaps (left visible on purpose)

**Fit checks**
- Sibling solutions: list at least three candidate solutions (L4) for this opportunity before choosing one, and say why the chosen one wins.
- Reverse chain: read top-down from the L1 outcome to this opportunity, to the chosen solution, to the KPI-tree leaf metric it moves (`metrics`). If any link needs a stretch, fix the tree instead of the story.

Minimum version for small items: statement, segment, evidence with ladder level, metric with baseline and target, status.

## Opportunity lifecycle and status vocabulary (single home)

Status values on the card are exactly the stage names below.

| Status | Trigger | Action | When | Goal | Proxy metric |
|---|---|---|---|---|---|
| captured | Any new input | Enter it in the tree | Immediately | Expand fast, no detail needed | New opportunities per quarter |
| refined | New information | Complete description, first score | On new info or before the quarterly review | Spot good ones, discard bad | Refined or discarded / captured |
| planned | Quarterly review or direction change | Commit, or schedule discovery | Quarterly | Commit only at or above the build threshold | Share of Next items at or above the build threshold |
| in discovery | Planned but below the build threshold | Run steps; update card, score, assumptions | End of each step | Raise confidence cheaply | Confidence gain per effort; cycle time |
| in delivery | Build starts | Link to epics and backlog items | Start of build | Traceability | - |
| result recorded | Evaluation window ends | Compare result with hypothesis | Post-launch | Learn, calibrate estimates | Deviation from hypothesis |
| discarded | Evidence or strategy rules it out | Record the reason and the evidence | Any stage | Avoid waste | Discards per quarter |

## Opportunity set (when generating several from insights)

| Rank | Opportunity statement | Source insight (frequency, severity) | Segment | Confidence (ladder 1-5) + reason | Metric (baseline -> target) | Impact area | Why now |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

Then note relationships: overlaps, or one opportunity resolving another as a side effect.

## Request "why chain" (place a request, then climb)

Ask "why would that matter?" until you reach the business result. Each answer maps to a tree level.

| Question | Answer | Tree level |
|---|---|---|
| What exactly was requested? | | L4 solution |
| What would a user be able to do with it that they cannot today? | | L3 opportunity (task or job) |
| What underlying need or pain does that serve, in the user's words? | | L3 or L2 (need, pain) |
| Which customer behavior should change, and which metric shows it? | | L1 outcome |
| Which business result does that behavior drive? | | L0 impact |
| What evidence do we hold for each answer, and at which ladder level? | | - |

Example (fitness studio app): request "add a reschedule button" (L4); members want to move a class without calling (L3); unspoken pains: unsure whether a late change costs a credit, reluctant to store a card (L3); "share of bookings changed without staff help" (L1); staff hours freed and fewer no-shows (L0). An empty need row means the problem was never named: go back to research before scoring.

Run the whole backlog this way; items that cannot reach L1 are orphans and expose weak alignment.

## Interview guide

- Brief: initiative, riskiest assumption, target user, objective, decision informed
- Screener: 3-5 qualifying questions about behavior, not attitudes
- Intro script (about 2 min): "Thanks for your time. We are learning about [general topic]. Nobody is being evaluated and there are no right or wrong answers; I have no answers to give, I want to understand your experience. Skip any question you like. May we record? It is for internal use only and you can withdraw at any time." Add any legally required storage clause.
- Time budget (illustrative, 45 min): warm-up 5-10, stories 15-20, depth 10-15, close 3-5. Mark which questions to drop if time runs short.
- Layer 1, warm-up: role or situation; confirm profile fit
- Layer 2, stories: "Tell me about the last time you..." + follow-ups (walk me through it, what got in the way, what did you use, how often)
- Layer 3, depth: why (repeat), feelings, motivations, workarounds, other tools and why
- Close: anything we missed, who else should we talk to, may we show you something later
- Interviewer notes: restate to verify, return their questions neutrally, probe vague comparisons, ask why when a problem had no workaround
- Observer questions at the end

Example main questions (household budgeting product, illustrative): the last time you wondered whether you were overspending, and how you checked; how you track spending today and with which tools; the last time you changed a saving habit; any worry about connecting a bank account, and when it last came up.

Review pass before rehearsal: strike every future-tense question, every question that suggests an answer, and every question asking the user to design the product.

## Recruiting micro-survey (in-product)

Shown to a small share of active users in the flow where the problem lives (illustrative: 2-5%), capped per user.

1. One behavior question: "In the last month, how often did you [problem behavior]?" (never / once / 2-4 times / weekly or more)
2. Optional: "What did you do the last time it happened?" (short open text)
3. "Would you talk to us for 30 minutes about it?" yes -> screener -> scheduling link -> incentive sent automatically

Invite the most frequent and most articulate respondents first; keep the answers as evidence (ladder level 2) and as a recruiting pool.

## Request intake (stakeholders)

- Who it is for (segment or customer)
- What problem it solves; how we know
- Expected impact and on which outcome
- Requester, date
- Product owner analysis: tree position, score, status, reason shown back to the requester

## Tree health review (single home)

Score each 1-5 with evidence; review quarterly before the quarterly review.

| Area | What good looks like | Score | Evidence |
|---|---|---|---|
| Outcome | One L1 outcome, measurable and time-bound; credible story from opportunities to it | | |
| Opportunity quality | Real user problems, recent evidence, broken down enough to act on | | |
| Ideation breadth | At least 3 divergent solutions on each prioritized L3 opportunity, compared deliberately | | |
| Portfolio | Mix of small and strategic items; risk split matches goals | | |
| Clarity and use | An outsider can follow outcome -> solution; the tree is used in trade-off and roadmap talks | | |

## Practice self-assessment

| Area | Statement | Rating 1-5 | Comments |
|---|---|---|---|
| Opportunity mapping | The tree is continuous, linked to strategy and the KPI tree, and scored on an agreed cadence | | |
| Risk reduction | We validate problems, keep an assumption map and pick steps by evidence level | | |
| Synthesis | Qualitative findings are synthesized with frequency, severity and quotes | | |
| Ideation | Key opportunities get several divergent solutions before validation | | |
