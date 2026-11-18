---
name: okrs
description: "Product management: draft, review, run and score quarterly product-team OKRs and key results. Not for engineering SLOs or personal performance goals."
user-invocable: false
---

# OKRs: short-term objectives for product teams

OKRs turn roadmap bets into quarter-long (13 weeks, about 12 working weeks) commitments to measurable outcomes. The objective says where the team wants to go; key results say how it will know it is getting there; initiatives are what it does to move them. The quality lives in the metric choice, the target and the cadence.

Chain: strategic bets (L2) -> roadmap items (L3) -> quarterly objectives -> key results (L1 desired outcomes) -> initiatives and experiments (L4-L5) (canon: levels).

Team conventions in product-context.md (goal system, cycle length, check-in cadence, scoring convention, vocabulary) win; everything below is the default when the team has none. Use the team's words in artifacts.

Neighbors: KPI trees and metric definitions live in `metrics`; roadmap in `roadmap-and-teams`; scoring opportunities in `opportunity-evaluation`.

## Agent procedures

### A. Draft OKRs for a team
- **Inputs:** product-context.md: goal system and quarter dates, strategic bets, Now roadmap items, baselines or KPI tree, teams and ownership. Missing baselines -> no-baseline rule (section 4); missing KPI tree -> `metrics` first.
- **Steps:** check the goal system (section 1); list Now items under each bet; find each item's leaf metric (section 3); write objectives and KRs within limits (section 2); run the seven-point checklist; set baseline, target, ambition type and confidence; write the leap of faith for each team KR (section 3); add a counterweight; list commitments separately. For 0-to-1 work use section 3's learning KRs.
- **Output:** the OKR sheet below plus the trace table from [templates.md](templates.md).
- **Stop when:** every KR has definition, baseline (or the no-baseline rule), target, window, source, one traced L3 item, a confidence level and a stated leap of faith, and counts are within limits. If interactive, confirm open points with up to 3 questions; if delegated, return the draft with gaps marked TODO and the open questions listed at the end.

### B. Review a draft set
- **Inputs:** the draft; product-context.md roadmap and baselines.
- **Steps:** classify each line with the attribute table; apply alarm words and the checklist; check limits, traces and leaps of faith; check targets against the ambition type.
- **Output:** the draft annotated line by line (keep / rewrite / move to initiatives / drop) with a proposed rewrite.
- **Stop when:** every line has a verdict and every failing KR has a proposed fix.

### C. Run a check-in
- **Inputs:** OKR sheet with expected values per check-in; latest actuals.
- **Steps:** fill the check-in report; pick one decision per KR (section 6); test any leap of faith that now has data.
- **Output:** check-in report plus dated progress notes.
- **Stop when:** every KR has a color and a decision; knock-on effects listed for any replaced objective.

### D. Score the quarter and prepare the review
- **Inputs:** final actuals; the OKR sheet; experiment results.
- **Steps:** compute % of delta with a tool; read scores (section 7); state for each leap of faith whether the company metric moved as assumed; write the five-part story per objective; draft the change summary.
- **Output:** quarterly review one-pager from [templates.md](templates.md), presented right after scoring in the final week.
- **Stop when:** each objective has a score, a story, a leap-of-faith verdict and a proposed starting point for next quarter.

### OKR sheet skeleton (inline)

```
Team / Quarter / Goal system:
Commitments (date-bound, ideally none): what | date | scope | teams
Objective 1: <qualitative, ~14 words, traced to bet L2>
  KR 1.1: <metric> from <baseline> to <target> by <date>
    definition + aggregation + source | type roof/moon | confidence 1-5 + evidence
    traced roadmap item (L3) | counterweight | leap of faith: "<KR> moves <company metric> because <assumption>; test at <check-in / review>"
Initiatives (not part of the OKR): bets on how to move each KR
```

Numbers in any example in this skill are illustrative.

## 1. Check the system you are in

- Use the objective system the organization already runs (OKRs, one guiding metric with quarterly goals, tiered goals). Push for change only when goals are delivery-oriented (ask "what should this delivery achieve?" and measure that) or annual-only (keep the annual goal, add a quarterly outcome target under it).
- Acceptable variant: annual objectives and indicators fixed at business-unit level, shared by several teams, with targets re-set each quarter; record the changes.
- Keep OKRs minimal when the team has no measurable lever yet (one milestone KR proving first value, or learning KRs) or the work is fully date- and scope-fixed (track it as a commitment).

## 2. Anatomy and quality rules

| Element | Rules |
|---|---|
| Objective | Qualitative, aspirational, plain language, inside the team's circle of influence, linked to a strategic bet. About 14 words, never over about 21. |
| Key result | Quantitative outcome from real product data, with baseline, target, period and aggregation. Ambitious and relevant. |
| Initiative | Work fully under the team's control. Not in the OKR; it is the bet on how to move a KR. |
| Commitment | Date-bound obligation (regulation, contracted date). Listed separately and flagged; ideally zero, never more than a few. |

| Attribute | Objective | Key result | Initiative |
|---|---|---|---|
| Gives direction, inspirational, understandable by anyone | yes | | |
| High impact | yes | yes | |
| Ambitious, measurable | | yes | |
| Specific scope | | yes | yes |
| Fully under the team's control | | | yes |
| Inside circle of influence, defined start and end | yes | yes | yes |

Decision rule: a draft KR fully under the team's control is an initiative; move it out and ask what number it should move. A draft objective that is just a number is a KR; write the objective it serves.

One OKR set per product team, written by its product, engineering and design leads together.

Limits (canon: OKR limits): 1-3 objectives per team; 1-3 KRs in total preferred; never more than 4 per objective. About 12 working weeks means 3 x 3 KRs is already a new number to watch almost every week. Over the limit: cut KRs that trace to the same roadmap item first.

### Seven-point key-result checklist

1. **Outcome, not output.** "Launch the product" -> "at least 20 users subscribe".
2. **Independent or shared.** Isolate the number from other teams' effects; if impossible, make it a KR common to every contributing team.
3. **Granular.** Measure the opportunity directly (onboarding completion) and reason up the chain (onboarding -> churn -> lifetime value -> revenue).
4. **Well-defined.** Definition, denominator, aggregation (quarter average, end-of-quarter value, last-N-days value) and data source. "Trial activation reaches 5% among users who signed up in the last 15 days", not "improve activation".
5. **Right window.** Small urgent fixes: measure early. Efforts longer than a quarter: slice to a first milestone that shows value this quarter.
6. **Balanced.** Add a counterweight so the metric cannot be gamed (conversion up -> cancellation-rate ceiling).
7. **Challenging and few.**

Alarm words: "and" inside a KR usually bundles two metrics; split it. A KR starting with "launch", "build", "implement", "migrate" is an output; rewrite it.

## 3. Picking the metric

High-level metrics (revenue, lifetime value, NPS) move little per initiative and lag by months: useless as a 12-week bet. Descend the KPI tree (built in `metrics`) to a **leading leaf** the team can move and see moving within the quarter; report the lagging parent upward.

1. For each roadmap item (L3), find the leaf it moves; that leaf is the KR. Each KR traces to exactly one L3 item.
2. Two items pointing at the same leaf compete for one KR: compare them there (`opportunity-evaluation`). An item pointing at no leaf has no KR yet: add a node or question the item.
3. Agree the metric definition with stakeholders so everyone shares one success criterion.

| | Leading (use as KR) | Lagging (report, don't commit on) |
|---|---|---|
| Place in tree | Leaf, near the team's work | Root or upper nodes |
| Feedback | Days to weeks | Months to quarters |
| Noise from others | Low | High |

### The leap of faith between team KR and company objective

Almost every team KR rests on an untested belief that moving it moves the company metric above it. Make that belief explicit instead of hiding it in the tree.
- **State it** per team KR, one line: "If <team KR> moves from X to Y, <company metric> moves by about Z, because <causal assumption>." Give it a confidence level (canon: confidence ladder) and the evidence.
- **Pick its test** at drafting time: which parent metric, over what lag, compared against what (cohort, holdout, prior quarters).
- **Test it** at each check-in once data exists and at the quarterly review: KR hit and parent moved -> belief strengthened, keep the KR; KR hit and parent flat -> the leap failed, the KR stops being a proxy next quarter (pick another leaf or rework the tree); KR missed -> the leap stays untested, say so.
- A low-confidence leap on a large investment is a discovery task, not an OKR to commit on.

### 0-to-1 work: showing progress without a revenue number

Before product-market fit, outcome metrics are tiny, noisy or absent. Do not fake them, and do not fall back to output KRs.
- Use **leading indicators** that predict the eventual outcome: adoption by the target segment, recurrence (users coming back unprompted), first willingness to pay. Set a threshold, not a growth curve.
- Add **validated learnings as KRs**: "the N riskiest assumptions are each confirmed or rejected with behavioral evidence by week 10". The result is a decision (continue, pivot, stop), not a count of interviews.
- Run short experiments looking for recurrence and monetization rather than a grand plan; report learnings at every check-in.
- Graduate to normal outcome KRs once a leading indicator holds for two consecutive check-ins.

## 4. Targets and confidence

Start from the **baseline**. Progress is share of the delta: baseline 2%, target 3%, actual 2.5% -> 50%.

**No baseline yet:** never invent a target.
1. Data collectible in the first 2-4 weeks: target = "baseline measured by week 4, plus X%"; fix the absolute number at the first check-in after week 4 and record the change.
2. No data possible this quarter: first KR is "baseline measured and published by week N" plus a learning goal.
3. Never score a KR whose target was set after the actual was known.

| Ambition type | Target setting | Success looks like |
|---|---|---|
| Roofshot | Hard but achievable | ~100% |
| Moonshot | Well above what seems possible (rule of thumb: 30-40% above) | ~60-70% |
| Commitment | Negotiated scope, fixed date | 100% |

Some cultures treat 100% as good work and 120% as the stretch; pick one convention and say it.

Negotiation: leadership states the company draft and ambition; teams propose metric and expected contribution; leadership checks the sum reaches the ambition and challenges; land where the team still believes the number. Never tie OKRs to pay (it drives sandbagging). State confidence per target on the 1-5 ladder with evidence.

## 5. From roadmap to OKRs and across teams

1. Map the quarter's Now items under their bets: a bet to one objective, several items under one objective, or separate.
2. Derive KRs from items, each KR tracing to one item.
3. **Regroup by team**: objectives land on teams that own a lever. "Fewer failed invoice payments" becomes for checkout "make paying an invoice hard to get wrong" (failed card payments 6% -> 4%) and for notifications "customers know before a payment fails" (cards updated before due date 20% -> 45%).
4. Cascade by contribution: each team objective traces to a company KR; the same company objective yields different team KRs by role; teams that must jointly achieve a result co-own the KR.
5. Publish all OKRs openly.

**Dependencies.** Plan joint efforts at a high level: KR -> candidate solutions -> dependencies per solution -> one negotiation with all teams at once in the final week (section 6) -> shared tracker (columns in templates.md). Close ambition and dependency agreements together.

If the provider says no, the requester decides: one of several routes -> switch route; amplifies the result -> lower the ambition; blocks all progress -> drop the KR this quarter; fixed-scope commitment -> both teams carry it, or escalate. The provider judges requests by its own objectives: serves them -> reprioritize; serves only the global metric -> consider rewriting its KR toward it; serves nothing it owns -> escalate.

Health: measure dependency load (share of items needing another team; dependent items commonly take several times longer). Frequent escalations mean unclear strategic context. Reduce dependencies structurally: a sub-metric each team moves alone, decoupled architecture, embedded shared capacity, internal open source.

## 6. Cadence

Default quarterly cycle (canon: quarterly cycle). The final week of quarter N is also week -1 of quarter N+1.

| When | What |
|---|---|
| Weeks -4 to -2 (= weeks 10-12 of N) | Planning for N+1 on **forecast scores** of N: leaders review bets and ambition (-4); company objectives drafted (-3); team drafts, misalignment surfaces (-2) |
| Final week (week 13 of N = week -1 of N+1), first | **Scoring** of N and practice retrospective |
| Final week, then | **Quarterly review** for N+1: aligns on drafts using the actual scores, plus dependency negotiation |
| Week 1 of N+1 | Final OKRs published; adjust any target that the actual scores changed versus the forecast |
| Every 2 weeks | Check-in (monthly is acceptable for stable teams with slow-moving metrics) |

Forecast score = each KR's latest actual extended along its trend to quarter end; mark it as a forecast. Keep the transition cheap; a long meeting-heavy cycle signals weak strategy. Variant for heavy cross-team dependencies: spread preparation across the whole quarter in four three-week phases (direction, planning, dependencies, closing), only when the four-week run-up keeps ending with open dependencies; record it as a convention.

### Check-ins

Product changes need release and result time, so weekly forced check-ins waste senior time. Every two weeks by default; monthly when the team is stable and its metrics move slowly. Each one:
1. What we did, impact on each KR in numbers, what we learned.
2. Traffic-light confidence per KR against the expected trajectory set at kick-off.
3. Decide: on track -> no action; lower impact but within normal -> record the failed hypothesis, try another tactic; learning invalidates the objective -> replace or remove it and list knock-on effects (dependent teams, budget that assumed the result).

Record a dated progress note per KR. Change an objective to stop chasing something proven pointless, never for convenience. Make sure people whose decisions depend on the result receive it.

## 7. Scoring and the quarterly review

Read the score (stretch convention):

| Score | Likely meaning | Next quarter |
|---|---|---|
| ~100% | Sandbagged target or luck | Raise ambition |
| ~70% | Good work, well-set target | Keep calibration |
| ~30% | Underperformance or over-aggressive target | Inspect hypotheses and estimates |
| ~0% | Attention went elsewhere | Ask why it was in the set |

The review aligns rather than decides. One short story per objective: (1) we aimed to move I from X to Y; (2) we focused on these opportunities expecting this impact at this confidence; (3) we invested this much; (4) the result was Z, W% of the objective, and the leap of faith held or not; (5) what else we learned and what changes in the opportunity space and roadmap. Open the next sheet with a change summary versus the previous quarter. Report the leaf result and show through the KPI tree what it means for the top metric.

## 8. Anti-patterns with a detection symptom

| Symptom | Fix |
|---|---|
| KR text starts with a verb like build or launch | Ask what it should achieve; measure that |
| KR is revenue or NPS for a single team | Descend to a leaf the team moves |
| Team KRs never compared with the company metric they serve | State and test the leap of faith |
| 0-to-1 team reporting features shipped | Leading indicators plus validated-learning KRs |
| Planning starts on day 1 of the quarter | Start at week -4 with forecast scores |
| Review held as a decision meeting separate from scoring | Score first, then review, same final week |
| Same number hit at 100% every quarter | Sandbagging; decouple from pay, raise ambition |
| Many "pending" dependencies at kick-off | Those KRs are not ready; resolve or drop |

## 9. Questions worth asking

- Which leaf does this roadmap item move, and will we see it move within the quarter?
- What do we believe this team KR does to the company metric, and how will we know?
- Who else influences this number, and do they share the KR?
- Which KRs die if another team says no, and what is the other route?

Templates (OKR sheet with example, trace table, dependency tracker, check-in, review one-pager): [templates.md](templates.md). Read when producing a full artifact.
