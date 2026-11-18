---
name: product-foundations
description: "Product management: core PO model: outcome vs output, the four risks, the product loop, principles, done, canon scales. Not for software architecture."
user-invocable: false
---

# Product foundations

The job: build something users value that also sustains the business. Either half alone fails. A product users love with no return is a hobby; a revenue idea users will not adopt is waste. Every recommendation must name both sides.

## Agent procedure: frame a request

When handed a feature or request, rewrite it before acting.

- **Inputs**: the request as given; `product-context.md` if present; any evidence the user supplies.
- **Steps**:
  1. Restate the request in one line.
  2. Fill the six framing points, marking each unknown as an assumption tagged with its risk:
     - **Problem**: whose pain, in their words, and what evidence shows it exists and matters?
     - **Outcome**: which user behavior should change, by how much, by when?
     - **Impact**: which business metric follows, and through what formula or hypothesis?
     - **Risk**: which of the four is largest, and what is the cheapest test?
     - **Alternatives**: at least three ways to reach the outcome, including doing nothing or removing something.
     - **Fit**: which strategic bet does it serve? If none, say so and propose parking or declining.
  3. Rate confidence on the 1-5 ladder and compare with the build threshold for the bet's size.
  4. Recommend build, experiment (name it and its pass target), park or decline.
- **Output**: a short block with the six points, confidence level and recommendation. If the requester insists on the solution, keep it as one alternative with a hypothesis and a measurement plan.
- **Stop when** every point is filled or marked unknown with the question that would resolve it. Do not invent data. If interactive, ask at most three questions; if delegated, return the draft with its open questions.

Questions the rules above do not already cover:
- Which of my beliefs here come from a vivid anecdote rather than evidence?
- Did the last thing we shipped move the metric we predicted?
- If it hits or misses, what will we do differently?

## Output, outcome, impact

| Stage | What it is | Owner | Examples |
|---|---|---|---|
| Output | What the team ships | The team | Story, epic, feature, release |
| Outcome | What changes for customers when they use it | Customers | Problem solved, new possibility, **behavior adopted or changed** (retention, deeper usage, conversion) |
| Impact | What changes for the organization | The business | Revenue, margin, cost, financial ratios |

Outputs create outcomes only when customers use them; outcomes create impact. Judge work at the outcome and impact end.

- More shipped is not more value. Launch applause is not evidence.
- What users ask for is not necessarily what they need. A request is an input, not validated value.
- Product titles do not make a team product-led. Ask: does it own a result, or process requirements?
- Base rate: a commonly cited estimate is that most ideas (roughly two thirds or more) do not move their target metric. Test early; replace it with your own team's hit rate (canon: failure base rate).

## The four risks

Fixed names: value, usability, feasibility, viability risk. Before committing build capacity, name the largest risk and the cheapest way to retire it.

| Risk | Question | Typical cheap test |
|---|---|---|
| Value | Will they want to use or buy it? | Interviews, fake door, concierge |
| Usability | Can they figure out how to use it? | Prototype test with ~5 users |
| Feasibility | Can we build it with what we have? | Spike, tech review |
| Viability | Does it work for the business (cost, legal, sales, brand, unit economics)? | Stakeholder review, cost model |

In software most things are buildable, so feasibility is usually the least uncertain. Spend attention on value and viability first. Techniques per risk: `discovery-experiments`.

## The loop: direction, discovery, delivery, optimization

```
vision -> [choose opportunities] -> opportunities + objectives
       -> [validate solutions]    -> validated solution
       -> [build and iterate]     -> measured results
results feed back to the solution, the opportunities, and the vision
```

| Phase | Decision it improves | Hands forward | Missing-phase symptom |
|---|---|---|---|
| Direction | Which few problems are worth solving now | Opportunities and objectives | Every team chases its own problem; objectives rewritten each quarter |
| Discovery | Which solution actually solves the problem | A solution backed by customer evidence | Building on "this will work" (the most often skipped phase) |
| Delivery | How to ship the smallest useful increment | A release in users' hands | Big batch, or a project sliced internally but released at the end |
| Optimization | Is the target result reached? | Measured results and learning | Ship and move on; results reported but never acted on |

- Phases loop; they are not a waterfall.
- Optimize for **time to value** (user or business result), not time to market. Fast building matters only as a means.
- Before adopting any practice or framework, name the phase it serves and the decision it improves. Choose by need and context, not fashion (B2B discovery may lean on interviews; consumer discovery on smoke tests).
- A leader saying "build X" is not a direction input. Ask for the problem and the result behind it.

## Five operating principles

Principles survive context changes (new segment, new strategy) that break detailed process documents. Check the behaviors; treat each missing one as a coaching target. Full checklist, self-assessment sliders and first moves: [principles.md](principles.md).

| Principle | Observable when present | Red flag |
|---|---|---|
| Outcome orientation | Goals written as results; teams evaluated on results; teams may decline requests that do not serve their goals; new work balanced with optimizing or removing what exists | "Done" means shipped; goals read "build X" |
| Transparent evidence | Every opportunity has size, risk and confidence; all evidence shared, including what argues against the favored option; large items wait for high confidence; results compared to the hypothesis | Decide privately, then announce; cherry-picked data |
| User centricity | Whole team talks to users and runs experiments on a regular cadence (weekly is a good benchmark); opportunities come from users, not only stakeholder asks; debates settled by what users did | "I think" wins; a researcher hands off findings |
| Diverge, then converge | Options widened before choosing in every phase; strategy centers on a few problems; one opportunity branch at a time; at least three ideas per risky opportunity | 40 problems in the strategy; first idea shipped |
| Think big, work small | Long-term vision broken into short iterations that each reach real users and trace to strategy | Months-long reveal; endless tweaks with no horizon; fake sprints |

If teams are rewarded for delivering X, expect no discovery. Rewarding results creates the demand for it.

## Definition of done

Work is done when the target outcome is reached, or when the team has learned it cannot be. Release is a midpoint.

- Commit to a result by a date, not a feature by a date. Launch well before the window closes so iteration time remains (for a quarter, aim to ship the first increment in the first half).
- Each release states: the hypothesis, the metric, the expected move, the review date, and what action follows a hit or a miss.
- If results produce no action (no iteration, no learning, no stop), the team is still in project mode.

## Canon: shared terms and scales

Every skill uses these. Full definitions, mappings and examples: [glossary.md](glossary.md). If a sibling skill disagrees, glossary.md wins. The team's own conventions in `product-context.md` override the canon; the canon is the default.

| Topic | Canonical choice |
|---|---|
| Risks | Value, usability, feasibility, viability (that order) |
| Discovery terms | Opportunity (customer need) -> solution -> assumption (tagged by risk) -> experiment (pass target set first) |
| Tree levels | L0 business impact, L1 desired outcome (KRs measure here), L2 opportunity area (strategic bet, roadmap swimlane), L3 opportunity (roadmap item), L4 solution, L5 assumption and experiment |
| Strategy term | "Strategic bet", 1-3 per strategy. Avoid drivers, focus areas, pillars, themes, axes |
| Horizons | Vision 5 years; strategy 2 years; roadmap 12 months; quarter 13 weeks |
| Now / Next / Later | Current quarter / following quarter / 2-4 quarters out |
| Quarterly cycle | Weeks -4 to -2 (overlapping weeks 10-12 of the current quarter) plan the next one on forecast scores; week 13 = week -1: scoring and retro, then quarterly review and dependency negotiation; week 1 final OKRs; check-in every 2 weeks (monthly for stable teams) |
| OKR limits | 1-3 objectives per team; 1-3 KRs total preferred; max 4 per objective |
| Confidence | 1 opinion, 2 signal, 3 demand evidence, 4 solution evidence, 5 proven. Low = 1-2, medium = 3, high = 4-5. A prototype alone caps value risk at 3 |
| Build threshold | Small and reversible: 2. Medium (up to one team-quarter): 3. Large or hard to reverse: 4. Full rollout: 5 |
| ICE | Impact, Confidence, Ease each 1-5; score = I x C x E (1-125); ties within ~20%; quick win = ease 5 and impact >= 3 |
| RICE | Reach per quarter x impact (3/2/1/0.5/0.25) x confidence % (100/80/50/20) / person-months. Use only when reach varies 10x and is countable |

Evidence rules:
- Activities are not evidence. Interviews count only against a pass target set beforehand.
- Spend discovery where impact is high, confidence low and build cost high; for small reversible changes, ship and measure.
- Name the bias at play (recency, confirmation) and share all evidence, including what argues against the favored option.
- After release, compare result to hypothesis to calibrate your ratings.

## Top anti-patterns

| Anti-pattern | Fix |
|---|---|
| Roadmap as dated features chosen by opinion | Frame around problems and target results (`roadmap-and-teams`) |
| Team handed a solution, then held to outcomes | Hand over the problem and target; involve the team before the solution is fixed |
| Discovery as a checkbox that never changes a decision | Count only discovery that tests a real risk and could kill or change the plan |
| Ticket dictates the solution | Ticket states context, user pain and target; solutions ideated after |
| Ship and move on | State expected impact up front; review it after launch |
| Measuring the team by features shipped | Measure by outcomes |

Diagnosing a team's model and the full anti-pattern catalog: [operating-diagnosis.md](operating-diagnosis.md). Piloting a change toward outcomes, and designing the operating playbook (stages, cadences, quarterly review): `operating-model` skill.

## Know the product space

Good fast decisions come from preparation, not decision-time effort. Keep building: user empathy (continuous contact), domain knowledge (market, competitors and substitutes, technology, regulation, unit economics), and creativity. Profile the product's context before choosing any technique. Context profile, business-model notes and the knowledge checklist: [business-context.md](business-context.md). Product-specific facts live in `product-context.md` at the repo root (created by `po-init`); read it first when present.
