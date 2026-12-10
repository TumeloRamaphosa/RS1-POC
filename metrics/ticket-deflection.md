# Ticket deflection

Build-list item 7. Written on 10 December 2026. This is a template. It holds no measurement, because nothing has been measured. Nothing in this repository shows that any question has been sent to an agent, or answered by one.

The other two templates in this folder are `uptime-monitoring.md` and `cohort-tracking.md`.

## What this template measures

The share of first-level questions that the Support Agent answers without a person.

Three words in that sentence need an explanation:

- **Ticket.** A question or a problem that a user sends to a help desk. In this project a user sends it over WhatsApp.
- **L1, or first level.** L1 is short for "level one". A first-level question is one that a help desk receives before an engineer looks at it. Examples in the plan are questions that many people ask, and questions about a set of instructions for a known problem.
- **Deflection.** A question is "deflected" when the agent answers it and a person does not have to. The deflection rate is the share of all first-level questions that were deflected.

The plan gives this work to the Support Agent (`architecture/vm-specs.md`). "Support Agent" is the name of one of the five agents in the plan.

### The plan's target

The old plan set a target of 60% to 70% of first-level questions deflected. That is the plan's target. No measurement exists.

The old plan also used the sentence "67% L1 deflection in Rwanda" as the result it hoped to show to PwC Middle East. That number was a hope. It was never measured. Do not write it in the table in this file, or use it as a result anywhere else.

## How the deflection rate is worked out

Write down, for one period:

- the number of first-level questions received;
- the number of those questions that the Support Agent answered without a person.

The deflection rate is: the questions answered without a person, divided by all the first-level questions received, multiplied by 100.

## Rules for counting

These rules must be fixed before the first row is filled in. None is fixed yet.

- **What counts as a first-level question.** Not every message is a question. A greeting is not. Whether several messages from one user about one problem count as one question is also open. The rule is **unconfirmed**. A decision by Agent Lord would confirm it.
- **What counts as answered without a person.** The simplest rule is that the agent sent an answer and no person wrote to the user about that question. Whether that is the rule of this project is **unconfirmed**. A decision by Agent Lord would confirm it.
- **How long to wait before a question counts as answered.** A user may write again if the first answer did not help. After how much time an answer counts as final is **unconfirmed**. A decision by Agent Lord would confirm it.
- **Whether questions sent during a test count.** The plan wanted a test in which a first-level question was simulated. A simulated question is not a question from a user. Whether test questions are left out of the table, or put in a separate row, is **unconfirmed**. A decision by Agent Lord would confirm it.
- **Which questions are first-level and which are not.** The plan gives the Support Agent the answering of questions that many people ask, and of questions about a set of instructions for a known problem (`architecture/vm-specs.md`). Whether a harder question, sent on to an engineer, is counted as received is **unconfirmed**. A decision by Agent Lord would confirm it.

## Where the counts can come from

The old plan names one source: "Support Agent analytics". Analytics are records of what happened, kept so that they can be counted. No other source is named. These are the candidates. None is set up.

| Candidate source | State | What would confirm it |
|---|---|---|
| Records kept by the Support Agent, as the old plan names them | **unconfirmed**. Neither the plan nor the fact sheet says that the Support Agent keeps a record of each question. | The Agent OS documentation, or a saved record from the Support Agent |
| The notes folder, which the plan calls its audit trail | The plan describes the notes folder as its "audit trail". An audit trail is a record of what was done, kept so that it can be checked later. Whether it holds each question and its answer is **unconfirmed**. | The notes folder, or the documentation of the sync tool that copies it |
| Incoming messages saved by the project | The fact sheet (section 3) says Meta offers no way to fetch past webhook data, so incoming messages have to be stored as they arrive. Whether the project stores them is **unconfirmed**. | A saved record on a machine |

Whichever source is used, its name goes in the column "Where the count came from".

Do not copy the text of a user's question into this file. A question may hold personal details.

## What is not fixed yet

- **The dates of the first measurement period.** They are **unconfirmed**. Decision 5 in `PROGRESS.md` (the new timeline) would confirm them.
- **How often the table is updated.** This is **unconfirmed**. Decision 5 in `PROGRESS.md` would confirm it.
- **Whether the results for each place where the Support Agent runs are kept apart.** The plan puts a Support Agent on more than one machine (`architecture/vm-specs.md`). Whether their counts are added together or kept apart is **unconfirmed**. A decision by Agent Lord would confirm it.

## Table: questions answered without a person, per period

This table is empty. Each row is for one period. Add one row for each period you measure. Do not put an example row in it.

The columns are, from left to right:

- **Period start** and **Period end.** The date and time at which the period starts and ends. Write both in one time zone and name that time zone in the note.
- **Machines.** The names of the machines whose Support Agents are counted in the row.
- **First-level questions received.** A whole number.
- **Answered without a person.** A whole number. It cannot be larger than the number received.
- **Deflection rate.** A percentage, written as a number followed by `%`.
- **Within the plan's target of 60% to 70%.** Write "yes" or "no".
- **Where the count came from.** The name of the source from the list above, or of another source.
- **Note.** The counting rules used, whether test questions are in the row, and anything else a reader needs to know.

Round every row the same way, and write how you rounded in the note.

| Period start | Period end | Machines | First-level questions received | Answered without a person | Deflection rate | Within the plan's target of 60% to 70% | Where the count came from | Note |
|---|---|---|---|---|---|---|---|---|

## What this template does not measure

The old plan lists more measures under "Success Metrics". The uptime of the machines and the response time on WhatsApp are in `uptime-monitoring.md`. The startups in the group and the sending of the briefs are in `cohort-tracking.md`.

Three measures of the plan are in no template in this folder: the notes folder sync, the government letters and agreements, and the use made of a partner. Whether a template is wanted for them is **unconfirmed**. A decision by Agent Lord would confirm it.

## Sources

| Statement | Source |
|---|---|
| Nothing has been measured | `README.md`, section "Targets from the old plan"; `PROGRESS.md`, item 7 |
| The plan's target of 60% to 70%, and Support Agent analytics as its source | The old plan, first commit of 9 September 2026, section "Success Metrics"; `README.md`, section "Targets from the old plan" |
| "67% L1 deflection in Rwanda" was a hope, not a measured result | `PROGRESS.md`, section "Where things stand"; `README.md`, section "Goals" |
| The meaning of first-level questions | `README.md`, section "Goals" |
| The work of the Support Agent: first-level questions, questions many people ask, and questions about a set of instructions | `architecture/vm-specs.md`, section "Agent Configuration" |
| The plan describes the notes folder as its audit trail | The old plan, section "Architecture Overview" |
| A Support Agent on more than one machine | `architecture/vm-specs.md` |
| The test with a simulated first-level question | The old plan, section "Dry-Run Testing" (Week 3); `README.md`, section "Phase 1: preparation before the trip" |
| Meta offers no way to fetch past webhook data | `architecture/fact-sheet.md`, section 3 |
| The new timeline is an open decision | `PROGRESS.md`, decision 5 |
