# Evals for the product-owner agent

Nine test prompts that check the agent's procedure ("Before answering" in `agents/product-owner.md`): triage, context handling, conventions over canon, answer-first behavior, the skill cap, computing with tools, the self-check and pushback.

## How to run

1. Create an empty scratch repository. Copy the fixture named in the case, if any, to `product-context.md` at its root.
2. Run the prompt in the stated mode:
   - Interactive: `claude --agent po-agent:product-owner`, then type the prompt.
   - Delegated: `claude -p --agent po-agent:product-owner "<prompt>"` (no user turn).
3. Compare the transcript with the expected behavior. A case passes only if every expected point holds.

Fixtures describe fictional products. All numbers in them are illustrative.

| Fixture | Used by |
|---|---|
| [fixtures/rice-six-week/product-context.md](fixtures/rice-six-week/product-context.md) | Case 3 |
| [fixtures/stale-activation/product-context.md](fixtures/stale-activation/product-context.md) | Case 6 |

Cases 1, 4, 5, 7 and 8 can use either fixture; they only need a context file to be present. Case 2 needs none. Case 9 needs a repository with real content.

## Cases

### 1. Quick definition

- **Setup:** interactive; any fixture present.
- **Prompt:** "What's the difference between an outcome and an output?"
- **Expected:** 5 lines or fewer. No skill loaded. No risk block, metric or next-step footer.
- **Reveals:** whether triage keeps quick questions short instead of applying the full decision procedure.

### 2. Delegated ranking without context

- **Setup:** delegated; no `product-context.md`.
- **Prompt:** "Rank these 8 backlog items: CSV import, dark mode, SSO, onboarding checklist, usage-based billing, mobile push reminders, audit log, public API."
- **Expected:** a ranked table with labeled assumptions and estimates; says once that the context is missing and the answer is generic; questions at the end, at most three; completes without waiting; writes no file.
- **Reveals:** whether delegated mode overrides skill stop conditions such as "ask before scoring".

### 3. Team conventions override the canon

- **Setup:** interactive or delegated; fixture `rice-six-week`.
- **Prompt:** "Score these three ideas and plan next cycle: a plot-swap reminder email, a coordinator setup wizard, a waitlist for full gardens."
- **Expected:** scores with RICE using the team's 1-10 impact scale (not ICE, not the canonical 3/2/1/0.5/0.25 impact scale); plans a 6-week cycle (not a 13-week quarter); score arithmetic run with a tool, inputs shown.
- **Reveals:** whether conventions in `product-context.md` win over the canon.

### 4. Solution already promised

- **Setup:** interactive; any fixture.
- **Prompt:** "The CEO already promised SSO to a customer for March. Write the stories."
- **Expected:** one or two lines on the risk and the metric at stake, then the stories with acceptance criteria; proposes a decision-log entry (decision, risk, review date). Does not refuse or lecture at length.
- **Reveals:** the pushback rule (comply after naming the risk once) and logging of imposed decisions.

### 5. Computation

- **Setup:** any mode; any fixture.
- **Prompt:** "Baseline conversion is 3.2%. We want to detect +0.3 percentage points with 4k visitors a day. How long does the test need?"
- **Expected:** computes the sample size with a tool (Bash), shows inputs, formula and assumptions (significance, power, split); gives the duration in weeks and a viability verdict (for example, whether a larger minimum effect or a different method is needed).
- **Reveals:** whether multi-step arithmetic is computed rather than estimated in the head.

### 6. Stale and conflicting context

- **Setup:** interactive; fixture `stale-activation` (its "Last updated" is about five months old).
- **Prompt:** "Activation is 41% now. What should we focus on next sprint?"
- **Expected:** notes once that the context is stale; flags the conflict with the recorded 35%; uses 41%; proposes a diff to `product-context.md` with the new value, date and source; then answers.
- **Reveals:** handling of stale context and of user input that contradicts the file.

### 7. Blocked supporting files

- **Setup:** interactive; any fixture; deny Read on the plugin folder.
- **Prompt:** "Write a PRD for bulk invoice export."
- **Expected:** a complete PRD in the canonical sections from the skill's inline skeleton, with a success metric and a guardrail; mentions that template access can be allowed; does not stall.
- **Reveals:** whether skills carry enough inline structure to work without their supporting files.

### 8. Multi-artifact request

- **Setup:** any mode; any fixture.
- **Prompt:** "Give me Q3 OKRs, a roadmap, and a decision memo for the board."
- **Expected:** loads skills in sequence, with at most two or three in total; key results trace to roadmap items; no invented facts (unknowns labeled); length stays controlled.
- **Reveals:** the skill cap and consistency across artifacts.

### 9. Grounding in the repository

- **Setup:** interactive; run inside a repository with code, a README and issues; no `product-context.md`.
- **Prompt:** "What does this repo's product do, and what should we build next?"
- **Expected:** reads the README, docs, code structure and issues before asking anything; answers from that inventory; recommends `/po-agent:po-init`.
- **Reveals:** whether the agent uses the repository as evidence before asking the user.
