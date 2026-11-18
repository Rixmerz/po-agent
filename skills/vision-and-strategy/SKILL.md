---
name: vision-and-strategy
description: "Product management: draft or audit a product vision and a 1-3 bet product strategy, analyze competitors, trace roadmaps and OKRs to it. Not for code architecture."
user-invocable: false
---

# Vision and strategy

Scope: multi-year direction (vision, strategy, competitor analysis, traceability). One opportunity -> `product-discovery`; scoring -> `opportunity-evaluation`; the roadmap itself -> `roadmap-and-teams`; quarterly objectives -> `okrs`; KPI trees -> `metrics`; updates and memos -> `stakeholder-communication`.

Canon used here (the team's conventions in product-context.md win; the canon is the default):
- **Strategic bet:** one of at most 3 customer problems or opportunity areas the strategy chooses to win on (canon: strategy vocabulary). Supporting principles are allowed and not counted. Translate a user's "pillar", "driver" or "theme" to "strategic bet" once, then continue.
- **Planning horizons:** vision 5 years (review yearly); strategy 2 years (review at every quarterly review); roadmap 12 months; quarter 13 weeks (canon: horizons). State any deviation, such as a seed-stage 1-year strategy.
- **Growth horizons H1/H2/H3 are investment categories, not time frames.** H1 = defend and extend the core, H2 = adjacent growth, H3 = new businesses. An H3 bet can start this quarter; an H1 bet can run for years. Never label them "near term / mid term / long term" or attach dates to them.
- Assumptions carry one of the four risks (value, usability, feasibility, viability); confidence uses the 1-5 ladder (canon: four risks, confidence ladder).

Mode rule for every stop condition below: if interactive, confirm open decisions with the human; if delegated, return the draft with the open questions listed (owner, decision needed) and stop.

## Agent procedure: draft a product vision

- **Inputs:** product-context.md: product, company vision or mission, segments, evidenced pains, competitors, constraints. Interactive: ask at most 3 questions if the segment or differentiator is missing. Delegated: assume, and list the assumption as an open question.
- **Steps:**
  1. Fill the today grid ([templates.md section 1](templates.md#1-vision-workshop)): per actor, good today, bad today, how they see us, how they see competitors. No solutions.
  2. Star ladder: describe a 5-star (great today), 7-star (far beyond, still conceivable) and 11-star (impossible) experience. The 11-star only feeds ideas into the 7-star.
  3. One future-positioning row per segment: value proposition, why it matters, what is needed, synergies, challenges, trade-offs. If rows differ, show them side by side as a choice; never blend.
  4. Define any loose word in the company vision ("leading" = which metric, market, geography).
  5. Pick one protagonist (two for a marketplace) whose pain is most visible. Arc: context, trigger, rising pain, product resolves it, resolution, closing scene showing how the advantage compounds.
  6. Write the deliverable (formats below), cut to the 1-2 ideas carrying the core value. Scenes show value; they are not committed features.
  7. Check the five traits and list gaps.
- **Output:** vision text, today grid, positioning table, trait check.
- **Stop when:** all five traits pass, or the gaps (usually segment and differentiator) are listed as open decisions per the mode rule.

Storyboard script skeleton (default deliverable, 8-12 scenes):
```
Vision: <name>   Protagonist: <who, why this person>
| # | Actor | What they see or do | Caption (one line) | Pain or value shown |
| 1 | ...   | ...                 | ...                | ...                 |
Core ideas (1-2): ...
Closing scene (how the advantage compounds): ...
```

## Agent procedure: draft or audit a product strategy

- **Inputs:** product-context.md: product, vision, segments, current metrics, competitors, constraints, current roadmap; any research or analytics provided.
- **Steps:**
  1. Check inputs against the five knowledge-base sections; mark gaps "unknown" rather than inventing.
  2. Diagnose: scan the information grid, run at least three lenses, group findings by journey stage, partners and internal functions, consolidate into 5-8 themes with evidence ratings (Phase 1 below).
  3. Shortlist candidate bets; run the delight / hard-to-copy / margin screen, the core-reinforcement map and the advantage check; keep 1-3.
  4. Write the selection statement with non-goals and rejected alternatives.
  5. Fill the goal and assumption table ([templates.md section 5](templates.md#5-goal-and-assumption-table)); flag the riskiest assumption per bet and its cheapest test.
  6. Write the document in what / so what / now what order ([templates.md section 6](templates.md#6-strategy-document-outline)); score it on the quality bar and the kernel check.
  7. Audit mode: score an existing strategy on the quality bar; more than 3 bets, time-labeled growth horizons or non-canon vocabulary are findings.
- **Output:** strategy document plus one-page bet summary, or an audit table (trait, pass/fail, evidence, fix).
- **Stop when:** every bet has evidence, a goal, a tagged riskiest assumption and a test; otherwise list open decisions per the mode rule.

One-page bet summary skeleton:
```
Supporting principle (not a bet): <statement>
| Strategic bet | Expected key result (number + period) | Why critical, why us (one data point) | Growth horizon (H1 core / H2 adjacent / H3 new) |
Non-goals: <what we stop or will not do>
H3 rows are "could do", with a traction or learning target.
```

## Agent procedure: competitor analysis

- **Inputs:** product-context.md competitors, the segment chosen, any sales loss notes, reviews, pricing pages, public filings.
- **Steps:**
  1. Map the field in three rings: direct (same job, same buyer), indirect (same job, different approach), and the non-consumption or do-it-yourself option. Add emerging entrants seen in hiring, funding or launches.
  2. Pick the 2-3 that win deals against us or shape buyer expectations; profile only those ([templates.md section 9](templates.md#9-competitor-analysis)).
  3. Score each on the 4-6 attributes customers weigh (value-attribute chart); cite a source per score or write "unknown".
  4. For each, name the advantage source it relies on and whether we can counter-position against it.
  5. Write the so-what: where we lead, trail, and refuse to compete; the 1-2 implications for our bets.
  6. Set early-warning signals and a refresh trigger (lost deal pattern, pricing change, a launch in our core job).
- **Output:** the competitor analysis sheet, feeding the knowledge base and the "why we win" section.
- **Stop when:** each profiled competitor has sourced scores, its advantage source and an implication for us.

Rules: compare on the customer's attributes, not on feature lists. A feature-parity conclusion ("they have X, so we need X") is a finding only if lost deals cite X. Never fill a competitor cell from memory; mark it unknown.

## Agent procedure: traceability check

- **Inputs:** strategy bets, roadmap (Now/Next/Later), current OKRs.
- **Steps:**
  1. **Coverage:** each bet has at least one roadmap item. If not, translate the bet into opportunities, slice thinly, mark them confidence 1 (bets, not evidence) and place them in Next or Later.
  2. **Reverse check:** each Now item advances a declared bet, or is labeled firefighting or easy win as a conscious choice. Watch for a quarter spent on the loudest pain while strategy sits in Later.
  3. **Evidence chain per item:** evidence -> score -> bet; mark evidence-based or bet under validation.
  4. **Opportunity space:** refine only branches strategy favors; park, do not kill, promising off-strategy ones.
  5. **Objectives:** each team OKR traces to one bet (method in `okrs`).
- **Output:** a table (item, bet served or "none", evidence or bet, action) and a quarterly brief ([templates.md section 7](templates.md#7-quarterly-strategy-brief)).
- **Stop when:** every bet is covered and every Now item is traced or labeled.

## Decision rules

### Direction stack
| Level | Answers | Horizon | Who decides |
|---|---|---|---|
| Mission / company vision | Why we exist, where the company goes | Decades / 10+ years | Founders, executives |
| Product vision | How customers are served in that future | 5 years | Product lead co-creates with executives, design, engineering |
| Product strategy | Which 1-3 bets, and why we win | 2 years | Product leader decides, others inform |
| Roadmap | Sequence of opportunities executing the bets | 12 months | Shared |
| OKRs | Measurable change this quarter | 13 weeks | Leaders set the key metric, teams decompose |

- Every lower artifact traces to the one above; an untraced item is firefighting (label it) or a mistake.
- A numeric target ("grow 20%") is an objective, not a strategy: reframe it as the problems that must be solved to reach it.
- Strategy is resource concentration: mostly saying no to good opportunities.
- Judge the strategy at every quarterly review, not after 18 months.
- When teams skip strategy, name the blocker (too much information, hard comparisons, no differentiation, no link to action, distraction) and remove it with a method, an owner or a quarterly check.

### Vision: five traits
1. Describes the future we want to create, centered on customer value.
2. States how we will differ from today's solutions and competitors.
3. Inspires the builders and helps recruit.
4. One per product experience; teams on one experience share it and write aligned scope statements.
5. Ambitious yet reachable: not this year's plan, not science fiction. No date printed in it.

Formats: storyboard script (default, 8-12 scenes); narrative (300-400 words, readable aloud in 2-3 minutes; a press release from the future is a variant); problem-first outline (problem, 3-5 evidenced pains, one "what if" per pain) for executives who need the case first. Fill-in vision boards collect inputs; pair them with a story. A slogan is not a vision. Text approval comes before illustration. Involve the executive who will sustain the vision from the start, set a finish date and the meeting where it will be told.

### Strategy quality bar
| Trait | Test |
|---|---|
| Insight-based | Each bet cites evidence, not opinion |
| Focused | 1-3 problem-based bets |
| Differentiated | Another company could not have written it unchanged |
| Defensible | Names the advantage and how it compounds; not copyable within a year |
| Aligned and memorable | Co-created; five people from different teams state it the same way |
| Impact-linked | Expected business result through a chain of metrics |
| Repeatable | The team could redo the process in six months |

Kernel check: is there a diagnosis, a guiding policy that directs decisions, and actions that reinforce each other?

### Phase 0: market knowledge base
Five sections refreshed continuously: company context, customer intelligence, product analytics, market dynamics (market sizes with method and sources; 3-5 trends), competitive landscape (output of the competitor procedure). Contradictions between sources are decisions to make. Reject any market number without a derivation. Template: [templates.md section 2](templates.md#2-market-knowledge-base).

### Phase 1: diagnosis (insights)
An insight is an observation plus its implication for us. "Many tickets mention setup" is a finding; "setup drives most tickets, so guided setup could cut cost and churn together" is an insight.
1. **Information grid:** rows company / customers / product; columns what we defined / results we got / what happens around us. Each cell has a typical content ([templates.md section 3](templates.md#3-diagnosis-tools)). Note the cells the team never reads.
2. **Lenses, run separately (10-15 candidates each):** internal vs external x customer vs business 2x2; the top of an Opportunity Solution Tree (outcome -> evidenced needs, no solutions; method in `product-discovery`); eliminate-reduce-raise-create on 4-6 attributes customers weigh, including do-it-yourself; growth-horizon pass (H2 and H3 must not be empty for established products); business model canvas or SWOT only as prompts.
3. **Group the problems where they occur:** customer-journey stages (before, during, after use), partners (suppliers, channels, integrators) and internal functions (sales, support, operations, finance). Ungrouped problem lists hide which stage leaks most.
4. **Consolidate:** deduplicate (the same insight from several lenses signals strength), 5-8 themes, rate evidence. Prefer 5 grounded insights to 15 generic ones; write "no evidence" rather than invent. Watch correlation traps.
5. **In a crisis the diagnosis is the argument:** quantify the pain, rule out the tempting explanation with data, name organizational causes ([worked-examples.md section 6](worked-examples.md#6-crisis-diagnosis)).

Store insights with the fields in [templates.md section 3](templates.md#3-diagnosis-tools), in something with views by theme, quadrant and growth horizon. A chat history is not a store.

### Phase 2: selection
A selection = **focus** (where resources go) + **positioning** (why customers choose us, why a rival cannot follow) + **trade-off** (what we stop).
- **Delight / hard to copy / margin screen:** bet on three yes; copyable delight fails, hard-to-copy loss-makers fail.
- **Core-reinforcement map:** keep candidates where the core gives an edge AND they raise the core's value.
- **Advantage check:** seven sources of durable advantage, each with a one-line test question ([templates.md section 4](templates.md#4-selection)). Rate present / buildable / not applicable with evidence; the roadmap must deepen the chosen one.
- **Move type:** narrow or broaden segment, geography, distribution or business model; check the product supports it.
- **Investment split by growth horizon:** about 70% H1 / 20% H2 / 10% H3 of capacity, adjusted to maturity, with a graduate-or-kill rule per H2/H3 bet. Early products aim strategy at product-market fit instead.
- Two strongest candidates exclude each other: write them as alternatives with pros, cons and enablers that help both. A confused dual value proposition means pick one.
- Decide group -> 1:1 with key stakeholders -> group. The product leader frames; the decision may sit with the business head. If company strategy lacks an advantage thesis, propose one. If two units optimize different metrics, unify objectives first.
- Write non-goals. A selection that gives nothing up is not a selection.

### Phase 3: success criteria and assumptions
- Goal per bet: a number, a period, and the evidence that makes it plausible (period comes from the planning horizon, never from the growth horizon).
- Goal type by growth horizon: H1 -> absolute business metric or North Star; H2 -> period-over-period growth and retention (absolute volume kills it early); H3 -> learnings and early traction.
- Impact chain: estimate the change at the lowest metric you can judge, propagate hop by hop with evidence and confidence; always estimate, state low confidence rather than refuse (method in `metrics`).
- 2-3 quantified sub-assumptions per assumption, each tagged with a risk. High risk = if false, impact drops to zero. Test the riskiest cheaply first; point discovery at the weakest hop.

### Phase 4: synthesis and communication
Argument structure: **what** (context facts, highlights only, detail in backup) -> **so what** (insights and what they mean for us, including the ones not selected) -> **now what** (selection and trade-offs, success with certainty level, what can fail, one-page summary, roadmap ramp). Lead with the decision if the culture prefers. The material must answer: main challenge, size of the prize, why we win, why it lasts, what investment or team structure it needs. Strategy is the next milestone toward the vision, not the vision restated.

Evaluate drafts on consistency (vision, needs, resources), consonance (customer and market trends), feasibility (capabilities), advantage (positioning).

Communicate: fidelity ladder (full, 10-20 minute, 3-minute versions); 1:1 pre-wiring before any large session, then department deep dives; map feedback (unclear -> message, skeptical -> data, "not feasible" -> example or experiment, urgent pain -> priorities or rollout order). Exhibits state their conclusion as the heading. Awareness test: five people from different teams state it the same way. Recurring updates -> `stakeholder-communication`.

## Anti-patterns (with detection symptom)

| Symptom | Fix |
|---|---|
| Vision is a slogan or feature list; no one can picture the customer's day | Storyboard tied to evidenced pains |
| Segment or differentiator "to be decided later" for months | Schedule the decision; it is the real work |
| Strategy reads as a growth target or 20+ projects | Diagnosis plus 1-3 problem-based bets |
| All insights from one source or one quadrant | Several lenses, information grid, cited evidence |
| Bet summary column says "H1: next 6 months" | Growth horizons are investment categories; put periods in the goal |
| Every initiative is H1 | Fund H2/H3 within the investment split |
| No sentence starts with "we will not" | Write non-goals and even-over statements |
| Same absolute-volume target on an H2 bet as on the core | Goal type by growth horizon |
| Competitor section is a feature checklist | Customer-weighted attributes, advantage source, so-what |
| Five people give five versions of the strategy | Staged rollout, repeat, re-test |

## Questions to ask

- Which information cells or journey stages have we never looked at?
- Which advantage are we building, and could a funded rival copy it within a year?
- What are we willing to stop doing, and who does that affect?
- What is the cheapest test of the riskiest assumption per bet?

## Supporting files

- [templates.md](templates.md): vision workshop, knowledge base, diagnosis tools (information grid, journey grouping, insight record), selection screens and advantage test questions, goal and assumption table, strategy document, quarterly brief, self-audit, competitor analysis.
- [worked-examples.md](worked-examples.md): filled-in, illustrative references (positioning, problem-first outline, value-attribute chart, goal table, bet summaries, crisis diagnosis, journey-grouped diagnosis, competitor profile).

## Credits: public frameworks used here

- Star ladder exercise (5 / 7 / 11 stars): popularized by Brian Chesky.
- Delight / hard to copy / margin screen: Gibson Biddle's DHM model.
- Seven sources of durable advantage: Hamilton Helmer, *7 Powers*.
- Aspiration, where to play, how to win, capabilities, management systems: A.G. Lafley and Roger Martin, *Playing to Win*.
- Kernel check (diagnosis, guiding policy, coherent actions): Richard Rumelt, *Good Strategy Bad Strategy*.
- Eliminate / reduce / raise / create: W. Chan Kim and Renée Mauborgne, *Blue Ocean Strategy*.
- Growth horizons H1 / H2 / H3: Baghai, Coley and White, *The Alchemy of Growth*.
- Opportunity Solution Tree: Teresa Torres, *Continuous Discovery Habits*.
