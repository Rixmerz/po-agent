# Vision and strategy: worked examples

Filled-in references for the templates in [templates.md](templates.md). Every domain and number below is illustrative, invented to show the shape; copy the shape, not the values.

## 1. Two-segment future positioning (invoicing software)

| Segment | Core value proposition | Why it matters | What is needed | Synergies | Challenges | Trade-off |
|---|---|---|---|---|---|---|
| Solo freelancers | Get paid without thinking about it | Chasing payments eats billable time | Automatic reminders, instant payment links | Existing payment integration | Low willingness to pay | Lose team features and higher plans |
| Small agencies (5-30 people) | One view of every client's billing | Owners lose margin to unbilled hours | Time tracking import, approval flows | Existing client directory | Longer sales cycle | Lose the self-serve simplicity |

Reading: two rows, two different visions and two different strategies. Choose one; do not blend.

## 2. Problem-first outline (field-service scheduling for small repair contractors)

1. Problem: a small repair business runs its day on phone calls and memory.
2. Evidenced pains: technicians drive back for missing parts (interviews: most mention it weekly); customers wait at home for vague time windows; invoices go out days late; owners cannot see which jobs lose money.
3. What if: every job arrives with the parts list already checked; customers get a live arrival time; the invoice is sent when the job closes; the owner sees margin per job each evening.

Each "what if" maps to one pain. A storyboard script would turn each into 2-3 scenes following one technician through a day.

## 3. Value-attribute chart (equipment rental marketplace, 0-5 scale, illustrative scores)

| Attribute | Us | Local rental shops | Buying the equipment |
|---|---|---|---|
| Price per use | 3 | 3 | 1 |
| Ease of booking | 5 | 2 | 4 |
| Availability on short notice | 2 | 4 | 5 |
| Delivery to site | 3 | 2 | 1 |

Reading: we lead on booking and trail on short-notice availability. Candidate moves: raise availability by pooling inventory from partner shops; create guaranteed same-day delivery in dense areas; reduce nothing on price yet. The buy-it-yourself alternative is in the chart, not only competitors.

## 4. Goal and assumption table (secondhand furniture marketplace, illustrative numbers)

| Strategic bet | Goal | Evidence | Assumption (risk type) | Risk |
|---|---|---|---|---|
| Pickup and delivery handled for sellers | +15% listings per month in 12 months | Exit survey: "too hard to move it" is the top reason sellers abandon a draft | Sellers pay a fee for pickup (viability) | H |
| Condition verification | +8% conversion on items over a set price | Buyers message sellers for extra photos then drop | Buyers trust a verified badge more than photos (value) | M |
| Faster seller onboarding | -50% time to first listing | Session data: most drafts stall at the photo step | Sellers complete a guided photo flow (usability) | L |

Sub-assumption example for the first row: over 60% of sellers above a price threshold accept a pickup fee; pickup cost per item stays under 10% of average sale value.

Impact chain for the first bet (KPI tree method in `metrics`): pickup offered -> draft completion (confidence 3) -> listings per month (3) -> transactions (2) -> take-rate revenue (2). The weakest hop is listings to transactions; point discovery there.

## 5. Strategic bet summaries (illustrative numbers)

Secondhand furniture marketplace, supporting principle "never make the seller carry anything":
- Pickup and delivery (+15% listings): moving the item is the top abandonment reason; solving it unlocks supply.
- Condition verification (+8% conversion on higher-priced items): uncertainty about condition blocks the purchases that carry the most revenue.
- Faster onboarding (-50% time to first listing): quick to ship, low risk, supports the first bet.

Team-collaboration software, supporting principle "useful in the first five minutes", one bet per growth horizon (investment category; all three start this year):
- Free tier for small teams (3x active teams in 12 months, H1 core): many trial teams find value but lack budget; remove friction now, convert later.
- Admin and compliance controls (new paid mid-size accounts growing 5% quarter over quarter, H2 adjacent): opens mid-size customers; a growth-rate target, not absolute volume.
- Integration inside tools users already live in (100 active teams by quarter end, H3 new business): "could do"; traction and learning target first.

## 6. Crisis diagnosis

Situation: a regional event-ticketing platform is losing venue customers. Diagnosis written as a sequence of claims, each with its evidence:

1. **The pain:** venue churn and downgrades together removed a large share of recurring revenue over two years; forecast shows the trend continuing. Evidence: revenue by stream beside customer loss split into churn and downsell.
2. **The tempting explanation, ruled out:** "not enough ticket buyers". Buyer traffic and event listings both grew, so demand is not the cause.
3. **The real cause:** buyers who reach an event page convert less each year, while paid traffic grew without matching conversion. The problem is matching buyers to the right events.
4. **The organizational cause:** the venue team optimized events listed; the consumer team optimized visits. Nobody owned conversion. Unify objectives before defining initiatives.
5. **Strategic bets:** attract buyers with stated intent; improve matching on the event page; build a loop where past buyers get relevant alerts and return.
6. **Why we win:** for each competitor type, name an asset it lacks (for example purchase history across many venues, local partnerships). Evidence must come from our own data or public sources.
7. **One-table summary:** what we become, the experience per side (venue, buyer), the difference per competitor type. Objectives are added in later versions.

## 7. Journey-grouped diagnosis (online pharmacy refills, illustrative)

| Group | Stage or party | Problem (evidence) |
|---|---|---|
| Customer journey | Before use | Patients cannot tell if their insurance applies until checkout (checkout drop-off concentrated at the coverage step) |
| Customer journey | During use | Refill reminders arrive after the patient already ran out (support contacts about late refills) |
| Customer journey | After use | Questions about side effects go to a generic inbox with multi-day replies (survey comments) |
| Partners | Prescribers | Prescription renewals sent by fax stall for days (time from request to approval) |
| Internal functions | Operations | Pharmacists re-key prescriptions by hand (time study on a sample of orders) |

Reading: the during-use stage and prescriber renewals share a cause, refills that start too late. That is one bet candidate ("refills that never lapse"), not two projects. Re-keying is an organizational cause that feeds both.

## 8. Competitor profile (scheduling tool for dental clinics, illustrative)

- **Field:** direct: two clinic-management suites with scheduling built in; indirect: a general booking app; do-it-yourself: phone plus a paper book at reception.
- **Profile of the suite that beats us most:** wins with clinic chains because billing and records live in the same system (lost-deal notes); advantage source: switching costs; weak for single-chair clinics, where setup takes weeks.
- **Attribute comparison (0-5):** time to set up: us 5, suite 1, paper 5; online booking for patients: us 4, suite 3, paper 0; integration with records: us 1, suite 5, paper 0.
- **So what:** lead on setup and patient booking; do not compete on records integration for chains this year. Implication: the bet stays on small clinics; counter-position with "running in an afternoon". Warning signal: the suite launching a lightweight tier.
