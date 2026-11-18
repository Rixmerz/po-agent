---
name: roadmap-and-teams
description: "Product management: build, sequence and update an outcome roadmap, answer date demands and requests, size and split teams. Not for code or release scheduling."
user-invocable: false
---

# Roadmap and teams

A roadmap is the 12-month plan between the product strategy (2 years, 1-3 strategic bets) and the next few weeks of delivery. Its job: break bets into opportunities, sequence the outcomes to reach, show uncertainty honestly, and support stakeholder conversations. Teams are then shaped to serve that plan.

Terms (strategic bet, opportunity, tree levels L0-L5, horizons, confidence ladder, build threshold, ICE) follow the canon. The team's conventions in product-context.md (scoring model, cycle length, horizon names, vocabulary) win; the canon is the default.

Not here: the bets themselves (vision-and-strategy), scoring (opportunity-evaluation), opportunity space and card (product-discovery), experiments on low-confidence items (discovery-experiments), quarterly targets (okrs), KPI tree (metrics), release plans and stories (delivery), status updates and saying no (stakeholder-communication), hiring and coaching (product-leadership). Work already discovered and due in a few weeks is a release plan (delivery), not a roadmap.

**Mode rule for every stop condition below**: if interactive, confirm with the human (at most three questions); if delegated, return the draft with labeled assumptions and the open questions listed at the end. Never block waiting for confirmation.

## Agent procedures

### A. Draft or review a roadmap
- **Inputs**: product-context.md fields "Current strategy and differentiators", "Current bets or roadmap items", "Where the opportunity space lives", "Scoring model in use", "Baselines", "KPI tree", "Goal system", "Team shape", "Capacity and sprint length", "Decision makers and key stakeholders". Facts files rarely hold (tech debt, external launch dates, contractual commitments): ask if interactive, otherwise list as assumptions.
- **Steps**: Step 0 diagnose; Step 1 decompose bets into L3 items; Step 2 sequence ([sequencing.md](sequencing.md)); Step 3 lay out the grid; whole-roadmap checks; one-sentence story per lane.
- **Output**: grid plus item cards (skeleton below; full set in [templates.md](templates.md)) and a dated snapshot, written to "Artifact location" if set, otherwise returned.
- **Stop when**: every Now item meets the build threshold or has a planned experiment, every item traces to one bet, each lane has one owning team, then apply the mode rule.

### B. Answer "when will X ship?"
- **Steps**: find the L3 item X serves (or say it serves none); state its horizon; list what must be true first; give a date only if X meets the build threshold (see "Date commitments").
- **Output**: four lines: problem, horizon, prerequisites, commitment rule.
- **Stop when**: the answer contains no date for an unvalidated solution.

### C. Absorb a stakeholder request, bug report or capacity ask
- **Steps**: classify first (feature request, bug, tech debt, sunset proposal) and apply the matching decision rule below; feature requests follow "Stakeholder requests".
- **Output**: one row in the request log ([templates.md](templates.md#request--deviation-log)); a new snapshot if the plan changes. The message to the requester follows stakeholder-communication.
- **Stop when**: a decision or an escalation owner is recorded and everyone who saw the previous version is listed for notification.

### D. Check team fit or prepare a headcount request
- **Inputs**: "Team shape", "Capacity and sprint length", roadmap lanes, bets and their weights.
- **Steps**: "Choosing how to split teams", then "Rebalancing"; for more people, "Headcount requests".
- **Output**: the team allocation check ([templates.md](templates.md#team-allocation-check)) with one action per row (or "none"), or a staged headcount request.
- **Stop when**: every opportunity area has exactly one owner, or the gap is named with the mildest proposed action; then apply the mode rule.

### Item card skeleton
```
Title: increase <metric> by <approach>   (problem or result, never a solution)
Lane (bet) and L1 metric: current -> target
Horizon: now | next | later    Confidence: 1-5    Certainty: evaluating | in discovery | committed
Why now / why not now:
Dependencies (mark work owned by other units):
Investment size (e.g. one quarter):    Owner team:
Trigger to reconsider:
```

## Decision rules

### Date commitments
- Commit to dates only for items that meet the build threshold. Beyond that, commit to outcomes and investment size, not solutions or dates.
- If a leader insists on dates, split the horizon: current quarter as a dated release plan, later quarters as an outcome roadmap. State the trade-off.
- Label confidence on every far item. Hidden uncertainty becomes a broken promise.

### Stakeholder requests
Never answer with a bare yes or no:
1. Restate the request as a problem and outcome; trace it to a bet or say it serves none.
2. Score it with the same agreed method as the rest.
3. Cost of yes: what gets displaced, with its expected impact.
4. Cost of no: the lost deal, its value, the risk created.
5. Decide or escalate to whoever owns the trade-off, record the deviation, notify everyone who saw the previous version.

A request from a single customer earns confidence in proportion to evidence that others share the problem; check other customers before moving it up.

### Tech-debt capacity
- Agree a standing share of capacity for debt and platform health with the engineering lead (often 15-25%, illustrative) and keep it on the roadmap as an enabler band, not hidden inside items.
- Debt beyond that share competes like any item: state it as an outcome it protects or unlocks (incident rate, lead time, a gated roadmap item) and score it the same way.
- Debt that gates a Now item is a dependency: sequence it first regardless of its own score.
- Never cut the standing share silently to absorb a date demand; show the trade-off and log it.

### Bug vs feature triage
- A bug is behavior that contradicts what was promised or specified; a request for behavior never promised is a feature, whoever files it.
- Severity sets bugs' order: data loss, security, payments or a blocked core flow go to delivery now, outside roadmap scoring. Everything else is scored by reach and impact on the lane metric next to features.
- Many bugs in one area are a signal for an L3 item ("reduce failed payments"), not a pile of tickets.
- Log the classification when a stakeholder disputes it.

### Sunsetting a feature
- Candidates: low or falling usage, high support or maintenance cost, no link to any bet, or blocking a better path.
- Before deciding, measure who still uses it, what they would lose, and whether a contract or regulation depends on it. Size the cost of keeping it (maintenance, support, complexity tax on other work).
- Record the decision with the evidence; announce a date, a migration path or alternative, and the owner; tell the heaviest users directly first.
- Track a guardrail after removal (churn or complaints among former users). Removal is roadmap work: give it a card.

### Several teams contributing to one metric
- Assign each team a lever (a sub-metric in the KPI tree) it can move mostly alone, and keep the shared metric as the common L1 outcome.
- Make the assumed link between each lever and the shared metric explicit, as a stated hypothesis; check it at each review.
- Name one owner who reports the shared metric and arbitrates conflicts; agree attribution rules before the quarter, not after results.
- Sequence the teams' items together on the roadmap so one team's change does not mask another's.

### Headcount requests
- Ask in terms of parallel tracks: "with N more people we run these tracks in parallel and reach outcome Y by quarter Q" (illustrative framing), each track tied to a bet and its metric.
- Stage it like venture funding: start small, set the evidence that unlocks the next increment, ask for more only after validating.
- Anchor with external context when available (product spend compared with sector norms) and with the cost of the opportunity being delayed.
- Avoid a rhetoric contest: same format and criteria for every team's request.

## Reference

### Step 0: Diagnose the current roadmap
It is a release plan in disguise if it shows two or more: heavy upfront planning that goes stale; no link from items to objectives; no stated reason for ranking; a long feature list re-reviewed every meeting; constant edits from every request; read as a commitment. Typical shapes: a quarterly Gantt with component lanes, a weekly calendar by work type, a sprint grid per team, a month-by-channel grid. List which stakeholder conversations the artifact must support; design for those.

| | Release plan | Outcome roadmap |
|---|---|---|
| Unit | Feature, dated | L3 opportunity with an outcome |
| Horizon | About 6 weeks, at most ~3 months | 12 months |
| Detail | Uniform | Decreases with distance |
| Changes read as | Missed commitments | Learning |

Keep both artifacts separately; never stretch a release plan to 12 months. Shorten the horizon (e.g. 6 months for an early startup) or lengthen it (up to 2 years for hardware or enterprise) only when context demands, and state the deviation. A single team can keep it very simple.

### Step 1: Break strategic bets into roadmap items
L0 business impact, L1 desired outcome, L2 opportunity area (one bet = one swimlane), L3 opportunity (one roadmap item). Decompose until an L3 item is actionable in a quarter. L4 solutions and L5 assumptions live below the roadmap.

| Technique | How | Best when |
|---|---|---|
| Opportunity Solution Tree, upper part | "How do we reach this?" one level at a time | Bet is a metric or lever |
| Customer journey | Pick the targeted stage, list pains, turn each into a problem ([layout](templates.md#customer-journey-map)) | Bet is about experience |
| Slicing | Split by segment, geography, workflow step or variation; each slice delivers value alone | One large initiative |

Rules:
- Explode only branches near in time. If a coarse item must be done now, decompose it now.
- Split by the underlying model when it changes what gets built. Start slicing with an easy, impactful segment.
- Name items as problems or outcomes, never solutions.
- Every item traces L3 -> L2 -> L1 -> L0; each key result traces to exactly one L3 item. No chain, no item.

**No strategy?** Reverse it: from the wish list ask "why this solution?" then "why this opportunity?" until you reach a goal, and rebuild the tree bottom-up. More than three candidate bets opens a focus conversation (vision-and-strategy).

### Step 2: Sequence, do not just rank
Apply in order: (1) dependencies and constraints (a low-scored item can gate a high-scored one; show intermediate blocks, e.g. event tracking -> personalization -> predictive features); (2) flow, journey or affinity (fix the step users reach first; place the fix where the pain occurs); (3) impact score as tiebreaker (far out, weight impact most). Then two lenses: the ICE quick-win override (canon: ease 5 and impact at least 3, logged), and risk first (below the build threshold -> experiment, discovery-experiments). Use the team's "Scoring model in use"; never sequence from an unwritten ranking. Full procedure: [sequencing.md](sequencing.md).

Unknowns: effort unknown -> draw the investment the bet deserves; order unknown -> same or doubled period, marked optional; many unconfirmed sub-options -> one umbrella item.

Whole-roadmap checks: Now holds at least one item advancing a bet, not only firefighting; no bet missing or buried in Later without a reason; no lane overloaded while another is empty; nothing in Now below threshold without an experiment or missing prerequisites; aligned with teams you depend on; the tech-debt band is present. Then tell the story: "First X because it enables Y, which produces the data for bet Z", one sentence per lane, or resequence.

### Step 3: Lay out the grid
Time on the horizontal axis; lanes = bets (default, each with a numeric L1 target) or teams/components (for allocation talks). Time axis: quarterly blocks when goals are set per quarter; Now/Next/Later when dates are harmful; expanding horizons (quarter, quarter, half, rest of year) for annual planners. Canon: Now = current quarter, Next = following quarter, Later = 2-4 quarters out (team conventions win). Each Next item says why not Now; Later is directional, not prioritized, and never means "scheduled for later".

Rules: no block shorter than a quarter; items get broader further out; at most three bet lanes plus an enabler band (other units' work, team onboarding, tech-debt share); let a card span as many columns as its timing is open; design for the company's planning rhythm. Layouts: [examples.md](examples.md).

### Step 4: Feed it with discovery
Capture inputs continuously into the opportunity space at confidence 1-2, refine the promising ones, decide whether each deserves more discovery (then it becomes a candidate), and at each review replace vague items with concrete ones.

| Horizon | Typical confidence | Discovery activity |
|---|---|---|
| Now | At the build threshold | Solution validation only |
| Next | Often 2-3 | Highest priority: big, low-confidence items get discovery now |
| Later | 1-2 | Exploratory research to split broad areas |

If an item below threshold slips into Now, turn its slot into the experiment.

### Step 5: Present it
One source of truth, filtered views. Pre-wire key stakeholders one-to-one, then a high-level view for wide audiences (outcomes, non-technical, robust if forwarded), then deep dives per area. Sharing a link is not communicating: push changes. Close strategy presentations with the roadmap. Sell it by its benefits: impact discussions instead of feature dates, room for early discovery, autonomy earned by a visible direction.

### Step 6: Update it
- Cadence (canon; team conventions win): the final week of quarter N (week 13, also week -1 of N+1) holds the scoring and practice retro of N, then the quarterly review for N+1, where the roadmap is updated with dependency negotiation. Planning for N+1 runs in weeks -4 to -2 (weeks 10-12 of N) on forecast scores. Add a roadmap check to goal check-ins (every 2 weeks by default; monthly for stable teams). Strong new evidence justifies an off-cycle change.
- Keep a dated snapshot per review; update the tool and the snapshot together. Done L3 items leave Now; Next areas split into new ready items.
- Record decisions, including what you decided not to do, in the "Decision log" from product-context.md.
- Present updates as learning: "we learned A, so B is now concrete and C dropped". If the roadmap changes very often, its items are too fine-grained.

### Team topology
Shape teams to serve the strategy, never the reverse. Prefer stable teams. Goal: each team owns an outcome end to end with few hand-offs.

| Split by | Fits when | Watch out for |
|---|---|---|
| Customer segment | Segments have distinct needs and metrics | Duplicated components |
| Journey stage | One segment, long journey | Hand-off seams |
| Business capability | Capabilities map to clear metrics | Optimizing the capability over the customer result |
| Platform | A capability used by several teams is scattered | Becoming a ticket queue |
| Component layer | Rarely, deep specialist work | Every outcome needs several teams |

Rules: each lane has an obvious owner; if most Now items need two or more teams, the split is wrong; every L2 area has exactly one owning team; shared metrics are fine when responsibilities differ (see the decision rule); show unavoidable dependencies on the roadmap and agree dates at the seam.

**Rebalancing** at each review: does the share of people per bet match its weight; is any team overloaded or idle; is an area unowned; what share goes to low-impact work; was any item created mainly to keep a team busy? Mildest effective action first: adjust size, refocus, reassign, then assemble a new team. Change only when the strategy requires it, explain why, and do not reshuffle every quarter.

## Anti-patterns (with the symptom to look for)

| Symptom | Fix |
|---|---|
| Score order equals roadmap order | Apply dependency and flow layers first |
| Only the final goal shown (e.g. "AI") | Show the prerequisite blocks |
| Now full of fixes, bets in Later | Whole-roadmap check; at least one bet in Now |
| Debt work appears nowhere, yet velocity falls | Visible standing share in the enabler band |
| Same detail three quarters out as next quarter | Detail by distance |
| Many spreadsheet copies | One source, filtered views |
| Headcount won by the best speaker | Same staged format for every request |

## Questions to ask
- Which low-ranked item secretly gates a high-ranked one?
- Where are we implicitly promising dates for unvalidated solutions?
- What does yes to this request displace, and what does no cost?
- Which teams move this metric, and who owns the result?
- What evidence would unlock the next increment of people?
