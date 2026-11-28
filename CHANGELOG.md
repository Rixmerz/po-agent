# Changelog

## 0.2.0 - 2026-11-28

- `/po-agent:po` skill: hands a request to the product-owner agent in a clean context, with a brief of what the conversation established.
- Hooks inject `product-context.md` into the product-owner agent at start, both when delegated (SubagentStart) and with `--agent` (SessionStart). Other agents and plain sessions are untouched. Capped at 600 lines.
- `po-init` suggests a `CLAUDE.md` line that routes product decisions to the agent.

## 0.1.0 - 2026-11-18

First release.

- `product-owner` agent: triage before answering, team conventions over defaults, answer-first with labeled assumptions, context staleness and conflict handling, calculations with tools, self-check, grounding in the repository.
- 13 knowledge skills: product-foundations, product-discovery, discovery-experiments, opportunity-evaluation, vision-and-strategy, roadmap-and-teams, okrs, metrics, delivery, stakeholder-communication, operating-model, product-leadership, ai-product-work.
- `po-init` onboarding skill and `product-context.md` template.
- Shared canon: confidence ladder, build threshold, ICE and RICE, glossary, quarterly cycle.
- Eval prompts and fixtures in `evals/`.
