# Sequencing procedure

Read this when turning a scored list of opportunities into a Now/Next/Later roadmap.

## Inputs (refuse to start without them)
- Written scores per opportunity (impact, confidence, ease) with the agreed scale definitions.
- Current strategy: strategic bets (1-3) and their target metrics.
- Current metric values (baselines) per bet, from the KPI tree owned by metrics.
- Facts files rarely hold: tech debt, external launch dates, contractual customer commitments, team capacity. Ask if interactive; if delegated, proceed with labeled assumptions.

## Scoring
Scales are owned by opportunity-evaluation (canon: ICE, each factor 1-5, confidence = ladder level, score = I x C x E). The team's "Scoring model in use" in product-context.md wins; the canon is the default.

1. Define "impact" as a change in the one primary metric of each bet's lane.
2. Rate confidence on the 1-5 ladder per assumption and report the lowest.
3. Score each L3 opportunity. Never mix ICE and RICE in one ranking.
4. Review scores with stakeholders and the team; discuss outliers, not every number.

## Procedure
0. **Context load**: read the opportunities, strategy and current metrics; confirm how many items and scores exist; list the strategic bets and the key results at risk. Output the scoring table from [templates.md](templates.md#scoring-table).
1. **Dependencies**: for each item, ask whether it needs a capability, data or infrastructure another item delivers. Flag dependencies nobody mentioned. Mark gating items even if their own score is low; a gating item that fails strategic fit alone may still deserve a reduced version in Now.
2. **Journey/flow**: tag each item with the journey stage it affects. Order so users reach the improved stage. Check the fix sits where the pain occurs.
3. **Impact**: within what layers 1-2 allow, order by score.
4. **Quick wins**: apply the ICE quick-win override (ease 5 and impact at least 3, logged) and reserve some capacity for them.
5. **Risk**: an item below the build threshold for its size goes to an experiment (discovery-experiments); it enters Now only as a planned experiment.
6. **Whole-roadmap fit**: run the checks in SKILL.md (bet in Now, no buried bets, balanced lanes, tech-debt band per the tech-debt capacity rule).
7. **Output** per item: horizon, why now (or why not now), dependencies, what must happen first, fit flag. Add a dependency map (X -> Y -> Z) and list what can run in parallel.
   If interactive, present the draft and ask for one of: confirm as is / confirm with adjustments / back to discussion, and push nothing before that. If delegated, return the draft with labeled assumptions and the open questions listed at the end.
8. **Challenge**: why not Now? What breaks if this moves? What fits parallel capacity? Iterate at least once; never accept the first draft.
9. **Persist**: save a dated snapshot and update the roadmap tool in the same step.

## Asking instead of deciding
If interactive, ask structured questions with explicit options; if delegated, list them as open questions with your default choice:
- A discarded item gates the funnel the bets rely on: reconsider and put in Now / keep discarded / reduced version in Now.
- A suspected dependency (e.g. data quality from one feature feeding another): real / not real / unknown, investigate.

## Closing summary
End each run with: what the sequence lens showed that single-item scoring did not, any bet missing from the backlog, links to the cards created, and the next checkpoint date.

## Worked example (invented, illustrative)
A fitness-studio scheduling product's outcome is "cut monthly reconciliation time". Now holds two opportunities: less manual attendance collection, and easy access to attendance per class and instructor. Working on them shows admins cannot size rooms because attendance patterns are invisible. At the next review the vague Next item "improve space utilization" is split into "visualize and predict attendance" and "suggest room assignment", both L3 items that can enter Now.

A second lane chains by bottleneck: automate onboarding first (it speeds everything), then the opportunities that exploit the new speed, then the end-to-end version.
