# Roadmap templates

Read this when you need a concrete layout for a roadmap, a snapshot, or a request log.

## Roadmap grid (bet lanes, Now/Next/Later; values illustrative)

| Lane (strategic bet + target) | Now | Next | Later |
|---|---|---|---|
| Activation: raise week-1 activation from A% to B% | Problem item [committed] | Problem item [in discovery]; why not now: depends on X | Broad L2 area [evaluating] |
| Retention: cut monthly churn by N points | ... | Option A / Option B [optional] | ... |
| Enabler (other unit) | Event tracking [dependency] | Personalization | Predictive features |
| Tech-debt share (agreed % of capacity) | Debt item that gates a Now item | ... | ... |

## Item card
- Title phrased as "increase <metric> by <approach>" (problem or result, not solution)
- Strategic bet (lane) and target L1 metric
- Horizon (Now / Next / Later), confidence level (1-5) and certainty: evaluating | in discovery | committed
- Why now / why not now
- Dependencies (team, capability, data); shade if owned by another unit
- Investment size (e.g. one quarter, six months)
- Owner team
- Optional flag
- Metric: current value and target value
- Score breakdown (ICE 1-5 each, or the team's agreed method) with any override noted
- Trigger to reconsider: the condition that would move it (e.g. "if activation stays below A% after Q2")
- Strategic-fit flag; label "parking lot" for deferred items

## Snapshot (one per review)
```
date:
items:
  - name:
    horizon: now|next|later
    confidence: 1-5
    rationale:
    dependencies: []
    strategic_fit: yes|partial|no
changes_since_last: added / moved / dropped, with the reason
```

## Request / deviation log
| Date | Requester | Request as problem | Strategic bet | Score | Cost of yes (displaced) | Cost of no | Decision | Notified |
|---|---|---|---|---|---|---|---|---|

## Team allocation check
| Strategic bet | Weight | Teams / people | Share of capacity | Owner clear? | Action |
|---|---|---|---|---|---|

## Scoring table
| # | Opportunity | Impact | Confidence | Ease | Score | Status (active / active, risk-sequenced / discarded by fit override) |
|---|---|---|---|---|---|---|

## Sequencing draft
| Horizon | Item | Rationale (why now, gate or prerequisite, confidence) |
|---|---|---|
| Now | Reduced version of a gating item | Prerequisite of the funnel the bets rely on |
| Now | Quick win | High score, high ease |
| Now | Risk-sequenced item | One-sprint validation, then ship |
| Next | Dependent item | Waits for gating item; why not now |
| Later | Low-priority item | Not prioritized |

## Decision log
Use the single decision log at the path in product-context.md ("Decision log"). Log roadmap decisions there, including decisions not to do something.

## Customer journey map
Columns are stages (e.g. discover, compare, buy, use, get help). Rows:
1. Customer activities per stage.
2. Customer experience: a quoted thought and an emotion per stage (excited, overwhelmed, doubtful, delighted).
3. Touchpoints and channels (social, site/app, email, notifications, call).
4. Internal activities (search catalog, personalize results, process payment, fulfill order).
5. Gains per step.
6. Pains per step.

Refine the focus stage into a step timeline (e.g. select, pay, confirm; then the setup steps after purchase). Steps with several pains and no gain, especially ones that push users to call, are the candidates for roadmap problems.
