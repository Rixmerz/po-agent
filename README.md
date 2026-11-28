# po-agent

A product owner agent for [Claude Code](https://code.claude.com). It helps you decide what is worth building and turn that into outcomes: framing requests as problems, planning discovery, scoring opportunities, writing vision and strategy, building outcome roadmaps and OKRs, writing PRDs and user stories, reading metrics and experiments, communicating with stakeholders, coaching product managers and using AI in product work.

It ships general product practice. You make it an expert in **your** product by running one onboarding skill, `po-init`, which writes a `product-context.md` file that the agent reads before every answer.

## Install

```bash
claude plugin marketplace add Rixmerz/po-agent
claude plugin install po-agent@po-agent
```

To try it from a local clone without installing:

```bash
claude --plugin-dir /path/to/po-agent
```

## Quick start

1. In your product's repository, run the onboarding skill:

   ```
   /po-agent:po-init
   ```

   It reads your existing docs first, asks five questions, then goes deeper depending on your product's stage (idea, pre product-market fit, growth or mature). It shows you a draft of `product-context.md` with an initial diagnosis and writes it only after you confirm.

2. Work with the agent interactively:

   ```bash
   claude --agent po-agent:product-owner
   ```

   or hand it one request from any session:

   ```
   /po-agent:po prioritize these five ideas for next quarter
   ```

   `/po-agent:po` always delegates to the agent in a clean context and passes along what the conversation already established. You can also just ask ("ask the product-owner agent to ..."), but then the main session decides whether to delegate. When delegated, the agent returns drafts and open questions instead of waiting for confirmation, and writes files only when you name a path.

   Subagents do not appear in the `/` menu; run `/agents` to see `po-agent:product-owner`.

3. Keep `product-context.md` current. A plugin hook injects it into the agent at start (delegated or `--agent`), so the agent never works without it; other agents and your main session do not receive it. The agent proposes edits to it when it learns something new and can keep a decision log.

## Example prompts

- "Sales wants a Salesforce integration next sprint. Should we build it?"
- "Turn this customer feedback export into opportunities and rank them."
- "Plan the cheapest experiment to test whether teams would pay for SSO."
- "Draft our OKRs for next quarter from the strategy in product-context.md."
- "Write a one-pager and user stories with acceptance criteria for bulk invoice export."
- "Our activation dropped 4 points this month. Walk me through the metrics review."
- "Write a decision memo explaining why we are pausing the mobile app."
- "Assess this product manager against the competency matrix and draft a development plan."

## What is inside

| Skill | Use it for |
|---|---|
| `product-foundations` | Core model loaded on every task: outputs vs outcomes vs impact, the four risks, the confidence ladder, build threshold, ICE and RICE, shared glossary |
| `product-discovery` | Feedback synthesis, interviews, opportunity solution trees, opportunity cards |
| `discovery-experiments` | Assumption mapping, a catalog of validation techniques, experiment design, prototype tests, reading results |
| `opportunity-evaluation` | Scoring and ranking, sizing, business cases and ROI, getting executive buy-in |
| `vision-and-strategy` | Product vision, diagnosis, strategic bets, positioning and advantage |
| `roadmap-and-teams` | Outcome roadmaps (Now / Next / Later), sequencing, date pressure, team topology |
| `okrs` | Objectives and key results, targets, check-ins, scoring and reviews |
| `metrics` | KPI trees, metric definitions, metrics reviews, funnels and cohorts, experiment sizing and readouts |
| `delivery` | One-pagers and PRDs, user stories and acceptance criteria, slicing, backlog, release notes, launch |
| `stakeholder-communication` | Stakeholder maps, status updates, decision memos, saying no, escalations |
| `operating-model` | The team's product playbook, cadences and quarterly cycle, changing a feature-factory culture |
| `product-leadership` | Competency matrix, assessing and coaching product managers, hiring |
| `ai-product-work` | Using AI in product work (prompts, knowledge bases, evals) and owning AI features (acceptance evals, cost, pricing, monitoring) |
| `po-init` | Onboarding: writes `product-context.md` for your product |
| `po` | Hands one request to the product-owner agent in a clean context |

All skills share one vocabulary and one set of scales, defined in `product-foundations` (`glossary.md`). Public frameworks are credited to their authors where they are used.

## Evals

`evals/README.md` lists test prompts with expected behavior, plus fixture products, to check the agent after any change.

## Permissions

Skills link supporting files (templates and catalogs) that live in the plugin folder. Claude Code asks before reading files outside your project, so you may see a permission prompt the first time a template is needed. `po-init` offers to add a read rule for the plugin folder to your project's `.claude/settings.json` so this happens once.

## Language

The plugin's content is in English. The agent answers in the language you write in and produces artifacts in the language your team uses, as recorded in `product-context.md`.

## License

MIT. See [LICENSE](LICENSE).
