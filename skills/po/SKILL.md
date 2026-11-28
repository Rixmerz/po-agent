---
name: po
description: Hand a product request to the product-owner agent in a clean context. Use to ask the product owner anything - prioritize, write a PRD, plan a roadmap, draft OKRs, review a strategy.
argument-hint: "<product request>"
disable-model-invocation: true
---

# Delegate to the product owner

Request: $ARGUMENTS

1. If the request is empty, ask the user in one line what they want from the product owner, and stop.
2. Call the Agent tool with `subagent_type: "po-agent:product-owner"`. The agent sees nothing of this conversation, so its prompt must stand alone:
   - The request, in the user's own words.
   - A short brief of whatever in this conversation bears on it: data, numbers, files or paths mentioned, decisions already taken, constraints. Quote figures exactly; do not summarize them away.
   - The output path, only if the user named one.

   Do not paste `product-context.md`; the agent receives it automatically at start.
3. Relay the agent's answer to the user without rewriting its recommendation. Keep its labeled assumptions and its open questions.
4. If the agent proposes a change to `product-context.md` or a decision-log entry, show it and apply it only after the user agrees.
5. For follow-ups on the same topic, continue the same agent with SendMessage instead of starting a new one.
