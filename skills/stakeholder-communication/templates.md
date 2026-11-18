# Stakeholder communication templates

Fill-in artifacts for the `stakeholder-communication` skill. Examples are illustrative.

## Stakeholder map

| Person (role) | Cares about | Knows what we need | Stance (supporter / neutral / skeptic / unknown) | Influence | Interest | Involvement and cadence | Owner |
|---|---|---|---|---|---|---|---|

Quadrant plan:
- High influence, high interest: co-create; one-to-one before every group decision.
- High influence, low interest: short written updates; ask for decisions only.
- Low influence, high interest: keep informed; use as sources of knowledge and feedback.
- Low influence, low interest: monitor; include in broad announcements.

## Status update

Skeleton in SKILL.md (procedure A).

Example (illustrative), online course platform:

```
Lesson reminders, status, 14 May
Overall: at risk - phone learners respond worse than expected; tablet results are strong.
Asks: approve shipping to tablet only while we redesign for phone (Head of Product, by 17 May).

Outcome: weekly lesson completion 38% -> 41% (8,240/20,100), target 45% by 30 June
Shipped: evening reminder for tablet and phone learners, 50% rollout
Measured: tablet completion up 6 points (significant); phone down 1 point (not significant)
Next: phone variant with a shorter lesson preview, 28 May
Risks: unsubscribe rate at 1.6% vs 2% guardrail | owner: Growth PM
```

## Decision memo

Skeleton in SKILL.md (procedure B).

Decision log line:
```
| <date> | <decision> | <reason> | <alternatives rejected> | <owner> | active / reverted (link) |
```

## Saying no with options

```
Hi <name>,
What I understand you need: <underlying need, not the requested feature>.

Where we are: this quarter the team is committed to <outcome and metric>.
If we do this now (cost of yes): <what is displaced or delayed, effect on the outcome, extra risk>.
If we do not (cost of no): <what you lose, honestly stated, with its size>.

Options:
1. <smaller version / workaround> - <cost, when>
2. <later date / other team / route> - <cost, when>
3. <test to learn whether it is worth doing> - <cost, when>

My recommendation: <option> because <reason>. If you see the cost of no as larger than I do, let us take it to <decision maker> together.
```

Example (illustrative), invoicing tool: a sales lead asks for a custom export for one prospect worth an estimated 12,000 a year. Cost of yes: the payment-reminder slice slips three weeks, delaying the activation target. Cost of no: the deal may be lost. Options: a spreadsheet export the prospect can reshape (2 days), the full custom export next quarter, or a manual export by support for the first three months. Recommendation: option 1 now, revisit if two more prospects ask.

## Escalation note

```
Escalation: <one-line conflict>, raised jointly by <A> and <B>, decision needed by <date> from <name>
Each side's goal: A <goal and metric>; B <goal and metric>
What we tried: <conversations, options explored>
Options:
| Option | Effect on A | Effect on B | Cost | Recommended by |
Decision needed: <precise question>
```

## Executive summary

```
<The point in one sentence.>
<The evidence in one sentence, with a number and its base.>
<The impact on the business or customers.>
<The ask.>
<The deadline.>
```

## Release announcement

At launch:
```
Shipped: <what>, for <who>, from <date> (<rollout %>)
Why: <problem and evidence in one line>
What we expect: <metric baseline -> target>; results on <date>
What changes for you: <support, sales, operations notes>
```
When results arrive:
```
Results: <feature> after <n> weeks
Moved: <metric with counts> | Did not move: <...>
What we learned: <...> | Next: <iterate / scale / stop>
```
