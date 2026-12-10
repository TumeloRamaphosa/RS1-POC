# Network topology for RS1-POC

Build-list item 3. Written on 10 December 2026. The settings that go with this file are in `architecture/agent-os-config.yaml`.

## Status

This is a planned design. Nothing in this repository shows that any machine, network link or Agent OS setting has been set up, run or tested.

The design comes from three files:

- `architecture/vm-specs.md` names the four machines, their software and the port 42069.
- `architecture/fact-sheet.md` (build-list item 2) says what is known about each service. A number in square brackets, such as [9], is a source in that file.
- `README.md` describes the planned stack.

Anything that none of these files states is marked **unconfirmed**, with what would confirm it. Values that are needed but not known are placeholders in double angle brackets, such as `<<TAILNET_NAME>>`. The last section lists them all.

## The parts

| Part | Where it runs in this design | What it does | Source |
|---|---|---|---|
| RW-Template | One Orgo.ai machine, 4 vCPU, 8 GB RAM, 100 GB disk | Demonstrations. Runs the control hub, the WhatsApp gateway, five agents and local models. | `vm-specs.md` |
| RW-Arcade-1 | One Orgo.ai machine, 2 vCPU, 4 GB RAM, 50 GB disk | Gaming events. Runs game servers, a WhatsApp gateway and two agents. | `vm-specs.md` |
| RW-Agentic-1 | One Orgo.ai machine, 4 vCPU, 8 GB RAM, 100 GB disk | Startup group. Runs the control hub, one WhatsApp gateway per startup, tools for the startups and local models. | `vm-specs.md` |
| RW-Business-Guest | One machine. Orgo.ai or a server in Rwanda: not decided. 2 vCPU, 4 GB RAM, 50 GB disk | Work for the partner in Rwanda. Runs the control hub, the WhatsApp gateway, four agents and a local model. | `vm-specs.md`, `README.md` |
| Studex SA machine | Studex in South Africa. Its hardware and software are not described in the repository. | Reaches the control hub on RW-Template over Tailscale. | `vm-specs.md`, `README.md` |
| Tailscale network | Joins the machines above and the devices of the administrators | Carries traffic between the machines in an encrypted tunnel. | `vm-specs.md`, `README.md`, `fact-sheet.md` section 2 |
| Meta WhatsApp platform | Meta's computers, on the public internet. Not in Rwanda. | Passes messages between WhatsApp users and the gateway on each machine. | `fact-sheet.md` section 3 [18][20] |
| Qwen API | Alibaba Cloud Model Studio, on the public internet | Cloud model for the agents. | `fact-sheet.md` section 4 |
| Ollama | On each machine that runs a local model. Listens on `127.0.0.1`, port 11434. | Runs the local Qwen3-8B model. On RW-Template it also runs the fallback model. | `fact-sheet.md` section 5 [30] |
| Azure Blob Storage | Azure, on the public internet. Region not chosen. | Holds the copy of the notes folder that the machines sync to. | `vm-specs.md` |
| Dynatrace, New Relic, ServiceNow, Boltic | Other companies' computers, on the public internet | Data sources for the Tech Agent and task runner for the Ops Agent. | `vm-specs.md` |

`README.md` says the machines run on Orgo.ai or on a local server. This design assumes Orgo.ai, because `vm-specs.md` prices all four machines on it. If RW-Business-Guest moves to a server in Rwanda, its connections do not change. Only its owner and address change.

## Where the machines are

`vm-specs.md` says "closest to Rwanda: Mumbai or EU". Orgo's API accepts only cities in the United States, London and Sydney [3]. No city in Africa or India is on that list, and London (`lon`) is the only listed city in Europe. Whether Orgo has added a city since 10 December 2026 is **unconfirmed**. The list from `GET /api/billing/compute-limits` with an API key would confirm it [3].

The region is not chosen. The placeholder `<<ORGO_REGION>>` stands for it in this design.

### Addresses each machine needs

No address or port below is known, so each is a placeholder. The last section of this file lists them. The Tailscale name of each machine is its machine name. That is a choice of this design.

| Machine | Tailscale name | Tailscale address | Public HTTPS address | SSH port on Orgo |
|---|---|---|---|---|
| RW-Template | rw-template | `<<TAILSCALE_IP_RW_TEMPLATE>>` | `<<ORGO_PUBLIC_URL_RW_TEMPLATE>>` | `<<ORGO_SSH_PORT_RW_TEMPLATE>>` |
| RW-Arcade-1 | rw-arcade-1 | `<<TAILSCALE_IP_RW_ARCADE_1>>` | `<<ORGO_PUBLIC_URL_RW_ARCADE_1>>` | `<<ORGO_SSH_PORT_RW_ARCADE_1>>` |
| RW-Agentic-1 | rw-agentic-1 | `<<TAILSCALE_IP_RW_AGENTIC_1>>` | `<<ORGO_PUBLIC_URL_RW_AGENTIC_1>>` | `<<ORGO_SSH_PORT_RW_AGENTIC_1>>` |
| RW-Business-Guest | rw-business-guest | `<<TAILSCALE_IP_RW_BUSINESS_GUEST>>` | `<<ORGO_PUBLIC_URL_RW_BUSINESS_GUEST>>`, only if it is on Orgo | `<<ORGO_SSH_PORT_RW_BUSINESS_GUEST>>`, only if it is on Orgo |
| Studex SA machine | `<<STUDEX_SA_NODE_NAME>>` | `<<TAILSCALE_IP_STUDEX_SA>>` | None | Not on Orgo. Not described in the repository. |

Orgo gives each machine its own SSH port, and a public URL serves one port of one machine [9][10]. The public address serves the WhatsApp gateway port `<<WHATSAPP_GATEWAY_PORT>>`.

## Connections

The table lists every connection the design needs. "Inbound" means a connection that starts outside the machine and reaches it.

| From | To | Path | Port | Purpose | State |
|---|---|---|---|---|---|
| Meta WhatsApp platform | WhatsApp gateway on each of the four machines | Public internet, inbound, HTTPS | `<<WHATSAPP_GATEWAY_PORT>>` behind an Orgo public URL | Delivers incoming messages and delivery reports | Planned. Whether Meta accepts an Orgo address is **unconfirmed** [9] |
| WhatsApp gateway | `https://graph.facebook.com` | Public internet, outbound, HTTPS | Not recorded in the repository | Sends messages | Known from Meta's docs [18][20] |
| Agent on a machine | Ollama on the same machine | Local only | 11434 | Local model calls | Ollama default [30] |
| Agent on a machine | Qwen API endpoint | Public internet, outbound, HTTPS | Not recorded in the repository | Cloud model calls | Known [24][25]. Endpoint is a placeholder |
| Obsidian sync | Azure Blob Storage | Public internet, outbound, HTTPS | Not recorded in the repository | Copies the notes folder every 6 hours | Interval from `vm-specs.md`. Sync method is **unconfirmed** |
| Tech Agent | Dynatrace, New Relic, ServiceNow | Public internet, outbound | Not recorded in the repository | Pulls in data | From `vm-specs.md`. Accounts are **unconfirmed** |
| Ops Agent | Boltic | Public internet, outbound | Not recorded in the repository | Runs tasks | From `vm-specs.md`. Account is **unconfirmed** |
| Agents and gateway on a machine | Control hub on the same machine | Local only | 42069 | Agent coordination | Port from `vm-specs.md`. How agents reach it is **unconfirmed** |
| Studex SA machine | Control hub on RW-Template | Tailscale, inbound to RW-Template | 42069 | Link between South Africa and Rwanda | From `vm-specs.md`. What runs in South Africa is **unconfirmed** |
| Administrator device | Any machine, for SSH | Orgo's SSH port on the public internet, or Tailscale (row below) | A different port per machine, listed at the end | Administration | Orgo SSH is known [10]. SSH over Tailscale is **unconfirmed** |
| Each machine | Tailscale service | Not described in the repository | Not recorded in the repository | Joins the network when it starts | `tailscale up` joins a machine [11]. On an Orgo machine it is **unconfirmed** |
| Player devices | Game servers on RW-Arcade-1 | Not designed | 25565 is named, purpose **unconfirmed** | Gaming events | Not covered by the plan beyond one port number |
| Administrator device | Each machine, for SSH | Tailscale | Not recorded in the repository | Administration over the private network | Design choice. It works only if Tailscale runs on the machine, which is **unconfirmed** |

## Diagram

```
Public internet (traffic that does not use Tailscale)

  Meta WhatsApp platform    Qwen API (Model Studio)    Azure Blob Storage
       |                          ^                       ^
       | webhooks arrive          | calls go out           | the notes folder syncs
       v                          |                       |
  Orgo public URL, one per machine. Example: <<ORGO_PUBLIC_URL_RW_TEMPLATE>>
       |
       v
Orgo.ai cloud, region <<ORGO_REGION>>
  RW-Template      control hub on 42069, WhatsApp gateway, Ollama on 127.0.0.1, Tailscale node
  RW-Arcade-1       WhatsApp gateway, game servers, two agents, Tailscale node
  RW-Agentic-1      control hub on 42069, WhatsApp gateway per startup, Ollama on 127.0.0.1,
                   startup tools, Tailscale node
       |
       |  Tailscale carries traffic between machines in an encrypted tunnel
       |
Tailscale network <<TAILNET_NAME>>
       |
       +--- RW-Business-Guest, on Orgo.ai or on a server in Rwanda
       |          control hub on 42069, WhatsApp gateway, Ollama on 127.0.0.1, Tailscale node
       |
       +--- Studex SA machine
       |          reaches the control hub on RW-Template at port 42069
       |
       +--- devices of the administrators, for SSH to the machines
```

Dynatrace, New Relic, ServiceNow and Boltic are also on the public internet. An agent on a machine calls them only when a task needs them.

## What this design allows

These are design choices. None is set up.

1. Only the WhatsApp gateway port accepts connections from the public internet. It is the one port that an Orgo public URL serves [9]. The gateway must listen on `0.0.0.0` for the public URL to reach it [9].
2. The control hub on port 42069 is reached only over Tailscale or on the machine itself. It is not the port behind the public URL. `vm-specs.md` shows only the Studex SA side connecting to it.
3. Ollama keeps its default setting and listens on `127.0.0.1` only [30]. No other machine can call it. Each machine that needs a local model runs its own Ollama.
4. Every machine is a Tailscale node. The design uses no subnet router and no exit node, because the plan needs neither: each machine runs the Tailscale client itself [14][15]. Whether that works on Orgo is unconfirmed (see below).
5. Server keys do not expire. Tailscale advises this for machines that run without a person [16].
6. Secrets are not stored in this repository. Each machine reads them from a file on that machine, outside git.
7. Each machine that the plan gives a control hub runs its own. The control hubs do not connect to each other, because the plan does not describe such a link. `vm-specs.md` gives no control hub to RW-Arcade-1. See item 9 in the next section.

Whether Tailscale can run on an Orgo machine is **unconfirmed**. Tailscale needs the `tun` kernel module [11]. The fact sheet does not say whether an Orgo machine provides it. A successful `tailscale up` on an Orgo machine, and the machine in the list on the Tailscale admin console, would confirm it.

## Where the plan and the facts do not fit

Each item below is a conflict between `vm-specs.md` and `fact-sheet.md`, or a gap in the plan.

1. **Machine location.** The plan says Mumbai or the EU. Orgo offers London, cities in the United States and Sydney [3]. See "Where the machines are".
2. **Disk sizes.** The plan asks for 50 GB and 100 GB. Orgo sells disk in steps of 20 GB, so 50 GB is not offered. The nearest sizes are 40 GB and 60 GB. A disk of 100 GB on one machine is above the maximum on the Starter plan (40 GB) and the Growth plan (80 GB). The Scale plan allows 150 GB [1][2]. The choice is not made.
3. **Memory for local models.** Ollama states that a 7B model generally needs at least 8 GB of RAM [31]. RW-Arcade-1 and RW-Business-Guest have 4 GB each. Whether Qwen3-8B runs on a 4 GB machine is **unconfirmed**. An `ollama ps` reading on a 4 GB machine would confirm it.
4. **Memory on RW-Template.** The machine has 8 GB. The plan runs the control hub, the gateway, five agents, Qwen3-8B and Mistral-7B on it. Ollama's 8 GB figure covers the model alone [31]. Whether all of it fits is **unconfirmed**. `ollama ps` and the service readings on the machine would confirm it.
5. **Startup allocations.** `vm-specs.md` gives each of five startups 1 CPU and 2 GB on RW-Agentic-1 (calculated: 5 x 1 = 5 vCPU and 5 x 2 = 10 GB). The machine has 4 vCPU and 8 GB. The plan also asks for one local Qwen3-8B per startup. The allocations exceed the machine, and Ollama's 8 GB figure is for one model [31]. One loaded model that serves all five startups is an option the plan does not discuss. The allocation is not decided.
6. **The WhatsApp gateway's place.** The diagram in `vm-specs.md` draws a "WhatsApp Gateway (Meta API)" in Rwanda. Meta's WhatsApp platform runs on Meta's computers [18][20]. In this design the gateway software runs on each machine and Meta's platform is outside.
7. **WhatsApp numbers.** `vm-specs.md` plans a WhatsApp gateway per startup. If each startup also needs its own WhatsApp number, five numbers are needed for RW-Agentic-1. Meta lets a new business portfolio register two numbers. The limit rises to 20 when the business is verified or reaches a messaging limit of 2,000 [19]. How many numbers the project needs is **unconfirmed**.
8. **Port 25565.** The diagram in `vm-specs.md` shows port 25565 on RW-Arcade-1. The file does not say which of its game servers uses it. Each game's own documentation would confirm it. The plan also does not say how players on the internet reach a game server on an Orgo machine. Orgo's public URL is an HTTPS address [9]. Whether it can carry game traffic is **unconfirmed**. Orgo's public URL documentation, or a test with one game, would confirm it.
9. **Control hub on RW-Arcade-1.** `vm-specs.md` lists two agents and a WhatsApp gateway on RW-Arcade-1 but no control hub. Where those agents would run is **unconfirmed**. The Agent OS installation guide would confirm whether agents need a control hub on the same machine.
10. **Models on RW-Arcade-1.** `vm-specs.md` lists no model for RW-Arcade-1. Which model its two agents use is **unconfirmed**.
11. **Qwen endpoint.** The plan says "UAE Azure endpoint, via PwC reseller". Model Studio lists no region in the UAE [26]. The endpoint is a placeholder. A PwC document that names the host and the model, or a successful test call, would confirm it.
12. **Qwen model name.** The plan says "Qwen-Max". Which API name that is (`qwen-max` or `qwen4-max`) is **unconfirmed** [27]. The model list in a Model Studio console would confirm it.
13. **Azure region.** The plan says "Azure Blob Storage (Rwanda region)". Whether Azure offers storage in Rwanda is **unconfirmed**. The list of Azure regions would confirm it.
14. **Sync method.** The plan says "Obsidian Sync" and "Azure Blob Storage" together. Which tool copies the notes folder to Azure is **unconfirmed**. The name of the tool or plug-in would confirm it.
15. **Ubuntu version.** The plan says Ubuntu 22.04 LTS. Orgo's default Linux is Ubuntu, but its version is **unconfirmed** [8]. The output of `lsb_release -a` on a running Orgo machine, or a page in Orgo's documentation, would confirm it.
16. **The other services' accounts.** Nothing in the repository shows an account with Orgo, Tailscale, Meta, Alibaba Cloud or Azure. Each account is **unconfirmed**. The account's own dashboard would confirm it.

## Unconfirmed

| Statement | What would confirm it |
|---|---|
| Any part of this design has been set up | A machine record, an install log or a test result in the repository |
| Tailscale runs on an Orgo machine | `tailscale up` succeeds there and the machine appears on the Tailscale admin console |
| Meta accepts an Orgo address as a webhook address | The webhook check in the Meta App Dashboard passes [22] |
| The control hub can be set to listen on the Tailscale address only | The Agent OS configuration reference |
| The setting names in `agent-os-config.yaml` are the names Agent OS uses | The Agent OS configuration reference or its help output |
| Agents can run without a control hub on their machine | The Agent OS installation guide |
| Qwen3-8B runs on a 4 GB machine | An `ollama ps` reading on a 4 GB machine |
| Qwen3-8B runs on RW-Template beside the other services | Service readings on the machine during the demonstration script |
| One local model can serve five startups | A test on RW-Agentic-1, and the startups' agreement to share one model |
| Orgo offers a public address for non-HTTPS traffic | Orgo's public URL documentation, or a test |
| Orgo has a region near Africa | The region list from the Orgo API |
| An uptime of 99.5% is available | An Orgo service-level page or a contract. `fact-sheet.md` section 1 marks it unconfirmed and gives no source for it |

## To be filled in

Each placeholder marks a value that is needed and not known. Do not put a secret in this repository.

| Placeholder | Where it is used |
|---|---|
| `<<ORGO_REGION>>` | The Orgo region for the four machines |
| `<<TAILNET_NAME>>` | The Tailscale network that the machines join |
| `<<TAILSCALE_IP_RW_TEMPLATE>>` | Tailscale address of RW-Template |
| `<<TAILSCALE_IP_RW_ARCADE_1>>` | Tailscale address of RW-Arcade-1 |
| `<<TAILSCALE_IP_RW_AGENTIC_1>>` | Tailscale address of RW-Agentic-1 |
| `<<TAILSCALE_IP_RW_BUSINESS_GUEST>>` | Tailscale address of RW-Business-Guest |
| `<<STUDEX_SA_NODE_NAME>>` | Tailscale name of the Studex SA machine |
| `<<TAILSCALE_IP_STUDEX_SA>>` | Tailscale address of the Studex SA machine |
| `<<WHATSAPP_GATEWAY_PORT>>` | Port the WhatsApp gateway listens on, per machine |
| `<<ORGO_PUBLIC_URL_RW_TEMPLATE>>` | Public HTTPS address of RW-Template |
| `<<ORGO_PUBLIC_URL_RW_ARCADE_1>>` | Public HTTPS address of RW-Arcade-1 |
| `<<ORGO_PUBLIC_URL_RW_AGENTIC_1>>` | Public HTTPS address of RW-Agentic-1 |
| `<<ORGO_PUBLIC_URL_RW_BUSINESS_GUEST>>` | Public HTTPS address of RW-Business-Guest, if it is on Orgo |
| `<<ORGO_SSH_PORT_RW_TEMPLATE>>` | SSH port of RW-Template on Orgo |
| `<<ORGO_SSH_PORT_RW_ARCADE_1>>` | SSH port of RW-Arcade-1 on Orgo |
| `<<ORGO_SSH_PORT_RW_AGENTIC_1>>` | SSH port of RW-Agentic-1 on Orgo |
| `<<ORGO_SSH_PORT_RW_BUSINESS_GUEST>>` | SSH port of RW-Business-Guest, if it is on Orgo |

`architecture/agent-os-config.yaml` lists its own placeholders at its end. The secrets are among them. They stay out of this file.
