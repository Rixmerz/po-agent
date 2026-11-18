# Metrics templates

Fill-in artifacts for the `metrics` skill. All numbers in examples are illustrative. Compute every figure with a tool and show inputs; team conventions in `product-context.md` override these formats.

## Metric dictionary entry

```
Metric: <name used everywhere, one spelling>
Question it answers: <one sentence>
Type: north star | L1 outcome | input (stage: acquisition / activation / engagement / retention / monetization / referral) | guardrail
Numerator: <what is counted>
Denominator: <the population it is divided by>
Unit: user | account | order | session
Window: <e.g. within 7 days of sign-up; rolling 28 days; calendar month>
Exclusions: <test accounts, internal users, refunds, bots>
Source: <table/event and columns, or report name>
Owner: <person or team>
Baseline: <value, date, n> or TBD (who can measure it)
Target: <value, by date> (if it is a goal)
Guardrails paired: <metric and threshold>
Known quirks: <what a null means, events missing before a date, double counting>
Example calculation: <in words or SQL>
```

Example (illustrative), invoicing tool for small firms:

```
Metric: Invoice activation rate
Question it answers: Do new accounts reach the first moment of value?
Type: input (activation)
Numerator: new accounts that sent at least one invoice to a real client
Denominator: accounts created in the period
Unit: account
Window: within 7 days of account creation
Exclusions: internal and partner test accounts; invoices sent to the account's own email
Source: accounts.created_at, invoices.sent_at, invoices.recipient_email
Owner: Onboarding team
Baseline: 31% (412 / 1,329), March cohorts
Target: 40% by end of Q3
Guardrails paired: share of invoices voided within 24 h stays under 5%
Known quirks: invoices drafted before the June release have no sent_at; treat as not sent
```

## KPI tree

Indented, one metric per line, link type in brackets, owner after the dash.

```
L0 Monthly recurring revenue
  [formula] Paying accounts - Growth lead
    [formula] New paid accounts
      [hypothesis] Invoice activation rate (7 days) - Onboarding team
      [formula] Trial-to-paid conversion - Monetization team
    [formula] Retained paid accounts
      [hypothesis] NORTH STAR: invoices paid through the product per week - Payments team
        [hypothesis] Share of invoices with online payment enabled
        [hypothesis] Median days from invoice sent to paid
  [formula] Average revenue per paying account - Monetization team
Guardrails: refund rate < 2%; support contacts per 100 accounts < 6
```

Critique list format: `| # | Finding | Severity (high/medium/low) | Fix |`.

## Weekly metrics review

```
Week <n>, <date range>. Data as of <timestamp>.
Escalation: none | <one line>

North star: <value> (<abs delta>, <% delta> vs last week; <k> weeks in a row up/down)

| Metric | Last week | This week | Delta | Target / threshold | Status |
|---|---|---|---|---|---|
| ... | ... | ... | ... | ... | on track / crossed target / below baseline / guardrail breached |

Flags (only metrics that crossed something):
1. <metric>: <what happened> | likely cause: <...> | how we check: <segment / cohort / release calendar> | owner

Recent launches (last 4-6 weeks):
| Launch | Metric | Baseline | Target | Now (n) | Reading |

Expected to move but did not: <...>
Actions (max 2): <...>
```

## Funnel table

```
Flow: <name>, period <dates>, segment <all / named>
| Step | Entered | Completed | Step conversion | Absolute loss | Share of total loss |
```
Example (illustrative), self-service insurance quote: 8,000 -> 6,900 -> 3,100 -> 2,700 -> 2,450 puts 3,800 of the 5,550 lost users (about 68%) at step 2 to 3, so that step is read first.

## Cohort table

```
| Start cohort | Size | Day 1 | Day 7 | Day 30 | Day 90 |
```
Cells too young for the window show "n/c" (not computable), never 0. Add one table per acquisition channel when the channel mix changed.

## Experiment brief

```
Name: <short>
Hypothesis: If we <change> for <users>, <metric> will rise from <baseline> to <target> because <reason/evidence>.
Primary metric: <dictionary name>; baseline <p>, window <...>
Guardrails: <metric, threshold>
Eligible traffic: <users per week>; split <50/50>
Sizing (80% power, 5% two-sided):
| Relative lift | Variant rate | Users per variant | Total | Weeks |
Decision rule: GO if <...>; NO-GO if <...>; PARTIAL if <...>
Start / planned stop: <dates>; no early stop.
Risks: self-selection, novelty effect, metric latency, seasonality
If it works we will: <next step>
```

Sizing example (illustrative), output of the snippet in SKILL.md with p=0.20 and 2,000 eligible users a week, 50/50 split; formula n ~ 16 x pm(1-pm) / d^2 with pm the mean of control and variant rates.

| Relative lift | Variant rate | Users per variant | Total | Weeks |
|---|---|---|---|---|
| 5% | 21% | ~26,000 | ~52,000 | ~26 |
| 10% | 22% | ~6,600 | ~13,300 | ~7 |
| 15% | 23% | ~3,000 | ~6,000 | ~3 |
| 20% | 24% | ~1,700 | ~3,400 | ~2 |

Add the metric window (7 days here) to every duration. Verdict here: viable for 10% lift or more; a 5% lift is not detectable, so test a bolder change or a proxy.

## Experiment readout

```
Test: <name>, <dates>, brief: <link>
Call: GO | NO-GO | PARTIAL ROLLOUT | INCONCLUSIVE

1. Sample ratio: planned <50/50>, observed <a / b> -> ok | broken (stop)
2. Primary: control <x/n = %>, variant <y/n = %>, lift <abs, rel>, p or interval <...>
3. Guardrails: | Guardrail | Control | Variant | Threshold | Ok? |
4. Segments: | Segment | Control | Variant | Lift | p | Note |
5. Opposite-direction check: <none | segment X moves against the aggregate>
6. What we learned: <one or two sentences, including about the hypothesis>
7. Next: <ship to / iterate / retest segment finding as new hypothesis>
Log line: <date> | <test> | <metric> | <result> | <call>
```

Example call (illustrative), course platform reminder test: aggregate +4% not significant; tablet learners up clearly, phone learners down. Call: PARTIAL ROLLOUT to tablet; treat the phone result as a new hypothesis and design a phone-specific variant.

## Post-launch review

```
Feature: <name> | launched <date> | PRD: <link> | review type: leading (week 2-4) | lagging (window + margin)

| Metric | Type (leading / lagging / guardrail) | Baseline | Target | Actual (count / base) | Verdict |

Assumptions:
| Assumption | Status (validated / partial / not validated / not evaluable) | Evidence |

Funnel of the new flow: <table or link>
Qualitative: <top 3 patterns with counts>
Reading: <did the outcome move; is the causal link shown or only inferred>
Decision: iterate (next slice in delivery) | scale | stop and record learning
Opportunity update: evidence added, confidence now <ladder level>
Next review: <date> or closed
```

## Post-launch feedback form

At most five questions. Each asks about specific past behavior, offers a socially easy negative option, and names the assumption it tests. No opinion, satisfaction or NPS questions.

```
Feature: <name> | launch record: <link> | sent to: <who, when>

Q1. <past-behavior question, e.g. "Last time you set up X, did you finish the wizard or skip it?">
    Options: <specific options> | <easy negative, e.g. "I have not used it yet">
    -> Tests: <assumption from the PRD>. A negative answer means: <what it signals>
...
Q5. ...

Reading rule: VALIDATED / PARTIAL / NOT VALIDATED per assumption against <metric, threshold>; a pattern needs several mentions; cross with the funnel of the new flow.
```

Example (illustrative): "What brought you back this week?" with options including "I have not come back" tests the assumption that the reminder pulls users back; many "have not come back" among the reminded group means the reminder is not reactivating them.
