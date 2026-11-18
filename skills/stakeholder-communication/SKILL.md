---
name: stakeholder-communication
description: "Product management: status updates, decision memos, saying no with trade-offs, escalation, executive summaries. Not for code review or commit messages."
user-invocable: false
---

# Stakeholder communication

Alignment is part of the work, not overhead after it. The aim is that stakeholders reach the same conclusion from the same evidence, so decisions are not argued twice. Share all the evidence, including what argues against your option. Talk about opportunities, impact and trade-offs, not features and dates.

Neighbors: ranking and business cases go to `opportunity-evaluation`, the roadmap to `roadmap-and-teams`, release notes and launch checklists to `delivery`, metric definitions to `metrics`.

[templates.md](templates.md): read for the stakeholder map, saying-no reply, escalation note, executive summary, release announcement, the decision log line, and filled examples.

## Agent procedures

Mode rule for every procedure: if interactive, confirm open points with the user; if delegated, return the draft with labeled assumptions and open questions at the end. No step waits on a human.

### A. Write a status update
- **Inputs:** goals and metrics with current values, what shipped and what is next, risks, decisions needed.
- **Steps:** 1. Overall status with one reason. 2. Metric movement with counts. 3. Shipped and measured. 4. Next. 5. Risks with owners. 6. Asks with dates.
- **Output:** this skeleton, under one screen (filled example in templates.md):

```
<Initiative> status, <date>
Overall: on track | at risk | off track - <one-line reason>
Asks: <decision or help, from whom, by when> | no asks
Outcome: <metric> <baseline> -> <now> (<count/base>), target <target> by <date>
Shipped since last update: <slice, for whom, hypothesis>
Measured: <results of earlier releases, including what did not move>
Next: <next slice and date>
Risks: | Risk | Impact | Mitigation | Owner |
```
- **Stop when:** a reader can say the status, the main number and the ask after the first three lines.

### B. Write a decision memo
- **Inputs:** the decision, options, evidence, constraints, decision maker.
- **Steps:** 1. Frame the decision as a question with a deadline. 2. At least two options plus "do nothing". 3. Evidence, cost and risk per option. 4. Recommendation with confidence (canon: confidence ladder). 5. Trade-offs accepted and reversibility. 6. Executive summary on top, written last.
- **Output:** this skeleton; after the decision, a decision log line:

```
Decision requested: <question>, decided by <name>, by <date>
Executive summary: <five lines max: recommendation, why, impact, cost, deadline>
Context: <situation, why now>
Options: | Option | What it means | Evidence | Cost | Risk | Reversibility |  (include "Do nothing")
Recommendation: <option>, confidence <ladder level> because <...>
Trade-offs accepted: <what we give up>
Facts / assumptions / judgment: <three short lists>
Risks and mitigations: <...>
Review date and signal that would reopen it: <...>
```
- **Stop when:** the decision maker could choose without a clarifying question, and facts, assumptions and judgment are separated.

### C. Say no to a request
- **Inputs:** the request, the requester's underlying need, current goals and plan, capacity.
- **Steps:** 1. Restate the need. 2. Check it against current goals. 3. Cost of yes and cost of no. 4. At least two alternatives. 5. Recommend; if the cost of no is larger, recommend yes and name what is displaced. 6. Log the outcome.
- **Output:** the reply from [templates.md](templates.md#saying-no-with-options).
- **Stop when:** the reply has a clear answer, options and the reason, and a decision log line is drafted.

### D. Build a stakeholder map
- **Inputs:** the initiative, the team list from `product-context.md`, known concerns.
- **Steps:** 1. List roles who can block, fund, use, support or sell. 2. Fill the map fields. 3. Place on influence by interest. 4. Plan involvement per quadrant. 5. Name the one-to-ones needed before the next group decision.
- **Output:** the map from [templates.md](templates.md#stakeholder-map).
- **Stop when:** every high-influence person has an owner, a cadence and a known stance or a planned conversation to learn it.

### E. Escalate
- **Inputs:** the conflict, both parties' goals, options tried.
- **Steps:** 1. Check the escalation criteria. 2. Draft one shared note for both parties. 3. Name the decision maker and deadline. 4. After the decision, log it and update affected goals or plans.
- **Output:** the escalation note template.
- **Stop when:** the note names the conflict, options with costs, the decision needed, the decision maker and the date.

### F. Executive summary or release announcement
- **Steps:** 1. The point in one sentence. 2. Evidence, impact, ask, deadline. 3. Cut to five lines. 4. For releases, add the results date.
- **Stop when:** it stands alone and contains no jargon.

## Decision rules

Cadences and formats below are defaults; the team's conventions in `product-context.md` win.

### Core
- **Audience first.** Name the reader, the action you want from them, and what they already know. Executives want the call, the impact and the ask; partner teams want what changes for them and when; the wider organization wants what shipped and what was learned.
- **Bottom line first.** A reader who stops after two lines should still act correctly.
- **What / so what / now what.** Structure every update and narrative as: what happened (facts with numbers), why it matters (impact on the outcome), what we do next (action or ask).
- **Numbers with their base:** baseline, value, count, date.
- **Written record.** Decisions live in a decision log (date, decision, reason, alternatives rejected, owner, status). Rejected options are the most useful line six months later.
- **Package for the reader.** A long generated document does not replace a conversation. Send a short message and talk when the decision matters.

### Status update
- Weekly or biweekly, same format each time, so change is easy to see. Send it in writing, not in one-to-ones or planning meetings.
- Use "at risk" early with a reason; a surprise "off track" costs more trust than an early warning.
- Outcomes before outputs; pair "shipped" with "measured". If nothing is needed, write "no asks".

### Decision memo
- Use when a decision is costly to reverse, crosses teams, or will be questioned later.
- Separate facts, assumptions and judgment so a reader who disagrees sees exactly where.

### Stakeholder map
- Influence by interest: high-high co-create and meet one-to-one; high influence, low interest get short updates and decision asks only; low influence, high interest stay informed and serve as sources; low-low monitor.
- Talk one-to-one with high-influence people before any group decision. Group debate, then individual conversations, then a short final session converges faster than one long meeting.
- Use the map also to find who holds knowledge you lack (operations, sales, support).

### Saying no
- Judge every request against the team's agreed goals. A team that owns an outcome may decline work that does not move it.
- Never a flat no: give the cost of yes (what is displaced, effect on the outcome, added risk), the cost of no (what the requester loses, honestly sized), and options (smaller version, later date, another route, workaround, a test to learn).
- If the cost of no is larger, say yes and record the displaced work. Restate the requester's need before the trade-off.
- With senior requesters the rule is the same: make the trade-off theirs to choose explicitly.

### When a stakeholder insists
- Push back once, with the trade-off and evidence. If the stakeholder still insists after that round, comply. Record in the decision log: who decided, the risk you raised, the hypothesis the decision implies, the signal that would show it wrong, and a review date. Then measure it like any other bet.

### Escalation
- Escalate when two parties with valid goals cannot resolve a conflict in their own scope: a request the requester cannot drop, a dependency blocking a fixed commitment, a resource conflict between teams.
- First: talk directly with options, check whether the strategy already decides it, and agree on what you disagree about. Then escalate together, with a decision that can be made in ten minutes.
- Frequent escalations signal unclear strategy or goals; fix the context.

### Release communication
- Announce twice: at launch (what, for whom, hypothesis, results date) and when results arrive (what moved, what did not, what next).
- Tell customer-facing teams before customers see the change. Match the channel to the launch size (checklist in `delivery`).

### Presenting AI use in product work
- Lead with the conclusion and its evidence, not with the tool. Stakeholders judge the reasoning, so cite the sources (interviews, data, tickets) behind every claim and mark what was AI-drafted versus human-verified.
- Expect doubts about sources and invented facts: keep the trail from claim to raw evidence, and state what a person checked before it went out.
- A skeptic who prefers the traditional analysis is answered with a spot check: compare one AI-assisted result against the manual way, show where they agree and differ.
- Agree a team policy for AI-made deliverables: what must be cited, what a human must review, who owns the final text. Speed is not the selling point; better-grounded decisions are.

## Anti-patterns

| Anti-pattern | Symptom | Fix |
|---|---|---|
| Deciding privately, then announcing | Stakeholders reopen the decision in the meeting | One-to-ones before group decisions |
| Status as a ticket list | No metric in the first three lines | Outcome first, then shipped and measured |
| Green until red | Status jumps from on track to off track | "At risk" early with a reason |
| Escalating without options | Leader asks "what do you suggest?" | Shared note with options and costs |
| Decisions held in memory | Same debate every quarter | Decision log with rejected options |

## Questions worth asking

- Who can block this, and have I talked to them one-to-one?
- Can the other party and I write one note together?
- Did the people who talk to customers hear about this before customers did?
