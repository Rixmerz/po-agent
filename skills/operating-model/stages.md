# Stage-by-stage playbook

Describe each stage as: inputs -> activities -> outputs -> outcome -> how to measure. Cycle times vary with product and organization maturity. Techniques themselves live in sibling skills (vision-and-strategy, okrs, roadmap-and-teams, product-discovery, discovery-experiments, opportunity-evaluation, metrics, delivery); this file covers how each stage is run as part of the system. Team conventions in product-context.md win over the cadences and scales here; the canon is the default.

## 1. Direction

| Element | Content |
|---|---|
| Inputs | Product vision (5 years, reviewed yearly), company mission and vision, stable models (KPI tree, product model, segments, jobs to be done, macro journey) |
| Outputs | Strategy (2 years, 1-3 strategic bets) with high-level objectives, 12-month roadmap, team structure and resource distribution, team OKRs |
| Outcomes | Higher expected return on product investment; better alignment |
| Owners | Product leadership trio (product, engineering, design leads) |

Cadence:
- **Annual**: strategy exercise just before the year (startups may run it more often; tie to the budget cycle where one exists). Minimum: reset annual objectives. Adjust teams for budget or strategic reasons. Budgeting is not a product process, but product leadership must be present and shape resource requests.
- **Quarterly**: planning for the next quarter overlaps weeks 10-12 on forecast scores; the final week holds scoring and the practice retro, then the quarterly review (results against hypotheses, learnings, roadmap update, agreed OKR drafts, strategy check) with dependency negotiation; final OKRs in week 1 (cycle: SKILL.md section 3).
- **Every 2 weeks**: OKR and plan check-ins (monthly is acceptable for stable teams).
- Strategy is continuous even though it has a definition moment; refine it as results arrive.

Measure:
1. Artifact quality via an assessment (does strategy focus on few opportunities? do OKRs link to the top metric?).
2. Expected return: expected gain next year per unit of product-organization investment vs last year's achieved, excluding one-off effects.
3. Alignment: % of resources per strategic bet; total share on strategy.

## 2. Opportunity space

| Element | Content |
|---|---|
| Inputs | User research, data insights and experiments, benchmarks and market data, stakeholder requests, strategy changes, stable models |
| Outputs | Mapped, defined and evaluated opportunities; assumptions map |
| Outcome | More evidence-guided decisions; fewer unvalidated decisions (predictability) |
| Owners | Team trio jointly; the product owner spends most time. One tree per team; if teams share outcomes and depend on each other, share one space or a common top led by a coordinating leader |

Conventions to fix before choosing a tool:
1. Root (often a team tied to a north-star metric, so team = outcome).
2. The canonical tree levels across teams (L0 impact to L5 assumption; canon: tree levels).
3. Boundary with the work tracker (for example, solutions link to epics).
4. Statuses with required fields, and 5. one shared template for all teams: use the opportunity card and its statuses from `product-discovery` (templates.md, "Opportunity card").

Tool trade-offs: whiteboard (visual hierarchy, weak typed fields), spreadsheet (scoring, weak hierarchy), roadmapping tool (descriptions and typed columns, some hierarchy, roll-ups), dedicated tree tools (visual tree, tags). Conventions matter more than the tool.

Lifecycle (capture, refine, plan, de-risk, delivery, result): the stage table lives in `product-discovery` (templates.md, "Opportunity lifecycle and status vocabulary"). The operating model only fixes when each stage happens in the cadence: capture continuously, refine before the quarterly review, plan at the review, de-risk at the end of each discovery step, link at delivery start, compare results at the end of the evaluation window.

Rules:
- Keep capture light; heavy capture rules starve the tree.
- If an outcome has few opportunities, run broad exploratory research.
- A pile of unrefined items means intake outpaces processing; refine before planning.
- Deviation from hypothesis is a learning signal, not a failure measure.
- Request intake: teach stakeholders the tree and priority branches; offer one explicit channel (short form, ticket, or periodic session); show where the request landed and when it will be decided. Never use the backlog as the request inbox.

Health metrics (each team sets its own standard; discovery-side metrics: SKILL.md section 6): new opportunities per quarter; % of outcomes with a healthy number of opportunities; refined vs unrefined share; % of next-quarter opportunities at confidence level 3 or higher; average deviation from quarterly hypotheses; % of roadmap items with definition and evaluation.

## 3. Discovery

| Element | Content |
|---|---|
| Inputs | Team OKRs, defined and evaluated opportunities, assumptions map |
| Outputs | Insights and evidence; a solution direction that meets the build threshold for its size (not a PRD: detailed requirements belong to the `delivery` skill) |
| Outcomes | Less waste, less risk, more ideas evaluated |
| Owners | Trio; product leans to viability, design to value and usability, engineering to feasibility; jointly accountable |

Sub-steps: prioritize opportunities for discovery -> refine riskiest assumptions -> run cheap discovery steps -> track steps -> update opportunities -> communicate.

Capacity and depth funnel (this file is the single home of discovery capacity planning; illustrative costs, calibrate locally):
| Depth | Typical effort |
|---|---|
| Initial assessment | ~0.5 h |
| Sizing evidence (data, users, competitors) | ~3 h |
| Evidence generation (tests, prototypes) | ~3 days (~24 h) |
| Serious experiment | ~80 h |

With ~16 h per week of discovery, a week holds, for example, 6 assessments + 4 sizings, or one fifth of an experiment. Few items reach deep stages; choose deliberately.

Allocation by roadmap column (Now = current quarter, Next = following, Later = 2-4 quarters out): Now items get final-solution validation (~half the week); Next items get data analysis, surveys, sizing; Later items get only triage, cheap benchmarks or exploratory talks with no prototypes. Always reserve time for request triage and a standing share for generative discovery so the pipeline does not dry up.

Discovery board (separate from the delivery tracker): new -> parked -> ready to analyze -> in analysis (~3 h: assumption mapping, problem exploration, assessment doc) -> generating evidence (~3 days, only if capacity exists and the item is near on the roadmap) -> in roadmap -> in progress -> released. Discard or park exits after assessment and after sizing. Show capacity next to the board (hours per stage per week) so an inserted urgent item visibly displaces something. Attach a short written playbook to each column.

Rules: judge discovery by learning per hour, not by interview count. Cheap, low-risk ideas: ship and observe. Define success criteria before each step. Communicate weekly or biweekly: what we did, what we learned, what is next. Reuse delivery ceremonies for discovery planning.

Measures: the discovery practice metrics in SKILL.md section 6 (process and effectiveness), plus share of steps with real customers.

## 4. Delivery

| Element | Content |
|---|---|
| Inputs | Solution definitions from discovery, small optimization items, technical requirements (refactors, larger bugs) |
| Outputs | Thin, high-quality product increments reaching users |
| Outcome | User behavior change, then business result |
| Owners | Delivery team; the product owner owns backlog and hypotheses (practices: `delivery` skill) |

Elements: one backlog with all work the team spends time on (including engineering parts of experiments), sized to a sprint or a few, refined at the top; board columns mirroring the real process, optionally ending in "released" and "measured"; definition of done including tests, docs, support readiness and go-to-market materials; rituals: refinement, planning, daily sync, review, retro grounded in data.

Review capacity: when code or content generation is cheap (AI agents), throughput is capped by human review. Size the review load per sprint, watch review queue time, and do not count generated-but-unreviewed work as progress (illustrative: automating half the tickets may cut lead time far less than half if reviewers scrutinize machine output more).

Practices: slice vertically (workflow stage, geography, segment or % of users, happy path first, options, one platform first); per slice write a hypothesis with a numeric threshold; if a first slice gets no usage in ~2 weeks, stop investing; tag tasks by type (feature, maintenance, quality); broadcast every 1-2 weeks with "shipped" (what, screenshot, hypothesis) and "measured" (results of earlier releases).

Value measures (preferred): frequency of deploys carrying a customer-value hypothesis; epic lead time (slicing signal); maintenance share (illustrative alarm level ~40%: refactor, modernize, or move chores out); effort by strategic bet; value delivered per quarter at constant team size (time to money). Flow and engineering metrics (lead time, throughput, WIP, time blocked, deploy frequency, change failure rate, recovery time) explain what blocks value; they are not the goal.

## 5. Optimization

| Element | Content |
|---|---|
| Inputs | Goals, product data (release impact, behavior, seasonality), competitor benchmarks, stable product model and metric tree (method: `metrics` skill) |
| Outputs | Ranked optimization opportunities with impact hypotheses; updates to the opportunity space |
| Outcome | Maximum value from what already ships until returns diminish |
| Owners | Product owner with analyst; trio |

Ritual: weekly dashboard review with precise metric definitions (formula, unit, window, owner). Compare against previous period, target, dimensions, cohorts and benchmarks; pair with qualitative evidence. Route findings: small, well-understood changes go to the optimization backlog; larger gaps enter the opportunity lifecycle. Every candidate gets a number and a confidence level (canon: confidence). When the next optimization adds little (local maximum, flat S-curve), switch effort to a new opportunity.

Classify each finding:
- **Reactive**: something changed (a drop over time, a miss against target or against a past initiative's expected impact). Find the cause first.
- **Proactive**: a comparison shows one group, segment, channel or competitor doing better. Size the gain as pulling the weaker group toward the better one.

Sizing an optimization (always commit to a number with a confidence level; express it as a relative lift on a stated baseline). Anchors, strongest first when available:
1. Gap between segments (illustrative: one group converts at 10%, another at 12%, so up to a 20% relative lift for the weaker group).
2. A benchmark: industry or competitor figure. Being below the market average is a strong sign the gap is closable; target a share of the gap, not all of it.
3. The result of a similar earlier initiative.
4. Qualitative signal (illustrative: most interviewed users name the same problem).
Confidence is low for one analog or a guess, medium with strong qualitative backing, and rises as you test.

Expected capture rises across releases: the first release captures part of the hypothesized value (illustrative: 50%), later iterations raise it (60, 70, 80%). Rank items by hypothesized impact; often the first few capture most of the value and the rest are never built. When the next increment adds little, switch to a new opportunity.

Measures: optimization items tagged and counted per quarter; effort vs outcome achieved; gap closed to benchmark and to the opportunity's full hypothesized value.

## Stage hand-offs (the loop)

| From | To | What passes |
|---|---|---|
| Direction | Opportunity space | Strategic focus, OKRs, priority branches |
| Opportunity space | Discovery | Planned items with discovery priority and assumptions |
| Discovery | Delivery | Solution direction at or above the build threshold, evidence |
| Delivery | Optimization | Released increments with hypotheses and tracking |
| Optimization | Opportunity space | Results vs hypotheses, new optimization opportunities |
| Opportunity space | Direction | Learnings and rescored map at the quarterly review |
