# Discovery technique catalog

Pick by assumption type, context, current evidence and mode (generate vs validate). Take the cheapest technique whose evidence beats what you already hold. Every technique needs a pre-set success criterion tied to one assumption.

Cost and time are relative, 1 (low) to 5 (high); a range means it depends on sample size, budget or recruiting difficulty. "Ladder" is the highest level of the canonical 1-5 confidence ladder the technique can reach when it meets a pre-set pass target (canon: confidence ladder). Types use the four risks: Va = value (incl. demand), U = usability, F = feasibility, Vi = viability. Evidence: intent (what people say) is weaker than behavior (what they do or pay). Prototype results show intention, not behavior: for value risk a prototype test caps at level 3; it reaches level 4 only for usability risk, or for value when it ends in a real commitment (money, signed intent, switching).

Most-used first picks: customer interviews, stakeholder interviews, behavior data, exploratory survey, business case, demand survey, market study, fake door, prototypes.

## A. Problem validation

### A1. Problem exploration (qualitative)

| Technique | Use when | Types | Cost | Time | Ladder | Pitfalls |
|---|---|---|---|---|---|---|
| Exploratory user interview | Understand context, needs, vocabulary, motivations, barriers; any industry | Va | 1 | 1 | 2 (3 with 10+ against a pass target) | No learning goal; leading or hypothetical questions; focus groups (groupthink); treating opinions as demand |
| Observation (in person, screen share, session recordings) | Existing products and processes, internal tools, competitor use, complex multi-step flows; what people do differs from what they say | Va | 1-2 | 1-2 | 2 | Observer effect; no objective; lab tasks instead of real work and data; trusting a handful as final; sensitive tasks |
| Stakeholder interview | Complex or regulated domains, cross-area initiatives; learn constraints, history, unknown unknowns | Va, Vi | 1 | 1 | 1 | Implying you will build what they suggest; stale veteran knowledge; always the same friendly colleague; chat without goals |
| Expert interview (paid hour, consultants, practitioners elsewhere) | Niche or complex market, technology or regulation nobody inside knows | F, Vi, Va (depends on expert) | 2 | 1 | 1 | Vague questions; treating opinion as proof; never considering it |
| Exploratory survey | Size and segment patterns already found in interviews; needs a large base | Va | 1 | 1-2 | 2 | Starting with a survey (anchors on your own options); unrepresentative sample; long, leading or "would you" questions; stakeholders adding questions |
| Card sorting (open preferred, closed variant) | Content- or feature-heavy products, navigation problems; learn users' mental model and labels | Va | 1 | 1 | 2 | Cards named in team jargon (interview first); ignoring disagreement. Success = convergence across users |

### A2. Exploration with data

| Technique | Use when | Types | Cost | Time | Ladder | Pitfalls |
|---|---|---|---|---|---|---|
| Behavioral product data (funnels, cohorts, segments) | Active, frequent user base; find and size drops and anomalies | Va | 1-2 | 1 | 3 (deep analysis) | Untrusted tracking or no single source of truth; aggregate hides worst segment; analyst queue (make PMs self-serve); stopping at the number without the why |
| Search-trend analysis | Early ideation, comparing big alternatives; mass B2C, prosumer, broad B2B | Va | 1 | 1 | 1 | Reading relative indices as absolute volumes; useless for niche or enterprise; treating a trend as validation |
| Web-traffic benchmark | Rough market interest and competitor channels; visible high-traffic competitors | Va, Vi | 1 | 1 | 1 | Estimates taken as truth; calibrate on your own site (illustrative: a large gap, say 30%, means trust only trends); small sites estimate badly |
| Social listening (networks, forums) | B2C and prosumer; recurring complaints and users' own wording | Va | 1 | 1 | 2 | Noise without filters; one platform's loud voices are not your market. Success = a recurring theme |
| NPS and CSAT response review (scores plus open comments) | Existing users; find drivers of satisfaction and frustration by segment and over time | Va | 1-2 | 1-2 | 2 | Averaging everyone (split detractors/promoters and segments); bug-driven dips read as structural; asking and never acting |

### A3. Problem definition

| Technique | Use when | Types | Cost | Time | Ladder | Pitfalls |
|---|---|---|---|---|---|---|
| Assessment / business case | Sizing an opportunity before planning; use available data, declare confidence | Vi, Va | 1 | 1 | 1 | Inflated or empty numbers taken at face value |
| Future press release or customer letter | Big, costly initiatives needing alignment; expose unclear or risky claims | Va, Vi | 1 | 1 | 1 (self-written, not evidence) | Feature-centric text; generic wording; treating it as validation |
| Story map / journey map | Long or complex workflows; find friction and cross-team misalignment | Va | 1 | 1 | 1 (2 with data) | Internal viewpoint instead of user's; too much detail; mapping inside one team |

### A4. Demand exploration

| Technique | Use when | Types | Cost | Time | Ladder | Pitfalls |
|---|---|---|---|---|---|---|
| Demand survey | Quantify how many have a problem; hypothesis "X% confirm it"; large base | Va | 1 | 1 | 2 | "Would you like" questions; ambiguous wording (pilot it); small or wrong sample; feature-voting portals |
| Competitor benchmark (functional, with users, market) | How direct, indirect and cross-market players solve the problem | Va | 1 | 1 | 2 | Comparing everything; copying unvalidated features; ignoring your segment and value proposition |
| Market / desk research | New products in established industries; context, segments, regulation; mostly to rule out bad directions | Vi, Va | 1-3 (reports can cost thousands; look for internal copies) | 1 | 2 | Market growth read as validation of your solution; unchecked methods; no question in mind |
| Fake door | Existing product with large active base; demand for a feature | Va | 2 | 1-2 | 3 if it hits its target (demand only, says nothing about the solution) | Low visibility (false negatives); unclear door; hostile dead end (use a helpful message); success defined after; using it with no user base. Limit exposure (for example 5% of users) to ease engineering concerns. Example bar (illustrative): 10% click-through |
| Landing page (+ ~1 min explainer video) | 0-to-1 ideas for broad audiences (consumer, prosumer, SMB) | Va | 1-2 | 2 | 3 if it hits its target | Too little traffic (noise); no pre-set target; niche audiences. Stronger CTA (pre-order) = stronger signal. Converters become your interview pool |
| Fake ads (real ads to a minimal page) | New offer for broad audiences; tests interest (CTR) and channel economics (CPC/CPA) | Va, Vi | 2-3 (ad spend, a few thousand USD is a common illustrative budget for consumer) | 1 | 3 if it hits its target | Bad targeting or creative measures ad craft, not the product; underspending; CTR as proof of willingness to pay; never fake an offer for an existing product |
| Pre-announcement (email, in-app notice) | Existing audience; gauge sign-ups for something coming | Va | 1-2 | 1-2 | 2 | Over-promising dates or scope |
| Design-partner program (enterprise) | Few large customers; long-running problem exploration with them | Va, Vi | 4-5 | 5 | 4 | See C5 |

### A5. Steps for the most-used problem techniques

- **Observation**: define the focus; prepare the setting (field visit, or remote via session recordings and heatmaps); observe and note without intervening; document patterns, frictions, current workarounds and environmental factors (physical, digital, organizational). Do it with the team.
- **Survey**: define objectives; write closed, short, neutral, jargon-free questions about current behavior and frequency; select the sample; distribute; compare segments. Not for enterprise or small markets.
- **Card sort**: prepare cards (concepts, features or categories in user words); recruit representative participants; run open (they name groups) or closed (fixed groups), optionally letting them add missing cards; analyze common groupings, discrepancies and confusing labels.
- **Competitor benchmark**: pick direct and indirect competitors; analyze strengths and weaknesses; compare usability, pricing, share; name the gap you can own. Compare groups (newcomers, incumbents, niche specialists) and ask what your segment would want from a combination.
- **Market / desk research**: define the focus (size, competitors, barriers); collect from analyst, statistics, government and industry-association sources; test trends against your hypotheses; synthesize. Reject unreliable or stale sources.
- **Fake door**: (1) define the feature and target segment; (2) design the entry (button, link, menu item) inside the normal flow; (3) write a neutral, helpful message after the click ("coming soon, thanks"); (4) measure clicks over users who saw it; (5) set the success rate up front (illustrative: 10% for a wishlist button); (6) if low, check visibility before concluding no interest. Learn which clusters clicked and the path they took. Variants: painted door, landing page for new products; error-page tests only in extreme cases.
- **Landing page**: clear title, short description, one specific CTA, optional explainer video; set metrics (click rate, sign-ups, pre-orders); promote via social, email or ads; optionally test message variants.
- **Fake ads**: write the value proposition as short messages; target specific audiences on search and social; measure CTR, cost per click and landing conversions over a fixed period. Illustrative reading: 5% CTR at about 1 USD per click justifies a deeper test. If ads fail, check the value proposition before endlessly reworking the ad.

## B. Ideation (diverge before validating)

| Technique | Use when | Notes |
|---|---|---|
| Brainstorm / brainwrite | Starting stage; many participants | Setup: facilitator, timer, notes or whiteboard. Steps: state the question; set rules (no judging, quantity, no interruptions); time-boxed generation; group by theme; extra rounds to combine; prioritize. Brainwrite (individual notes first) reduces groupthink and dominant voices. Cluster, build on others, dot-vote |
| Crazy 8 | Visual changes to existing products | State the challenge clearly; fold a sheet into 8 panels; 60 seconds per sketch; share; pick the most promising; combine in a second round. Stick to quantity; rough drawing is enough |
| Storyboard | End-to-end workflows | Frames of the user's flow; show users to confirm |
| Six thinking hats | Team biased to optimism | Facts, emotion, risk, benefits, creativity, process; someone must play the critic |
| SCAMPER | Turn one feature request into diverse options | Substitute, combine, adapt, modify, repurpose, eliminate; get at least one idea per prompt |
| How might we | Reframe problems as open questions | "Users abandon the cart" -> "How might we make checkout easier?" |
| Co-creation games | Users or stakeholders (buy-a-feature, product box) | Output is input, not a spec |
| Hackathon (24-72 h) | Existing companies seeking innovation | Clear objective; say not every idea gets built |
| Reverse-engineer a request + benchmark | A specific feature request arrived | Find the problem, generalize, list cheaper and broader options, look at competitors |

## C. Solution validation

### C1. Prototypes and mock-ups (default; under-used)

| Technique | Use when | Types | Cost | Time | Ladder | Pitfalls |
|---|---|---|---|---|---|---|
| Low-fidelity prototype (sketch, wireframe) | Early; compare 2-3 structurally different approaches | Va | 1-2 | 1 | 2 | Testing usability detail with sketches; polish; showing a single screen instead of a flow |
| High-fidelity / interactive prototype | Direction chosen; usability, wording, perceived value | Va, U | 2 | 1 | 2; 3 for value with 5+ users meeting a pre-set target; 4 for usability, or for value with a commitment | High fidelity too early; frozen fake data; defending the design during sessions |
| AI-generated clickable prototype | Need a realistic flow in minutes; several variants in a day | Va, U | 1 | 1 | same as high-fidelity prototype | Over-polish shifts feedback to looks; treating it as production code |
| 3D print / physical stand-in | Hardware: size, weight, grip, ergonomics | Va, F | 3 | 1 | 2 | Budgeting one print; validating fine detail |
| Brochure / datasheet | Functional or technical buyers; test feature-benefit fit and message clarity | Va | 2 | 1 | 2 | Jargon; measuring interest without reasons. Unmentioned features are not v1 priorities |
| Usability test of competitor products | Learn strengths, frustrations, unmet needs without building | Va | 1 | 1 | 2 | Feature-parity chasing; taking "I love X" at face value. B2B: observe in the prospect's real setup. Can test three products ~20 min each in one hour |
| Simulated API endpoint | API/platform products | Va, F | 1 | 1 | 2 | Skipping developer reaction to response structure |

### C2. Value validation

| Technique | Use when | Types | Cost | Time | Ladder | Pitfalls |
|---|---|---|---|---|---|---|
| Solution interview | Problem-aware users (early adopters); learn interest, objections | Va | 1 | 1 | 2 | Pitching; accepting praise; recruiting people without the problem. Re-confirm the problem first; pair with a low-fi prototype. Never enough to justify build |
| Demo or pitch with call to action | Clear idea of how it works; prospects, customers, investors | Va, Vi | 2 | 1 | 2 (4 with a money commitment) | Too technical; overselling instead of probing objections |
| Pre-sale / crowdfunding / reservation (B2B: signed commitment) | Late, after problem and solution interviews; test demand and price | Va, Vi | 2 | 2 | 4 (money committed) | Unclear what, when, features; no traffic; platform fees. Not evidence of recurrence |
| Re-label / un-label pretotype | Existing asset can stand in for the idea; high traffic | Va, Vi | 1 | 1 | 3 | Liking the stand-in is not liking the real thing; legal and deception risk, especially with enterprise customers |

### C3. Simulation (strongest, costliest; escalate only after cheaper signals are positive)

| Technique | Use when | Types | Cost | Time | Ladder | Pitfalls |
|---|---|---|---|---|---|---|
| Concierge (manual service, openly a pilot) | Early stage or new feature where content or guidance is unknown | Va, Vi, F | 4 | 3 | 4 | Users think it is permanent; operator mindset instead of experiment log. Have product people do it. Rank automation by effort consumed x ease |
| Wizard of Oz (real-looking front, humans behind) | Complex backend; consumer and startup contexts | Va, Vi, F | 4 | 3 | 4 | Unrealistic expectations of future automation, also internally |
| Tool mash-up (no-code, forms, databases, automations) | Early adopters tolerant of rough edges | Va, Vi | 3-4 | 3 | 4 | Over-promising scale; poor fit for enterprise security standards |
| Co-creation / early-customer program | Enterprise B2B, few customers; ends with reference customers | Va, Vi, F | 5 | 5 | 4 | Unrepresentative partners; over-customization (generalize each need) |
| Live-data slice (limited real version, A/B against current) | Many cases and variants; validate one; last step | Va, Vi, F | 5 | 5 | 5 (significant live A/B) | Scope and polish creep into v1; missing analytics; data permissions |

### C4. Steps for key solution techniques

- **Prototype test**: map assumptions -> ideate -> create -> prepare test -> run -> synthesize. Whole trio involved; design usually builds. Plan and session script in templates.md.
- **Brochure / datasheet**: choose features to highlight; design the material; prepare questions; distribute (email, events); collect reactions by interview or survey. Learn which features attract, which are superfluous for v1.
- **Competitor usability test**: pick representative products; define the same tasks per product; observe; compare strengths and weaknesses with yours. Parallel variant: several products in one session.
- **Demo / pitch**: define the key message; build slides, video or a simple prototype; present to users or stakeholders; collect interest, comprehension, barriers; end with a call to action (pre-sale, pilot, investment).
- **Pre-sale**: (1) pick the model (refundable pre-order, subscription, crowdfunding with tiers, partial or free reservation; B2B: signed commitment); (2) set the minimum volume and deadline up front, and promise a refund if it is not met; (3) build the page stating what, when, price and refund terms; (4) drive traffic (existing base, email, social, ads); (5) measure pre-orders and visitor conversion against the minimum; (6) vary messages to learn which convert; (7) refund if unmet and record a NO-GO; keep buyers as the panel for later tests. Shows purchase intent, not recurrence. Plan in templates.md.
- **Re-label**: change labels or descriptions of an existing area; monitor how many try it. Un-label variant: compare unbranded options to price the differences. Check legal limits.
- **Concierge**: (1) define the manual flow and how users enter it (an invited pool, or a trigger point in the product such as an error in checkout answered by live chat); (2) fix the number of users and the duration before starting; (3) tell users it is a temporary pilot; (4) deliver the value by hand, with product people doing the work; (5) log time, friction, questions and perceived value per step; (6) rank steps to automate by effort consumed x ease; (7) decide against the pass target. Plan in templates.md.
- **Wizard of Oz**: define the flow from the user's view; build a front that looks fully working; operate the back by hand; record usage, frictions and what would be hardest to automate.
- **Mash-up**: list tools to combine; design the flow and connections; run with users and observe; iterate. Example: landing-page sign-up -> needs form -> spreadsheet-database auto-matching a tutor -> manual video-call links -> automated post-session survey. Result: matching was valued, manual scheduling was friction, so automate scheduling and payments first.
- **Co-creation program**: pick customers matching the ideal profile who will engage; set expectations (working model, their commitment, timeframes); co-create (explore, prototype, iterate); gather feedback continuously; generalize every request.
- **Live-data slice**: scope one flow; build it production-grade on real systems; run long enough for meaningful data; A/B against the current flow.

## D. Context fit quick rules

- Few customers (enterprise, niche): interviews, observation, experts, demos, co-creation, live-data slice. Avoid surveys, A/B, fake doors, landing pages, fake ads, search trends, traffic benchmarks.
- Mass consumer or prosumer: everything, especially data, surveys, fake doors, landing pages, fake ads, re-labeling, Wizard of Oz, unmoderated tests.
- Internal tools: observation over description; sample all profiles; feasibility often dominates; captive users still need usability.
- Low frequency of use (annual purchases): hard to catch users at the decision moment; funnels still help, recurrence data is thin.
- High ticket / B2B buying committees: buyer differs from user; validate willingness to pay with commitments, not interviews.
- Regulated: be careful, not paralyzed; usability prototypes are rarely restricted (physical-harm products are the exception).
- Mature product: changes upset existing users; prefer limited exposure.
- Hardware: physical models; slower, costlier cycles.

## E. Seed assumptions by product archetype

Use as prompts, then replace with your specifics. Where the market already proves something, the risk is weak; look where you differentiate.

| Archetype | Typical riskiest assumptions |
|---|---|
| Mass consumer app | Users share personal data for personalization; enough pay for premium; multi-source data processed accurately |
| SME SaaS | Owners trust delegating critical work; competitive pricing holds; we keep up with regulatory change |
| Enterprise B2B | Insights are actionable for decision makers; buyers accept implementation cost; integration without disrupting critical operations |
| Hardware | Users notice the benefit; upfront cost accepted for long-term savings; sensors work in atypical environments |
| 0-to-1 product | Users trust us with sensitive data; demand justifies build and marketing; core technology works across languages or conditions |
| Mature product adding AI | Adoption without feeling intrusive; lift in order value or conversion is enough; system handles real-time load |
| Regulated industry | Users comfortable with consent and sharing; compliance on time; integration with incumbents' systems without duplicate work |
| Internal tool | Staff trust automated decisions and stop overriding; savings justify cost; historical data is sufficient (feasibility dominates) |
| D2C retail customization | Customization feels fun, not a chore; margin holds; production meets delivery times |
| Marketplace | Trust between strangers beats informal options; supply and demand balance per city or area; disputes and payments handled |
| AI assistant product | Users trust answers over searching themselves; monetization (e.g. affiliate) works; real-time and open-ended queries handled |
| Open source | Adoption over commercial options; companies pay for support; quality holds as contributors grow |
