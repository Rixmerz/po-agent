---
name: product-leadership
description: "Product management: grow, assess, coach, promote and hire product managers; PM self-assessment. Not for engineering hiring or recruiting code."
user-invocable: false
---

# Product leadership

This skill covers the people system for product managers and the leader's collaboration duties. Direction work (vision, strategy, roadmap, objectives, practices) belongs to the sibling skills; formal HR matters (pay numbers, legal procedures, terminations) get product-side input here, then go to HR.

Team conventions win: if `product-context.md` defines a different level scale, ladder, review cadence or role titles, use those; what follows is the default.

## Agent procedures

Stop conditions never wait on a human. If interactive, confirm the open points with the user; if delegated, return the draft with its open questions listed.

### Procedure: assess a PM (leader view)
- **Inputs**: the PM's role, level and product type; their self-assessment if any; 360 answers; artifacts. From `product-context.md`: "Product", "Context profile", "Team and way of working".
- **Steps**: 1) state the expectation per row (from the team's ladder, else [competency-matrix.md](competency-matrix.md)); 2) rate each applicable row 0/C/S/E with evidence, applying the evidence cap; 3) compare with the self-rating and 360 patterns; 4) classify each gap (Gap types); 5) pick 1-3 targets.
- **Output**: the assessment sheet below, plus a draft development plan.
- **Stop when**: every applicable row has a rating or "not evaluated", and each target has a gap type and a response. Ask at most 3 questions before drafting; unanswered expectations become open questions.

### Procedure: self-assessment with a PM
- **Inputs**: as above, from the PM. Follow [self-assessment.md](self-assessment.md).
- **Output**: the assessment sheet, a three-month plan per target, the next one-to-one agenda item.
- **Stop when**: 1-3 targets have as-is, to-be, activities and a timeframe.

### Procedure: write a development plan
- **Inputs**: assessment sheet; the PM's career goal; from `product-context.md`: "Goals and metrics", "Roadmap and bets" (real upcoming work to practice on).
- **Steps**: Development plan, steps 1-6.
- **Output**: the development-plan skeleton below, one block per target skill.
- **Stop when**: every activity is tied to real work and the proof of improvement is observable.

### Procedure: open a PM role
- **Inputs**: the product's dominant need (Team composition), level, team; from `product-context.md`: "Product", "Context profile", "Team and way of working".
- **Steps**: write the job description, pick the case and scenarios, fix the criteria rows before any interview ([hiring.md](hiring.md)).
- **Output**: job description, case brief, scenario list, criteria table, retro date.
- **Stop when**: the criteria rows are drafted and each round has its rows assigned; agreement on the rows is an open question if not confirmed.

### Skeleton: assessment sheet
```
PM: <name/role>  Level: <level>  Product type: <type>  Period observed: <months>
| Group | Competency | Expected | Self | Leader | 360 pattern | Evidence (artifact/dated situation) | Gap type |
|-------|------------|----------|------|--------|-------------|-------------------------------------|----------|
| Discovery | Quantitative insights | S | S | C | "rarely cuts by segment" | <link> | missing, visible |
Not evaluated: <rows and why>
Targets (1-3): <competency> - <why now>
```
Ratings use 0/C/S/E/n/a; no evidence -> C at most. Gap type: blocked by context / missing, visible / missing, invisible / unclear expectation.

### Skeleton: development plan (per target skill)
```
Skill: <competency>   Timeframe: <~3 months>   Career goal link: <where they want to go>
As-is: <observed behavior, with the artifact>
To-be: <3-6 attributes of a good result>
Activities - content: <...> | practice: <...> | implementation (real work): <...>
Leader does: <...>   PM does alone: <...>   Support: <peer / internal or external coach>
Proof of improvement: <observable artifact or behavior>   Check in: <one-to-ones, dates>
```

## Decision rules

### One level scale, used everywhere
| Code | Label | Meaning |
|---|---|---|
| 0 | Not yet competent | Cannot do it yet, or should be doing it and is not |
| C | Competent | Does it with some support |
| S | Strong | Does it well and sustainably, adapts to context |
| E | Expert | A reference others consult; coaches others |

Plus "n/a" for rows that do not fit, and "not evaluated" in hiring. **Evidence cap:** above C needs a real artifact or a dated situation. Keep four levels; finer steps demand precision you rarely have. Rate only what you have seen: with under about six months together, many rows honestly stay C or "not evaluated". Seniors usually sit between S and E; nobody must be expert in everything. Publish the matrix to the PMs.

### Assessing
1. The PM writes a self-assessment; do not read it before writing your own rating (avoid anchoring).
2. Ask 360 input as short questions, always asking for situations: main strengths; main areas to improve; how involved are you in their decisions and informed of results; how well do they set priorities and explain user and business value; how much qualitative and quantitative evidence do they use; how clear and aligned is the medium-term plan.
3. Write your rating per competency with concrete evidence; draft the plan; classify each gap.

| Difficulty | Countermeasure |
|---|---|
| Very broad skill set | Evaluate the most critical area deeply; say what you are not evaluating |
| Role variants (experience, platform, growth, data, AI) | Light per-type adjustment, fair bands across the org |
| Results mix individual and team | Rate direct contributions (discovery is easiest to isolate), add 360, join some team sessions |
| Subjective self-view | Less experienced people overrate, experts underrate; make the expectation explicit together |

### Gap types
Performance gap = current-role results not met. Skill gap = a capability is missing, which may not hurt performance yet. Decision order: is the expectation clear? Is the skill shown anywhere (if yes, context blocks it)? Does the role need it now?

| Gap | Response |
|---|---|
| Expectation unclear | Define it together so the PM commits (e.g. what a good problem analysis contains) |
| Skill exists, context blocks it | Facilitate: remove obstacles, equip the PM for the hard conversation, do not solve it for them |
| Skill missing, hurts performance now | Teach and accompany: co-create the first instance, give feedback, ask for iterations. Courses alone fail |
| Skill missing, role does not need it yet | Create a practice opportunity (mentor a junior, external program) |

- "I cannot because of stakeholders": test for a collaboration skill gap; neither accept nor dismiss blockers.
- Group performance hides individual performance both ways; a PM who absorbs every team problem may be shielding it instead of escalating.
- Many failures are mismatches with the team or stakeholders; the leader owns rebalancing.
- Team-process failures (no user access, no data) go to `operating-model` before being treated as personal gaps.

### Development plan
1. Turn the skill into attributes of a good result. Example, product vision: ambitious, concrete, user-focused, differentiated, inspiring, known and shared.
2. Give specific feedback against those attributes on a current artifact.
3. Design activities in three layers: content (understand), practice (role-play with a skeptical peer, case study, workshop on a real upcoming task), implementation (apply on the real product; the leader attends and debriefs).
4. Mix by situation: unlearning a habit needs all three plus change management; read-but-never-applied needs practice; fine-tuning needs mostly coaching.
5. Timeframe about three months; shorter if performance is badly broken.
6. If you lack the skill: diagnose the gap, then use an external program or a coach. Delegate execution, never responsibility for the person's growth.

Review session: PM's self-view first, then your feedback with anonymized 360 patterns; different expectations -> clarify; skill not shown -> add chances to show it. Check the diagnosis resonates before the plan; ask for the PM's action ideas before yours. Target the overlap of what they want (from a prior career conversation) and what the company needs.

### Coaching in one-to-ones
| Mode | Who does the work | Use when |
|---|---|---|
| Training | Leader teaches | PM does not know how at all |
| Mentoring | Leader shares own experience | PM needs perspective |
| Consulting | Leader does it with or for the PM | Urgent, high stakes |
| Coaching | PM does it; leader gives feedback and questions | Default; most lasting learning |

Weekly one-to-one per PM; status moves to a team meeting. The PM owns the agenda; if empty, use the plan: results, an unsatisfying outcome and what they would change, obstacles, next step. Keep a shared log (date, topics, feedback, artifact links, partial results); the formal review is a recap of the log. Re-onboard at every transition: a new level or product is a new position.

## Reference

### Core model: three pillars
A leader is judged by the return on product teams; most waste comes from wrong problems and unfinished iteration (canon: failure base rate).

| Pillar | Question | Components | Motivation it feeds |
|---|---|---|---|
| Strategic context | Why | Vision, strategy, roadmap, topology, objectives | Purpose |
| Operating playbook | How | Practices and their measurement, collaboration, access to data and users, written knowledge | Autonomy |
| People system | Who | Standards, assessment, career paths, coaching, hiring, recognition | Mastery |

Role audit: describe how your time splits across pillars, mark each component present / partial / missing, move time to the biggest constraint for this context. Do not copy another company's model; share pillar ownership with design, engineering and executives. Sibling skills: `vision-and-strategy`, `product-discovery`, `opportunity-evaluation`, `roadmap-and-teams`, `okrs`, `operating-model`, `stakeholder-communication`.

Collaboration duties: map stakeholders (role, involvement, influence, input channel); systematize information sharing at low cost to PMs; frame decisions product does not own for the right owner; keep a dependency map and engage other teams early; keep teams stable and run health checks; evangelize the operating model, never impose it; build cross-functional trust.

### Defining what good looks like
| Attribute type | Examples | Leader action |
|---|---|---|
| Skills | Framing, discovery, data analysis, slicing, facilitation, negotiation, storytelling | Coach |
| Knowledge | Users, industry, competitors, business model | Onboarding, delegation, self-research |
| Personality | Empathy, curiosity, resilience | Hiring filter; diagnostic when someone keeps failing |

In regulated domains knowledge can outweigh skills at hiring; in consumer domains craft outweighs domain knowledge. Adapt a published competency model, never start blank: remove, add (e.g. regulation), rename. Each cell is one observable behavior; two reviewers must tell adjacent levels apart from the text. Formats: skill matrix (default), expected level per title (career path), guiding questions (quick check, convert to the scale), radar chart (visual only, never to justify a rating). Full matrix and expected levels by step: [competency-matrix.md](competency-matrix.md).

### Career path
- Ladder: junior, mid, senior, optional specializations. People branch: group PM, head, director, VP, chief product officer. Individual branch: principal PM (large companies, high-value products).
- Growth axes: time horizon (sprint to multi-year), scope (feature to company), share of time on people and stakeholders (grows with seniority). Financial translation matters more as product depth shrinks.
- Product owner and product manager titles overlap; define the product owner by the same outcomes and competencies, never as a junior title or backlog administration.
- Built by senior product people, validated by HR, approved by management; one standard for all leaders.
- Promote on capability, never tenure. A leadership move needs an open position. Never force the best individual contributor into management for a raise. Compare skills, not titles, across companies.

### Team composition
| Strength | Typical background | Best fit |
|---|---|---|
| Technical | Developer, analyst, agile coach | Platform, API, integration-heavy, automation |
| User experience | Design, research | Customer-facing products where experience differentiates |
| Data | Data science, analysis, strategy consulting | Data-driven, AI, optimization products |
| Growth | Entrepreneurship, marketing, sales | Mass-market, optimizing in-market products |

List each PM's strengths and style (startup versus corporate, visionary versus consensus-builder, detail versus big picture); classify each product by dominant need; reassign or hire; check fit with the trio and key stakeholders; ask where each wants to grow. Mismatch patterns: detail PM + territorial tech lead -> friction; big-picture PM + team not in details -> nobody owns details; experience-oriented PM + numbers-driven stakeholder -> lost trust (coach translation to data, or re-pair).

### Hiring
Prepare a role-specific job description, cases and scenarios that expose reasoning, and shared criteria. Sequence: HR screen (leader states mandatory experience) -> scenario interview -> case presentation if that passes -> collaboration round. Retro every 6-12 weeks (illustrative default). Hire for the strength the product needs, never a generic PM by years. Templates and a worked case: [hiring.md](hiring.md).

## Anti-patterns (with detection symptom)
| Symptom | Fix |
|---|---|
| A course handed over, next check in six months | Practice-based plan tracked weekly |
| Feedback says "be more strategic" with no attributes | Define attributes of a good result, co-create examples |
| Ratings above C with no linked artifact | Apply the evidence cap; plan chances to show the skill |
| One-to-ones are status updates, or none happen | Weekly, PM-owned agenda; status to the team meeting |
| The same PM returns for answers every week | Shift from training or consulting to coaching |
| Coaching delegated, no progress updates asked | Delegate execution, keep the follow-up |
| Each leader uses their own levels | One capability-based shared ladder |

## Questions to ask
- Which pillar is our biggest constraint, and where does my time actually go?
- Is team performance masking this person's individual performance?
- What would I accept as proof the skill improved?
- Is there a non-management route to senior pay?
- Which strength does this product need, and is the PM balanced with their trio?
