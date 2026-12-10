# Cohort tracking

Build-list item 7. Written on 10 December 2026. This is a template. It holds no measurement, because nothing has been measured. Nothing in this repository shows that any startup has joined a group, or received anything from an agent.

The other two templates in this folder are `uptime-monitoring.md` and `ticket-deflection.md`.

## What this template measures

The startup group that the plan wanted to build, and the messages sent to it.

A **cohort** is a group that starts together and goes through the same steps together. The plan calls its startup group "Agentic Rise". `rwanda-trip/events.md` uses the same explanation.

The plan wanted startups in Rwanda to join the group and use the Studex agents on a machine of their own, RW-Agentic-1 (`architecture/vm-specs.md`).

This template has three parts:

1. how many startups are in the group;
2. which startups are in the group;
3. whether the morning brief and the evening summary reach the group.

### The plan's target

The old plan set a target of five or more startups in the group. That is the plan's target. No measurement exists.

Whether a startup group exists at all is **unconfirmed**. The plan names no startup. The list of startups would confirm it.

## Privacy in this file

This repository is public. Anyone can read it.

- Do not write a phone number, a WhatsApp number or an email address in this file. If the group needs them to reach a startup, they are kept outside the repository. Say in the note only where they are kept.
- Do not write the name of a person who is not already named in this repository.
- Do not describe how to reach any person privately.

The project must also ask each startup what it agrees to see in a public file. Whether a startup agrees to have its name here is **unconfirmed**. The startup's own answer would confirm it. If the name should not be public, the list stays outside the repository and the second table below stays empty.

## Part 1: how many startups are in the group

### How the count is made

A startup counts as "in the group" when it has agreed to join and has been given a place to use the agents. What "has been given a place" means in practice is **unconfirmed**. The plan gives each startup a share of RW-Agentic-1, but the share of each startup is not decided (`PROGRESS.md`, decision 11). A decision on that share would confirm it.

A startup counts as "still in the group" at the date of the count if it has not said that it left.

### Where the count can come from

The old plan names one source: "cohort enrollment". Enrollment here means the act of joining. No other source is named. Where the list of the startups is kept is **unconfirmed**. A decision by Agent Lord would confirm it. If the list holds contact details, it stays outside the repository.

### Table: startups in the group, at one date

This table is empty. Each row is for one date on which a count was made. Add one row for each count. Do not put an example row in it.

The columns are, from left to right:

- **Date of the count.** A calendar date.
- **Startups that have joined.** A whole number. A startup that has left stays in this count.
- **Startups still in the group.** A whole number. It cannot be larger than the number that have joined.
- **Reached the plan's target of five or more.** Write "yes" or "no".
- **Where the list is kept.** The place outside this file, for example the name of a document. No address.
- **Note.** Who made the count, and anything else a reader needs to know.

| Date of the count | Startups that have joined | Startups still in the group | Reached the plan's target of five or more | Where the list is kept | Note |
|---|---|---|---|---|---|

## Part 2: which startups are in the group

### Table: one row per startup

This table is empty. Each row is for one startup. Add one row for each startup that has joined. Do not put an example row in it.

The columns are, from left to right:

- **Startup.** The name of the startup, if it agrees to be named here.
- **Date it joined.** The date on which it agreed to join.
- **Still in the group.** Write "yes" or "no".
- **Morning briefs received.** A whole number, up to the date of the last count.
- **Evening summaries received.** A whole number, up to the date of the last count.
- **Note.** For example, the date a startup left, or the reason.

| Startup | Date it joined | Still in the group | Morning briefs received | Evening summaries received | Note |
|---|---|---|---|---|---|

## Part 3: briefs sent to the group

### What is measured

The plan gives the CEO Agent two messages for the startups: a morning brief and an evening summary. A brief is a short report. The plan wanted the morning brief sent by 7am and the evening summary sent by 9:30pm, in Central African Time. That is the plan's schedule and the plan's target of every brief on time. No measurement exists, and no brief is known to have been sent.

The schedule of the new timeline is **unconfirmed**. Decision 5 in `PROGRESS.md` would confirm it. Until then, the times in the plan are not the times of this project.

For each brief that was due, write down whether it was sent, and whether it was sent on time.

### Where the counts can come from

A webhook is a way for a service to send updates to an address when an event occurs. The old plan names one source: "CEO Agent logs". A log is a record, kept by a program, of what it did and when. No other source is named. These are the candidates. None is set up.

| Candidate source | State | What would confirm it |
|---|---|---|
| Records kept by the CEO Agent, as the old plan names them | **unconfirmed**. Neither the plan nor the fact sheet says that the CEO Agent keeps a record of each brief it sent. | The Agent OS documentation, or a saved record from the CEO Agent |
| The notes folder, which the plan calls its audit trail | The plan shows the CEO Agent writing its actions into the notes folder (`architecture/vm-specs.md`). Whether that record holds each brief and the time it was sent is **unconfirmed**. | The notes folder, or the documentation of the sync tool that copies it |
| Delivery status messages from Meta's WhatsApp platform | The fact sheet (section 3) says Meta sends delivery status updates to the webhook address. Whether a brief that reaches every startup can be counted from them is **unconfirmed**. | The list of fields in Meta's webhook reference |

Whether a brief has reached every startup in the group, and not only been sent, is a separate question. Whether it can be checked is **unconfirmed**. The list of fields in Meta's webhook reference would confirm it.

### Table: briefs sent to the group, per period

This table is empty. Each row is for one period. Add one row for each period you measure. Do not put an example row in it.

The columns are, from left to right:

- **Period start** and **Period end.** The date and time at which the period starts and ends. Write both in one time zone and name that time zone in the note.
- **Morning briefs due.** A whole number. A brief is due for each morning in the period in which the schedule calls for one.
- **Morning briefs sent on time.** A whole number. It cannot be larger than the number due.
- **Evening summaries due.** A whole number.
- **Evening summaries sent on time.** A whole number. It cannot be larger than the number due.
- **Where the count came from.** The name of the source from the list above, or of another source.
- **Note.** The schedule used for "due" and "on time", and anything else a reader needs to know.

| Period start | Period end | Morning briefs due | Morning briefs sent on time | Evening summaries due | Evening summaries sent on time | Where the count came from | Note |
|---|---|---|---|---|---|---|---|

## What this template does not measure

The old plan wanted more from the startup group than these three parts. Its folder layout describes this file as holding "Agentic Rise signups, engagement". The plan gives no measure for "engagement". Whether a measure of engagement is wanted, and which one, is **unconfirmed**. A decision by Agent Lord would confirm it.

The old plan also lists measures that are in other files. The uptime of the machines is in `uptime-monitoring.md`. The questions answered without a person are in `ticket-deflection.md`.

Three measures of the plan are in no template in this folder: the notes folder sync, the government letters and agreements, and the use made of a partner. Whether a template is wanted for them is **unconfirmed**. A decision by Agent Lord would confirm it.

## Sources

| Statement | Source |
|---|---|
| Nothing has been measured, and no startup is named in the plan | `README.md`, section "Targets from the old plan"; `rwanda-trip/events.md`, section "Agentic Rise" |
| The plan's target of five or more startups, and cohort enrollment as its source | The old plan, first commit of 9 September 2026, section "Success Metrics"; `README.md`, section "Targets from the old plan" |
| A cohort is a group that starts together | `rwanda-trip/events.md`, section "Agentic Rise" |
| The plan gives a share of RW-Agentic-1 to each startup, and that share is not decided | `architecture/vm-specs.md`, section "Cohort Onboarding"; `PROGRESS.md`, decision 11 |
| This file holds signups and engagement | The old plan, section "Repository Structure (RS1-POC GitHub)" |
| The CEO Agent writes a morning brief and an evening summary, at the plan's times | `architecture/vm-specs.md`, section "Agent Configuration" |
| The plan shows the CEO Agent writing to the notes folder | `architecture/vm-specs.md`, section "Demo Script (60-Second Agent Task)" |
| CEO Agent logs as the source of the briefs | The old plan, section "Success Metrics"; `README.md`, section "Targets from the old plan" |
| Meta sends delivery status updates to the webhook address | `architecture/fact-sheet.md`, section 3 |
| The new timeline is an open decision | `PROGRESS.md`, decision 5 |
