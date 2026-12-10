# Uptime and response time

Build-list item 7. Written on 10 December 2026. This is a template. It holds no measurement, because nothing has been measured. Nothing in this repository shows that any machine has been created, or that any message has been sent or received.

The other two templates in this folder are `ticket-deflection.md` and `cohort-tracking.md`.

## What this template measures

1. **Uptime of each machine.** "Uptime" is the share of time during which a machine is switched on and can be reached.
2. **Response time on WhatsApp.** This is the time between a user's message reaching the machine and the reply leaving it.

A "machine" is one of the virtual computers the plan wanted to create. A virtual machine is a computer that runs on another company's hardware. The plan names four: RW-Template, RW-Arcade-1, RW-Agentic-1 and RW-Business-Ghost (`architecture/vm-specs.md`). `architecture/network-topology.md` calls the fourth one RW-Business-Guest. The plan says the machines run on Orgo.ai or on a local server (`README.md`), and it does not say which one each machine uses.

## Uptime

### The plan's target

The old plan set a target of 99.5% or more uptime. That is the plan's target. No measurement exists.

The target is a goal of this project. It is not a promise from Orgo.ai. `architecture/fact-sheet.md` (section 1) found no service-level promise from Orgo in the pages it read and marks it **unconfirmed**. An Orgo service-level page or a contract would confirm whether Orgo promises a level.

### What "up" means

A machine counts as "up" only if it is switched on and a person or a program can reach it. A machine counts as "down" when it is not.

Before the first row is filled in, two rules must be written in the note for that row:

- **What check shows that a machine is up.** For example, the check could ask the machine to answer. The check is **unconfirmed**. A decision by Agent Lord on the check, or the Agent OS documentation, would confirm it.
- **How a stop that was planned counts.** A person may switch a machine off on purpose. Whether that time counts as down time is **unconfirmed**. A decision by Agent Lord would confirm it.

Whether the uptime of the software on a machine (the WhatsApp gateway, the agents) is measured separately from the machine is also **unconfirmed**. The old plan sets an uptime target for the machines. Software uptime is a separate measure. A decision on the matter would confirm it.

### How the uptime is worked out

Write down, for one machine and one period:

- the length of the period, in minutes;
- the number of minutes in that period when the machine was down.

The uptime percentage is: the minutes the machine was up, divided by all the minutes in the period, multiplied by 100. The minutes up are the length of the period minus the minutes down.

### Where the readings can come from

An API is an interface a program uses to request information from a service. The old plan names one source: "Orgo.ai monitoring". No other source is named. These are the candidates. None is set up.

| Candidate source | State | What would confirm it |
|---|---|---|
| Monitoring by Orgo.ai, as the old plan names it | **unconfirmed**. The fact sheet (section 1) does not describe an uptime monitor or an uptime history in the Orgo pages it read. | A page in Orgo's documentation that describes it, or the Orgo dashboard |
| The status of a machine from the Orgo API | The fact sheet (section 1) records that the API returns the status of a machine through `GET /api/computers/{id}`. What the status shows when a machine is stopped, or cannot be reached, is **unconfirmed**. | The status read for a machine that was stopped on purpose |
| A check made from outside the machine | **unconfirmed**. Neither the plan nor the fact sheet describes such a check. | A decision on the check, and which program makes it |

Whichever source is used, its name goes in the column "Where the reading came from".

### What is not fixed yet

- **The dates of the first measurement period.** They are **unconfirmed**. Decision 5 in `PROGRESS.md` (the new timeline) would confirm them.
- **How often a check is made.** This is **unconfirmed**. A decision by Agent Lord would confirm it.
- **How often the table is updated.** This is **unconfirmed**. Decision 5 in `PROGRESS.md` would confirm it.

### Table: uptime per machine and period

This table is empty. Each row is for one machine and one period. Add one row for each period you measure. Do not put an example row in it.

The columns are, from left to right:

- **Machine.** The machine's name.
- **Period start** and **Period end.** The date and time at which the period starts and ends. Write both in one time zone and name that time zone in the note.
- **Minutes in the period.** A whole number of minutes.
- **Minutes down.** A whole number of minutes.
- **Uptime.** A percentage, written as a number followed by `%`.
- **Reached the plan's target of 99.5%.** Write "yes" or "no".
- **Where the reading came from.** The name of the source from the list above, or of another source.
- **Note.** The two rules from "What 'up' means", and anything else a reader needs to know.

Round every row the same way, and write how you rounded in the note.

| Machine | Period start | Period end | Minutes in the period | Minutes down | Uptime | Reached the plan's target of 99.5% | Where the reading came from | Note |
|---|---|---|---|---|---|---|---|---|

## Response time on WhatsApp

### What is measured

The plan wanted people to reach the agents over WhatsApp. A "gateway" is the program on a machine that receives messages from WhatsApp and sends replies back. The plan puts a WhatsApp gateway on each of the four machines (`architecture/vm-specs.md`).

The response time of one message is the time between two moments:

1. the moment the user's message reaches the gateway on the machine;
2. the moment the reply leaves the gateway.

The plan's target was under 5 seconds. That is the plan's target. No measurement exists.

### Where the readings can come from

The old plan names one source: "gateway logs". A log is a record, kept by a program, of what it did and when. A webhook is a way for a service to send updates to an address when an event occurs. No other source is named. These are the candidates. None is set up.

| Candidate source | State | What would confirm it |
|---|---|---|
| Records kept by the WhatsApp gateway, as the old plan names them | **unconfirmed**. Neither the plan nor the fact sheet says that the gateway keeps a record with the time of each message. | The Agent OS documentation, or a saved record from a gateway |
| Records sent by Meta's WhatsApp platform | The fact sheet (section 3) says Meta sends delivery status updates to the webhook address. Whether they hold the two moments above, for each message, is **unconfirmed**. | The list of fields in Meta's webhook reference |
| Incoming messages saved by the project | The fact sheet (section 3) says Meta offers no way to fetch past webhook data, so incoming messages have to be stored as they arrive. Whether the project stores them is **unconfirmed**. | A saved record on a machine |

### What is not fixed yet

- **The dates of the first measurement period.** They are **unconfirmed**. Decision 5 in `PROGRESS.md` would confirm them.
- **Which messages count.** Messages sent during a test, such as the plan's test with 50 messages at once, are not messages from users. Whether test messages are left out of the table, or put in a separate row, is **unconfirmed**. A decision by Agent Lord would confirm it.
- **How often the table is updated.** This is **unconfirmed**. Decision 5 in `PROGRESS.md` would confirm it.

### Table: response time per machine and period

This table is empty. Each row is for the gateway of one machine and one period. Add one row for each period you measure. Do not put an example row in it.

The columns are, from left to right:

- **Machine.** The name of the machine whose gateway is measured.
- **Period start** and **Period end.** The date and time at which the period starts and ends. Write both in one time zone and name that time zone in the note.
- **Messages measured.** A whole number of messages for which both moments are known.
- **Replies within 5 seconds.** The share of those messages, written as a number followed by `%`.
- **Longest response time.** In seconds. Write the smallest unit you use in the note, for example whole seconds.
- **Where the reading came from.** The name of the source from the list above, or of another source.
- **Note.** Say here whether the messages were sent by users or during a test.

| Machine | Period start | Period end | Messages measured | Replies within 5 seconds | Longest response time | Where the reading came from | Note |
|---|---|---|---|---|---|---|---|

## What this template does not measure

The old plan lists more measures under "Success Metrics". Some are in the other two templates: the questions answered without a human are in `ticket-deflection.md`, and the startups in the group are in `cohort-tracking.md`. The template for tracking whether the morning brief and evening summary were sent is also in `cohort-tracking.md`.

Three measures of the plan are in no template in this folder: the notes folder sync, the government letters and agreements, and the use made of a partner. Whether a template is wanted for them is **unconfirmed**. A decision by Agent Lord would confirm it.

## Sources

| Statement | Source |
|---|---|
| Nothing has been measured | `README.md`, section "Targets from the old plan"; `PROGRESS.md`, item 7 |
| The plan's target of 99.5% or more uptime, and Orgo.ai monitoring as its source | The old plan, first commit of 9 September 2026, section "Success Metrics"; `README.md`, section "Targets from the old plan" |
| No promise of an uptime level from Orgo is confirmed | `architecture/fact-sheet.md`, section 1, under "Not confirmed" |
| The API of Orgo returns the status of a machine | `architecture/fact-sheet.md`, section 1, under "How a machine is created" |
| The plan's target of under 5 seconds, and gateway logs as its source | The old plan, section "Success Metrics"; `README.md`, section "Targets from the old plan" |
| The test with 50 messages at once | The old plan, section "Dry-Run Testing" (Week 3); `architecture/vm-specs.md`, section "Dry-Run Testing" |
| The names of the four machines, and a WhatsApp gateway on each | `architecture/vm-specs.md` |
| The other name of the fourth machine | `architecture/network-topology.md`, section "The parts" |
| The machines run on Orgo.ai or on a local server | `README.md`, section "The planned stack" |
| Meta sends delivery status updates, retries failed deliveries and offers no way to fetch past webhook data | `architecture/fact-sheet.md`, section 3 |
| The new timeline is an open decision | `PROGRESS.md`, decision 5 |
