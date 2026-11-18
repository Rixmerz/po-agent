# Glossary and canonical scales

This file is the single source of truth for shared terms, scales and cadences. Every other skill uses these names and numbers. If another skill seems to disagree, this file wins; flag the conflict instead of averaging the two.

Team conventions override the canon: when `product-context.md` records the team's own scale, cadence or term, use it; the canon is the default when nothing is recorded.

Numbers in examples are illustrative.

## 1. Output, outcome, impact

| Term | Definition | Measured by | Example |
|---|---|---|---|
| Output | What the team ships | Delivery (done, released) | A saved-search feature |
| Outcome | A change in customer behavior caused by using the output | A product metric (activation, retention, task success, frequency) | Weekly returning searchers +15% |
| Impact | A change in the organization's results that follows the outcome | A business metric (revenue, margin, cost, churn) | Subscription renewals +3% |

Work is judged at outcome and impact. An output with no measured outcome is not done.

## 2. The four product risks

Use these four names, always in this order. Do not use other groupings in new text.

| Risk | Question |
|---|---|
| Value risk | Will customers choose to use or buy it? |
| Usability risk | Can they figure out how to use it? |
| Feasibility risk | Can we build and run it with our people, time and technology? |
| Viability risk | Does it work for the business: cost, legal, sales, brand, unit economics? |

Mapping for readers who know other schemes: "desirability" = value + usability; "feasibility" = feasibility; "viability" = viability. Ethical or regulatory concerns go under viability.

## 3. Discovery vocabulary

| Term | Definition | Not to be confused with |
|---|---|---|
| Opportunity | An unmet customer need, pain or desire, stated in the customer's voice, with evidence that it exists | A feature request ("add export") |
| Solution | One specific way to address an opportunity | The opportunity itself |
| Assumption | Something that must be true for a solution to succeed, tagged with one of the four risks | A fact already backed by level 4-5 evidence |
| Experiment | A time-boxed test of one assumption with a success target set before it runs | Research with no pass/fail target (that is exploration) |

## 4. Opportunity tree levels

Use these fixed levels in every tree, roadmap and OKR set so items roll up.

| Level | Name | Content | What sits here |
|---|---|---|---|
| L0 | Business impact | One business metric (root of the metric tree) | Strategy success criteria |
| L1 | Desired outcome | A product metric the team can move | OKR key results measure change at this level |
| L2 | Opportunity area | Broad customer need under the outcome | A strategic bet; a roadmap swimlane |
| L3 | Opportunity | Concrete, solvable customer problem | **Roadmap items** (Now / Next / Later) |
| L4 | Solution | Candidate ways to solve an L3 opportunity (at least three) | Discovery and delivery backlog |
| L5 | Assumption and experiment | Riskiest assumptions of a solution and their tests | Discovery plan |

Split an L3 opportunity into child opportunities when it is too large for a quarter; children keep the L3 label. Each key result traces to exactly one roadmap item (L3) and states the L1 metric change it expects.

## 5. Strategy vocabulary

| Use | Definition | Allowed count |
|---|---|---|
| **Strategic bet** | One of the few customer problems or opportunity areas (L2) the strategy chooses to win on, with a target result and a reason we can win | 1-3 per product strategy (3 is the maximum) |
| Supporting principle | A rule that shapes how bets are executed (for example "always best price") | Optional, not counted as bets |

Synonyms to avoid in new text: drivers, focus areas, pillars, pivot points, themes, strategic axes, priorities. When quoting a user who uses one of them, translate to "strategic bet" once and continue with it.

## 6. Horizons

| Horizon | Duration | Content | Review cadence |
|---|---|---|---|
| Vision | 5 years | How customers will be served in the future | Yearly |
| Strategy | 2 years | 1-3 strategic bets and why we win | Every quarterly review |
| Roadmap | 12 months | Sequence of L3 opportunities in Now / Next / Later | Every quarter, and on new evidence |
| Quarter | 13 weeks (about 12 working weeks) | Team OKRs and delivery | Check-in every 2 weeks |

Context may stretch or shrink these (a seed-stage startup may use a 6-month roadmap), but state the deviation explicitly.

### Now / Next / Later

| Column | Time frame | Entry rule |
|---|---|---|
| Now | Current quarter | Being worked on; meets the build threshold (canon: build threshold) or is in discovery with a planned experiment |
| Next | Following quarter | Problem framed, outcome named, discovery may start |
| Later | 2-4 quarters out | Opportunity recorded with evidence; no commitment |

## 7. The quarterly cycle

Weeks counted relative to the start of quarter N+1 (week 1 is its first week). With 13-week quarters, week 13 of quarter N is also week -1 of N+1, and weeks -4 to -2 overlap weeks 10-12 of N, so planning runs on forecast scores.

| When | Event | Produces |
|---|---|---|
| Week -4 (week 10 of N) | Leaders review strategic bets using forecast KR scores for N | Quarter emphasis and ambition level |
| Week -3 (week 11 of N) | Company objectives drafted | Draft objectives and indicators |
| Week -2 (week 12 of N) | Teams draft OKRs from objectives, roadmap and opportunity space | Team drafts, misalignments surfaced |
| Week -1 (week 13 of N), first | Scoring and practice retrospective of quarter N | Final KR scores, practice learnings |
| Week -1 (week 13 of N), then | **Quarterly review** for N+1 (alignment, not decisions) plus dependency negotiation | Results of N against hypotheses, roadmap update, agreed drafts |
| Week 1 of N+1 | OKR kick-off | **Final objectives and key results**, adjusted to the final scores of N, published to all |
| Every 2 weeks (monthly acceptable for stable teams) | Check-in | Confidence per key result, blockers, next actions |

Limits: per team 1-3 objectives, 1-3 key results in total preferred, never more than 4 per objective.

## 8. Confidence ladder (canonical, 1-5)

Confidence is the strength of evidence behind one estimate or assumption. Rate each assumption separately and report the lowest. Evidence counts only if a pass target was set before collecting it.

| Level | Name | Evidence anchor | Where common techniques land |
|---|---|---|---|
| 1 | Opinion | Belief without customer data | Stakeholder or team opinion, pitch deck, "it is strategic", trend fit, back-of-envelope estimate, 1-3 customer requests |
| 2 | Signal | Indirect or small-sample customer data | Fewer than 10 interviews, surveys, competitor analysis, sales requests, support tickets, desk research |
| 3 | Demand evidence | Customer behavior or strong qualitative data on the problem | Smoke or fake-door test hitting its target, 10+ interviews against a pass target, deep analysis of product data, a prototype tested with 5+ users meeting the target (value risk) |
| 4 | Solution evidence | Customers use or pay for a version of the solution | Concierge or manual service, pre-sales or signed intent with money, alpha or beta; a prototype tested with 5+ users meeting the target only for usability risk, or for value risk when combined with a commitment such as a pre-sale |
| 5 | Proven | Measured result on real usage at scale | Statistically sound live A/B test, launch data from the same or a very similar feature |

### Mapping to other wordings

| Ladder | 0-10 variant (band of the single strongest piece of evidence) | Wording | Failure-chance multiplier for expected value | RICE confidence |
|---|---|---|---|---|
| 1 | 0-0.4 | Low | 0.2 | 20% |
| 2 | 0.5-0.9 | Low | 0.5 | 20% |
| 3 | 1-2.9 | Medium | 0.6 | 50% |
| 4 | 3-6.9 | High | 0.75 | 80% |
| 5 | 7-10 | High | 0.9 | 100% |

A prototype test shows intention, not behavior: on its own it caps value risk at level 3. The 0-10 variant is optional and lives in `opportunity-evaluation`; it records the single strongest piece of evidence per assumption (evidence does not add up) and must convert back to this ladder. Never show decimals of the 1-5 ladder.

### Build threshold

| Bet size and reversibility | Minimum level to commit build capacity |
|---|---|
| Small and reversible (under 2 weeks, easy rollback, behind a flag) | 2: ship and measure |
| Medium (up to one team-quarter, reversible with some cost) | 3 |
| Large or hard to reverse (more than one team-quarter, several teams, pricing, contracts, data migrations, public commitments) | 4 |
| Full rollout or scaling investment | 5, or a level 4 result confirmed live |

Below the threshold, the next step is an experiment on the riskiest assumption, not a build.

## 9. ICE (default scoring)

| Factor | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Impact (on the team's one primary metric) | Under 2% | 2-4% | 4-8% | 8-16% | Over 16% |
| Confidence | Ladder level 1-5 (canon: confidence ladder) |||||
| Ease (team effort) | More than one quarter | 2-3 months | 1-2 months | 2-4 weeks | Under 2 weeks |

Impact bands are an example; recalibrate per metric once per cycle and write them down.

- Score = Impact x Confidence x Ease, range 1-125.
- Treat scores within about 20% of each other as ties.
- Tie-breakers, in order: higher confidence, then higher impact, then more reversible.
- Quick-win override: Ease 5 and Impact 3 or higher may move ahead regardless of rank; log the reason.
- Other overrides (strategic imperative, dependency, legal) must be written down with the reason.

## 10. RICE (when reach varies)

| Factor | Scale |
|---|---|
| Reach | Users or accounts affected per quarter (a count) |
| Impact | Per affected user: 3 massive, 2 high, 1 medium, 0.5 low, 0.25 minimal |
| Confidence | Percent from the ladder mapping: 100, 80, 50 or 20 |
| Effort | Person-months for the whole team (design, engineering, product) |

Score = Reach x Impact x Confidence / Effort.

Use ICE by default. Use RICE when reach differs by an order of magnitude across items and can be counted from data. Never mix the two in one ranking.

## 11. Failure base rate

A commonly cited estimate, drawn from published results of large experimentation programs, is that most ideas (roughly two thirds or more) do not move the metric they target. Treat it as a reason to test early, not as a precise figure, and replace it with your own team's hit rate once you have one: of what shipped in the last 6-12 months, what share had measurable impact?
