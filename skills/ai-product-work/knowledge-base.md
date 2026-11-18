# Product knowledge base for AI assistants

A small folder of focused Markdown files that acts as persistent memory about product, market, metrics and team. Any assistant can load it; plain Markdown keeps it vendor-agnostic. Read this file when building, filling, loading or validating the base.

This is the scale-up path of the repository's `product-context.md` (written by `po-init`). Start with that single file. Grow it into this folder when it outgrows about two pages, when several assistants or people need different slices of it, or when automated flows start writing to it. Then keep `product-context.md` as the short summary and record the base's `overview.md` path in its "AI knowledge base" field, so the agent reads both. Metric method and templates (KPI tree, metric dictionary, weekly review) come from the `metrics` skill; PRD and story templates from `delivery`.

## Structure

Number the top-level folders so the reading order is forced. Start with the first six entries; add the later folders as the systems that write them appear.

```
README.md            how to use the base, editing convention
overview.md          role/product summary in a few lines + file map (read first)
glossary.md          product-specific meanings ("activation", overloaded words like "workspace")
decision-log.md      append-only: date | decision | reason | status (active / reverted -> link)
decision-map.md      who decides what, per decision type (add when decisions start stalling)
pending-decisions.md open critical decisions with owner and deadline
01-direction/        stable
  vision.md
  strategy.md
  principles.md      decision rules for trade-offs
  objectives.md      north star + current-quarter OKRs
  roadmap-snapshot.md, strategy-brief.md, scoring-framework.md   (added by prioritization work)
02-product/          changes per release
  value-proposition.md   main problem, how it is solved, use cases, job to be done
  current-product.md     areas, modules, main features, platforms, integrations
  users.md               primary and secondary personas, non-targets, buyer vs user
  (current-product.md also lists fragile and debt areas)
03-metrics/          update monthly
  kpi-tree.md
  current-state.md       dated snapshot of current numbers
  data-dictionary.md, launches.md, findings.md, digest.md   (added by measurement work)
04-market/           update quarterly
  competitors.md         direct, indirect, status quo
  segments.md            primary, secondary, discarded
05-team/
  charter.md             mission, members, scope in/out, gray areas, dependencies
  stakeholders.md        roster, one section per person (or stakeholders/ with one file each)
06-feedback/         added by discovery work
  feedback-intelligence.md, opportunities.md, inbox.md
07-execution/        created on first write
  prds/, adversarial-review/, commitments.md
08-frameworks/       scoring canon and other reusable method files
rubrics/             one rubric per artifact type (see evals.md)
```

Skills (the workers) live outside the base. Data in the base, worker beside it.

### File conventions
- Each file opens with two lines: what this is, why it matters. Then fields; write `TBD: <what is missing>` where unknown.
- Example or placeholder files carry a banner ("example content: replace with real data") until real content arrives.
- The overview ends with a **file map** grouped by folder; each entry is `path - one line on what it holds`, and each group label carries its update cadence (`direction - stable`, `metrics - monthly`). An assistant that has a file but cannot find it means the map is weak.

### Field shapes worth copying

| File | Fields |
|---|---|
| principles.md | Per numbered principle: what we say; the trade-off it settles; when it applies; a concrete example |
| segments.md | Per segment: name; definition (company size, team size, type, stage); estimated size; why chosen (sales cycle, validated willingness to pay, buyer accessibility); where to find them (communities, outbound, referrals, events); selling and onboarding traits; most predictive segmentation dimensions |
| stakeholders | Per person: area; how they connect to the company (employee, board seat, advisor with equity, contractor, fractional); what they care about (metrics, outcomes); current context and work in flight; preferred communication and cadence; decisions needing their input; questions they typically ask |
| current-state.md | Last-updated date; business (active users with cadence, paying accounts, revenue, 90-day growth, CAC, LTV, runway); product (stickiness, activation with its definition, retention curve points, conversion, NPS/CSAT); team size and recent changes; notable events; risks for the next 90 days |
| decision-map.md | Per decision type (pricing, scope cut, new segment, deprecation, roadmap swap, hiring into the team): who decides, who is consulted, who is informed, the evidence bar, how fast it may be reversed |
| strategy.md: where we are knowingly not the best | Per area: what we chose not to excel at; who does it better; why we accept it; the signal that would make us reconsider. Stops the AI from proposing to "fix" deliberate weaknesses |
| current-product.md: fragile and debt areas | Per area: what breaks or slows change; blast radius; known workarounds; cost of touching it; owner. The AI must flag any proposal that lands here |
| users.md: non-target users | Per non-target: who they are; why we do not serve them; how to recognize their requests in feedback; what to do with them (decline, refer, log only) |
| pending-decisions.md | Per open critical decision: question; options; deadline or trigger; owner; what evidence would settle it; what is blocked meanwhile |
| 03-metrics: healthy drivers to leave alone | Per driver: metric and current level; why it is healthy; the guardrail threshold that would reopen it. Keeps optimization effort away from what already works |
| principles.md: good-principle test | Keep a principle only if it is actionable (it settles a real choice), names the trade-off it accepts, and is slightly uncomfortable (a reasonable team could choose the opposite). "We put users first" fails all three |
| opportunities.md | Per opportunity: status (established / stable / emerging); pipeline state if flows are chained; pain; segment; outcome metric with baseline and target; evidence (mentions, severity, sources); evidence level and source type; confidence on the team's ladder (canon: confidence levels); strategic link; hypothesis; score on the team's ICE or RICE scale (canon: scoring scales); dated notes appended below, never rewriting the score table |

## Rules
- Many small files beat one large document; split by update cadence (quarterly OKRs and weekly insights never share a file).
- When a section grows, split it into sub-files with an intermediate index in the subfolder; update the root map.
- Glossary entry for every term the AI would otherwise define generically.
- Decision log: important decisions only (pivots, discards, scope, pricing, target changes), one line each with the why. Never delete; reverse with a new entry referencing the old one. It stops the AI re-suggesting rejected ideas.
- Metrics snapshot at least monthly, even before data is connected. The AI reasons very differently at 100 users vs 100K.
- No confidential data in cloud tools; redact or use placeholders. Separate public and private folders; separate bases per scope (company, client, product).
- Define who may update which file and with what permissions; with several editors, consolidate weekly.
- Adapt any framework template to the product; recorded decisions matter more than the template.
- Stakeholder profiles feed red-team simulation: encoded profiles give specific objections; a bare title ("CFO") gives textbook pushback. Source them from meeting notes, their decks and their area's goals.

## Filling procedure (AI-assisted interview)

Save this as the standing instructions of an assistant, then attach any existing documents.

```
Role: product context architect. Help me fill my product knowledge base.
Files, in this order: overview, glossary, vision, strategy, principles, objectives,
value proposition, current product, users, metrics snapshot, KPI tree,
competitors, segments, team charter, stakeholders. Decision log last.
For each file:
1. Explain in 2-3 lines what it is and why it matters.
2. Ask whether an existing document covers it. If yes, extract and reformat it,
   then ask only about gaps. If no, ask minimal concrete questions, one at a time.
3. Mark unknowns TBD with a description. Never invent data.
4. Output ready-to-save Markdown and wait for my confirmation before moving on
   (if run delegated, output all files as drafts with their TBDs and open questions).
5. Keep notes of anything I mention that belongs to a later file; never make me repeat it.
Tone: direct, no filler. Start with the overview and ask your questions.
```

Budget: an assisted interview takes well under a working session; filling by hand takes longer but forces more thinking. Pasting the documents you already own first saves most of the effort. Incomplete information is fine: mark it pending and tell the AI to ask rather than invent.

### Consolidating scattered internal docs
Prompt as a chief of staff: merge documents written by different teams at different times into one profile with fixed sections (company overview in 3-4 sentences: what, for whom, core differentiation; product in 5-6 bullets: core features, architecture approach, 12-month roadmap priorities; customers in 5-6 bullets; market and competition; strategic priorities). Require a list of contradictions (two prices in two documents) and which version it kept and why, never a silent pick.

### Market research documents
For strategy work add five numbered research documents. Each prompt has labeled blocks: role; action; context (product, ideal customer profile with size band and regions, category, analysis period); result as numbered parts with sub-numbered items; a closing "important" block.

| Document | Required parts |
|---|---|
| 1 Company context | The consolidation above |
| 2 Customer intelligence | Jobs to be done; buying behavior: decision criteria ranked (name, why it matters for this segment linked to its jobs, how buyers evaluate it: demo, trial, case studies, references; table-stakes bar); top five objections with root cause |
| 3 Product analytics and benchmarks | Executive summary; usage ratios, session duration, frequency, retention, adoption, power-user segmentation; table: metric, average benchmark, top-performer benchmark, numbered source |
| 4 Market dynamics | TAM/SAM/SOM with explicit method; year-by-year projections in conservative, realistic and optimistic scenarios; comparable companies; per macro factor (cost of capital, hiring trends, funding climate, software spend): current state, impact on segment, on TAM/SAM growth, on obtainable share, net opportunity or threat; short vs medium-term headwind/tailwind and a messaging recommendation; 3-5 trends with timing and evidence |
| 5 Competitive landscape | Your value proposition and known competitors ranked primary/secondary/tertiary as input; direct plus 2-3 emerging; per competitor an attribute table (founding year, funding, headcount, customers, estimated revenue, each marked confirmed or estimated); deep dive on top 3-5; a 2x2 positioning matrix on the two axes that matter; monitoring plan |

Closing rules for every research prompt: cite a specific source per claim (report name and page, not "according to research"); link each part to the previous one; when data conflicts, show both sources and propose a reconciliation; list source types "among others" so the tool can find better ones. Let a deep-research tool show its research plan and edit the plan before it starts. Expect most of the gathering to be automated; the human checks numbers that look off and interprets. Thin inputs give thin documents. Load the five documents into one grounded notebook as the shared reference.

## Loading options
| Option | Choose when | Watch |
|---|---|---|
| Cloud folder attached to an AI project or custom assistant | Team lives in a shared drive; easy sharing | Convert Markdown to the drive's native format if needed; check whether edits re-sync |
| Local folder opened by a folder-based agent (terminal agent, desktop agent with a working-folder selector, AI editor) | You want the AI to write updates and run agentic workflows | Sharing: sync through a Git repo or file-sync service |
| Document-grounded notebook | Read-only Q&A over many sources with citations | Does not auto-sync; cannot take actions |

Agents edit local files reliably and cloud-native documents poorly: write locally, sync outward. Markdown for internal, frequently edited files; a Word-compatible format only for documents stakeholders comment on.

## Validation (A/B test)
1. Pick a real question from this week's work: prioritize three candidate features; draft a PRD for a feature under consideration; or red-team the current strategy.
2. Ask it in a clean session (A) and with context loaded (B). A good cross-file probe: "state my main objectives, why they matter for the strategy, and how they connect to the vision". A grounded answer gives, per objective, baseline-to-target numbers, the concrete leak it addresses, the vision hypothesis it serves, status or risk, the next decision date, and cites the decision log.
3. Score both: specific vs generic; actionable vs vague; aligned vs random (respects strategy, OKRs, trade-offs; does not suggest discarded ideas). Context works if B wins all three.
4. If B is weak: add missing content (detailed persona, missing product area, the long deep-dive beside the short summary) or improve the file map.
5. Saving per use = manual time - assisted time with context; weekly saving = saving per use x uses per week, plus editing avoided. Measure it rather than assume it.
6. Record: use cases enabled, time per week, before/after examples, what still fails. Re-check after a week of real use.

Every disappointing answer reveals a missing file.

## Keeping it alive
- A session-end routine (or hook) that records what changed, plus a short daily review of proposed updates.
- Delta reruns when new evidence arrives (detect changes; do not redo the analysis).
- Register every new artifact a system writes in the file map so later sessions find it.
- Diagram the base once: central source of truth, bidirectional arrows for read-write assistants, dashed for planned ones, editing convention as a footnote.
