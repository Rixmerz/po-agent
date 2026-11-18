# Experiment templates

Keep records light: a full card for important steps, one line for small checks. Confidence uses the canonical 1-5 ladder, risks the four canonical names, ICE 1-5 factors (canon; team conventions in `product-context.md` win). The opportunity card these steps update lives in `product-discovery` templates.md.

## Story-map assumption grid

| Row | Step 1 (activity path) | Step 2 | Step 3 |
|---|---|---|---|
| User activity | | | |
| User task | | | |
| Functionality | | | |
| Value assumption | | | |
| Usability assumption | | | |
| Feasibility assumption | | | |
| Viability assumption | | | |

## Assumption list

| Id | Assumption (positive, specific, threshold, segment, behavior) | Risk (value / usability / feasibility / viability) | Importance H/L | Evidence (ladder 1-5) | Quadrant action | Next step |
|---|---|---|---|---|---|---|
| | | | | | | |

Importance stays a two-way split (if false, does the idea fail?). Evidence is the ladder level; treat level 1-2 as "no evidence" on the 2x2.

## Discovery step card

Before running:
- Test name, opportunity, dates, owner
- Assumption tested and its risk type
- Hypothesis: "We believe that [change] will [move metric by X] for [users] because [evidence]"
- Step: "To verify that, we will [method]", and why it beats the evidence already held
- Cost (people x hours) and time
- Expected ladder level if it passes
- Pass target: "We are right if [metric] reaches [threshold]" (GO / NO-GO / PIVOT)

After running:
- Result: "We found out that ..." (vs target)
- Changes to the card: segment, problem, outcome, impact, ease, confidence (before -> after)
- Decision: "Therefore, we will ..." build / iterate (next step) / discard

Minimum version for small checks: assumption, risk type, method, pass target, cost, result, decision.

## Step log

One row per step. Example for one opportunity (illustrative numbers), ICE with 1-5 factors:

| Step | Pass target | Result | Cost | Confidence before -> after | Impact before -> after | Ease | ICE | Decision |
|---|---|---|---|---|---|---|---|---|
| Start (team estimate) | - | - | - | 1 | 4 | 3 | 12 | Worth discovery |
| 6 problem interviews | 4 of 6 describe the pain unprompted | 5 of 6 | 2 people x 5 h | 1 -> 2 | 4 | 3 | 24 | Size demand |
| Fake door, 5% of active users, 2 weeks | 5% click-through | 6% overall, 9% in one segment, 2% elsewhere | 3 people x 8 h | 2 -> 3 | 4 -> 3 (narrower segment) | 3 | 27 | Prototype for that segment |
| Prototype test with a commitment ask, 6 users in the segment | 4 of 6 complete the tasks and 3 of 6 sign up for a paid pilot | 5 of 6 complete, 4 sign up | 2 people x 12 h | 3 -> 4 | 3 | 3 | 36 | Build (medium bet, threshold 3 met) |

The fake door raised confidence and lowered impact at once: every step updates all variables, not only confidence. Without the paid-pilot sign-ups, the prototype would have stayed at level 3 for value (intention, not behavior).

For loops that alternate problem and solution work, add a "stage" column (problem / solution) and a "learning" column.

## Step ROI

Step ROI = (confidence gain as % of current confidence) / (step cost as % of initiative cost) - 1. Recompute after every step: the baseline moves.

Same step, two initiatives (illustrative):

| Initiative | Step | Step cost as % of initiative | Confidence before -> after | Gain % | Step ROI |
|---|---|---|---|---|---|
| Large (cost 100) | Prototype usability test (cost 1) | 1% | 2 -> 3 | 50% | 49 |
| Tiny (cost 1) | Same test (cost 1) | 100% | 2 -> 3 | 50% | -0.5 |

Stacked steps on one initiative show the diminishing return (illustrative; large initiative, cost 100 person-days):

| Step | Cost | Cost % | Confidence before -> after | Gain % | Step ROI | Read |
|---|---|---|---|---|---|---|
| Desk research and existing data | 0.5 | 0.5% | 1 -> 2 | 100% | 199 | Always worth it |
| Fake door, 2 weeks | 2 | 2% | 2 -> 3 | 50% | 24 | Worth it |
| Prototype test with paid-pilot ask | 3 | 3% | 3 -> 4 | 33% | 10 | Still worth it |
| Concierge pilot, 4 weeks | 15 | 15% | 4 -> 4 (stronger, same level) | 0% | -1 | Skip unless operations are the open risk |

Same sequence on a medium initiative (cost 20, confidence 2): desk research adds nothing new (ROI -1); a prototype test costing 3 (15%) for 2 -> 3 gives about 2.3, below the cut-off, so ship behind a flag and measure.

A rough cut-off (illustrative): skip steps with ROI below about 5 unless the potential waste is large. A step that adds no new information has zero or negative ROI even if it was a reasonable bet beforehand. Use it as a mental model, not a formula.

## Prototype test plan and session script

Plan:
- Assumption under test (one) and risk type: usability, or value
- GO / NO-GO criteria (illustrative: at least 3 of 5 complete each critical task; for value, at least 3 of 5 describe the pain unprompted and take the commitment ask)
- Segment and screener (B2B: role and company traits)
- About 5 participants, incentive, consent or NDA
- Format: in person, live remote or unassisted (unassisted allows no follow-ups)
- 2-3 critical tasks that carry the value, each with its expected path
- Setup: link, recording, note grid

Script:
1. Intro: welcome; the purpose; "we are testing the design, not you; anything confusing is our problem, say it aloud"; the session structure; consent to record.
2. Free exploration (2-3 min): "Look around. What stands out? What do you think this does?"
3. Per task: the instruction in the user's words; think aloud; do not help. After each task, a past-behavior value question: "When did you last need to do this? How did you solve it? What got in the way?"
4. Value: anchor in today ("how do you handle this now, with which tools?"), then how this would fit or change that. Every "would this be useful?" gets a follow-up: why, when did it last happen, what would you need from it.
5. Commitment ask (value tests): money, time, reputation or behavior.
6. Close: recap, "anything we missed?", thanks, next steps.

Review an AI-drafted script before use: it tends to produce future-hypothetical value questions and too many tasks.

Example (B2B reporting, assumption "users value customizing reports", illustrative): task 1 add a branch column; task 2 change the date range and find total spend for one week; after each, ask which columns they use and when they last looked at a period other than last month.

## Results grids

Pass/fail per task:

| Task | Expected action | P01 | P02 | P03 | Notes (why each failure) |
|---|---|---|---|---|---|
| | | | | | |

Scored grid: participants as rows, tasks as columns, cells 3 as expected / 2 with detours / 1 failed; a sum row per task; fix the lowest sum first.

Severity table:

| Id | Task | Criticality 1-5 | Description | Impact 1-5 | Hits (of n) | Frequency | Severity = criticality x impact x frequency |
|---|---|---|---|---|---|---|---|
| 1 | Find report filter | 5 | Filter hidden under settings | 3 | 4 of 6 | 0.67 | ~10 |
| 2 | Log in | 2 | Remember-me unclear | 4 | 2 of 6 | 0.33 | ~3 |

Validation summary: opportunity statement; hypothesis and pass target; prototype link; per-session summary with 2-3 quotes; repeated vs one-off patterns; decision with a 1-2 sentence justification; next step.


## Concierge pilot plan

- Assumption(s): value, viability, operations (which steps matter)
- Manual flow: steps performed by hand, by whom (product people, not only operations), tools (chat, forms, email)
- Entry trigger: how users enter (an invited pool, or users hitting a trigger point in the product)
- Fixed scope: number of users and duration, set before starting (illustrative: 10-20 users, 4 weeks)
- Pilot framing told to users: temporary, experimental, what happens at the end
- Pass target: e.g. share who complete the flow, repeat use, willingness to pay at the end
- Interaction log per step: time spent, friction, what users asked, what they valued

| Step | Effort consumed (h per user) | Ease to automate 1-5 | Friction seen | Automation rank |
|---|---|---|---|---|
| | | | | |

Rank automation candidates by effort consumed x ease.

## Pre-sale plan

- Model: direct pre-order (refundable), subscription reservation, crowdfunding with tiers, partial or free reservation; B2B: signed commitment or paid early-customer program
- Offer stated plainly: what is delivered, when, at what price, refund terms
- Minimum volume to proceed, set up front (pre-orders, revenue or conversion from visitors), with a deadline
- If the minimum is not met: refund everyone and record the result as a NO-GO
- Traffic plan: channel and expected visitors (without traffic there is no test)
- Message variants to compare
- Buyers kept as the panel for later prototype and beta tests
