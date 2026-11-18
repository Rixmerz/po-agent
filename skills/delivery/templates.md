# Delivery templates

Fill-in artifacts for the `delivery` skill. Examples and their numbers are illustrative. Team conventions in product-context.md override these defaults.

## One-pager

| Field | What to write | Good sign | Bad sign |
|---|---|---|---|
| Title and owner | Short name, product owner, date, status (draft / in review / approved) | | |
| Problem | Who has it, when, what it costs them; one or two sentences | Names a persona and a situation | Describes a missing feature |
| Evidence | 2-4 bullets with source and size (counts, quotes, data) | Each bullet cites where it came from | "Customers want this" |
| Target outcome | Metric, baseline, target, date (from `metrics`) | Behavior change with a number | "Improve engagement" |
| Proposed bet | The solution direction in 2-3 sentences | Leaves the how open | Screen-level spec |
| Not doing | What is explicitly out | At least one tempting item named | Empty |
| Riskiest assumption | The one that kills the bet if false, and how we test it | Has a pass/fail threshold | No test |
| Ask | Decision or resources needed, from whom, by when | One clear ask | A list of FYIs |

## PRD

```
---
status: draft | in review | approved | shipped | closed
owner: <name>   last updated: <date>   opportunity: <link>   key result: <link or none>
---
```

| Section | Content | Guidance |
|---|---|---|
| 1. Context | Situation, why now, the strategic link | Each number cites its source; why now names a trigger (deadline, data change, competitor move) |
| 2. Problem | Who, what, how often, impact | One or two sentences a customer would agree with |
| 3. Evidence | Table: source, finding, size, confidence (ladder level from `product-foundations`) | Quotes marked verified against source or "summary only" |
| 4. Goals and success metrics | Leading and lagging metrics with baseline, target, date; guardrails with thresholds | Definitions live in the metric dictionary (`metrics`) |
| 5. Users and scenarios | Personas and the 2-4 key scenarios in their words | Scenarios, not screens |
| 6. Solution | Approach, main flows, what we build | Enough for estimates; design and engineering refine |
| 7. Scope | In v1; not in v1 and why; later | Every "not in v1" item has a reason |
| 8. Assumptions | Each with the test that would falsify it and its status | Unvalidated until tested |
| 9. Risks | Table: risk, likelihood, impact, specific mitigation | Value, usability, feasibility, viability covered |
| 10. Dependencies | Other teams, vendors, legal, data | Named owner and date per dependency |
| 11. Launch | Launch tier, rollout steps, rollback trigger, review dates | Links to the launch checklist |
| 12. Open questions | Question, who answers, by when | |
| Weak spots declared | What the author knows is thin | |
| Changelog | Date, change, reason | Update on every descope or data change |

## User story

```
<KEY>-<n> <Title as a user-visible behavior>
As a <specific persona>, I want <action> so that <benefit>.

Acceptance criteria
Scenario: <main flow>
  Given <precondition with concrete values>
  When <action>
  Then <observable result, exact copy where relevant>
  And <further result>
Scenario: <meaningful error>
  Given ...
  When ...
  Then ...

Notes: <components to reuse, design link, analytics events to fire>
Dependencies: <story keys>
Size: S | M | L      Type: feature | maintenance | quality
Links: epic <key>, PRD section <n>
```

Example (illustrative), library e-book lending:

```
LIB-14 Borrow an available e-book
As a library member with a valid card, I want to borrow an available e-book from its detail page so that I can start reading without visiting the branch.

Scenario: copy available
  Given I am signed in with card status "active" and 2 of my 5 loans in use
  And "River Atlas" has 1 of 3 copies available
  When I tap "Borrow"
  Then the button changes to "Read now"
  And "River Atlas" appears first in "My loans" with a due date 14 days from today
  And available copies show 0 of 3

Scenario: loan limit reached
  Given I have 5 of 5 loans in use
  When I tap "Borrow"
  Then I see "You have reached your 5-loan limit. Return a title to borrow this one."
  And no loan is created

Notes: reuse LoanCard; fire event loan_created with title_id
Dependencies: LIB-11 sign-in with library card
Size: M   Type: feature
```

## Definition of ready and done

Definition of ready (the team agrees and owns this list):
- [ ] Story sentence with a named persona and a real benefit
- [ ] Acceptance criteria in given/when/then, including meaningful errors
- [ ] Design available or explicitly not needed
- [ ] Dependencies resolved or scheduled
- [ ] Small enough for 1-3 days; otherwise split
- [ ] Analytics events named if the story feeds a success metric
- [ ] Team has asked its questions and estimated

Definition of done (increment level):
- [ ] Acceptance criteria pass; automated tests added
- [ ] Code reviewed and merged; released behind the agreed flag or to the agreed segment
- [ ] Analytics events verified in the data
- [ ] User-facing copy and help content updated
- [ ] Support has notes and knows about the change
- [ ] Go-to-market material ready when the launch tier requires it

Done at product level: the target outcome is reached or the team learned it cannot be (see `product-foundations`).

## Refinement agenda

```
Refinement <date>, <duration>, participants: <names>
Pre-read: <PRD link>, sent <date>

1. Already decided (inform only, ~5 min)
| Decision | Reason |
2. To decide with the team (<n> min)
| Topic | Options | Who leads |
3. Open questions (<n> min)
| Question | Needs input from | Due |
4. Items to split or remove
Outcome: items marked ready, owners for blockers.
```

## Release plan

```
Horizon: <6 weeks from date>   Outcome: <metric baseline -> target, date>
| Slice | Hypothesis and metric | Target date | Dependency | Rollout (flag, %, segment) | Owner | Status |
Confidence: weeks 1-3 firm, weeks 4-6 indicative.
```

## Release notes

User-facing (plain language, benefit first):
```
<What you can do now>
<One or two sentences on how, where to find it>
<What is not changing or any action needed>
```
Support-facing:
```
Change: <what> | Who sees it: <segment, %, date> | Known issues: <...>
How to answer: <top 3 expected questions with answers> | Escalate to: <name/channel>
```
Internal:
```
Shipped: <slice> | Hypothesis: <...> | Metric and review date: <...> | Rollback trigger: <...>
```

## Launch checklist

| Area | Item | Owner | Date | Done |
|---|---|---|---|---|
| Size | Launch tier chosen: 3 silent, 2 notify, 1 coordinated; go-to-market brief for tier 1-2 | | | |
| Product | Definition of done met; flags configured; rollout steps and percentages set | | | |
| Measurement | Events verified; launch registered with baseline, target, guardrails, review dates (`metrics`) | | | |
| Risk | Rollback trigger written; who can pull it; guardrail thresholds per rollout step | | | |
| Support | Notes, script, known issues, escalation path delivered before rollout | | | |
| Sales and success | Briefed if customers ask or contracts are affected | | | |
| Marketing | Announcement, help content, in-product message if coordinated | | | |
| Legal and compliance | Terms, privacy, regulated claims reviewed when relevant | | | |
| Communication | Release notes per audience; stakeholder announcement (`stakeholder-communication`) | | | |
| After | Review dates on calendar; owner for the post-launch review | | | |

## Go-to-market brief

For tier 1 and tier 2 launches. Tier 2 fills positioning, audiences, channels and enablement only.

| Field | What to write |
|---|---|
| Positioning | For <audience> who <problem>, <product> is <category> that <key benefit>. Unlike <current alternative>, it <difference>. Proof: <evidence> |
| Audiences | One row each: audience, what changes for them, message, call to action |
| Channels | Per audience: channel, owner, date, how it is measured |
| Enablement | Sales and success: target accounts, talk track, objections and answers, pricing and packaging facts, demo path. Support: known issues, escalation. Delivered by <date>, before the announcement |
| Launch moment | Availability date, announcement date, early-access label if they differ |
| Success metrics | Adoption in target audience, pipeline or expansion (tier 1), support contact rate, guardrails; review dates |
| Risks | What would make the message wrong (claim not yet true, segment not ready) |
