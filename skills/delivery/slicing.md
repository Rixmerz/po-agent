# Slicing techniques

Read when a story or epic is too big, or when a first release must be cut from a larger idea. A good slice is usable end to end by some real user, ships in one or two weeks, and tests something.

## Axes

| Axis | Slice by | Example (illustrative) |
|---|---|---|
| Workflow stage | Create before edit, edit before delete, view before export | Library e-book lending: borrow first; renewals and holds later |
| Happy path first | Main flow, then errors and edge cases | Invoice payment by card only; failed-payment retries next |
| Segment or user type | One persona, one plan tier, a percentage of users, two pilot business accounts | Scheduling app: single-technician firms before multi-crew dispatch |
| Geography or language | One market, one currency, one locale | Insurance quote flow in one region with its own rules |
| Options and parameters | One option, fixed values, defaults instead of settings | Course platform: one video speed; captions in one language |
| Platform | One platform first, the one with most of the target users | Web before mobile apps |
| Data source | Manual or imported data before live integration | Upload a spreadsheet before connecting the accounting system |
| Manual behind the scenes | Do by hand what will later be automated (concierge) | Staff approve claims manually for the first 50 users |
| Performance | Works for small volumes first, optimize later | Reports for accounts under 1,000 invoices |
| Spike | Time-boxed investigation that answers one question | Two days to confirm the payment provider supports partial refunds |

## Story map method

1. List user activities left to right in journey order (discover, sign up, set up, use, pay, get help).
2. Under each, list the user tasks top to bottom by necessity.
3. Draw a line: above it, the minimum set of tasks per activity that lets one user complete the journey. That is release 1.
4. Draw a second line for release 2. Treat it as a plan to revise after release 1 results.
5. Check each release against the hypothesis: does this set let us learn whether the outcome moves?

## Splitting a story that is too big

Ask in order; stop at the first that works:
1. Does it contain "and" or "or"? Split on it.
2. Does it cover several personas? One story each.
3. Does it have several acceptance scenarios that could ship alone? One story per scenario group.
4. Can the happy path ship before the errors?
5. Can a simpler version (fixed values, manual step, one platform) ship first?
6. Is the unknown technical? Split off a spike with a time box and the question it answers.

## Worked example (illustrative)

Goal: a field-service scheduling app wants to raise "jobs completed on the scheduled day" from 78% to 85% this quarter. Discovery showed technicians miss jobs when customers are not home.

| Iteration | Slice | Hypothesis and threshold | Result | Learning |
|---|---|---|---|---|
| 1 | Text reminder the evening before, fixed wording, one region, opt-out only | Missed visits fall by at least 20% in the region within 2 weeks | Down 26% | Reminders work; many replies asked to reschedule |
| 2 | Reply "R" to get a reschedule link; dispatcher confirms by hand | 30% of would-be misses reschedule instead | 22% | Manual confirmation slows dispatchers |
| 3 | Self-service rescheduling into open slots, all regions | Jobs completed on day reaches 85% | 84%, still rising | Iterate on slot availability next |

Each row was a full release to real users. Release 3 was not planned in detail until release 2 data arrived.
