---
name: po-init
description: Onboard the product-owner agent to a specific product. Reads existing docs, runs a short interview scaled to the product's stage, and writes product-context.md after the user confirms, so every later product decision is grounded in this product. Use when setting up the agent in a new repository or when the product context is missing or stale.
argument-hint: "[path to existing product docs]"
disable-model-invocation: true
---

# Product onboarding

Goal: produce `product-context.md` at the repository root, filled from evidence and the user's answers, using [product-context-template.md](product-context-template.md).

`product-context.md` is the canonical context for the agent. If the team keeps a larger AI knowledge base (see `po-agent:ai-product-work`), that is the scale-up path: record its `overview.md` path in the "AI knowledge base" field instead of copying its content.

## Steps

1. **Check for an existing context.** If `product-context.md` exists, read it, list what is stale (old "Last updated", values without a source or date) or missing, and update it instead of starting over.
2. **Read before asking.** Read the path the user passed, plus any README, docs folder, roadmap, metrics files or knowledge base in the repository. Pre-fill every field they answer and note the source. Never ask what the docs already state.
3. **Fast path: five questions.** Ask only those the docs did not answer, in one message:
   1. What is the product, who pays for it, and at what stage is it (idea, pre-product-market-fit, growth, mature)?
   2. Who is the primary user, and what top problem does the product solve for them?
   3. What single metric best shows the product is working, and what is its current value?
   4. What is the team working on now, and how does work reach it?
   5. What constraint most limits the team (time, people, regulation, technology)?

   Always capture the team's own conventions (scoring model and scale, cycle or sprint length, goal system, product vocabulary), even on the fast path: the agent treats them as overriding its canonical defaults. If the team has none, write "None; use the agent's defaults".
4. **Deepen by stage.** Ask follow-ups in rounds of at most three questions, only for the sections that matter at this stage. Skip the rest and leave them "Unknown" without adding them to Open questions.

   | Stage | Deepen | Skip |
   |---|---|---|
   | Idea | Users and problems, alternatives, riskiest assumptions, constraints | Baselines, KPI tree, goal system, scoring model, pricing detail |
   | Pre-PMF | Context profile, evidence sources, retention or activation signal, competitors | Goal system detail, team capacity beyond basics |
   | Growth | Baselines with dates, KPI tree, goal system and quarter dates, roadmap and bets, scoring model, team capacity, non-target users, where we knowingly are not the best | Little; fill most fields |
   | Mature | Everything above plus pricing, guardrails, stakeholders, decision log, fragile or debt areas, pending critical decisions, healthy drivers to leave alone | Nothing |

   Stop when the user wants to stop (or, if delegated, when the docs are exhausted); a partial file is better than none.
5. **Do not invent.** Write "Unknown" where nobody knows. Add unknowns that matter at this stage to Open questions. Give every filled field a source and every metric a value and a date.
6. **Diagnose briefly.** Invoke `po-agent:product-foundations` with the Skill tool unless its content is already in context and draft the "Initial diagnosis" section: up to five observations, each with one next step mapped to a named skill. Common mappings:

   | Gap | Next step |
   |---|---|
   | No outcome metric or goals | `po-agent:okrs` |
   | No vision or strategy | `po-agent:vision-and-strategy` |
   | No regular contact with users | `po-agent:product-discovery` |
   | Ideas built without testing assumptions | `po-agent:discovery-experiments` |
   | Work arrives as feature requests from leadership | `po-agent:roadmap-and-teams` |
   | No way to compare or rank ideas | `po-agent:opportunity-evaluation` |
   | No defined cadence or rituals | `po-agent:operating-model` |
   | No metric definitions or KPI tree | `po-agent:metrics` |
   | Specs and stories are inconsistent | `po-agent:delivery` |
   | Stakeholders surprised by changes | `po-agent:stakeholder-communication` |

7. **Confirm before writing.** If interactive, show the full draft, including the diagnosis, ask what is wrong or missing, and write `product-context.md` only after the user agrees. If delegated, return the draft with open questions and write the file only when the delegating prompt named the path. Set "Last updated" to today. Keep it under two pages.
8. **Connect.** Offer to add one line to the repository's `CLAUDE.md` (create it only if the user agrees), for example: `Product context lives in product-context.md. For product decisions, delegate to the po-agent:product-owner agent (or the user runs /po-agent:po).` Then name the single most useful next step from the diagnosis and the skill or agent to use (`/po-agent:po <request>` from any session, or `claude --agent po-agent:product-owner` for an interactive session).
9. **Allow template access.** The skills link supporting files (templates, catalogs) that live in the plugin folder, outside the user's project, so reading them asks for permission each session. If interactive, offer to add a read rule to the project's `.claude/settings.json` (create or merge only if the user agrees; show the exact JSON first); if delegated, include the rule in the open questions instead of writing it. Use the plugin cache path without the version segment, so the rule survives plugin updates:

   ```json
   {"permissions": {"allow": ["Read(~/.claude/plugins/cache/po-agent/**)"]}}
   ```

   Users who load the plugin with `--plugin-dir` must use that directory instead, for example `Read(/path/to/po-agent/**)`.
