---
name: metrics
description: "Product management: KPI trees, north star, funnels, cohorts, A/B test sizing, post-launch reviews. Not for app telemetry, dashboards or CI."
user-invocable: false
---

# Metrics

A launch "worked" only against a number written down before anyone looked at the dashboard. This skill is the home for how the product owner defines, reads and reports that number. Scoring scales live in `product-foundations` (canon: scoring); objectives and key results live in `okrs`. The team's conventions in `product-context.md` (metric names, windows, significance level, review cadence) win; what follows is the default.

**Compute, do not estimate.** Any number that takes more than two operations (sample size, significance, funnel losses, deltas, cohort rates) is computed with a tool, such as `python3` through Bash, and shown with its inputs and formula. Never read an actual from a target file; measure it from the designated source or mark it TBD.

## When not to use

| Need | Go to |
|---|---|
| Objectives, key results, check-ins, counterweights | `okrs` |
| Ranking opportunities, market sizing, business case | `opportunity-evaluation` |
| Testing an assumption before building (smoke test, fake door, interviews) | `discovery-experiments` |
| PRD, stories or launch checklist that carry the metric | `delivery` |
| Status update or decision memo from a readout | `stakeholder-communication` |
| AI feature economics (value per interaction, volume, cost of an error), AI-run queries and digests | `ai-product-work` |

## Files

| File | Read when |
|---|---|
| [templates.md](templates.md) | Full fill-in artifacts: KPI tree, weekly review, funnel and cohort tables, experiment brief and readout, post-launch review, feedback form |
| [product-models.md](product-models.md) | Building a KPI tree: choosing the product model (funnel, subscription user states, content loop, side loops) that decides the branches |

## Agent procedures

Stop conditions never wait on a person: if interactive, confirm with the user; if delegated, return the draft with open questions listed.

### A. Define or audit a metric
- **Inputs:** metric name, the question it should answer, data source, any existing definition.
- **Steps:** 1. Fill every field of the dictionary entry below. 2. Flag missing fields, unit mismatches, vanity and gaming risk. 3. Propose one guardrail if it is a target. 4. Write one example calculation.
- **Output:** a completed entry plus open questions.
- **Stop when:** every field is filled or marked TBD with who can answer. Never invent a baseline.

### B. Build or critique a KPI tree
- **Inputs:** business model, goals (`product-context.md` or `okrs`), metrics already tracked.
- **Steps:** 1. Pick the product model from [product-models.md](product-models.md). 2. Set the root. 3. Decompose by formula, then by hypothesis, marking each link. 4. Run the critique checks. 5. Mark north star and guardrails. 6. Assign owners.
- **Output:** the indented tree from [templates.md](templates.md#kpi-tree) plus a critique list ranked by severity.
- **Stop when:** every leaf has an owner and an entry or TBD, and no "vanity north star" or "unit mismatch" item is open.

### C. Weekly metrics review
- **Inputs:** this and last week's values for north star, L1 metrics, guardrails, recent launches; targets and baselines.
- **Steps:** 1. Compute deltas with a tool, absolute and relative. 2. Flag only what crossed a target, baseline or guardrail threshold. 3. For each flag give the likely cause and how to check it (segment cut, cohort, release calendar, seasonality). 4. Name what was expected to move and did not. 5. Propose at most two actions.
- **Output:** [weekly review](templates.md#weekly-metrics-review).
- **Stop when:** every flag has an owner or "monitor". If nothing crossed a threshold, say "no escalation" and stop.

### D. Size an experiment
- **Inputs:** primary metric and baseline, minimum lift worth detecting, eligible traffic per week, split, metric window.
- **Steps:** 1. Run the sizing snippet below for 3-4 lift levels and paste the output. 2. Convert to weeks. 3. Add the metric window. 4. Give a viability verdict and, if not viable, the alternatives under Experiments.
- **Output:** [experiment brief](templates.md#experiment-brief) with the sizing table.
- **Stop when:** the brief has a written decision rule and a stop date.

### E. Experiment readout
- **Inputs:** brief, per-variant counts, guardrail values, segment cuts.
- **Steps:** follow the post-test order under Experiments; compute the sample ratio check and the primary test with a tool and show the counts; make one call.
- **Output:** [readout](templates.md#experiment-readout) plus a log line.
- **Stop when:** the call and the next step are named, or the readout states what data would settle it.

### F. Post-launch review
- **Inputs:** PRD success metrics and assumptions, launch date, current values, feedback-form answers.
- **Steps:** 1. Actual vs target per metric (computed, with counts). 2. Guardrails. 3. Funnel of the new flow. 4. Assumption status. 5. Decision: iterate, scale, stop. 6. Update the opportunity's evidence and confidence.
- **Output:** [post-launch review](templates.md#post-launch-review).
- **Stop when:** the decision is recorded and a next iteration exists in `delivery`, or the work is closed with its learning.

### G. Post-launch feedback form
- **Inputs:** the PRD's assumptions, the launch record, who received the feature.
- **Steps:** 1. Pick the riskiest assumptions (at most five). 2. Write one question per assumption about specific past behavior. 3. Add a socially easy negative option to each. 4. Note per question the assumption it tests and what a negative answer signals.
- **Output:** [feedback form](templates.md#post-launch-feedback-form).
- **Stop when:** every question maps to an assumption and none asks for an opinion or rating.

## Core artifacts (inline)

Metric dictionary entry (an example is in templates.md):

```
Metric: <one spelling used everywhere>       Question: <one sentence>
Type: north star | L1 outcome | input (<stage>) | guardrail
Numerator: <...>   Denominator: <...>   Unit: user | account | order
Window: <e.g. within 7 days of sign-up>      Exclusions: <test, internal, bots>
Source: <table.column or report>   Owner: <...>
Baseline: <value, date, n> or TBD (who)      Target: <value, by date>
Guardrail paired: <metric, threshold>        Known quirks: <nulls, gaps>
```

Sample-size rule of thumb (80% power, 5% two-sided), ready to run:

```bash
python3 - <<'EOF'
p, weekly, window_wk = 0.20, 2000, 1   # baseline rate, eligible users/week (both arms), metric window in weeks
for rel in (0.05, 0.10, 0.15, 0.20):   # relative lifts to test
    d = p * rel                         # absolute difference
    pm = p + d / 2                      # mean of control and variant rates
    n = 16 * pm * (1 - pm) / d**2       # users per variant
    print(f"lift {rel:.0%}: {p:.3f}->{p+d:.3f}  n/variant={n:,.0f}  total={2*n:,.0f}  weeks={2*n/weekly + window_wk:.1f}")
EOF
```

Formula: n per variant ~ 16 x p(1-p) / d^2, p the mean rate, d the absolute difference. Use a proper power calculator when one is available; state which you used.

## Decision rules

### Core model
- **Output, outcome, impact.** Track outcomes (customer behavior changed) and impact (business result). Shipped count is delivery, not a product result (canon: outcomes).
- **KPI tree.** One business metric at the root (L0), product outcome metrics teams can move (L1), input metrics per stage below. Each child drives its parent by a stated formula or a stated hypothesis. The tree is the stable frame: refine it once or twice a year, never per feature.
- **North star.** One L1 metric that best expresses value delivered and leads the business result.
- **Guardrails.** Metrics that must not degrade while pushing the target. A key result with a guardrail is a counterweight (see `okrs`).
- **Leading vs lagging.** Steer with leading metrics (move within days), judge with lagging ones.

### Defining a metric
- Missing any dictionary field means it is not defined.
- Prefer a rate to a raw count; a count that rises because sign-ups rose is vanity.
- Same unit through a branch of the tree. Do not divide account events by user counts.
- State the window. Churn without a window is not a metric. Purchases that take many visits need a longer window.
- A window that has not elapsed is "not computable yet", never zero. A driver nobody tracks is "not instrumented".
- Always report numerator and denominator next to a percentage.
- A metric name containing "and" is two metrics. Split it.

### Choosing the north star
Keep the first candidate that passes all five tests; if none does, pick the one failing least and name the gap.

| Test | Question | Fails when |
|---|---|---|
| Value | Rises only when customers get real value? | It rises with sign-ups, sessions or notifications sent |
| Leading | Moves before revenue or retention? | It is revenue, or lags by a quarter |
| Movable | Product work can change it within a quarter? | It depends mostly on sales or pricing |
| Understandable | Anyone can say what it means in one sentence? | It is a composite index |
| Hard to game | Pushing it hurts nobody? | Spam, discounts or hidden costs raise it |

Examples (illustrative): invoicing tool, "invoices paid through the product per week"; course platform, "learners completing a lesson in the week"; field-service app, "jobs completed on the scheduled day".

### Guardrails
- One or two per target: what breaks if this number rises the wrong way? Families: quality (errors, refunds, support contacts per order), trust (unsubscribes, complaints), economics (cost per transaction, discount spend), speed.
- Give each a threshold, not a direction (illustrative: "refund rate stays under 2%").
- Target hit with a guardrail broken is a trade-off to decide explicitly, not a win.

### KPI tree construction and critique
1. Name the product model; it decides the branches ([product-models.md](product-models.md)).
2. Root: one business metric (revenue, margin, or a cost to cut).
3. Decompose by formula where one exists (revenue = paying accounts x average revenue per account). Mark each link "formula" or "hypothesis".
4. Continue to input metrics per stage (acquisition, activation, engagement, retention, monetization, referral). Stop when a team can move the leaf within a quarter.
5. Critique: is the north star value or activity; does every stage have an actionable input; is the unit consistent; which leaves are vanity; which links are untested; can current data reproduce the numbers (if not, they are asserted, not auditable).
6. One owner per L1 metric; shared leaves need a shared owner.

### Funnels
- Lay out steps with entered, completed, step conversion and absolute loss, all computed with a tool. Read first the step with the largest absolute loss, not the lowest percentage.
- Check that data steps match product steps; five spec steps against three tracked steps hides the problem.
- Completion is not activation.
- Pair the data (what) with qualitative evidence (why). If both point at step 3, the problem is inside step 3, not the step order.
- Slice only by dimensions that plausibly matter (source, platform, segment, plan); each extra cut raises the false-find risk.

### Cohorts
- Group by start week or month, or by first release seen. Compare at the same age (day 7, day 30), never at calendar date.
- Curves that flatten show a retained core; curves falling toward zero show no fit for that segment.
- A newer cohort above older ones at the same age is evidence a change worked.
- Mix shifts fool aggregates: read cohorts by channel before concluding.

### Experiments
- Size before building. If the test cannot reach its sample in about 4-6 weeks plus the metric window, it cannot conclude, and "it did not work" would be false.
- If not viable: test a higher-funnel proxy, make a bolder change, run a staged rollout with before/after (say it is weaker evidence), or use qualitative research.
- Write hypothesis, primary metric, guardrails, sample, duration and decision rule before launch. No early stop.
- Post-test order: sample ratio check (chi-square on the split, computed; if broken, stop and fix assignment), primary metric with interval or p-value (two-proportion test, computed, inputs shown), guardrails, segments, opposite-direction check.
- 95% significance accepts one false positive in 20 tests; 90% one in 10. Say so if relaxed. A p-value near 0.07 is not a win.
- A segment win found after the fact is a new hypothesis to retest unless pre-registered.
- Calls: GO, NO-GO, PARTIAL ROLLOUT, INCONCLUSIVE (say what would conclude it). Most tests are null; plan so a null result is useful. Log every test with its call.

### Post-launch review and feedback
- At launch set two review dates: leading metric (often 2-4 weeks) and lagging outcome (its window plus a margin).
- Leading moved but lagging did not: the causal link is unproven; decide whether to iterate, test the link or stop.
- Feedback forms: at most five questions, each about specific past behavior ("did you finish the setup or skip it?"), each with a socially easy negative option, each tied to the assumption it tests. No opinion, satisfaction or NPS questions.
- Mark each assumption VALIDATED, PARTIAL or NOT VALIDATED against a metric and threshold. A pattern needs several mentions; one-off requests and cosmetic complaints are noise. Cross answers with funnel data.
- Done means the outcome moved or was ruled out (canon: definition of done). Route: iterate (`delivery`), new opportunity (`product-discovery`), or stop and record.
- Optimizing past diminishing returns is waste; when the next tweak adds little, shift to a new opportunity.

## Anti-patterns

| Anti-pattern | Fix |
|---|---|
| Success metric chosen after launch | Baseline and target in the PRD before building |
| North star counting activity | Run the five tests; switch to a value metric |
| Percentages without counts, or numbers done in the head | Show numerator, denominator; compute with a tool |
| "Active user" defined differently per team | One dictionary entry used by everyone |
| Reading only the aggregate | Cut by relevant segments and by cohort |
| Stopping a test when it first looks significant | Fix sample and duration in advance |
| No power check, then "no effect" | Size first; report inconclusive, not negative |
| A new tree per feature | One stable tree; features attach to a leaf |
| Opinion questions in feedback forms | Past behavior tied to assumptions |
| Moving on after launch | Scheduled post-launch review |

## Questions a product owner should ask

- What exact number, by when, will say this worked? Was it written before launch?
- Numerator, denominator, window?
- Does our north star rise only when customers get value?
- What could we damage pushing this, and what threshold protects it?
- Which step loses the most people in absolute terms?
- Do we have the traffic to detect the effect, and when does the metric mature?
- Did the split hold? Which segments moved the other way?
- The leading metric moved; did the outcome?
