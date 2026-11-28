---
name: product-discovery
description: "Product management: synthesize feedback, run user interviews, map the opportunity solution tree, write opportunity cards. Not for testing assumptions."
user-invocable: false
---

# Product discovery: research and opportunity mapping

Discovery decides what is worth building by reducing risk before commitment. This skill covers the problem side: turning feedback and interviews into insights, mapping opportunities in a tree, and keeping one card per opportunity alive through its lifecycle. Testing assumptions, choosing validation techniques, experiments and step ROI live in `discovery-experiments`. Most ideas do not move their target metric (canon: success rate of ideas): plan to kill weak ones cheaply.

Supporting files:
- [templates.md](templates.md) - feedback pool, synthesis output, insight record, the full opportunity card and lifecycle table (single home for the plugin), opportunity set, request why chain, interview guide with time budget, recruiting micro-survey, request intake, tree health review, practice self-assessment. Read when producing one of these artifacts.

Canon: the four risks, tree levels L0-L5, the 1-5 confidence ladder, the build threshold and ICE come from the canon (agent prompt; full mappings in `product-foundations` glossary.md). The team's conventions in `product-context.md` (vocabulary, scoring scale, cadence) win; the canon is the default. Related: scoring and business cases in `opportunity-evaluation`; KPI trees in `metrics`; roadmaps in `roadmap-and-teams`.

This skill is the single home of the opportunity card, its status vocabulary, the opportunity lifecycle and the tree health review.

## 1. Agent procedures

Use `product-context.md` (injected at start; read it only if it is not in context). If it is missing and you are interactive, ask at most three questions (product and users, current outcome or OKR, evidence sources); if delegated, state your assumptions and continue.

**A. Synthesize feedback**
- Inputs: raw feedback files (support exports, survey comments, reviews, interview notes; in a repository, also issues); product-context.md: users, goals and metrics, evidence sources.
- Steps: build the feedback pool -> count entries -> cluster emergent themes -> frequency, severity, quotes per cluster -> rank by reach x severity -> check fit with goals (section 3). Read large exports with a script, not by eye.
- Output: synthesis table plus insight records (templates.md).
- Stop when every top cluster has frequency, severity, 2-3 quotes verified against source and an implication.

**B. Plan and run interviews**
- Inputs: the riskiest problem assumption; target segment; product-context.md: users, evidence sources.
- Steps: write the objective -> draft the guide with a time budget (templates.md) -> convert every hypothetical into a past-story question -> rehearse -> recruit with a screener -> run with the in-session moves (section 4) -> synthesize on one board.
- Output: interview brief and guide; after sessions, insights linked to assumptions.
- Stop when the guide is ready to rehearse (interactive: confirm the objective; delegated: return the guide with open questions), or after synthesis when new interviews stop adding patterns.

**C. Map or update the opportunity tree**
- Inputs: OKRs or KPI tree; insights; open requests; product-context.md: goals and metrics, roadmap and bets.
- Steps: set the L1 outcome -> place evidence-backed opportunities under L2 areas -> run the why chain on every open request -> apply the hygiene checks (section 5) -> add at least 3 solutions under each prioritized L3 -> run the tree health review.
- Output: the tree as an L0-L5 outline plus the health review table.
- Stop when every backlog item traces to an L1 outcome or is flagged as an orphan.

**D. Write or update an opportunity card**
- Inputs: one opportunity and its evidence; product-context.md: users, market, goals and metrics.
- Steps: fill the card skeleton (section 6); rate evidence on the ladder; quick-score ICE; set the status.
- Output: the card.
- Stop when statement, segment, metric with baseline and target, ladder level and status are filled. Leave other gaps visible; never invent values to complete the form. If interactive, confirm the statement with the human; if delegated, return the draft with open questions.

## 2. Core model

- **Chain**: output (shipped) -> outcome (customer behavior change) -> impact (business result). Every initiative must trace along it.
- **Insight vs opportunity vs feature**: an insight is a pattern in evidence and says what is happening; an opportunity is a solution-free gap tied to a segment and an outcome and says which problem is worth solving; a feature is one solution. Jumping from insight to feature is the most common discovery failure.
- **Problem space vs solution space**: the need ("write in zero gravity") admits several implementations (an engineered pen, a pencil). Keep at least two solutions per need in view before committing.
- **Request why chain**: a request almost always arrives as a solution (L4). Ask "why would that matter?" until you reach the need (L3), the outcome metric (L1) and the business result (L0). Accept a spec-level request only when its problem is already validated.
- **The opportunity space** connects direction and delivery. Direction (vision, strategy, roadmap, OKRs) sets priorities in it; discovery returns richer descriptions and new opportunities; delivery takes validated items. It has four artifacts: the tree, one card per opportunity, a score per opportunity, an assumption map (the last one in `discovery-experiments`).
- **When not to run discovery**: the change is small, cheap and reversible; confidence already meets the build threshold; testing costs about as much as building; or the decision is contractual or regulatory with no user choice. Keep a sanity check and ship.

## 3. Feedback synthesis

Use every channel: support tickets, satisfaction-survey comments, app reviews, interview notes, beta chats, sales calls, win/loss.

1. Pool all sources in one file, one section per source, each entry with an id, its score where relevant (split promoters, passives, detractors) and verbatim text. Do not clean it. Split multi-sided products (buyers vs sellers) first.
2. Count total entries first; a percentage without a denominator misleads.
3. Let themes emerge; name them descriptively ("first-use confusion about what to log"), never "UX issues". Compare with your hypotheses only afterwards.
4. Per cluster: frequency (n of N, %), severity from users' words (blocks activation / churn risk / nice-to-have), 2-3 literal quotes with ids, implication.
5. Rank by reach x severity and justify why #1 is #1. Merge overlapping clusters; split any that hide two problems. Separate one-off incidents (a recent bug) from persistent complaints.
6. Check fit with goals. If no cluster connects to current OKRs, record a strategic gap.

A fact restates ("patients often skip treatment"); an insight explains why in a way that opens action ("patients are too anxious during the visit to absorb instructions"). A lone quote is not an insight.

When an AI assistant synthesizes: give it a role, the relevant parts of `product-context.md` and an explicit process; never ask for a fixed number of insights (it pads); demand verbatim quotes and verify them; treat any solutions it proposes here as noise.

**Data lenses** for behavioral data: over time, versus target, across dimensions (source, platform, plan, new vs existing), cohorts, versus competitors. Always segment; pick the segment with the largest absolute effect. Data says what and how much, never why: pair every finding with a qualitative follow-up.

## 4. User interviews

Interviews reveal context, problem, mental models and value. They never measure demand at scale, prove viability or test feasibility.

**Plan**
1. Objective first: who, why, what to learn, which riskiest assumption, which decision it informs. No guide before the objective.
2. Guide in three layers with a time budget (illustrative for 45 min: warm-up and profile check 5-10, past stories 15-20, depth 10-15, close 3-5). Every core question carries follow-ups: when was the last time, walk me through it, what got in the way, what did you use.
3. Question form: short, open, one idea per question, no jargon, behavior before opinion, past before future. Rewrite "would you..." and "would you worry about..." as "tell me about the last time...". Drop questions that ask the user to design the product.
4. Rehearse with a colleague (or an AI playing a persona) who answers seriously. Simulated answers are practice only, never evidence.
5. Recruit with a screener matching the segment the hypothesis serves. Existing users: in-app prompt or email, then a qualification form, then a scheduling link. Non-users: panels, forums, communities, intercepts; in B2B, by role and company traits.

**In-session moves**
- Listen about 80% of the time. Do not fill silences, finish sentences, react or ask agreement questions.
- Restate what you heard in your own words to verify ("so the hard part was...?"), and ask interpretation questions ("do you mean X?") instead of assuming.
- Return the interviewee's questions neutrally ("what makes you ask?"); say at the start that you have no answers to give and your opinion does not matter.
- Probe vague comparisons ("not enough compared to what?") and seize details mentioned in passing.
- Warning sign: someone who has the problem but never tried to solve it. Real problems trigger workarounds; ask why they did nothing. Equally, distrust a user who hands you the exact feature.
- Close by asking who else to talk to (vital in B2B and niches) and whether they would join a later session.

**Biases**: politeness, exaggeration, faulty memory (older stories are less accurate); on your side, leading questions, order effects, reacting, helping. Polite enthusiasm is not evidence. Avoid focus groups for problem discovery.

**Synthesize** on one board: remove duplicates, cluster by affinity, name clusters, write the why per cluster, link each to the assumption it confirms or refutes. Color notes per participant so a cluster fed by one talkative person shows. Stop at saturation; five interviews with five different pictures means no pattern yet. Then scale the pattern with a survey (`discovery-experiments`).

**Context**: consumer (plain language, panels, in-product); B2B (buyer is not user, recruit by role, shorter sessions); internal tools (sample all profiles, observe the work); marketplace (both sides, probe trust).

**Continuous contact**: aim for weekly user conversations. Automate recruiting: an in-product micro-survey (one or two questions, shown to a small share of users) ends with "may we talk to you?", screens on behavior, and links straight to scheduling; respondents with the strongest problem become the interview pool (template in templates.md). Track days from "we want to talk to users" to a booked session.

## 5. Opportunity solution tree

Map instead of ranking a flat list: ~50 wishes force apples-to-oranges comparisons, exceed working memory and let confident opinion fill evidence gaps.

Levels (canon: tree levels): L0 business impact -> L1 outcome (KRs measure here) -> L2 opportunity area -> L3 opportunity -> L4 solution -> L5 assumption and experiment.

**Build top-down**: one measurable, time-bound L1 root (from the KPI tree or OKRs; more than one root is allowed); derive opportunities from evidence in user language, never from an ungrounded brainstorm; group under L2 areas; generate at least 3 distinct solutions under each prioritized L3; add experiments for the leading ones. Prioritize by level: the outcome focus parks whole branches, then the area, then the opportunity.

**Build bottom-up from requests** (the usual case): run the why chain on each solution; check evidence the problem is real; if the link is strained, add a branch or root instead of bending the story. Orphan items expose weak alignment.

**Hygiene**
- Two tiers of opportunity are enough: L2 is the big need or value proposition, L3 the concrete, separable needs beneath it. Go deeper only when an L3 is still too vague to act on; its children stay at L3.
- Sibling branches must not overlap. If two siblings share evidence or solutions, the branch mixes concerns: regroup.
- A node that mixes levels (a need plus a solution, or an outcome plus a need) gets split into one node per level.
- A node that names a thing to build is a solution: rewrite it as a need ("users cannot pay because only cards are accepted").
- One pain should admit several solutions; if only one fits, it is a feature in disguise.
- The same solution in a different position means a different design and success metric. A solution acting after the target behavior cannot move that outcome. Commercial requests usually serve a different outcome (monetization): give them their own branch.
- Alternatives: impact mapping for actor-driven goals; journey maps for phase-focused quarters.

**Tree health review**: score outcome, opportunity quality, ideation breadth, portfolio, clarity and use, 1-5 with evidence, each quarter (table in templates.md). One solution per top opportunity means the team is stuck on its first idea; an unused tree is decoration.

## 6. Opportunity card

Statement: "If we solve [pain] for [segment], we will achieve [outcome] measured by [metric]." Keep links to source insights so you can always answer "why are we working on this?".

Card skeleton (full version with fit checks in templates.md):

```
Name / Status (one lifecycle value) / Tree position L1 > L2 > L3
Statement: If we solve [pain] for [segment], we will achieve [outcome] measured by [metric]
Segment and size | Current pain and workaround | Outcome they want
Evidence: [item, ladder level] ...
Hypothesis: [lagging metric] from [baseline] to [target] by [date]; leading indicator [metric]
Guardrails | Risks: value / usability / feasibility / viability
Score: ICE impact, confidence (ladder), ease, one-line reason each
Sibling solutions considered (3+) and why the chosen one wins
Open gaps (visible on purpose)
```

Minimum for small items: statement, segment, evidence with ladder level, metric with baseline and target, status. Internal tools need less. If you cannot say who has the problem, what success looks like, or whether the impact is plausible, go back to research.

Metrics: a quantified change in a behavior within a window ("share of new users creating a first project within 24 h from 35% to 60%", illustrative), not "improve activation"; define it with `metrics` and flag what needs instrumentation. Spread opportunities across lifecycle stages (activate, retain, deepen, win back).

**Quick score**: ICE with 1-5 factors, confidence equal to the ladder level (canon: ICE, confidence ladder; team conventions win). For a first pass over many items, size impact and effort in T-shirt sizes, then convert to numbers so they can be multiplied (default XS=1, S=2, M=3, L=4, XL=5; ease is the inverse of effort, so XS effort = ease 5). Never refuse to estimate for lack of data: give a low-confidence number, set the clearly weak aside (on hold, not killed) and give only survivors a time-boxed estimate. If a stakeholder sees a larger impact, raise the size, ask for their evidence, and add the disagreement to the assumption map. Scores rank problems; solutions need their own tests. Do not score abstract horizon ideas ("personalization"): explore them into scoreable opportunities first. After each discovery step, update every variable (rules in `discovery-experiments`).

## 7. Lifecycle, cadence and feeding delivery

Status vocabulary (single home; stage table in templates.md): captured -> refined -> planned -> in discovery -> in delivery -> result recorded, with discarded possible at any stage.
1. Capture any signal into the tree immediately (insights, requests, analytics, support, competitor moves, strategy shifts).
2. Refine description and quick score as evidence arrives or before the quarterly review.
3. Plan: items at or above the build threshold for their size go to delivery; the rest get a discovery step (`discovery-experiments`).
4. In discovery: after each step, log the insight against the opportunity (text, source link, date, type) and update card, score and assumptions.
5. Hand off: link the opportunity to epics and backlog items (`delivery`). Keep big features out of the backlog until they meet the build threshold.
6. Record the result after release against the original hypothesis and close the branch.

**Stakeholder requests**: run the why chain, place the need in the tree, and score it yourself; submitted cases are often empty or inflated. Give requesters a structured intake (templates.md) and a visible tree so they see where their item landed. Generalize customer requests (one wants a column added, another removed -> configurable layout). Saying no well lives in `stakeholder-communication`.

**Cadence** (default; team conventions win): weekly user contact; continuous capture; quarterly review of the space; sharper discovery as roadmap commitment nears. Delivery runs in fixed cycles, discovery in variable-size steps, in parallel; the trio (product, design, engineering) ideates together, not across a handoff wall.

**Communicate**: share confidence levels and findings often; report discards; tie each result to the decision it changed.

## 8. Anti-patterns worth detecting

| Symptom | Fix |
|---|---|
| Requests land straight in the backlog | Frame each as problem and outcome; route into the tree |
| Every node under an opportunity is one feature | Diverge (brainwrite, SCAMPER, how-might-we), then compare |
| Survey options invented before any interview | Interview first; options come from findings |
| Guide full of "would you" questions | Rewrite as last-occurrence stories |
| Cards and scores unchanged after steps ran | Update after every step |
| Tree built once in a workshop and never opened | Living map, used in trade-off talks |
| Peers or wrong segment treated as users | Disclose, label partial, retest |

## 9. Questions to ask

- Is this a pain and an outcome, or a disguised solution? Who exactly has it, how many, how do we know?
- Did users name the pain before we did, and have they tried to solve it?
- Which branches does this quarter's outcome park?
- What would make us discard this opportunity, and have we ever discarded one?
