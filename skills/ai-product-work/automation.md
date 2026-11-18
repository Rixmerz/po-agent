# Automating recurring product work

Read when turning a manual AI flow that already works into a reusable skill, connecting a data source, scheduling a run, or chaining a few skills. The goal is to stop being the person who runs each flow by hand and carries its output to the next one. Keep it small: most product owners need two or three automated flows, not a platform.

## When to automate
- Automate only a flow that has produced good output manually at least once, has clear input and output, and whose results someone will sample.
- An automation is a flow with reasoning inside (feedback classified and added to the inbox with a suggested severity), not just if-this-then-that. A typical no-code chain: trigger -> filter -> model call -> action -> log, with a branch that logs skipped items and errors.
- Workflow spec: trigger | input | what the AI decides | output | recipient | rubric | sampling cadence.
- Specify expected outcomes and acceptance criteria rather than every step. Stabilize output before scheduling. Automate gradually; errors amplify.

## Packaging a skill
1. Write down the current behavior: the primary file it maintains and how it is edited, what it may change in other files, and the report it gives.
2. Layout:
```
<skill-name>/
  SKILL.md            name; description with trigger phrases; inputs and modes; step loop; outputs
  references/
    file-format.md    template of the primary file it maintains
    rubric.md         thresholds it applies (severity levels, signal threshold, verdict labels)
    playbook.md       how it may touch files it does not own
```
3. Keep the instruction file lean; move long content into reference files loaded only when needed.
4. Validate inputs against approved reference files and the glossary so the skill does not invent names.
5. Test on a real input and on varied inputs; compare with and without the skill ([evals.md](evals.md#evaluating-a-skill-itself-with-vs-without)).
6. Do not install third-party skills as-is; use them as a base, remove what is risky, own the result.

Checklist: clear name and trigger phrases; same behavior across inputs; reads and writes only the right files; ends with one short line (what was written where, next step).

### Touching files a skill does not own
- A narrow edit means only: update status, add evidence, append a dated note. Use a warning note when evidence weakens a key assumption.
- Never rewrite a scoring table or decision history; propose a re-score instead.
- Write by adding, never by replacing; run a diff check before finishing.
- Show proposals per item (file, item, before/after, supporting data, urgency) so the human approves item by item.

## Connecting a source
Use the simplest connection that reaches the source:
1. A native connector in your AI tool: read-only, already authenticated.
2. The vendor's API or MCP server, wrapped in a small script inside the skill.
3. A general automation platform: more moving parts and cost; last resort.

Connect read-only with minimal permissions. Fetch only what is new since the last processed timestamp stored in the primary file. If nothing is new, report "no new input" and stop, inventing nothing.

## Scheduling
- Schedule fields: name, description, prompt, working folder, model, frequency.
- The scheduled prompt only says "run skill X in scheduled mode" plus source and window; never copy process steps into it.
- Unattended runs have nobody to approve: leave changes to other files as pending drafts.
- A flow touching data owned by another flow only suggests; the owner acts.
- Verify the first scheduled run: new input processed, files updated in place, nothing duplicated.

## Chaining skills
When two or three skills feed each other (for example intake -> feedback reconciliation -> prioritization -> spec draft):
- Files are the hand-off. A pipeline-state field on each item (`new` -> `processed` -> `reprioritize` -> `spec-pending`) is each skill's inbox. Keep it separate from the item's semantic status.
- One coordinating skill owns every state transition and calls the others by name; it does not analyze or re-implement their logic.
- An intake skill extracts requests, decisions, commitments, risks and user signals from a source (meeting notes, a transcript) and files each where it belongs, marked `new`. Discipline rules: hearsay stays "reported, unverified"; a discussion that did not close is an open question, not a decision; one meeting raising the same concern three times is one signal; loose numbers stay "as said, unverified".
- Start with a human gate at every hop; move gates outward only as evals justify it. Automated writes are visible, reversible drafts until a human confirms.
- Test the chain on a throwaway copy of the knowledge base, including an empty inbox with items already waiting mid-pipeline.
- Do not build one giant prompt that reconciles, prioritizes and writes.
- Ask for an honest final summary: what it changed, what it could not verify.

## Measuring the value
Track each automated flow in the adoption tracker ([rollout.md](rollout.md#measuring-the-rollout)). Self-reported time saved is a weak signal; check lead time from idea to production and quality, because review capacity often caps the gain.
