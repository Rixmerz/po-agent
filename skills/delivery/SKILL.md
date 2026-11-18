---
name: delivery
description: "Product management: PRDs, one-pagers, user stories with acceptance criteria, slicing, release plans, launches and go-to-market. Not for CI/CD releases or deploys."
user-invocable: false
---

# Delivery

Delivery turns a solution with enough evidence behind it into thin increments that reach users quickly, so the team learns from real behavior. The unit of progress is a released slice with a hypothesis and a number attached, not a closed ticket. Work is done when the target outcome is reached or shown unreachable (canon: outcome over output).

Team conventions in `product-context.md` (story format, sizes, cadence, launch tiers, release horizon) win over the defaults here; the canon is the default. Discovery, ranking, roadmaps, metric design and executive communication live in their own skills.

| File | Read when |
|---|---|
| [templates.md](templates.md) | Full field guidance: one-pager, PRD, definition of ready and done, refinement agenda, release plan, release notes, launch checklist, go-to-market brief |
| [slicing.md](slicing.md) | A story or epic is too big, or a first release must be cut from a larger idea |

## Core skeletons

PRD (one-pager = problem, evidence, target outcome, bet, not doing, riskiest assumption, ask):

```
Status | owner | last updated | opportunity link | key result link
1 Context and why now      2 Problem (who, what, how often, impact)
3 Evidence (source, finding, size, confidence)
4 Success metrics: leading + lagging, baseline, target, date; guardrails
5 Users and key scenarios  6 Solution approach (leave the how open)
7 Scope: in v1 / not in v1 (reason) / later
8 Assumptions + falsifying test   9 Risks (value, usability, feasibility, viability)
10 Dependencies (owner, date)     11 Launch: tier, rollout, rollback trigger, review dates
12 Open questions (who, by when)  Weak spots declared   Changelog (date, change, reason)
```

User story:

```
<KEY>-<n> <user-visible behavior>
As a <specific persona>, I want <action> so that <benefit the user would recognize>.
Scenario: <main flow>
  Given <precondition with concrete values>
  When <action>
  Then <observable result, exact UI copy>
Scenario: <each meaningful error>  Given ... When ... Then ...
Notes: reuse, design link, analytics events | Dependencies: keys | Size: S/M/L | Type: feature/maintenance/quality
```

A filled example lives in [templates.md](templates.md#user-story).

## Agent procedures

Stop conditions never wait on a person: if interactive, confirm the open points; if delegated, return the draft with open questions listed at the end.

### A. Write a PRD or one-pager
- **Inputs:** the opportunity with its evidence, target outcome and metric, constraints, `product-context.md`; in a repository, the code and docs.
- **Steps:** 1. Choose one-pager or PRD (rule below). 2. Fill the skeleton above, citing a source for every number. 3. Mark unknowns TBD with who can answer. 4. List assumptions with falsifying tests. 5. Write "not in v1" with reasons. 6. If working in a repository, check feasibility claims against the code (procedure F). 7. Declare weak spots. 8. Check the success metric against `metrics` (definition, baseline, guardrail).
- **Output:** the filled artifact plus open questions.
- **Stop when:** every section is filled or TBD with an owner, and a reader can state the problem, the metric and the v1 scope in one sentence each.

### B. Write stories with acceptance criteria
- **Inputs:** approved or draft PRD or one-pager, persona names, known technical constraints.
- **Steps:** 1. Cut the scope into vertical slices ([slicing.md](slicing.md)). 2. One story per user-visible behavior. 3. Given/when/then for the main flow and each meaningful error. 4. Add dependencies and size. 5. Check against the PRD: nothing from "not in v1", nothing in v1 left uncovered.
- **Output:** an epic (title, description, metric with baseline and target) and numbered stories in dependency order.
- **Tracker:** create issues (for example with `gh issue create`) only when the user asks; otherwise return the stories as text.
- **Stop when:** every story passes the quality check and every v1 scope line maps to at least one story.

### C. Prepare refinement
- **Inputs:** top backlog items, the PRD, open questions.
- **Steps:** 1. Check each item against the definition of ready. 2. Sort points into the three agenda blocks. 3. Propose splits for anything over 3 days. 4. Name the person needed for each open question.
- **Output:** the refinement agenda ([templates.md](templates.md#refinement-agenda)).
- **Stop when:** every item is ready, has a named blocker, or is proposed for removal.

### D. Plan and run a release
- **Inputs:** ready stories, dependencies, team capacity.
- **Steps:** 1. Order slices riskiest assumption first. 2. Fill the release plan. 3. Pick the launch tier. 4. For tier 1 or 2, write the go-to-market brief. 5. Fill the launch checklist. 6. Draft release notes per audience (procedure E when there is a repository). 7. Register the launch with metrics and review dates.
- **Output:** release plan, go-to-market brief when needed, launch checklist with owners, release notes, launch record.
- **Stop when:** every checklist item has an owner and a date, the rollback trigger is written, and review dates are set.

### E. Draft release notes from git history
- **Inputs:** the range (last tag to `HEAD`, or two tags), merged pull request titles, linked issues.
- **Steps:** 1. Run `git log <from>..<to> --no-merges --pretty='%h %s'` (and `gh pr list --state merged` if available). 2. Drop internal-only changes (refactors, CI, dependency bumps) unless they change behavior. 3. Group by user-visible change, not by commit. 4. Rewrite each in user words, benefit first. 5. Produce the three audience versions. 6. Mark any line whose user impact you inferred from code rather than a description.
- **Output:** user, support and internal notes.
- **Stop when:** every user-visible change appears once, and nothing is claimed that the commits do not support.

### F. Check feasibility against the code
- **Inputs:** the PRD or story, the repository.
- **Steps:** 1. Find the components, data models and integrations the solution touches. 2. Note what exists and can be reused, and what is missing. 3. Flag claims the code contradicts (a field that does not exist, a flow handled elsewhere). 4. Record findings as assumptions or risks with file references; leave estimates to engineering.
- **Output:** a short feasibility note with reuse candidates, gaps and contradictions.
- **Stop when:** every solution claim is marked supported, contradicted or not checked.

### G. Iterate after launch
- **Inputs:** post-launch review from `metrics`, descoped items, new feedback.
- **Steps:** 1. Reconcile what shipped against the PRD. 2. Update the PRD changelog. 3. Decide iterate, scale or stop. 4. If iterating, write the next slice with a new hypothesis.
- **Output:** updated PRD, next-slice stories or a closing note with the learning.
- **Stop when:** the outcome is reached, ruled out, or the next slice is in the backlog with a review date.

## Decision rules

### Hierarchy and artifact choice
- Outcome -> opportunity -> solution -> epic -> user story -> task. Skip levels that add nothing. Spikes, bugs and refactors hang off the tree; a refactor names what it protects.
- Use the lightest artifact that aligns the people involved: a one-pager when the bet is small, reversible or still in discovery; a PRD (2-5 pages, each section readable alone) when several teams depend on it, it is costly to reverse, or it touches pricing, data or compliance.

### PRD and one-pager
- Start from the problem and the target outcome. A PRD that opens with a solution is a request, not a spec.
- Never invent a baseline; unknown numbers are TBD with an owner.
- Success metrics come from the KPI tree and metric dictionary in `metrics`.
- "Not in v1" with reasons prevents more arguments than any other section.
- The PRD aligns on the problem; engineering and design own the how.
- Update the PRD on every descope or data change, with a dated changelog line. A stale PRD misleads with confidence.

### User stories
- Check each story: independent, negotiable, valuable, estimable, small (1-3 days by default), testable.
- A "so that" that restates the action is decoration; rewrite it. "As a user" means the persona is missing.
- Acceptance criteria use concrete values and exact UI copy. If QA cannot test it without asking you, it is not done.
- Implementation tasks dressed as stories ("as a developer I want a table") become tasks under a real story.

### Slicing
- Slice vertically: each slice is usable end to end by some user, however narrow.
- Every slice carries a hypothesis with a numeric threshold and a date. If a first slice gets no usage after about two weeks, consider stopping.
- If teams routinely take long to reach production, suspect slicing before speed.
- Call the first release "release 1"; keep release 2 planned but revisable.

### Backlog and refinement
- One backlog per team for everything it spends time on, tagged feature, maintenance or quality. A maintenance share sustained around 40% or more is an alarm.
- Size the backlog to the next few sprints. Anything older than a quarter and not near the top: delete or return it to the opportunity backlog. Detail is inversely proportional to distance in time.
- Refinement agenda in three blocks: decided (inform only), to decide with the team, open questions with a named person. Share it a day ahead.
- Ready is a gate the team sets, not a document the product owner hands over. Done includes tests, docs, support readiness and go-to-market material; at product level, done means the outcome moved.

### Release plan
- About 6 weeks by default, at most about 3 months, first cycle firmer than the second. Beyond that, use an outcome roadmap (`roadmap-and-teams`).
- Order by learning and risk: riskiest assumption first, dependencies next, polish last.
- Each line: slice, hypothesis and metric, target date, dependency, rollout (flag, percentage, segment), owner.
- When a stakeholder insists on dates beyond the plan, give dates for the current cycle and outcomes for later ones.

### Launch tiers

| Tier | When | Go-to-market |
|---|---|---|
| 3: silent | Fixes, small improvements, flag rollouts, internal tools | Release notes and support note only |
| 2: notify | Changes a workflow existing users rely on, or matters to one segment | Positioning line, in-product message or email to affected users, support enablement |
| 1: coordinated | New product or paid capability, pricing change, entry to a new segment or market, competitive move | Full brief: positioning, audiences, channels, enablement, launch moment, success metrics |

- Pick the tier from customer impact and revenue at stake, not from engineering effort. When unsure, choose the lower tier and escalate if early signals justify it.
- Nobody customer-facing should learn about a change from a customer. Support gets notes and a script before rollout starts.
- Roll out progressively when risk is real: internal, then a small percentage or pilot accounts, then everyone, with guardrails checked at each step and a written rollback trigger.

### Go-to-market
- **Positioning first:** for whom, which problem, what they use today, why this is better in their words, and the proof. If the team cannot state it in two sentences, the launch is not ready.
- **Audiences:** list them separately (new prospects, existing users affected, existing users who could expand, internal teams, partners). Each gets its own message and call to action; one message for all fits none.
- **Channels:** match each audience to where it already looks (in-product for active users, email for dormant ones, sales conversations for accounts, help center for support, community or press only at tier 1). Prefer channels you can measure.
- **Enablement:** sales and success get the positioning, who to target, objections with answers, pricing and packaging facts, and a demo path; support gets known issues and escalation. Deliver it before the announcement, not with it.
- **Launch moment:** coordinate the announcement with availability; never announce what a customer cannot use yet unless it is labeled early access with a date.
- **Measure:** adoption in the target audience (not page views), pipeline or expansion for tier 1, support contact rate, guardrails. Review at the same dates as the product metric.
- Release notes per audience: users (what you can do now, in their words), support (what changes, known issues, how to answer), internal (hypothesis, metric, review date).

### Post-launch
- Register the launch on day zero: date, PRD link, success metrics with baseline and target, assumptions under test, review dates (see `metrics`).
- Launch before the end of the outcome's time window so there is time to iterate.
- Broadcast every one or two weeks: "shipped" (what, for whom, hypothesis) and "measured" (results of earlier releases). A feature appears twice: at launch and when results arrive.

## Anti-patterns (with detection symptom)

| Symptom | Problem | Fix |
|---|---|---|
| Sprints close, nothing reaches users for weeks | Horizontal slicing or agile theater | Count only released slices with a hypothesis |
| Plan still matches the original big scope after several releases | Fixed scope cut into sprints | Let results change the next slice |
| Support tickets about a change before support was told | No enablement | Notes and script before rollout |
| No one opens the dashboard after launch | Launch and move on | Review dates set at launch, with an owner |
| Everything ships as a coordinated launch, or nothing does | No tiering | Tier by customer impact and revenue |

## Questions worth asking

- What is explicitly not in v1, and why?
- Can this ship to a smaller segment, platform, flow or option set within one or two weeks?
- Who customer-facing must be ready before we turn this on, and what will they say?
- What is the rollback trigger?
