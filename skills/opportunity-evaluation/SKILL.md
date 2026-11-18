---
name: opportunity-evaluation
description: "Product management: score and rank opportunities (ICE, RICE), size impact, write business cases, build vs buy, pitch bets. Not for code or task estimation."
user-invocable: false
---

# Opportunity evaluation

Evaluation answers one question: what is the best next investment to move our outcome, and how sure are we? Scores and business cases make that conversation explicit and comparable. They never replace judgment and never produce truth.

This skill owns scoring. It applies the canon (output/outcome/impact, the four risks, the confidence ladder, ICE, RICE, the build threshold, the failure base rate) and does not redefine it. **The team's conventions in `product-context.md` win** (scoring model, scale bands, multipliers, vocabulary); the canon is the default only where the team has none. Use the team's words in artifacts.

Neighbors: opportunity cards and the opportunity solution tree live in product-discovery; validation techniques and experiment design in discovery-experiments; the KPI tree in metrics; roadmap and capacity in roadmap-and-teams; resource splits and discovery budgets in operating-model.

## Agent procedure: score and rank a set of opportunities

- **Inputs**: the candidate list; from `product-context.md`: primary outcome metric and baseline, current key results, strategy and bets, what we deliberately do not do, scoring model in use, capacity, evidence sources.
- **Missing a primary metric or baseline**: if interactive, ask (up to 3 questions) before scoring; if delegated, score against a stated assumed metric and baseline, label them assumptions, and return the draft with the open questions.
- **Steps**: 1) strategic filter (Step 1); 2) confirm or calibrate the scales (Step 2); 3) score each item with a one-line rationale and evidence link per dimension; 4) check each score against the rubric and the evidence; 5) sort, mark ties, apply logged overrides; 6) strategy-fit check on the top 3.
- **Output**: the scoring grid below plus a draft decision-log entry ([business-case.md](business-case.md#decision-log-entry)).
- **Stop when**: every item in the filtered set has a defended score and items below the build threshold carry a named next experiment. Then: if interactive, confirm the order with the human before recording the log entry; if delegated, return the grid and the draft log entry marked "draft", with open questions ordered by how much they would change the ranking.

Scoring grid skeleton (one row per opportunity):

| Opportunity | Hypothesis (moves X by ~Y because Z) | I | C (problem / solution) | E | Score | Evidence link | Next experiment |
|---|---|---|---|---|---|---|---|

## Agent procedure: size impact and write a business case

- **Inputs**: one opportunity with its hypothesis; from `product-context.md`: KPI tree path, baselines, team capacity and cost, evidence sources, constraints.
- **Steps**: Step 3 (metric table), then Step 4 (expected value with the ladder multiplier). List counterarguments. Compute anything with more than two operations with a tool and show inputs and formula.
- **Output**: a before/after metric table and a one-page business case:
  1. Problem and target users (share affected).
  2. Evidence per assumption with ladder level; problem confidence and solution confidence stated separately.
  3. Benefit: impact hypothesis and metric delta.
  4. Cost: first-version investment, dependencies.
  5. Risks: riskiest assumptions tagged by risk type, counterarguments, what would change our mind.
  6. Recommendation: build, drop, or what to validate next and at what cost.
- **Stop when**: impact, both confidence levels (with named evidence and the weakest assumption) and first-version investment are stated together, and a recommendation is written. Missing facts are marked "unknown" and listed as open questions; never block on them.

Full template, worked examples, ROI worksheets: [business-case.md](business-case.md).

## Agent procedure: prepare a pitch for buy-in

- **Inputs**: the business case; the audience and the decision they own; decision makers, current roadmap and bets from `product-context.md`.
- **Steps**: Step 6, then run the pitch self-check.
- **Output**: a decision presentation outline ([business-case.md](business-case.md#decision-presentation-outline)).
- **Stop when**: all five self-check components pass, the outline names an explicit ask, shows what the roadmap displaces, and states weak evidence plainly.

**Pitch self-check** (each must be present; name the missing one before sending):
1. **Problem**: who has it, how often, evidence.
2. **Strategic fit**: which declared bet or objective it serves.
3. **Business impact**: behavior change x users affected, translated to a business delta.
4. **Rationale for impact and priority**: numbers with logic, confidence per assumption, why it beats the alternatives.
5. **Action plan with discovery**: the staged ask, the discovery step that de-risks the biggest assumption, its cost, its pass threshold, and what happens if it fails.
When several opportunities compete, add the sequence and the trade-offs.

## Decision rules

- **Facts vs estimates.** Never fabricate facts (baselines, volumes, costs, quotes); ask or mark "unknown". Estimates are required: never answer "not enough data to estimate". Give a number, label it an assumption, attach its ladder level (usually 1).
- **Formal scoring is optional** when the item is cheap and everyone agrees (build and measure), when choosing between solutions to one problem (test them), for irreversible high-stakes trade-offs (business case plus leadership judgment), or with fewer than 5 items (discuss).
- **Multiply** dimensions, never sum or average: a weak dimension must sink the score.
- **Below the build threshold** for the bet's size, the top score is a test order, not a build order.
- **Spend effort by funnel stage** (below); never analyze everything deeply.
- If a whole list has no high-impact items, the problem is upstream: do generative research in the priority outcome.
- If a stakeholder sees bigger impact, raise the size, move the item to the next stage, and ask for their evidence; log the differing assumption as risky.
- Assume most ideas fail (canon: failure base rate); replace it with your own hit rate once you have one.

### Build vs buy (or partner)

Treat it as two opportunities compared on the same grid: same impact, different effort, time to value and risk.
- **Buy or partner** when the capability is not a differentiator for the declared strategy, a mature market solution covers most of the need, and time to value matters more than control.
- **Build** when it is core to how you win, when integration or data control is the hard part, or when no vendor fits without heavy customization (customization debt is build cost in disguise).
- Compare total cost over a realistic horizon: license or usage fees at projected volume, integration, migration, maintenance and the team's opportunity cost, not just first-version cost.
- Add the vendor risks to the viability assumptions: lock-in, pricing changes, roadmap control, data and compliance terms. State the exit cost.
- Validate before committing either way: a time-boxed spike or vendor trial against a pass target, same as any other discovery step.

### Pricing and packaging changes

A pricing or packaging change is an opportunity like any other; score it on the same metric, with stricter viability scrutiny.
- Write the hypothesis on behavior, not price: "segment S upgrades, downgrades or churns at rate R because the value they get changes in this way".
- Size per segment in the metric table: new revenue, cannibalization of existing plans, churn and downgrade risk, and support or sales cost. Net them.
- Viability risk dominates: involve finance, sales and legal before scoring confidence above 2; check contract and grandfathering obligations.
- Prefer reversible tests (new customers only, one region or segment, a time-boxed offer, a fake-door upgrade page) over a full rollout; changes to existing customers' prices are expensive to undo.
- Guardrails: retention of affected cohorts, support volume, and win rate in sales.

## The evaluation funnel

| Stage | Time per item | Output | Typical survival (illustrative) |
|---|---|---|---|
| 0. Describe | 10-20 min | Opportunity card (product-discovery) | All captured items |
| 1. Strategic filter | per review | Items inside the chosen bet's branch of the tree | A few of 3-5 areas |
| 2. Quick score | ~30 s | T-shirt impact and effort, confidence noted (usually 1-2) | Drop high effort, small impact |
| 3. Time-boxed estimate | ~30 min | Business delta from a metric table, rough cost from engineering | Roughly 2 of 5 |
| 4. Low-cost evidence | hours to days | Data analysis, survey, fake door, interviews (discovery-experiments) | Re-score, keep or drop |
| 5. Experiments / business case | days to weeks | Validated impact and investment ask | Goes to roadmap |

"Set aside" means on hold, not killed. The tree may keep growing; the roadmap and backlog may not.

## Step 0: describe before you evaluate

Every candidate needs an opportunity card first (template in product-discovery `templates.md`). When someone brings a solution, walk the chain in reverse: solution -> concrete problem -> broader value space -> expected behavior change and the metric that shows it. Narrow the solution if the problem is narrower. List sibling solutions under the same problem so the chosen one is compared, not assumed. If a link cannot be defended with evidence, go back to problem discovery. Do not compare items at different definition levels (a problem area vs a specified epic).

## Step 1: filter by strategy first

Do not score 40 items and pick the top: a one-point gap at low confidence is opinion. Look at the 3-5 large opportunity areas (L2 of the tree), choose the branch that serves a declared bet, and score only the L3 opportunities inside it. Items one level below the strategic discussion can be delegated to the team.

## Step 2: score with a shared yardstick

Before scoring, agree the one metric the scores serve (and its baseline), what each level means in that metric, and how effort and confidence are measured.

| Model | Use when | Caveat |
|---|---|---|
| ICE | Default (canon: ICE 1-5) | Ease, not effort: higher is always better |
| RICE | Reach differs about 10x across items and can be counted | Never mix with ICE in one ranking |
| Importance vs satisfaction | Comparing needs | Important + low satisfaction = room to win |
| MoSCoW | Release scoping with agreed criteria | Opinion-driven; avoid for opportunities |

**ICE**: Impact, Confidence and Ease each 1-5; score = I x C x E (1-125); scores within about 20% are ties, broken by confidence, then impact, then reversibility. Quick-win override: ease 5 and impact 3 or higher.
- Impact is measured on the team's one primary metric and comes from a written hypothesis backed by sizing. Reserve 5 for rare game changers.
- At opportunity stage, ease answers "how much are we willing to invest for this impact?". A cross-team dependency or new infrastructure drops ease one level. Engineering validates.
- **Ease** is the scored dimension (higher = cheaper); **effort** is the underlying cost and the RICE divisor.

### Confidence from evidence, not feeling

Confidence is the canonical ladder level set by the strongest evidence held for each assumption, never by enthusiasm or "it is strategic".
- **Rate the problem and the solution separately.** Problem confidence: is the need real, frequent and valuable for this segment? Solution confidence: will this solution meet it, be usable, feasible and viable? Report both (for example "problem 3 / solution 1"); the ICE confidence is the lower of the two. High problem and low solution confidence means test solutions; low problem confidence means do not test solutions yet.
- Within each, rate each assumption tagged with one of the four risks and take the **lowest**. Never average.
- Evidence counts only against a pass target set before collecting it. Activities are not evidence.
- A prototype result shows intention, not behavior: a prototype with 5+ users meeting its target reaches level 3 for value risk; level 4 only for usability risk or when combined with commitment such as a pre-sale. It is never movement of the target metric. Re-estimate impact after every discovery step.
- If two items have similar impact and both low confidence, run discovery on both before choosing.

Read [scales.md](scales.md) when calibrating (impact bands, ease shifts, the optional 0-10 log, discovery-step costs). Read [rubric.md](rubric.md) when a team scores weekly or a reviewer or AI agent checks scores.

### Calibrate before use
1. Back-test: score 5-10 completed initiatives and the current backlog. Anchor the cheapest thing ever shipped at ease 5 and the most expensive at 1.
2. If everything is a 5 or a 1, change the impact bands.
3. Review the scales with senior stakeholders and the executive sponsor until they accept them.
4. Freeze the rubric for the cycle; recalibrate between cycles, not sessions.

### Run the scoring
1. Score each in-branch candidate; every cell carries a one-line rationale.
2. Check each score against the rubric and against evidence. If you cannot defend it, lower it.
3. Sort. The result is a rough ordering: 50 is not twice 25.
4. Strategy-fit check on the top 3: advances a bet, neutral, or against. "Our #1 advances no bet" needs a documented trade-off or a re-rank.
5. Apply explicit overrides only (quick win, strategic imperative, dependency, legal), each logged with its reason.
6. Write the decision-log entry; review it against results later and adjust the rubric.

## Step 3: size impact with a metric table

1. Take the KPI tree (path in `product-context.md`; built in metrics) and find the leaf lever the opportunity moves; prefer levers the team controls and can observe quickly.
2. Lay the branch out as a table: rows = inputs, intermediates, root; columns = total and segments.
3. Overwrite one assumption cell, only for the affected segment.
4. Let formulas cascade; read root before vs after, annualized, all else equal.
5. Write the hypothesis: "Users do X because Y is missing. If we do Z, X changes, which moves W by about N."
6. Estimate the first version that can reach the assumed result (team x duration x loaded cost), not the lifetime cost.
7. Present impact, confidence and investment together.

Rewrite vague claims: not "it will improve 10%" but "given X and Y, we estimate +10% because of W and Z"; not "medium risk" but "we assume X, supported by Y; no evidence yet for W".

## Step 4: business case and ROI

Use a business case for costly, high-impact items that need alignment; keep it to a page. List counterarguments and what evidence would change your mind; the main failure is bending the case to prove the idea.

**Expected impact** = annualized impact x success multiplier from the ladder level (canon: 1 = 0.2, 2 = 0.5, 3 = 0.6, 4 = 0.75, 5 = 0.9; team values win). Use the lower of problem and solution confidence. The multiplier rises only when an experiment meets its pre-set target. Discovery value: avoided effort of discarded items, plus impact x (new multiplier - old multiplier).

**Realized team ROI** = measured annualized impact of delivered initiatives / total team cost (maintenance included). Use initiative cost for prioritization, total team cost for ROI. A share of time on maintenance is normal (around a fifth is a common starting point); if it dominates, reduce or delegate it, resize, or declare maintenance mode. Measure the most direct metric. Apply to established products, not pre-product-market-fit startups. Count failed experiments as cost.

## Step 5: portfolio balance

Judge the set, not just the items: mix incremental and larger bets; check the ranked set against the core/adjacent/new split set in operating-model and flag the gap; reserve capacity for maintenance and request triage; keep one primary outcome per team. For the health of the whole opportunity space, run the tree health review in product-discovery.

## Step 6: strategic storytelling for buy-in

Pitch an outcome, not a feature with a date. Use the full story only for large or risky initiatives; routine updates and saying no belong to stakeholder-communication.
1. Decide the ask: roadmap buy-in, discovery mandate, focus, people, or dependency escalation.
2. Context: strategy, the gap or trend, or an external shift.
3. What is compared and on what basis.
4. Hypotheses table: impact with logic, effort, problem and solution confidence with named evidence. State weak evidence plainly; it earns room for discovery.
5. The explicit ask, then optional scenarios (do nothing, invest more, plan A vs B).

Heuristics:
- Stage the ask: "invest about a tenth of X over about a month to validate whether impact Y is real" gets yes where "invest X" gets no.
- Show the roadmap even for one initiative, so what gets displaced is visible.
- Never show bare 1-5 scores to executives; show numbers and branches.
- When a stakeholder disputes an assumption, plug in their number live and see whether the case still holds. Address their risk view (cash exposure, cannibalization) inside the assumptions.
- After launch, retell the same story with measured results.

## Anti-patterns (with the symptom that reveals them)

| Symptom | Problem | Fix |
|---|---|---|
| "This is a 5 to me" | Gut impact | Hypothesis + metric band + sizing |
| Confidence rises after a good pitch, with no new evidence | Confidence as enthusiasm | Ladder level from evidence, weakest assumption |
| One confidence number for an untested solution to a well-known problem | Problem and solution confidence merged | Report both; score with the lower |
| Every item is a 3 or a 5 | Uncalibrated scale | Back-test on past work |
| 40 scored items, debate over one point | Scoring the wishlist | Strategic filter first |
| Top item goes straight to build at level 2 | Score treated as build order | Below the threshold it is a test order |
| "It scored 12" with no rationale | Private method | Publish method and rationale |
| Business case lists no counterarguments | Case bent to prove the idea | List disconfirming evidence |
| Vendor chosen on license price alone | Partial cost view | Total cost, exit cost, vendor risks |

## Questions to ask

- Is this a problem or already a solution, and which outcome does it move?
- How sure are we about the problem, and separately about the solution?
- Does our #1 advance a declared bet? If not, is that a conscious trade-off?
- What is the smallest investment that validates the expected impact?
- When will we review this decision against results?
