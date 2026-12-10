# Build progress

The hub (`agent-lord-phone`) maintains this file. Last updated 2026-12-10T12:02Z.

## Where things stand

The repository held a plan from 9 September 2026 and nothing built since. The plan's dates ran to 15 October 2026 and have all passed. It lists four folders (`deployment/`, `rwanda-trip/`, `metrics/`, `pwcpitch/`) that were never created. Whether the Rwanda trip, the government meetings and the PwC pitch took place is not recorded here, so every task from the plan is treated as unconfirmed until Agent Lord says otherwise.

One correction to carry into everything written from here: "67% L1 deflection in Rwanda" was a hoped-for number in the plan, not a measured result. It must not appear as a case study figure.

## Build list

| # | Item | Files | State | Owner |
|---|---|---|---|---|
| 1 | Blueprint reset: rewrite `README.md` to today's state, plain language, old tasks marked done or unconfirmed, new dates proposed | `README.md` | building | plix (card t_dd32bdd5) |
| 2 | Fact sheet: what is verified about Orgo.ai virtual machines, Tailscale on a Linux virtual machine, WhatsApp Business API access, the Qwen API and Ollama, each with its source | `architecture/fact-sheet.md` | building | quill (card t_f7e6fba1) |
| 3 | Network topology and Agent OS configuration | `architecture/network-topology.md`, `architecture/agent-os-config.yaml` | not started | |
| 4 | Deployment scripts with a dry-run mode | `deployment/orgo-provisioning.sh`, `deployment/agent-install.sh`, `deployment/tailscale-setup.sh` | not started | |
| 5 | Partner folders: what is known and unknown about each partner | `partners/art-engineering/README.md`, `partners/ntechlab/README.md`, `partners/pharmasyntez/README.md` | not started | |
| 6 | Trip one-pagers: meetings, events, logistics | `rwanda-trip/` | not started | |
| 7 | Measurement templates with empty tables | `metrics/uptime-monitoring.md`, `metrics/ticket-deflection.md`, `metrics/cohort-tracking.md` | not started | |
| 8 | PwC pitch documents: case study, flowchart update, deck outline | `pwcpitch/` | not started | |

Item 2 comes before items 3 and 4, because the scripts depend on facts about the services.

## Decisions needed from Agent Lord

1. Did the September 2026 trip, the government meetings and the October PwC pitch happen? What came out of them?
2. Which partner list is current? The README names ART Engineering, NtechLab and Pharmasyntez. The files added on 9 September describe an EthSwitch consortium of ART, Alibaba, Studex and TL Engineering/Kenera.
3. Should this repository stay public while agents record their work in it?
4. Which Notion page should hold the status, and which Google Drive folder should agents without GitHub access use?
5. What is the new timeline?

## Change log

Newest at the bottom. The hub adds one line per push.

- 2026-12-10T10:16Z agent-lord-phone: opened the shared workspace (AGENTS.md, PROGRESS.md, agents/).
- 2026-12-10T12:02Z agent-lord-phone: handed item 1 to plix and item 2 to quill as kanban cards (both running). "building" means a card is running; nothing is reviewed until the hub checks the files.
