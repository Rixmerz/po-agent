# Owning an AI feature

Read when the product itself ships AI to users (an assistant, a classifier, a generator, an agent), not when you use AI to do product work. The product owner owns four things engineering cannot decide alone: what a good answer is, what an interaction is worth and costs, what happens when the model is wrong, and how the feature is watched once live. Method for metrics and experiments: `metrics`; acceptance criteria format: `delivery`.

## 1. Evals are the acceptance criteria
Deterministic code is accepted by tests; a probabilistic feature is accepted by an eval set. Write it before building, as part of the spec.

- **Eval set:** real or realistic cases in three groups: happy path, edge cases (ambiguous, incomplete, out-of-scope input) and adversarial cases (prompt injection, requests for data the user may not see, abuse). Every case has an expected outcome a reviewer agrees is right; badly judged historic cases teach the system the error.
- **Graders:** cheap deterministic checks first (required fields, format, banned phrasing, no data from other accounts), then a judge model in a fresh context, different from the generator, scoring against a rubric. Audit the judge against human ratings on a sample.
- **Acceptance line in the spec:**
  ```
  Eval set: <path>, n cases (happy / edge / adversarial)
  Pass bar: <share passing per group>; adversarial: zero critical failures
  Judge: <rubric path>, agreement with human sample >= <threshold>
  Regression: re-run on every prompt, model or retrieval change
  ```
- Bars are product decisions: a 90% pass rate (illustrative) may be fine for a drafting aid and unacceptable for anything that moves money or gives advice.
- Before real traffic exists, simulated users and synthetic inputs can exercise the flow and the edge cases; they test the system, never user demand.

## 2. Cost and pricing
Work out the economics before setting a price, and again after the first month of real traffic.

**Cost sheet (one per feature):**

| Field | What to estimate |
|---|---|
| Value per interaction | What a successful interaction is worth to the user and to you (time saved, ticket deflected, conversion) |
| Volume | Interactions per user per period; peak vs average |
| Cost per interaction | Input and output tokens, retrieval, tool calls, retries, per-unit media charges; per model tier |
| Cost of an error | What a wrong answer costs: support time, refund, churn, legal or safety exposure |
| Model routing | Which steps need a strong tier (reasoning) and which an efficient one (execution) |
| Levers | Context trimming, batch for non-real-time work, caching of repeated context |
| Margin check | Value and price per interaction against cost per interaction at expected and peak volume |

- Input is often most of the bill: richer context in one pass usually beats several retries on a poor answer.
- Image, audio and video are billed per unit or per second; one such step can break the feature's margin. Price it separately.
- If the cost of an error is high, budget for human review or a narrower scope, not only for tokens.

**Pricing models:**

| Model | Fits when | Watch |
|---|---|---|
| Per token or usage pass-through | Technical buyers; usage varies widely; you cannot yet tie usage to outcomes | Users fear runaway bills; value is invisible |
| Platform fee plus usage | Predictable base value plus heavy-use tail | Set the included allowance from real usage, not guesses |
| Per outcome (for example per request resolved without a human) | The outcome is countable, attributable and agreed with the customer | You carry the model risk; define "resolved" and disputes precisely |

The market is drifting toward outcome pricing; choose it only when you can measure the outcome reliably.

## 3. Guardrails and non-determinism in UX
The same input can give different outputs. Design for it rather than hiding it.

- **Choose the interaction pattern per use case.** Conversation is not the default. Options, from most to least constrained: show or hide prebuilt sections; assemble the screen from prebuilt components (most broadly useful); generate free-form output. Prefer the most constrained pattern that serves the job.
- **Guardrail per failure mode:** input filters (scope, injection, personal data); output checks (format, policy, grounding in the user's own data); action limits (confirm before irreversible actions, spending caps, rate limits); fallbacks (hand-off to a human, a deterministic path, "I do not know").
- **Make uncertainty visible:** show sources, let users edit or regenerate, label drafts, ask a clarifying question instead of guessing.
- **Write the expected variance into the spec:** which parts must be identical across runs (numbers, decisions) and which may vary (wording).
- Some model families need more guardrails than others; re-run the adversarial evals when switching.

## 4. Production monitoring
An unmaintained AI feature degrades: inputs drift, models change, retrieved content goes stale.

Two tracks, never one:
- **Quality track:** the eval set, re-run on every change and on a schedule; sampled production outputs graded by the rubric; judge-human agreement.
- **Outcome track:** success rate in production (for example share of requests resolved without a human), user corrections or regenerations, escalations, satisfaction.

Plus operations: traces per request, cost per interaction against the cost sheet, latency, error and fallback rates. For multi-step or agentic features, measure request understanding (routing) separately from each action, so a failure is located. In regulated settings, log every decision with its inputs.

Alert on thresholds, not on dashboards nobody reads: pass rate below the bar, cost per interaction above plan, fallback rate rising.

## 5. Discovery when use cases mutate
Users will use an AI feature for jobs you did not design. Treat that as discovery input, not noise.

1. Sample real requests from traces every period and cluster them by intent.
2. Compare clusters with the use cases in the spec: supported, adjacent, unsupported, harmful.
3. For each new cluster, decide: support it (add eval cases, then build), guide users away (better empty states, scope messaging), or block it (guardrail).
4. Track each cluster's volume, success rate and cost; a fast-growing unsupported cluster is an opportunity to evaluate with `opportunity-evaluation`.
5. Add every new supported use case to the eval set before claiming it works.

When building a new capability is cheap, discovery shifts from "can we build it" to "what makes it worth choosing and paying for"; spend discovery effort on differentiation and value, not feasibility.

## Questions to ask before launch
- Who signed off the eval pass bar, and what happens below it?
- What does one interaction cost at peak, and what does one error cost?
- Where can the feature act irreversibly, and what stops it?
- Which signal would tell us next week that quality has dropped?
