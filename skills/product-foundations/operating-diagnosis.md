# Diagnosing how a team works

Read when assessing a team or company's product model, when a user describes a "feature factory", before planning a change (the change itself: `operating-model`).

## Project model vs product model

| Dimension | Project model (feature factory) | Product model |
|---|---|---|
| How problems are chosen | Opinion, founder or stakeholder idea, thin business case | Evidence on problem size and severity, tied to strategy |
| Team's role | Receives a defined solution and executes | Owns a problem and a target result |
| Validation | None before build; learning only after full release | Explicit, cheap validation before committing build capacity |
| Release | One big release at the end, even if built in sprints | Small increments to real users |
| Success | Shipped on time | Target result reached or shown unreachable |
| After launch | Move to the next item | Iterate and optimize until done |

The traditional flow: idea -> business case (often an opinion) -> roadmap slot set by leadership -> requirements -> design -> build. Its consequences: high waste (you must build everything to learn), no team commitment to results ("I built what you asked"), and low odds per plan.

## Diagnosis: three symptoms

1. The user appears only at the end.
2. The team joins after the problem and solution are already chosen.
3. Decisions rest mostly on opinion.

Also check: a PM reports results, but nothing changes as a consequence. That is still project delivery.

## Current-state assessment template

Write briefly, per team if teams differ.

| Question | Answer | Recent example |
|---|---|---|
| How are problems chosen, and how involved is the team? | | |
| How is "what to build" validated? Does discovery ever change a decision? | | |
| When building, is the focus the deliverable and date, or the result? How is the result measured? | | |
| What happens after launch: deliberate iteration, or move on? | | |
| Of what shipped in the last 6-12 months, what share had measurable impact? | | |
| Gaps against: result commitment, wider scope (research before, iteration after), evidence-based decisions | | |

## Phase map of practices

List every practice the team uses under the phase and decision it supports. Empty columns show the gap; practices with no column are candidates to drop.

| Direction (which problems) | Discovery (which solution) | Delivery and optimization (reach the result) |
|---|---|---|
| e.g. strategy review, KPI tree | e.g. interviews, fake door, prototype tests | e.g. A/B tests, release reviews |

## Anti-pattern catalog

| Anti-pattern | Fix |
|---|---|
| No direction: each team attacks what it finds most relevant | Align on 1-3 shared strategic bets so results compound |
| Each department rows toward its own goal | Shared objectives tied to the vision |
| Objectives rewritten from scratch every quarter | Stable, narrow focus derived from strategy |
| Every diagnosed problem dumped into the strategy | Converge to a few key problems |
| Prioritizing from opinion, a thin business case, or the latest anecdote | Gather user, analytics and market evidence; name the bias |
| Using only evidence that supports the favored option; deciding privately | Put all evidence on the table with stakeholders |
| Discovery kept inside the product team or done by research alone | Make it cross-functional and share findings |
| Opportunities sourced only from stakeholder requests or brainstorms | Source them from user interactions |
| Focusing on feasibility because it feels tractable | Prioritize value and viability questions |
| Committing to a feature by a date | Commit to a result by a date; launch early in the window |
| Big scope defined upfront, then cut into fake sprints | Keep the problem set open, learn from each release |
| Only tiny optimizations, or quick wins that lose the horizon | Keep a vision demanding larger moves; trace each iteration to it |
| Heavy, prescriptive process document | Light phases plus principles ([principles.md](principles.md)) |
| Optimizing only user benefit, or only company value | Keep both sides in balance |
| Post-launch number reported as an anecdote | Planned review against the hypothesis with a decision attached |

## Next step: changing the model

Once the diagnosis is written, use it as the baseline for a change. The method for piloting outcome-based work in one team (choosing where to start, baseline, time-boxed experiment, before/after report) lives in the `operating-model` skill. Do not run a pilot from this file.
