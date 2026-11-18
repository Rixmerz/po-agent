# Rolling AI practices out to a team

Read when spreading AI systems beyond yourself. Adoption is a cultural problem solved in stages: personal use, one peer, then the whole team. Show results, offer help, co-create. Team structure and leadership questions belong in roadmap-and-teams and product-leadership.

## Presenting
1. Do not give a "how AI will change our work" talk; it sounds like hype and extra work.
2. Show an outcome in an existing meeting ("consolidated last month's support tickets; one theme explains most of the friction"). Offer the system when someone asks how.
3. Find the teammate with the most manual pain; offer to run the system for their next deliverable ("send your notes, get a first draft back quickly").
4. When interest appears, book about 30 minutes to adapt the shared context to their criteria.

In a skeptical organization: a business case with clear ROI from the tracker below, demos, internal allies, focus on the problem solved rather than the technology.

## Two-hour peer onboarding
Goal: the peer finishes a real backlog task.

| Block | Minutes | Activity |
|---|---|---|
| Hour 1 | 10 | Set up the workspace |
| | 30 | Adapt the context document to their segment, goals, features |
| | 20 | Quick win, e.g. "top three risks of the feature I am designing" |
| Hour 2 | 20 | You drive one of their real tasks |
| | 20 | They drive (e.g. red-teaming the draft) |
| | 20 | They work solo while you watch silently (e.g. generating tickets) |

Success event: they use it unaided within 7 days. Check in on day 4.

## Adoption levels
| Level | Track | Move on when | Warning sign |
|---|---|---|---|
| Personal | Hours recovered per week (set your own target from a measured baseline) | You trust outputs without line-by-line fear; context is stable | Restarting from scratch in each chat |
| Peer | Autonomous use, at least twice a week | They propose prompt or context improvements | They ask you to run it for them; hand them the keyboard |
| Team | Delivery quality and speed: cycle time from requirements to refinement, fewer release surprises | A new hire learns the systems in week one like any other tool | Different tools per person, stale context, silos |

## Working agreement
Write one once three or more people use the systems. Include:
- The person who runs a system owns the quality of its output; never send unvalidated AI output to stakeholders or customers.
- Mark AI-generated documents until a human validates them.
- AI text is cheap to write and as expensive to read: the author states what else they checked beyond the document; track how much AI text survives editing.
- Shared prompts, skills and rubrics live in a shared repository; shared rubrics set a common quality bar.
- Who may update which knowledge-base file, with what permissions; weekly consolidation.
- What data may go to which tools.
- Markdown is not a communication format: package for the audience; automating the work does not automate alignment.

## Measuring the rollout
Keep one adoption tracker (a spreadsheet is enough) with owner, team and objective on top and one row per system, grouped by process stage (strategy, planning, discovery, delivery, measurement):

| Column | Notes |
|---|---|
| Process stage | Grouping |
| System | e.g. competitor monitor, prioritization challenger, PRD generator, weekly digest |
| Priority | High / medium / low |
| Status | Not started / designed / testing / operational |
| Automation % | Manual prompt = low; scheduled chain = high |
| Adoption rate % | Is anyone actually using it |
| Manual time (h/month) | Before |
| Frequency (per month) | Uses |
| Time saved (h/month) | Computed |
| Perceived quality (1-5) | Owner's rating |
| Notes and blockers | e.g. "needs more evidence for better insights" |

- Unadopted systems count for little.
- Objective check: lead time from idea to production and quality signals, not only self-reported hours.
- Plan review capacity; it, not generation, is usually the bottleneck.
- Use measured savings as the leadership business case.

## Documenting each system
One record per system, useful for leadership reviews and handovers:
- Trigger: one sentence, at most 25 words, an identifiable actor and observable cost; not an aspiration or the solution.
- System built: name, central tool or method, input, output, trigger; no impact claims here.
- Tools actually used, each with its role.
- Date: month-year; still in use?
- Impact: before with source, after in the same unit, business implication. Usage counts are not impact; say "contributed to" when indirect.
- Evidence link (internal versions only).
- A real attributed quote, if any.
- A specific lesson anchored in a near-miss or trade-off.

Rules: the person is the actor and AI is the lever; metrics have baselines; never invent ("to be confirmed" beats a fabricated number). Adapt emphasis, not facts, per audience: leaders hear trigger plus impact; peers hear how and how to replicate it.
