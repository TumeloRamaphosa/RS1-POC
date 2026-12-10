# Logistics of the trip in the old plan

Logistics are the practical parts of a trip: when it happens, who goes, how they travel, what they carry and what it costs.

The old plan says very little about these parts. It gives a date range and three cost estimates. It names no flight, no place to stay, no route and no venue.

**Whether the trip took place is not known.** The repository holds no booking, no travel record, no expense record and no receipt.

## Dates

The plan gives the trip the date range 4 to 11 September 2026. All of these dates have passed.

- The day-by-day plan covers five days only, from 5 to 9 September 2026.
- The plan lists nothing for 4, 10 or 11 September. It does not say which day was for travel.
- The plan does not say when anyone would arrive in Rwanda or leave.

**When anyone travelled: unconfirmed.** A travel record from Studex Group would confirm it.

### The weekday names in the plan do not match the calendar

The old plan prints a weekday name next to each day of the trip. On the calendar, each date falls one weekday later. For example, the plan calls 5 September 2026 a Friday, and that date is a Saturday.

| Date | Weekday the plan prints | Weekday in the calendar |
|---|---|---|
| 5 September 2026 | Friday | Saturday |
| 6 September 2026 | Saturday | Sunday |
| 7 September 2026 | Sunday | Monday |
| 8 September 2026 | Monday | Tuesday |
| 9 September 2026 | Tuesday | Wednesday |

The calendar column comes from the `date` command on the machine that wrote this page, on 10 December 2026. The plan itself gives no reason for the difference. These pages keep the dates and leave out the plan's weekday names.

### The plan gives two date ranges for the same work

The plan puts the setup of the demonstration machine in the week of 15 to 22 August 2026. Its "Next Steps" table puts the same setup on dates from 9 to 13 September 2026. Those dates fall during and after the five trip days, and the demonstrations were planned for those days.

The plan does not say which of the two ranges was meant. Whether the machine was ready before the first meeting is **unconfirmed**. A record of the machine with its creation date would confirm it.

## Who would travel

The plan does not say who would go to Rwanda.

- It names Tumelo as the owner of most tasks.
- It names Chris Perelta of SVHQ as the person to meet on day 1. It does not say where he would be.
- It names Natalia as the owner of three partner tasks. It does not link her to the trip.
- `architecture/vm-specs.md` describes a machine for a "Rwandan on-ground agent". It does not name that person.

**Who travelled: unconfirmed.** A travel record would confirm it. A list of who attended each meeting would confirm it too.

## Travel and stay

| Question | Answer |
|---|---|
| Which flights? | unconfirmed. The plan names no flight and no airline. |
| Travel from where? | unconfirmed. The plan describes a network link between Rwanda and "Studex SA", and nothing more about the route. The main `README.md` reads "SA" as South Africa. |
| Where would anyone stay? | unconfirmed. The plan names no hotel or other place to stay. |
| How would people move around? | unconfirmed. The plan lists transport only as part of a cost estimate. |
| Where would the team work from? | unconfirmed. |

The plan says nothing about visas, insurance or vaccinations.

## Equipment

The plan wanted the demonstrations to run on the demonstration machine, RW-Template. The plan's backup plans touch the equipment in three ways:

| If this went wrong | The plan's backup |
|---|---|
| The virtual machine was not ready in time | Use a local MacBook computer and a Tailscale relay. |
| The internet in Rwanda was weak | Download the demonstrations beforehand so they run offline, and record the video briefs locally. |
| WhatsApp approval was slow | Use a personal WhatsApp account and pass messages to the agents by hand. |

`architecture/vm-specs.md` lists the setup steps for the machines before the trip. None of its checkboxes is ticked. A ticked box would not prove the step was done, and an unticked box does not prove it was not. Whether any equipment was prepared or taken is **unconfirmed**.

## Costs

These are estimates from the old plan. They are not prices paid.

| Item | Estimate in the plan | What the plan says it covers |
|---|---|---|
| Trip | $2,000 to $3,000 | Flights, a place to stay, transport and events |
| Pitch night venue | $300 | A venue, at "KIC or CMU Africa" |
| Contingency | $500 | Small unexpected costs |

A contingency is money set aside for costs that no one can predict.

The plan prints a total of $2,850 for setup and the first month. It does not show the sum. The total matches only if the trip is counted at its lowest estimate and the venue is left out: $2,000 + $350 monthly cost + $500 contingency = $2,850. With the venue added, the low total is $3,150. At the highest trip estimate, it is $4,150.

`architecture/vm-specs.md` adds that the first month of machine hosting would be "covered by trip budget ($2,000-3,000)".

| Question | Answer |
|---|---|
| What did the trip cost? | unconfirmed. The repository holds no receipt and no expense record. |
| Was the venue money spent? | unconfirmed. |
| Did monthly billing start on 1 October 2026? | unconfirmed. The plan wanted it to. A bill or an invoice would confirm it. |

## The checklist before the trip

The plan's "Next Steps" table lists a "Final pre-trip checklist review" for 18 September 2026. That date is after the last day of the trip, 11 September 2026.

**Outcome: unconfirmed.** The completed checklist would confirm it.

## What these pages do not say

- They set no dates and suggest none. The new timeline is decision 5 in `PROGRESS.md`.
- Nobody has checked that the plan's dates fit travel to Rwanda. These pages do not say that they do.

## Sources

| Statement | Source |
|---|---|
| The date range of the trip and the five trip days | The old plan, section "Phase 2: Rwanda Deployment". |
| The weekday names printed in the plan | The old plan, the same section. |
| The weekdays in the calendar | The `date` command on the writing machine, 10 December 2026. |
| The two date ranges for setup work | The old plan, sections "Phase 1" and "Next Steps". |
| The people the plan names | The old plan, sections "Phase 1", "Phase 2", "Phase 3" and "Next Steps". |
| The on-ground agent | `architecture/vm-specs.md`, section "VM Tier 4: RW-Business-Ghost". |
| The backup plans | The old plan, section "Risk Mitigation". |
| The cost estimates | The old plan, section "Budget". |
| The sums of the estimates | Arithmetic done on the plan's estimates, on 10 December 2026. |
| The first month of hosting paid from the trip budget | `architecture/vm-specs.md`, note under the monthly cost table. |
| Unticked checkboxes | `architecture/vm-specs.md`, section "Provisioning Checklist". |
| What would confirm each item | The main `README.md`, sections "Phase 1" and "Phase 2". |
| Open decisions 1 and 5 | `PROGRESS.md`. |
