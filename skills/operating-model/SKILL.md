---
name: operating-model
description: "Product management: write or change a team's operating playbook, cadences, quarterly review and practice metrics. Not for engineering CI or DevOps process."
user-invocable: false
---

# Product operating model and playbook

The operating model (the "playbook") is the organization's own written description of how it sets direction, discovers, delivers and optimizes, so teams can be empowered, aligned and improved. It is a living system, not a checklist.

Siblings own the techniques (strategy, OKRs, roadmap, discovery, scoring, metrics, delivery, communication, leadership, AI workflows); this skill owns how they connect in a cadence. It is the single home of the feature-factory pilot (section 7), discovery capacity planning ([stages.md](stages.md#3-discovery)) and measuring discovery practice (section 6). The current-state diagnosis lives in `product-foundations/operating-diagnosis.md`.

Team conventions in product-context.md (cycle length, cadences, scales, vocabulary) win over everything prescribed here; the canon is the default when the team has none. Use the team's words in artifacts.

Supporting files:
- [stages.md](stages.md): read when designing or auditing one stage (direction, opportunity space, discovery, delivery, optimization), including discovery capacity and optimization sizing.
- [templates.md](templates.md): read for the full fill-in artifacts: playbook outline, system map, quarterly review, participation map, practice assessment, practices-per-stage matrix, pilot proposal, before/after report.

## Agent procedures

### Write or audit a playbook
- Inputs: product-context.md "Team and way of working" (team shape, capacity, sprint length, cadence, decision makers, how work arrives, tools), "Goals and metrics", "Roadmap and bets", "Company size", "Regulation".
- Steps: (1) build the implicit-practice inventory from the context and up to 3 questions; (2) draw the current system (section 2); (3) place every practice in a cadence (section 3), drop the homeless ones; (4) describe each stage with [stages.md](stages.md); optionally assign practices per stage by initiative type ([templates.md](templates.md#practices-per-stage-matrix)); (5) fill the participation map (section 5); (6) mark at most 3 gaps against the canon and context.
- Output: a playbook following [templates.md](templates.md#playbook-outline), saved to the "Artifact location".
- Stop when every practice sits in a cadence, names the result it produces and has an owner, and the next review date is set. If interactive, confirm the gaps; if delegated, return the draft with open questions.

### Prepare a quarterly review
- Inputs: "Current objectives and key results", "Baselines", "Current bets or roadmap items", "Where the opportunity space lives", "Scoring model in use", quarter dates.
- Steps: (1) schedule it in the final week of the quarter, after scoring and the practice retro (section 3); (2) list open A-vs-B decisions and get them settled before the meeting; (3) per team fill the skeleton below; (4) mark the conversation mode per block; (5) run the pre-meeting checklist.
- Output: the quarterly review document.
- Stop when every bet shows hypothesis against result, learnings and the opportunity-map diff are present, and the checklist is ticked. Open decisions you cannot close: list them as open questions; do not wait.

Skeleton (per team, about 3 pages; full version in [templates.md](templates.md#quarterly-review)):
```
Results:        objective | result | top-metric impact (from -> to)
Opportunities:  id | opportunity | why us, why now | expected impact (hypothesis) | evidence + confidence   [align]
Bets:           opportunity id | bet | hypothesis | result | % of objective                              [inform]
Learnings:      2-4 numbered + opportunity map diff (grew, rescored, new, discarded)
Plans:          objective + top-metric target [agree]; opportunities; bets with hypotheses
Next horizon:   (optional) large uncertain opportunities that need discovery now
Checklist:      decisions closed; scoring scale shared; map current; exec one-pager ready
```

### Assess practice adoption
- Inputs: "Team shape", "Cadence", the previous practice assessment sheet if any, the impact scorecard history, discovery and delivery logs.
- Steps: (1) pick the areas in scope; (2) write the target standard per practice; (3) score each team 1-4; (4) add the discovery practice metrics if discovery is in scope (section 6); (5) pair with the three impact signals; (6) pick the one area that is both lowest and the bottleneck.
- Output: practice assessment sheet plus impact scorecard.
- Stop when one improvement area for next quarter is named with its reason and its proxy metric.

Skeleton:
```
Area | Practice | Standard ("good" looks like) | Team A Qn-1 | Team A Qn | Team B ...   (1-4 adoption scale)
Impact: quarter | net result (top-metric delta) | hit rate | % effort on strategic bets | waste avoided | maintenance %
Focus next quarter: area, reason (lowest AND bottleneck), proxy metric
```

### Propose and report a feature-factory pilot
- Inputs: "How work arrives today", "Decision makers and key stakeholders", "Baselines", the current-state diagnosis if one exists.
- Steps: section 7 steps 1-4 for the proposal; after the time box, steps 5-7 for the report.
- Output: pilot proposal, then before/after report ([templates.md](templates.md#pilot-proposal)).
- Stop (proposal) when scope, baseline, duration, metrics and the ask are filled; if no baseline can be built from history, say so and propose how to collect one during the first weeks. Stop (report) when before and after use the same metrics and the extension ask is explicit.

## 1. What a playbook contains

| Part | Content | Examples |
|---|---|---|
| System | How phases break down, how artifacts connect, principles | Annual vs quarterly objectives; roadmap linked to objectives; core / adjacent / new capacity split (allocation itself: `roadmap-and-teams`) |
| Cadences | Review cycles, discovery and delivery rhythms, communication, roles | Quarterly review; two-week planning and review; results broadcast |
| Practices | Usual tools and when to use them, shared resources, minimum standards | Surveys, research recruiting, metric dictionary, common roadmap format |

Rules:
- Standardize only where inconsistency has a cost (a common roadmap format for a board review, the canonical tree levels for roll-up). Leave judgment everywhere else.
- Adapt to context (consumer vs business, regulated, hardware, growth stage, several products). Never copy another company's model unchanged.
- Document the implicit practices people already follow before you redesign.
- Co-own it: product, engineering and design leads jointly; trios contribute; leadership and adjacent functions (data, marketing, operations, sales) align and their constraints are reflected.
- Every practice names the result it produces. Leadership objections usually mean doubt about the result, not dislike of the practice.
- Review it at least yearly, ideally after each quarterly practice retro.

## 2. The macro system

Decisions on a time axis, stable and long-term on the left, dynamic on the right (canon: horizons):

| Horizon / cadence | Layer | Main outputs |
|---|---|---|
| 5 years (reviewed yearly) | Product vision | Vision statement |
| 2 years (checked each quarterly review) | Strategy | 1-3 strategic bets, high-level objectives |
| 12 months | Roadmap and teams | Now / Next / Later roadmap, team structure and resources |
| Quarter (13 weeks) | Direction to execution | Quarterly review, team OKRs |
| Every 2 weeks | Bridge | OKR and plan check-ins (execution, not direction) |
| Continuous | Discovery and delivery | Discovery plan and steps, analysis and optimization, communication, retros, build and release |

Two model types sit underneath:
- **Stable models**: KPI tree, product model (funnel, subscription retention, social loop), segments, jobs to be done, macro journey. Built through a dedicated effort; change only when the business model or direction shifts. Define at least the product model and KPI tree early. Do not recreate a journey per epic.
- **Opportunity space**: the one dynamic model every layer reads and writes (map, definitions, scoring). Upper levels change slowly; solutions change often.

The flow loops: direction feeds the opportunity space; discovery raises confidence (commit build capacity only at the build threshold for the bet's size, canon: build threshold); delivery ships thin slices; optimization measures results and sends learning back. Never describe the system as strictly linear.

Initiative types differ: new opportunities and core development run the full lifecycle; optimizations skip most de-risking. Assign practices per stage per type with the [practices-per-stage matrix](templates.md#practices-per-stage-matrix).

Method, draw the current system: (1) one page with time axis, cadences, artifacts, stable models, opportunity space; (2) place every practice in a cadence, drop or redesign the rest; (3) separate stable models from cycle artifacts; (4) mark where the opportunity space appears in each ritual (quarterly review, intake, discovery, results analysis); (5) describe each stage as inputs -> activities -> outputs -> outcome -> measures ([stages.md](stages.md)).

## 3. Cadences and the quarterly cycle

The quarter is 13 weeks (canon default). Its last week is week 13 of quarter N and also week -1 of quarter N+1, so planning overlaps execution:

| When | What happens |
|---|---|
| Weeks 10-12 of N (= weeks -4 to -2 of N+1) | Plan N+1 on forecast scores: -4 leaders review bets; -3 company objectives drafted; -2 team OKR drafts |
| Week 13 of N (= week -1 of N+1), in order | (1) score quarter N and run the practice retro; (2) quarterly review for N+1, with cross-team dependency negotiation the same week |
| Week 1 of N+1 | Final OKRs and roadmap update; replace forecasts with actual scores where they differ |
| Every 2 weeks | OKR and plan check-in (monthly is acceptable for stable teams) |

Recurring rituals:

| Cadence | Ritual | Purpose | Participants |
|---|---|---|---|
| Annual | Strategy reset (tie to the budget cycle) | Reset strategy and annual objectives; adjust teams | Leadership trio, executives |
| Weekly | Dashboard review | Find optimization opportunities | Product owner, analyst, trio |
| Weekly | Discovery planning (reuse delivery ceremonies) | Pick next discovery steps | Trio |
| 1-2 weeks | Refinement, planning, review, retro; daily sync | Delivery flow | Delivery team |
| 1-2 weeks | Broadcast: did / learned or measured / next | Org-wide visibility | Product owner |
| Continuous | Request intake into the opportunity space | Requesters see where items land and when they are decided | Product owner, stakeholders |

Leaders need visibility and metrics, not attendance at every daily sync. Drafting, check-ins and scoring mechanics: `okrs`.

## 4. The quarterly review

Purpose: alignment, not decisions. It looks back at the closing quarter's bets against their hypotheses and forward at next quarter's draft objectives. Shared alignment is what lets teams defend priorities when new asks arrive.

Conversation mode per block: objective and top-metric link = **agree** (negotiate top-down asks against team reach); opportunities = **align** (two-way debate on assumptions and the shared scale); bets = **inform** (do not debate solutions here).

Rules:
- Settle A-vs-B decisions before the meeting; the review is the final snapshot.
- Always show the opportunity map to executives; it lets them see through the team's eyes.
- Never skip learnings; without them results are unexplained and the space stops updating.
- Agree the scoring scale with stakeholders beforehand (canon: confidence, ICE, RICE, unless the team has its own).
- Fit depth to the audience: executive one-pager of results; learnings for depth.
- "% of objective" example (illustrative): 5 points of a 20-point goal = 25%.

Measure direction itself with two outcomes:
- **Expected return**: expected gain for the year (net of one-offs) divided by investment in the product, design and engineering organization, against last year's achieved result. A thermometer, not proof; a bigger target bought with bigger spend is not a better strategy.
- **Alignment**: percent of resources on each strategic bet and total share on strategy. Concentrate on few levers.

## 5. Participation map

| Group | Who | Role |
|---|---|---|
| Owners | Product lead, engineering manager, design lead | Write, maintain, accountable |
| Collaborators | Team trios | Contribute, test practices, give feedback |
| Align with | Leadership; data, marketing, operations, sales | Agree on outputs they consume and constraints they impose |

The trio jointly owns the opportunity space: design leans to value and usability, engineering to feasibility, product to viability (canon: risks). Without a design or tech role the trio is a pair. For each ritual record who decides, contributes and is informed.

## 6. Measuring practice adoption

Score each area (direction, opportunity space, discovery, delivery, optimization) per team every quarter on a 1-4 adoption scale against a written target standard, and use the sheet in the practice retro to choose one area.

Rules:
- The standard is a direction, not a requirement; most teams will not hit the top score and should not all aim for it.
- Improve the practice that is the bottleneck where work and risk are, not the easiest to measure.
- When generation gets cheap (AI-assisted building, prototyping, analysis), the bottleneck usually moves to human review and decision capacity. Check review queues and decision latency before adding more generation; plan review capacity explicitly and lighten it with rubrics, a second automated check and earned trust rather than line-by-line review.
- Always report practice scores with three impact signals: (1) **net result per quarter grows**, not only % of OKRs attained; (2) **hit rate rises** because weak ideas die earlier (start from the canon failure base rate, then use your own); (3) **alignment improves**: more effort on the 1-3 strategic bets.
- Stage value proxies (waste avoided, confidence entering delivery, deploys with a value hypothesis, epic lead time, maintenance share, value per quarter at constant team size): [stages.md](stages.md).
- Attribution to practices is hard and baselines are often missing. Use proxies, say so, keep going.

### Measuring discovery practice

Measure discovery on two levels: the **process** (activity around inputs and outputs, like velocity for delivery) and its **effectiveness** (less waste, less risk, more ideas evaluated). Track per team against its own baseline, as trends in retros; never to grade people or compare teams. Each team sets its own standard.

| Area | Metric | Example reading (illustrative) |
|---|---|---|
| Process | Discovery steps per month; average step effort | Steps that are "cheap" but take weeks -> cheapen the mix |
| Process | Average confidence gain per step and per month | Flat gain -> steps are not aimed at the riskiest assumption |
| Capture | New opportunities per quarter; share of outcomes with enough opportunities | 3 of 4 outcomes with 4+ opportunities; a growing tree is itself a good sign |
| Refinement | Refined or discarded / captured; high-impact items per outcome | 60% refined; none high-impact = only tweaks |
| Plan quality | Share of Next items at or above the build threshold | 75%, aim near 100% |
| Speed | Cycle time from prioritized to evaluated | About three weeks |
| Waste avoided | Effort of initiatives discarded on evidence x team cost | Express in money for executives and finance |
| Accuracy | Hit rate; average deviation of realized vs hypothesized impact | Low hit rate = discovery is not filtering; always beating hypotheses = estimates too pessimistic |

Warning signs: nothing is ever discarded (discovery is a checkbox); teams build regardless of evidence (ineffective cycle); no measurement at all (track at least steps and confidence gain). A minimal dashboard: hit rate, waste avoided, new opportunities per month, confidence gain per month. Running discovery itself: `product-discovery` (research and opportunity mapping) and `discovery-experiments` (assumptions, experiments, results).

## 7. Changing a feature-factory culture

A feature factory measures and funds teams by what they ship. Executives usually prefer paying for results but either do not know the model or doubt their people can deliver it. Change one small thing, prove it with before/after evidence, expand.

1. Choose the unit: one team or one practice (for example, discovery on one uncertain project). Start from the diagnosis in `product-foundations/operating-diagnosis.md`.
2. Filter by **easy to implement** and **results visible** (before/after possible). Prefer high-uncertainty projects; discovery is an easy sell there.
3. Build the baseline from history: features shipped vs features with measurable impact, delivery speed, amount of testing. No baseline, no proof.
4. Pitch a time-boxed experiment ("one quarter, this team") in executive terms: "this investment brings these results", not "trust me".
5. Run it; log what you did differently (for example, discarding weak ideas in discovery).
6. Report: **before** -> **result** -> **practice that explains it** -> **vision of extending it**.
7. Ask for budget, permission or scope to extend to similar teams or initiatives.

Evidence shape (illustrative numbers): "12 features in 12 months, 3 with measurable impact" vs "2 features in one quarter, both with impact after adding discovery". Fewer items with a higher hit rate is a legitimate win. Executives must believe outcome focus is better and that you can deliver it; the pilot proves the second.

## 8. Adopting the playbook across teams

Spread in stages: (1) **own team**: run and measure; (2) **one peer team**: help on a real deliverable, co-adapt, check they use it unaided within a couple of weeks (warning sign: they ask you to run it); (3) **all teams**: shared standard in the playbook, templates in a shared place, part of onboarding (mature when a new hire learns it in week one).

Rules: start from each team's current practice; do not tell a team succeeding by its own standards that it is wrong. Show results in existing meetings, then offer the how. Co-create. Roll out area by area guided by the assessment. Shared conventions beat tool choice: one opportunity card (single home: `product-discovery`), canonical tree levels, defined statuses, one roadmap format.

## Anti-patterns (with detection symptom)

| Symptom | Problem | Fix |
|---|---|---|
| Teams run five interviews to tick a box | Score became the goal | Coach toward a more valuable product; review learning per hour |
| Practice reports show no result trend | Practice progress without impact | Pair with the three impact signals |
| Big decisions surface in the quarterly review | Review used to decide | Settle A-vs-B earlier; the review aligns |
| An executive's insert silently pushes items out | Hidden reprioritization | Show the displaced item on the board |
| "Agile" means only two-week sprints | Ritual without the properties | Check visibility, adaptability, early value, early risk reduction |
| Org-wide rollout announced before any proof | Transformation first | Pilot one team or practice with a baseline |

## Questions to ask

- Which implicit practices does everyone already follow, and which belong to no cadence?
- Where is a change easiest to sell and its effect easiest to see? What is our baseline there?
- Is our real bottleneck generation, review or decision capacity?
- Are net result, hit rate and alignment improving, even by proxy?
