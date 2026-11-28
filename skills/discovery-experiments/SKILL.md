---
name: discovery-experiments
description: "Product management: map riskiest assumptions, pick a validation technique, design experiments with pass targets, read results. Not for software testing or CI."
user-invocable: false
---

# Discovery experiments: assumptions, validation and results

This skill turns an opportunity below the build threshold into evidence: which assumption to test, with which technique, against which pass target, and what the result means. Research, interviews, the opportunity tree and the opportunity card live in `product-discovery`; every step here ends by updating that card.

Supporting files:
- [techniques.md](techniques.md) - catalog of problem- and solution-validation techniques with when to use, risk types, cost, time, the highest ladder level each can reach, pitfalls and steps; context-fit rules; seed assumptions by product archetype. Read when choosing the next step.
- [templates.md](templates.md) - story-map assumption grid, assumption list, step card, step log, step ROI (single and stacked examples), prototype test plan and session script, results grids, concierge pilot plan, pre-sale plan. Read when producing one of these artifacts.

Canon: the four risks, the 1-5 confidence ladder, the build threshold and ICE (agent prompt; mappings in `product-foundations` glossary.md). The team's conventions in `product-context.md` (scales, pass-target norms, cadence) win; the canon is the default. Experiment sizing, significance and A/B readouts live in `metrics`.

## 1. Agent procedures

Use `product-context.md` (injected at start; read it only if it is not in context) and read the opportunity card (`product-discovery`) first.

**A. Plan the next discovery step**
- Inputs: the card; product-context.md: context profile, constraints, evidence sources.
- Steps: list and tag assumptions -> 2x2 (section 2) -> pick the riskiest -> check it is worth discovery and estimate step ROI (section 3) -> choose the technique with the four filters (techniques.md) -> write the step card with a pass target set now.
- Output: assumption list and a filled step card (skeleton below).
- Stop when the step has one assumption, one pass target, a cost and a dated end; or when the item already meets the build threshold (recommend delivery). If interactive, confirm the pass target with the human; if delegated, return the step card with open questions.

**B. Run a prototype test**
- Inputs: the prototype (link or images), the one assumption, the segment.
- Steps: fill the test plan; write the session script (free exploration, 2-3 critical tasks, past-behavior value questions, commitment ask for value tests); strip hypothetical questions from any AI draft; recruit about 5; run; fill the results grids.
- Output: plan, script, results grids, validation summary.
- Stop when every task has a result per participant and the pass target is compared. Record the ladder ceiling (section 5).

**C. Run a concierge or pre-sale step**
- Inputs: the riskiest value or viability assumption, a segment that already confirmed the problem.
- Steps: fill the concierge pilot plan (manual flow, entry trigger, fixed users and duration, pilot framing, log) or the pre-sale plan (model, offer, minimum volume and deadline, refund rule, traffic); run; log every interaction; for concierge, rank automation candidates by effort x ease.
- Output: the plan, the log, the decision.
- Stop at the pre-set end date or volume. An unmet pre-sale minimum means refund and a NO-GO, not an extension.

**D. Read results and decide**
- Inputs: step card and raw results.
- Steps: compare with the pass target -> update every card variable -> add a step-log row -> decide build / iterate / discard (section 6).
- Output: updated card, step-log row, and the line "we found out that... therefore we will...".
- Stop when the decision is recorded and the card status is updated.

Step card skeleton (full version in templates.md):

```
Opportunity / assumption tested / risk type / owner / start and end dates
Hypothesis: We believe [change] will [move metric by X] for [users] because [evidence]
Step: To verify that, we will [method]; it beats current evidence because [...]
Cost (people x hours) / expected ladder level if it passes
Pass target: We are right if [metric] reaches [threshold]  (GO / NO-GO / PIVOT)
After: We found out that [...] -> card changes (before -> after) -> Therefore we will [...]
```

## 2. Assumption mapping

Validate assumptions, not whole ideas: narrow tests are cheaper, and ideas die anyway when one critical assumption is false.

**Generate** per opportunity or solution: brainstorm; walk a story map (activities, tasks, functionality, then one assumption row per risk; grid in templates.md); or walk a Business Model Canvas (customer blocks -> value and usability; resources and partners -> feasibility; cost and revenue -> viability). Innovative features yield dozens, small optimizations few. Do not list only the category you are comfortable with. Seed prompts by product archetype are in techniques.md.

**Write** each as a positive belief to disprove ("users receive the SMS code within 5 seconds") that is specific, has a threshold, names a segment, and is about behavior ("half of users tried this manually in the last 30 days" beats "users want this"). Tag each with one of the four risks. Drop items existing data already settles.

**Prioritize** on a 2x2, importance (if false, does the idea fail?) vs evidence (ladder 3+ counts as evidence, 1-2 as none):

| | Evidence | No evidence |
|---|---|---|
| Important | Share: do not test, show the evidence | Experiment: test first |
| Unimportant | Defer | Defer, revisit if importance changes |

Rate importance by recoverability, not anxiety: things under our control, with workarounds, or owned by another internal team (mostly delay) are low. High: users will not fit it into their process; accuracy must beat today's manual way; savings must justify price; enough users must pay. Valuable is not enough, it must be valuable enough to pay for: test willingness to pay explicitly. Expect about 3 assumptions in the test-first quadrant. When stakeholders disagree on a size or a belief, the disagreement is an assumption: map it.

## 3. Is it worth a step, and which one

**Worth discovery** when potential impact is high, the build is expensive and confidence is low. Ship and measure instead when building costs about as much as testing, the change is reversible, or confidence already meets the build threshold. Discovery should cost a small fraction of the build.

**Step ROI**: (confidence gain as % of current confidence) / (step cost as % of initiative cost) - 1. A cheap step on a large, uncertain bet pays hugely; the same step on a tiny change is waste (no five prototypes for an error message). Returns diminish as steps stack: desk research, then a fake door, then a prototype each buy less per unit of cost, and a concierge pilot on an already well-evidenced item is often near zero. Illustrative cut-off: skip steps below about 5 unless the potential waste is large. Worked single and stacked tables are in templates.md. Use it as a mental model; recompute after each step.

**Four filters** to pick the technique (catalog in techniques.md):
1. Assumption type: value (including demand), usability, feasibility, viability.
2. Context fit: consumer vs enterprise, number of customers, ticket size, frequency of use, maturity, regulation. Surveys, A/B tests, fake doors, landing pages and fake ads need volume; never with ten enterprise clients.
3. Ladder rung: the cheapest step that adds confidence beyond what you hold. Never run a weaker technique after a stronger one settled the question. Stop climbing once the build threshold for the item's size is met.
4. Mode: generating understanding (interviews, observation) vs validating a pattern (surveys, fake doors, spikes).

Typical matches: unknown why behind a known what -> interviews; pattern from 10 enthusiastic users, representativeness unknown -> demand survey; integration cost unknown -> time-boxed technical spike; pricing viability -> landing page or pre-sale, not interviews.

**Opportunity types**: big bet (filter, gather evidence, de-risk before build); optimization (sanity-check data, deliver, A/B test); future horizon (generative discovery that outputs scoreable opportunities); internal solution (mostly feasibility). Context blockers (B2B, regulated, no research team) change tactics, not the need; usability prototypes are rarely restricted by regulation.

## 4. Experiment design

Write it down before running; no exceptions.
- Hypothesis with a number: "We believe [change] will [move metric by X] for [users] because [evidence]." Size X from the baseline, the share of a segment gap you can close, similar past initiatives, or demand signals. Zero-to-one: use industry or competitor numbers and declare lower confidence.
- Pre-set GO / NO-GO / PIVOT criteria. Defining success after seeing data is the cardinal sin.
- Sample, segment, channel, duration, analysis plan, cost (people x hours).
- A/B tests: compute sample size, duration and the significance rule with `metrics` before launch; never stop early because it looks good.

**Survey questions**: run after interviews (options come from findings); current or past behavior and frequency, never "would you like"; closed options; short; neutral; rotate option order; resist stakeholders adding questions; screen to the target segment.

## 5. Prototype tests

- Test one hypothesis, not the whole product. Make 2-3 structurally different variants early. Low fidelity for structure and concept; high fidelity once a direction is chosen, for usability, wording and perceived value. Test a flow, not a single screen; plausible sample data.
- About 5 representative users surface most usability problems (a widely cited heuristic); it does not hold for demand or general conclusions.
- Session: evaluate the design, not the person (say so); start with free exploration, then 2-3 critical tasks with think-aloud; after each task a past-behavior value question. Follow every "would this be useful?" with why, when it last happened and how they solved it. Script in templates.md.
- **Intention, not behavior**: what users say and do in a prototype is stated reaction. For value risk a 5-user prototype test caps at ladder level 3 however well it goes; it reaches level 4 only for usability risk, or for value when the session ends in a real commitment (money, signed intent, time, an introduction to a buyer, starting to switch). For large bets that need level 4, plan the commitment ask or a follow-up concierge or pre-sale step.
- GO signal for value (illustrative): at least 3 of 5 describe the pain unprompted and take the commitment ask. Politeness is not traction. Wrong-segment testers: label "partial validation" and retest.
- Stop polishing when someone without context grasps it in 30 seconds. Prototypes are disposable; do not defend a design you love during sessions.

## 6. Reading results

- Per task: score 1 failed / 2 with detours / 3 as expected; fix the lowest-sum task first. Or per problem: severity = task criticality (1-5) x impact (1-5) x frequency (hits / participants). Record positive surprises too.
- Quantify for stakeholders ("all 5 failed step 1: could not find the filter"). Check outliers: were they in the segment?
- Read through both lenses: a fake door tests demand and placement; a prototype tests usability and whether the value landed. A hidden-assumption failure sends you back to problem research (`product-discovery`); that is normal looping.
- A negative from an unclear fake door or an under-trafficked page is a false negative: fix exposure and rerun.
- **Update every variable**, not only confidence. Confidence moves in whole ladder levels and only when evidence meets the pre-set target; doing an activity earns nothing, and a step that finds nothing leaves it flat (record that). A test that passes only in one segment raises confidence and lowers impact. A narrower segment usually shrinks impact; workarounds already built raise priority.
- Decide explicitly: build (move to delivery), iterate (next best rung, not the same test), or discard. A documented NO-GO is a win.

## 7. Products with non-deterministic behavior

For AI features and other products whose output varies run to run, or whose use cases shift as users discover them:
- Prototype tests on fixed screens say little. Prefer launch-and-observe loops: release a small, flagged slice to a limited segment, log real inputs and outputs, review a sample weekly, and adjust. Treat each loop as a step with a pass target (illustrative: share of sessions where the output was accepted or used without rework).
- Before real users, stress the flow with simulated, erratic users: scripted or model-generated personas that give vague, contradictory, off-topic or adversarial inputs. Use them to find failure modes and rehearse, never as evidence of value.
- Use a time-boxed spike, with a business question and an end date, to answer feasibility ("can it reach acceptable quality on our data?"). Open-ended research without a box becomes analysis paralysis.
- Expect use cases to mutate after launch: keep the opportunity tree open for needs users reveal through the feature, and add guardrail metrics for errors and cost. Evals as acceptance criteria and AI cost live in `ai-product-work`.

## 8. Anti-patterns worth detecting

| Symptom | Fix |
|---|---|
| Pass target written after the data came in | Pre-register GO / NO-GO; rerun if it was not |
| A 5-user prototype cited as level 4 for value | Cap at 3, or add a commitment ask |
| The same weak test repeated after a miss | Next rung, or discard |
| Weeks spent on a "cheap" step | Cheapen the mix; check step ROI |
| Prototype review only on task completion | Add value questions and a commitment ask |
| Concierge pilot with no end date | Fix users and duration up front |

## 9. Questions to ask

- Which single assumption, if false, kills this, and what evidence do we hold for it?
- What result, written before we start, makes us go, stop or pivot?
- What share of the initiative's cost does this step consume, and what will it add that we do not know?
- Is this evidence of what people said, or of what they did or paid?
