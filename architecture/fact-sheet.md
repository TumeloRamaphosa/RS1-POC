# Fact sheet for the RS1-POC stack

Build-list item 2. All sources were opened and read on 2026-12-10. Each link below is to the service's own documentation or pricing page, and "checked" means the date in the heading of that section. Numbers marked "calculated" are arithmetic done on the provider's published rates, not a price the provider lists.

Anything the provider's own pages did not state is marked **unconfirmed**, with what would confirm it.

## 1. Orgo.ai virtual machines

Checked 2026-12-10.

### What Orgo is

Orgo sells "cloud computers for AI agents". Each Linux or Windows computer is its own virtual machine with its own disk, a desktop, a browser and a terminal, reachable over HTTP and VNC.[7] Orgo's own docs say it is "not a general cloud platform" and that it runs one thing: persistent computers for AI agents.[7] The default Linux computer runs Ubuntu.[8] The Ubuntu version is **unconfirmed**; the output of `lsb_release -a` on a running computer, or a page in Orgo's docs naming the version, would confirm it.

### Sizes

The API takes `cpu`, `ram` and `disk_size_gb` rather than a size name. The names below are the shapes Orgo's price list uses.[1][2]

| Size | vCPU | RAM | Disk | Per month | Per hour, running | Per hour, stopped |
|---|---|---|---|---|---|---|
| Small | 0.5 | 4 GB | 20 GB | $13.50 | $0.023 | $0.0014 |
| Medium | 2 | 8 GB | 40 GB | $32 | $0.055 | $0.0027 |
| Large | 4 | 16 GB | 80 GB | $64 | $0.11 | $0.0055 |
| XL | 6 | 32 GB | 150 GB | $118 | $0.202 | $0.011 |
| 2XL | 8 | 64 GB | 300 GB | $215 | $0.368 | $0.0205 |

Prices from Orgo's pricing page, checked 2026-12-10.[1]

- XL (6 vCPU, 32 GB) is the largest size an account can create on its own. 2XL is set up on request and the API returns `403` with code `CONTACT_US_FOR_SIZE`.[1][2]
- Small is offered only through the API. The dashboard starts at Medium.[1][2]
- RAM can be 4, 8, 16, 32 or 64 GB. Disk goes in steps of 20 GB.[1][2]
- Hourly billing is by the second, with no hourly minimum. The hourly running rate is the monthly component rates plus 25%, over 730 hours a month.[1]
- Windows costs $15 a month more per computer and needs 8 GB RAM or more. Windows is not offered by the hour.[1][4]
- Monthly capacity can be added at RAM $2.50 per GB, vCPU $5 per vCPU, disk $1 per 20 GB.[1]

### Plans

| Plan | Monthly | Yearly | Included vCPU and RAM | Computers on the plan |
|---|---|---|---|---|
| Pay as you go | $0 | $0 | None, pay by the hour from credit | None |
| Starter | $29 | $276 | 2 vCPU, 8 GB | 1 Medium |
| Growth | $99 | $948 | 8 vCPU, 32 GB | 4 Medium, or mixed sizes up to XL |
| Scale | $399 | $3,828 | 36 vCPU, 128 GB | 16 Medium, or mixed sizes up to XL |
| Enterprise | Custom | Custom | Custom | Custom |

Prices from Orgo's pricing page, checked 2026-12-10.[1]

### Cost of the sizes in `architecture/vm-specs.md`

The plan asks for 4 vCPU / 8 GB / 100 GB and for 2 vCPU / 4 GB / 50 GB. Neither is a listed size.[1][2]

- 50 GB of disk is not a step of 20 GB, so the nearest shapes are 40 GB or 60 GB.[1][2]
- At the component rates, 4 vCPU / 8 GB / 100 GB comes to $45 a month (calculated: 4 x $5 + 8 x $2.50 + 5 x $1).[1]
- At the component rates, 2 vCPU / 4 GB / 60 GB comes to $23 a month and 2 vCPU / 4 GB / 40 GB comes to $22 a month (calculated).[1]
- A disk of 100 GB on one computer is above the per-computer maximum on Starter (40 GB) and Growth (80 GB). Scale allows 150 GB per computer.[1]
- A Medium run by the hour for a whole month costs about $40 (0.055 x 730 = $40.15, calculated; Orgo's page gives "about $40 a month").[1]

### Regions

A new computer runs in the US by default. These are the only location values the API accepts.[3]

| `region` value | Where the computer runs |
|---|---|
| `us` (default) | Any US city with room |
| `nyc`, `ash`, `mia`, `chi`, `dal`, `lax`, `sjc` | New York, Ashburn, Miami, Chicago, Dallas, Los Angeles, San Jose |
| `eu` or `lon` | London |
| `apac` or `syd` | Sydney |

No city in Africa or India is in this list, so `vm-specs.md` naming "Mumbai or EU" is out of date: London is the only non-US, non-Sydney option.[3] Whether a new city has been added since is **unconfirmed**; `GET /api/billing/compute-limits?workspace_id=...` with an API key returns the current list.[3]

If the requested city is full, the API returns `503` with code `REGION_UNAVAILABLE` and does not place the computer elsewhere.[3]

### How a machine is created

- **Dashboard**: the "New computer" sheet in the web app. It has a Location row for Linux and Windows computers.[3]
- **API**: `POST https://www.orgo.ai/api/computers` with an `Authorization: Bearer` API key and a JSON body with `workspace_id`, `name`, `cpu`, `ram`, `disk_size_gb`, `os` and `region`. The answer is `201` with the computer's status, then `GET /api/computers/{id}` until `status` is `running`.[2][3][6]
- **Command line**: the Orgo CLI, installed with `curl -fsSL https://orgo.ai/install.sh | bash` or `npm install -g orgo`. After `orgo login`, `orgo computers create --workspace <name> --name <name> --ram 8 --cpu 2 --region lon` creates a computer.[5]
- **One command**: `npx -y orgo@latest init` signs in, creates a workspace and launches a Medium Linux computer.[6]

An `Idempotency-Key` header makes a repeated create return the same computer instead of a second one.[6]

### Operating systems

The `os` value can be `linux` (default), `windows`, `macos`, `android` or `ios`. iOS runs on a physical iPhone, not a virtual machine.[2] Linux and Windows are self-serve.[7]

### Two features the stack needs

- **Public URL**: Orgo can serve one port of a computer at an HTTPS address such as `https://name-x7k2.orgo.dev`. Orgo's docs name "receive webhooks" as a use. Public URLs need a paid plan or bought credit, and the pricing page lists 10 per computer as included.[9][1] The app must listen on `0.0.0.0`, not on `127.0.0.1`.[9]
- **SSH**: a Linux computer accepts a normal SSH connection as `root`, on a port that is specific to that computer, after the public key is added in the computer's settings. Port 22 on the host is not the computer.[10]

### Not confirmed

- Orgo's docs give two different amounts for the free starting credit: $3 on the pricing page and $5 (or $2 for an agent signup) on the billing page.[1][4] The amount shown in an account's billing page would confirm it.
- An uptime or service-level figure of 99.5% is **unconfirmed**. No service-level commitment was found in the pages read. An Orgo SLA page or a contract would confirm it.

## 2. Tailscale on a Linux virtual machine

Checked 2026-12-10.

### Install

On Ubuntu, Debian, RHEL, CentOS, Fedora, Raspberry Pi OS, Amazon Linux, openSUSE, SUSE Linux Enterprise, Oracle Linux and VMware Photon OS, the official way is the install script, then `tailscale up`.[11]

```
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
```

The page also gives static binaries for other distributions. Tailscale needs the `tun` kernel module, which most distributions include by default.[11] After connecting, `tailscale ip` shows the machine's Tailscale addresses and `tailscale status` shows the connection state.[11]

### Unattended install with an auth key

Yes. An auth key registers a node without a browser sign-in.[13]

1. An Owner, Admin, IT admin or Network admin of the tailnet generates a key on the Keys page of the admin console. The key can be one-off or reusable and expires after 1 to 90 days.[13]
2. The node is joined with the key:

```
sudo tailscale up --auth-key=<key>
```

The key can also be read from a file with `--auth-key=file:/path`.[12][13]

Tailscale warns that reusable keys are dangerous if stolen and should be kept in a key vault.[13]

Two things keep the node online without a person:

- On Linux the client runs as the system daemon `tailscaled`, so it stays connected when nobody is logged in.[16]
- Node keys expire after 180 days by default. For servers, Tailscale advises disabling key expiry on the Machines page of the admin console, or using a tagged auth key, because tagged devices have key expiry disabled by default.[16][13]

### Subnet router

A subnet router lets the tailnet reach devices that do not run Tailscale.[14]

1. Enable IP forwarding on the Linux machine: set `net.ipv4.ip_forward = 1` and `net.ipv6.conf.all.forwarding = 1`.[14]
2. Advertise the range: `sudo tailscale set --advertise-routes=192.0.2.0/24`.[14]
3. Approve the route in the admin console.[14]
4. Other nodes accept routes with `--accept-routes`, which Linux does not do by default.[12][14]

If the router's key expires, the routes stay configured on other devices but become unreachable.[14] Subnet routers are available on all plans, including the free plan.[14]

### Exit node

An exit node routes another device's internet traffic.[15]

1. Enable IP forwarding, then run `sudo tailscale set --advertise-exit-node` and `sudo tailscale up`.[15]
2. An Owner, Admin or Network admin approves it in the admin console: Machines, then "Edit route settings", then "Use as exit node".[15]
3. A device uses it with `--exit-node=<Tailscale IP or machine name>`.[12]

With the default access policy any user can use an exit node. With a custom policy, access must include `autogroup:internet` as a destination.[15]

Tailscale's pricing page lists a Personal plan at $0 for up to 6 users.[17] The device and route limits of that plan are **unconfirmed** from what was read; the pricing page's plan table would confirm them.

## 3. WhatsApp Business API (Meta Cloud API)

Checked 2026-12-10.

### What is needed to send and receive messages

| Need | What Meta's docs say |
|---|---|
| Meta account and developer registration | A Facebook account or managed Meta account, and developer registration.[18] |
| Meta app and business portfolio | Create a Meta app with the "Connect with customers through WhatsApp" use case and select or create a business portfolio.[18] |
| WhatsApp Business Account | The app is connected to a WhatsApp Business Account, which the docs now call a Messaging account. Its ID is used in API calls.[18] |
| Business phone number | A number must be registered before it can send or receive through the Cloud API. It must be owned by the business, have a country and area code, and be able to receive a call or SMS. A number already in use on WhatsApp cannot be registered.[19] |
| Access token | Calls use a token in the `Authorization: Bearer` header. A temporary token from the dashboard is for testing. A permanent token is generated for a system user with the permissions `business_management`, `whatsapp_business_messaging` and `whatsapp_business_management`.[18] |
| Webhook endpoint | A server on the public internet that accepts GET and POST requests over HTTPS, with a valid TLS or SSL certificate. Self-signed certificates are not supported.[22] |

New business portfolios can register two phone numbers. The cap rises to 20 when the business is verified or reaches a messaging limit of 2,000.[19] A registered number must have status "connected" to send and receive through the API.[19]

### How messages travel

- **Sending**: a `POST` request to `https://graph.facebook.com/v<version>/<PHONE_NUMBER_ID>/messages` with the bearer token.[18][20]
- **Receiving**: messages from WhatsApp users arrive as webhook POST requests. Meta's docs say the platform relies on webhooks for incoming messages and for delivery status updates.[20]
- **Webhook check**: when the callback URL is saved, Meta sends a GET request with `hub.mode`, `hub.challenge` and `hub.verify_token`. The endpoint must return the `hub.challenge` value if the token matches.[22]
- **Webhook signature**: each POST carries an `X-Hub-Signature-256` header, an HMAC-SHA256 hash of the payload made with the app secret. The endpoint should compare it with its own hash.[22]
- **Retries**: a failed POST is retried with decreasing frequency for up to 7 days, so the endpoint must handle duplicates. There is no API to fetch past webhook data, so payloads must be stored.[22]

The callback URL and verify token are entered in the App Dashboard under WhatsApp, then Configuration.[22]

Orgo's public URLs could provide the HTTPS address for this endpoint.[9] Whether Meta accepts an `orgo.dev` address as a callback URL is **unconfirmed**; a test with the App Dashboard's webhook verification would confirm it.

### Rules on what can be sent

- A business can send a non-template (free-form) message only inside a 24-hour customer service window, which opens or restarts each time the user sends a message.[23]
- Outside that window the business must use an approved template message.[23]
- Meta requires user opt-in before sending template messages.[20]

### Current limits

| Limit | Value |
|---|---|
| Messages per second, per phone number | 80 by default, with capacity upgrades available.[20] |
| Messages to the same user | 1 every 6 seconds, about 600 an hour. A burst of up to 45 messages in 6 seconds is allowed and borrows from later quota.[20] |
| Business-initiated reach | 250 unique users in a moving 24-hour period for a new business portfolio. This limit is set at the business portfolio level and shared by all its numbers.[21] |
| Larger reach tiers | 2,000 after completing a scaling path, then 10,000, 100,000 and unlimited by automatic scaling.[21] |
| Credit Line API requests | 5,000 requests per hour for the Credit Line API endpoints listed on the platform page.[20] |
| Test number | A test phone number is generated and registered automatically during setup.[18][19] |

The request limit on the other account management endpoints is **unconfirmed**: the page text read did not show a number for them. The "Rate limits" section of the platform page would confirm it.[20] Any special limits or payment rules for the test number are also **unconfirmed**; the test number section of the App Dashboard would confirm them.

### Pricing

Meta charges per delivered message, not per conversation, since 1 July 2025. The rate depends on the message category (marketing, utility, authentication, service, Meta Business Agent) and on the market of the recipient's phone number.[23]

- Meta does not charge for messages from users to the business.[23]
- Each business phone number gets 1,000 free service messages a month, which do not roll over. Meta charges from the 1,001st service message.[23]
- Without a payment method, Meta delivers service messages only up to the free tier.[23]

The per-message rate for Rwanda is **unconfirmed**. The pricing page gives rates in downloadable rate cards rather than on the page; the "USD list rates" file linked from that page would confirm it.[23] Rates are also set to change on 1 January 2027, so the rate must be checked again before any budget is fixed.[23]

## 4. The Qwen API (Alibaba Cloud Model Studio, also called DashScope)

Checked 2026-12-10.

### Endpoint

Model Studio has one endpoint per region. These regions are listed: China (Beijing), Singapore, US (Virginia), China (Hong Kong), Germany (Frankfurt) and Japan (Tokyo).[26]

| Region | Workspace-dedicated domain (recommended by Alibaba) | DashScope domain (OpenAI-compatible) |
|---|---|---|
| Singapore | `{WorkspaceId}.ap-southeast-1.maas.aliyuncs.com` | `https://dashscope-intl.aliyuncs.com/compatible-mode/v1` |
| China (Beijing) | `{WorkspaceId}.cn-beijing.maas.aliyuncs.com` | `https://dashscope.aliyuncs.com/compatible-mode/v1` |
| US (Virginia) | `{WorkspaceId}.us-east-1.maas.aliyuncs.com` | `https://dashscope-us.aliyuncs.com/compatible-mode/v1` |
| China (Hong Kong) | `{WorkspaceId}.cn-hongkong.maas.aliyuncs.com` | `https://cn-hongkong.dashscope.aliyuncs.com/compatible-mode/v1` |

Sources: the Base URL overview and the regions page.[25][26]

- For the native DashScope API, the path after the domain is `/api/v1`. For text models it is `/api/v1/services/aigc/text-generation/generation`.[25][28]
- The workspace-dedicated domain needs the workspace ID from the Model Studio console.[28]
- No region in the UAE is on the list.[26] The "UAE Azure endpoint via PwC reseller" named in `architecture/vm-specs.md` is **unconfirmed**. A PwC document naming the host and model, or a successful test call, would confirm it.

### Authentication

- Each request carries an API key: `Authorization: Bearer <API Key>`.[24][28]
- The key is created on the API Key page of the Model Studio console after choosing a region.[24]
- Keys are region-specific: each region has its own endpoint, keys and model list, and they cannot be used across regions.[24]
- The key and the base URL must belong to the same billing plan, or the call returns 401. A key starting `sk-` is pay-as-you-go.[24][25]

### Models

- The model list page names `qwen4-max` ("complex reasoning and coding"), `qwen3.7-plus` ("balanced performance, speed, and cost") and `qwen3.8-flash` ("fast and cost-effective") as the current text generation models, alongside third-party models such as DeepSeek, GLM and Kimi.[27]
- The DashScope reference says the API serves Qwen large language models in commercial and open-source editions, Qwen-VL, Qwen-Coder and Qwen-Audio, plus third-party models.[28]
- Which models exist differs by region, and the model list for a region is shown in that region's console.[24][26]

`architecture/vm-specs.md` names "Qwen-Max". Which API model name that maps to (`qwen-max` or `qwen4-max`) is **unconfirmed**; the model list in the Singapore console would confirm it. Pricing per token was not checked for this sheet.

## 5. Ollama on a small Linux machine

Checked 2026-12-10.

### Install

```
curl -fsSL https://ollama.com/install.sh | sh
```

This is the install command on Ollama's Linux download page and in its Linux documentation.[29]

- Ollama also offers a manual install: download `ollama-linux-amd64.tar.zst` (or the `arm64` package), unpack it into `/usr`, and run `ollama serve`.[29]
- The docs recommend running Ollama as a systemd service under a dedicated `ollama` user, and give the service file.[29]
- Re-running the install script updates Ollama.[29]

### Useful defaults for the stack

- The server listens on `127.0.0.1` port `11434` by default. The bind address is changed with the `OLLAMA_HOST` environment variable.[30]
- The default context window is 4096 tokens.[30]
- On Linux, models are stored in `/usr/share/ollama/.ollama/models`.[30]

### Memory for a 7-billion-parameter model

- Ollama's model page for `llama2:7b` states: "7b models generally require at least 8GB of RAM".[31]
- Ollama's page for `qwen3:8b`, the local model named in `architecture/vm-specs.md`, lists a download of 5.2 GB.[32]

So a 7B model needs a machine with about 8 GB of RAM for the model alone, by Ollama's own statement.[31] The figure does not include the other services in the stack or longer context windows; a test with `ollama ps` on the target machine, which shows how much memory the loaded model uses, would confirm the real need.

## Sources

[1] https://www.orgo.ai/pricing.md
[2] https://docs.orgo.ai/guides/instance-types
[3] https://docs.orgo.ai/guides/computer-locations
[4] https://docs.orgo.ai/guides/billing
[5] https://docs.orgo.ai/guides/cli
[6] https://www.orgo.ai/orgo.md
[7] https://docs.orgo.ai/llms.txt
[8] https://docs.orgo.ai/llms-full.txt
[9] https://docs.orgo.ai/guides/public-urls
[10] https://docs.orgo.ai/guides/ssh
[11] https://tailscale.com/docs/install/linux
[12] https://tailscale.com/docs/reference/tailscale-cli/up
[13] https://tailscale.com/docs/features/access-control/auth-keys
[14] https://tailscale.com/docs/features/subnet-routers
[15] https://tailscale.com/docs/features/exit-nodes/configure
[16] https://tailscale.com/docs/how-to/run-unattended
[17] https://tailscale.com/pricing
[18] https://developers.facebook.com/documentation/business-messaging/whatsapp/get-started
[19] https://developers.facebook.com/documentation/business-messaging/whatsapp/business-phone-numbers/phone-numbers
[20] https://developers.facebook.com/docs/whatsapp/overview
[21] https://developers.facebook.com/documentation/business-messaging/whatsapp/messaging-limits
[22] https://developers.facebook.com/documentation/business-messaging/whatsapp/webhooks/create-webhook-endpoint
[23] https://developers.facebook.com/documentation/business-messaging/whatsapp/pricing.md
[24] https://www.alibabacloud.com/help/en/model-studio/get-api-key
[25] https://docs.modelstudio.console.alibabacloud.com/en/model-studio/base-url
[26] https://www.alibabacloud.com/help/en/model-studio/regions
[27] https://www.alibabacloud.com/help/en/model-studio/models
[28] https://docs.modelstudio.console.alibabacloud.com/en/model-studio/qwen-api-via-dashscope
[29] https://docs.ollama.com/linux.md
[30] https://docs.ollama.com/faq
[31] https://ollama.com/library/llama2:7b
[32] https://ollama.com/library/qwen3:8b
