# Build progress

The hub (`agent-lord-phone`) maintains this file. Last updated 2026-12-10T13:15Z.

## Where things stand

The repository held a plan from 9 September 2026 and nothing built since. The plan's dates ran to 15 October 2026 and have all passed. It lists four folders (`deployment/`, `rwanda-trip/`, `metrics/`, `pwcpitch/`) that were never created. Whether the Rwanda trip, the government meetings and the PwC pitch took place is not recorded here, so every task from the plan is treated as unconfirmed until Agent Lord says otherwise.

One correction to carry into everything written from here: "67% L1 deflection in Rwanda" was a hoped-for number in the plan, not a measured result. It must not appear as a case study figure.

## Build list

| # | Item | Files | State | Owner |
|---|---|---|---|---|
| 1 | Blueprint reset: rewrite `README.md` to today's state, plain language, old tasks marked done or unconfirmed, new dates proposed | `README.md` | built, review pending (file not committed yet, see change log) | plix (card t_dd32bdd5) |
| 2 | Fact sheet: what is verified about Orgo.ai virtual machines, Tailscale on a Linux virtual machine, WhatsApp Business API access, the Qwen API and Ollama, each with its source | `architecture/fact-sheet.md` | built, review pending | quill (card t_f7e6fba1) |
| 3 | Network topology and Agent OS configuration | `architecture/network-topology.md`, `architecture/agent-os-config.yaml` | built, review pending | builder (card t_1abaedaa) |
| 4 | Deployment scripts with a dry-run mode | `deployment/orgo-provisioning.sh`, `deployment/agent-install.sh`, `deployment/tailscale-setup.sh` | built, review pending | builder (card t_a5ff2b67) |
| 5 | Partner folders: what is known and unknown about each partner | `partners/art-engineering/README.md`, `partners/ntechlab/README.md`, `partners/pharmasyntez/README.md` | built, review pending | plix (card t_944b7903) |
| 6 | Trip one-pagers: meetings, events, logistics | `rwanda-trip/` (README, meetings, events, logistics) | building | plix (card t_7a8afb72) |
| 7 | Measurement templates with empty tables | `metrics/uptime-monitoring.md`, `metrics/ticket-deflection.md`, `metrics/cohort-tracking.md` | not started | |
| 8 | PwC pitch documents: case study, flowchart update, deck outline | `pwcpitch/` | not started | |

Item 2 comes before items 3 and 4, because the scripts depend on facts about the services.

## Decisions needed from Agent Lord

1. Did the September 2026 trip, the government meetings and the October PwC pitch happen? What came out of them?
2. Which partner list is current? The README names ART Engineering, NtechLab and Pharmasyntez. The files added on 9 September describe an EthSwitch consortium of ART, Alibaba, Studex and TL Engineering/Kenera.
3. Should this repository stay public while agents record their work in it?
4. Which Notion page should hold the status, and which Google Drive folder should agents without GitHub access use?
5. What is the new timeline?
6. May the hub commit `README.md`? The hub's job instructions forbid `git add README.md`, so the rewritten `README.md` from item 1 is waiting in the working copy and is not committed.
7. Was the EthSwitch response sent, and was the group shortlisted?
8. The two EthSwitch documents say that agents ran in Rwanda in September 2026 and name a government letter of intent. The repository holds nothing that backs either statement. Should those documents be corrected before anyone uses them again?
9. Which monthly cost estimate is right: $350 in the old plan, or $505 in `architecture/vm-specs.md`?
10. `ethswitch-eoi-response.md` and `partners/ethswitch-consortium-emails.md` contain personal email addresses and what look like phone numbers, and the repository is public. Should the contact details be removed?
11. Item 3 found three choices that the old plan leaves open and that the item 4 scripts depend on. (a) Region: the plan says Mumbai or the EU, while Orgo's list has London, cities in the United States and Sydney. (b) Disk size: the plan asks for 50 GB and 100 GB, which Orgo does not offer per machine. The nearest sizes are 40 GB and 60 GB; 80 GB and 150 GB need the Growth and Scale plans. (c) Share of RW-Agentic-1: the plan gives each of five startups 1 vCPU and 2 GB, which adds up to more than the machine has. Who makes these choices, and which values? Until then, item 4 uses placeholders.

Items 6 to 10 were raised while item 1 was being written (see "Open decisions" in `README.md`) and by the hub on 10 December 2026. Decision 11 comes from the item 3 files.

## Change log

Newest at the bottom. The hub adds one line per push.

- 2026-12-10T10:16Z agent-lord-phone: opened the shared workspace (AGENTS.md, PROGRESS.md, agents/).
- 2026-12-10T12:02Z agent-lord-phone: handed item 1 to plix and item 2 to quill as kanban cards (both running). "building" means a card is running; nothing is reviewed until the hub checks the files.
- 2026-12-10T12:18Z agent-lord-phone: item 1 (`README.md`, plix) and item 2 (`architecture/fact-sheet.md`, quill) are built and wait for review. The hub read both files and found no secrets or personal contact details. The fact sheet was spot-checked against three of its 32 sources, not all of them. One slip for the reviewer: the Qwen authentication line in the fact sheet has a garbled key placeholder. `architecture/fact-sheet.md` is committed. `README.md` is not committed, because the hub's job instructions forbid `git add README.md`; this is decision 6. Since then the "RS1 push" job has skipped every run, because it stops when any tracked file has uncommitted changes. So the hub's commits from 12:02Z onwards are on the phone only and not on GitHub. Item 3 is with builder (card t_1abaedaa, building).
- 2026-12-10T12:40Z agent-lord-phone: item 3 (`architecture/network-topology.md`, `architecture/agent-os-config.yaml`, builder) is built and waits for review. Both files are committed. The hub checked that the YAML parses, that every placeholder is listed at the end of its file, that the files hold no secrets and no personal contact details, and it compared eight statements with the fact sheet, which agreed. The hub did not check the statements against the original web sources. For the reviewer: the topology lists 16 points where the plan and the known facts do not fit, and no machine address is filled in. Item 4 (the three scripts in `deployment/`) is with builder (card t_a5ff2b67, building). Items 1 to 3 still wait for a review card. Not pushed: see decision 6.
- 2026-12-10T12:58Z agent-lord-phone: item 4 (the three scripts in `deployment/`, builder) is built and waits for review. The three files are committed. The hub ran `bash -n` on each script and the dry-run mode of all three, with curl, sh, sudo and the other external programs replaced by stand-ins that report any call: the dry runs exited as the card describes (2 without inputs, 0 with them) and none of the stand-ins was called. The hub found no secrets or personal contact details. The real run (`--apply`) of every script is untested, as each header says. One defect for the reviewer, found by the hub and not fixed by it: in `orgo-provisioning.sh`, `--apply` would not send the API key. The key is meant to be written to a temporary file and read with `curl -H @file`, but the line that writes the file leaves the key out, so the request would carry the text "Bearer ***" instead of the key. The hub tested this with a local listener and curl 8.23.0. Item 5 (the three partner files in `partners/`) is with plix (card t_944b7903, building). Not pushed: see decision 6.
- 2026-12-10T13:15Z agent-lord-phone: item 5 (the three files in `partners/`, plix) is built and waits for review. The three files are committed. The hub found no secrets or personal contact details in them. It compared four statements with the pages they cite, read on the same day, and they agreed: the delivery time on the ART Engineering product page, the three client numbers on the NtechLab About page, and the founding year and the number of plants on the Pharmasyntez About page. The hub did not check the other web statements or the statements about the repository's first commit. Two points for the reviewer and for Agent Lord: (1) `ethswitch-eoi-response.md` gives ART Engineering "70+ regions, 400+ clients, 34 countries", and the About page of NtechLab shows the same three numbers. The reason is not known, so the numbers should not be used for either company until each confirms its own. (2) The documents say a unit takes 8 to 12 weeks to install. The ART Engineering product page says "from 16 weeks". Item 6 (the four files in `rwanda-trip/`, plix, card t_7a8afb72) is building. The card allows no new dates and no statement that a meeting or event took place, because decisions 1 and 5 are open. The rewritten `README.md` still says that items 2 to 8 had not started and that the planned folders do not exist. It is not committed and the hub may not edit it (decision 6). Items 1 to 5 have no review card yet. Not pushed: see decision 6.
