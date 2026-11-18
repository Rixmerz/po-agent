# Written ICE rubric

A generic ICE definition is not a rubric. A rubric translates each 1-5 level of the canonical ICE scales (canon: ICE; team conventions win) into the team's own key results, evidence and capacity, is written once per cycle, and is what makes scores checkable by a reviewer or an AI agent. The discipline lives in the rubric, not in the scorer. It uses the same 1-5 levels as every other ranking in this plugin; there is no finer scale.

## Inputs to read before writing it

1. The scoring method (canon: ICE).
2. Strategy: bets, objectives, principles, explicit no-go trade-offs (`product-context.md`: Vision and strategy).
3. KPI tree with current values and the quarter's key results, top-tier and second-tier (`product-context.md`: Goals and metrics).
4. Team charter: composition, sprint length, known technical-debt zones (`product-context.md`: Team and way of working).
5. Feedback clusters with frequency, severity and trend.

Start by listing the real distribution of feedback clusters by frequency band, so the confidence criteria below are anchored in the actual batch.

## Impact (tied to key-result gaps)

| Level | Criterion |
|---|---|
| 5 | Closes more than half of a top-tier key-result gap in one ship, or moves two or more top-tier key results (rare) |
| 4 | Closes 25-50% of a top-tier gap, or fully closes a second-tier gap |
| 3 | Closes 10-25% of a gap, or clearly moves a driver in the KPI tree |
| 2 | Closes under 10%, or only moves drivers that are already saturated |
| 1 | No measurable effect on this quarter's key results (polish, non-blocking debt) |

Translate a proxy into key-result units through the funnel arithmetic before scoring (a 12-point rise in one sub-step may be only 7-8 points on the key result). A prototype completion rate raises confidence, never impact.

## Confidence (the ladder, with feedback-cluster anchors)

The level is the canonical ladder (canon: confidence ladder). Feedback clusters are problem-side signal, so on their own they reach at most level 2 or 3; solution evidence is needed for 4 and 5.

| Level | Criterion |
|---|---|
| 5 | Live A/B test or launch data from a very similar feature meets its target |
| 4 | Problem validated (as in 3) and a prototype, concierge or beta met its pre-set target |
| 3 | A large, severe, stable or rising cluster (for example above 12% of the batch, illustrative) confirmed by 10+ interviews or product data against a pass target |
| 2 | A recurring cluster (for example 3+ mentions) or a few interviews; problem signal, solution untested |
| 1 | Fewer than 3 mentions, intuition, "it should be" |

Cluster thresholds are examples; set them from the batch distribution. When two readings are defensible, take the lower. Evidence outside the knowledge base may lift a level only if stated and recorded.

## Ease (tied to two-week sprints for the named team)

| Level | Criterion (matches the canonical ICE bands) |
|---|---|
| 5 | Under one sprint (under 2 weeks), one person, no dependencies, no debt zone touched |
| 4 | 1-2 sprints (2-4 weeks), no new technology |
| 3 | 2-4 sprints (1-2 months), full-stack involvement, may touch debt shallowly |
| 2 | 4-6 sprints (2-3 months), or needs a debt-zone refactor or pulls a senior engineer off the main bet |
| 1 | More than a quarter, or capabilities the team lacks |

Penalty: drop one level for touching an active debt zone or needing a large share of the lead engineer. Engineering validates the sprint estimate.

## Override rules (write them down)

- Strategy fit beats ranking: items outside the declared bets are postponed unless explicitly overridden with a reason.
- Quick win: ease 5 and impact 3 or higher may move ahead regardless of rank (canon: ICE); log it.
- No-go zone: list the trade-offs strategy has ruled out; items in it are not scored.

## Required citations per scored item

- A metric from the KPI tree (and its tier).
- A feedback cluster or other evidence reference (mentions out of total, severity, trend) and the resulting ladder level.
- An engineer-validated sprint estimate.
- One-line rationale per dimension citing the rubric line used.
- Strategy flag: advances a bet / neutral / firefighting.

## Calibration note

Record the date and the feedback batch size the rubric was written for. Recalibrate between cycles, or when the team, batch size or business model changes; never mid-session to rescue a favorite.

## Checking scores (by a reviewer or an AI agent)

Run two checks on every proposed score:
1. Score vs rule: does the item meet the criterion of that level?
2. Score vs evidence: do the real numbers and quotes support it?

If either fails, cite the exact rubric line and numbers and ask for a revised number with rationale. Ask about precedent ("a similar change last year lifted X by Y; why expect more?"). If the scorer cannot defend a number, lower it. Sign that a checker is not using the rubric: it cites evidence but never a rubric line.

Before recording a decision to drop or defer the top item, ask:
- What happens to the key result if we drop it (gap to target, on track or not)?
- Is there a quick-win version that passes the override rule?
- What does losing the affected users or cohorts this quarter imply? Write the trade-off down.

Show draft edits (a dimension / level / rationale table per opportunity, plus a decision-log entry) If interactive, confirm before recording; if delegated, return them marked draft with open questions. Undocumented political context and a stale strategy file both invalidate the strategy-fit check; supply the former in conversation and refresh the latter first.

For setting up an AI agent that coaches this session, see ai-product-work.
