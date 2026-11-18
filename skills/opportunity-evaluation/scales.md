# Scale calibration and evidence weights

The canonical scales (canon: confidence ladder, build threshold, ICE, RICE) are the default; the team's conventions in `product-context.md` win. This file adds calibration help and one optional variant. Calibrate on your own past work and get stakeholder sign-off before use.

## Writing the impact bands

Record the metric, its direction (increase or decrease) and its baseline. Then translate the canonical percentage bands (canon: ICE impact) into absolute numbers for that metric, so nobody converts during a debate.

| ICE impact | Change vs baseline (canon default) | Illustrative example: 50,000 active accounts, metric = accounts completing a weekly report |
|---|---|---|
| 1 | Under 2% | under 1,000 more |
| 2 | 2-4% | 1,000-2,000 |
| 3 | 4-8% | 2,000-4,000 |
| 4 | 8-16% | 4,000-8,000 |
| 5 | Over 16% | over 8,000 |

Each band doubles the previous one. Hard-to-move metrics (mature conversion rates) get narrower bands; write the chosen bands down for the cycle.

### Optional multi-metric variant
Only for large organizations comparing many teams with shared goals: one column of bands per labeled metric, optional weights, score = weighted impact x confidence x ease. It makes an imprecise model more complex and legitimizes too many focuses; a single team should not use it.

## Ease: calendar plus dependencies

Use the canonical ease bands (canon: ICE ease) (5 under 2 weeks ... 1 more than a quarter). Then drop one level for a cross-team dependency, new infrastructure or an active technical-debt zone. Heavy release processes may shift all bands; state the shift. In RICE use effort in person-months instead, where bigger is worse.

## Optional 0-10 confidence variant

Some teams like to watch confidence accumulate as discovery proceeds. The idea of a cumulative evidence meter was popularized by Itamar Gilad (Confidence Meter); the structure below is this plugin's own and is anchored to the canonical ladder. Use it only as a working log: convert to the ladder level before the number enters any score.

How it works: per assumption, keep the single strongest piece of evidence that met its pre-set target, read its band, and that band is the ladder level. The canon calls the reading cumulative because it climbs as stronger evidence arrives over discovery; it is never a sum of pieces. Opinions never add up to evidence: any number of opinions stays in band 1. Keep separate logs for problem and solution assumptions.

| 0-10 band | Converts to ladder | Typical evidence that lands here |
|---|---|---|
| 0-0.4 | 1 Opinion | Own or stakeholder conviction, strategic or trend fit, a rough estimate, 1-3 requests |
| 0.5-0.9 | 2 Signal | A handful of interviews, a survey, competitor analysis, sales requests, support tickets |
| 1-2.9 | 3 Demand evidence | Fake-door or smoke test hitting target, 10+ interviews against a pass target, deep product-data analysis, prototype meeting target with 5+ users (value risk) |
| 3-6.9 | 4 Solution evidence | Prototype meeting target with 5+ users for usability risk, or combined with commitment (pre-sale); concierge service, pre-sales with money, alpha or beta |
| 7-10 | 5 Proven | Sound live A/B test, launch data from the same or a very similar feature |

Illustrative log for one value assumption: idea and team approval (0.1, ladder 1) -> survey of 120 users (0.6, ladder 2) -> fake-door test beats its 4% click target (1.5, ladder 3). Report the lowest assumption's ladder level as the item's confidence.

## Discovery steps: cost vs confidence gained

| Step | Typical effort | Highest ladder level it can reach | Fits |
|---|---|---|---|
| Interview 5 users | ~1 day | 2 | Need and problem understanding |
| Survey ~100 users | a few days | 2 | Prevalence |
| Fake-door test against a target | a few days | 3 | Demand |
| Deep data analysis | ~1 day (when data exists) | 3 | Existing products, internal automation |
| Prototype test, 5+ users, against a target | ~1 week | 3 for value; 4 for usability or with a pre-sale | Usability and value of a solution (shows intention, not behavior) |
| Concierge or manual service | weeks | 4 | Value of a service before building it |

Efforts are illustrative. Techniques and experiment design: discovery-experiments. Pick the step by the riskiest assumption first, then by cost. A new product cannot be validated with historical data; an automation hypothesis depends on data, not user preference.

## Discovery capacity planning

Discovery hour budgets per stage and per horizon have a single home: operating-model `stages.md`, section 3 (Discovery).

## Calibration checklist

- [ ] Scored 5-10 completed initiatives; levels match intuition.
- [ ] Current backlog spreads across levels (not all 1s or 5s).
- [ ] Cheapest past item anchors ease 5, most expensive anchors 1.
- [ ] Stakeholders, including the executive sponsor, accepted the impact bands, ease shifts and success multipliers.
- [ ] Rubric frozen for this cycle; review date set.
