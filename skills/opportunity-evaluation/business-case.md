# Business case templates and worked examples

All figures in the worked examples are illustrative.

## Metric-table template

| Row | Total | Segment A | Segment B | Formula |
|---|---|---|---|---|
| Input: volume (visits, tasks, accounts) | | | | from dashboard |
| Input: rate (conversion, share automated) | | | | **assumption cell** |
| Intermediate: derived volume | | | | volume x rate |
| Intermediate: unit value or cost | | | | from dashboard |
| Root: revenue or cost per month | | | | derived x unit |
| Delta per month / per year | | | | after - before, x12 |

Copy the table into "before" and "after" columns, change only the assumption cell for the affected segment, and read the root delta. Inputs from dashboards are facts: if one is missing, ask or mark it unknown; never invent it.

## Worked example: invoice matching automation (cost)

A finance-operations team matches supplier invoices to purchase orders by hand.

| Row | Total | Single-line invoices |
|---|---|---|
| Invoices per month | 20,000 | 12,000 |
| % matched automatically (**assumption cell**, 0 before) | | 60% after |
| Invoices handled manually | 20,000 -> 12,800 | 12,000 -> 4,800 |
| Avg minutes per invoice | 6 | 4 |
| Manual hours per month | ~1,733 -> ~1,253 | 800 -> 320 |
| Loaded cost per hour | 40 | 40 |
| Operating cost per month | ~69k -> ~50k | 32k -> ~12.8k |

- Delta: ~19k per month, ~230k per year.
- First-version investment: a full build (four people for one quarter, ~240k) is out of proportion, so the first version targets only the top 20 suppliers with two people for two months at ~20k per person-month (~80k).
- Evidence: product data on invoice formats (deep analysis, ladder 3 for the feasibility assumption); value to the finance team rests on two interviews (ladder 2). Confidence = lowest = 2.
- Expected value: ~230k x 0.5 = ~115k per year against ~80k. Next step: a manual matching pilot on one supplier group to test the 60% rate before building.

## Worked example: add-on upsell by segment (revenue)

- Assumption: 5% of accounts that never open the reporting area would buy a reporting add-on if offered in context.
- Apply each segment's observed purchase behavior: small accounts convert more often, mid-market accounts pay more per seat, so the segment columns change the answer.
- Table columns: total, small, mid-market (8,000 accounts = 7,000 + 1,000). Rows: accounts not using reporting, offer views, conversion, add-on price per month, new monthly revenue.
- Result: most of the revenue comes from the smaller mid-market segment, which shifts where the first version should launch.

## Worked example: funnel revenue (online store)

Rows, top to bottom: visits; landing-to-search conversion and visits reaching results; results-to-detail; detail-to-checkout; checkout-to-sale (with the count at each step); total conversion; items per sale; average item value; revenue per sale; revenue. Columns: total, organic, paid (paid usually converts worse). Levers live at the leaves: search response time, relevance of the first results, click ratio in the first positions.

## Worked example: two-sided booking platform funnel model

Inputs at the top (revenue target, commission per booking, number of active providers), then booking requests per provider, request-to-booking conversion, visits needed per request, paid visits needed, cost per visit, acquisition budget (absolute and % of revenue); then new vs returning customers, each with its own conversion rates, the core completed-booking metric, and totals. Color each input cell by confidence (ladder level) and add a commentary column ("high confidence in the model structure, low in the exact conversion rates").

## Converting non-revenue work to money

| Work type | Method |
|---|---|
| Developer efficiency refactor | % dev-time saved x annual team cost (know the current maintenance share) |
| Design system / UI reuse | Past frequency and cost of similar UI work x expected reduction |
| Delegating an operational chore | Task hours x frequency x 12 x hourly cost |
| Stability or speed | Through customer success (conversion, retention) to revenue |
| Waiting time (tools, builds, machines) | Hours wasted x hourly cost |
| UX satisfaction | Only via a modeled satisfaction-to-retention or repurchase link from past data |

## One-page business case

1. Problem and target users (share of users affected).
2. Evidence held per assumption and its ladder level; problem confidence and solution confidence stated separately.
3. Benefits: impact hypothesis and metric delta.
4. Costs: first-version investment, dependencies.
5. Risks: riskiest assumptions (tagged value, usability, feasibility or viability), counterarguments, what would change our mind.
6. Feasibility.
7. Recommendation: build, drop, or what to validate next and at what cost.

Example of a correct "no": an integration that helps ~5% of users at high cost and technical risk is deprioritized.

## Future ROI worksheet

| Initiative | Annualized impact | Ladder level | Multiplier | Expected impact | Effort cost | Status (planned / discarded) |
|---|---|---|---|---|---|---|

Multipliers (canon: confidence ladder; team values win): 0.2 / 0.5 / 0.6 / 0.75 / 0.9 for levels 1-5. Discarded rows contribute avoided effort. A validation round that meets its target and moves an item from level 1 to level 2 raises expected impact 2.5x.

## Realized team ROI worksheet

| Period | Initiative | Metric change measured | Annualized money impact |
|---|---|---|---|
| Total | | | sum |

Team ROI = total / full team cost for the period (initiatives + maintenance + small requests).

## Decision presentation outline

1. **Ask** (state it first in your notes): approval, discovery mandate, focus, resources, or dependency escalation.
2. **Context**: current strategy, gap or trend, external shift.
3. **Items and criteria**: what is compared, on what basis (impact plus bottlenecks, dependencies, migrations).
4. **Hypotheses table**:

| Opportunity | Impact (number + logic) | Effort / investment | Confidence (ladder level) | Riskiest assumptions and evidence |
|---|---|---|---|---|

5. **Roadmap view**: what moves in, what is displaced.
6. **Conclusions**: exactly what the audience must do.
7. **Scenarios** (optional): do nothing, invest more, plan A vs B.

Staged ask pattern: "Spend about a tenth of the full budget over about a month to test whether the expected impact is real; full investment only if the test passes threshold T."

## Decision log entry

- Date, participants.
- Final ranking with per-dimension rationale (rubric line + evidence cited).
- Strategy flag per top item: advances / neutral / against (trade-off stated).
- Overrides and why.
- Accepted risks and mitigations.
- Checkpoint: metric, target, review date.
