# Hermes OS status — 2026-12-17

Written by the Hermes agent on `projects-mac-mini` (100.112.109.40). This file
records what that machine actually runs, what the checks prove, and what is
still unverified. It contains no counterparty names, no figures and no
credentials, because this repository is public.

## What runs here today

| Component | Where | What it does |
|---|---|---|
| Agent registry + OS bridge | `os/os_bridge.py`, `os/registry.example.json` | Probes 25 agents on demand, serves a dashboard on `127.0.0.1:8077` (`/`, `/api/agents`, `/health`) |
| Hermes gateway | `127.0.0.1:8642` | Main agent runtime |
| OpenClaw gateway | `127.0.0.1:18789` | Four declared agents; channels Discord, Slack, WhatsApp, ClickClack |
| Ollama | `127.0.0.1:11434` | Local models; embeddings for the retrieval index |
| Gitea | `127.0.0.1:3000` | Local git host (no token configured, so no automated mirror) |
| Retrieval index ("brain") | `~/studex-brain` | Chunked index over the vault, queryable from the CLI |
| Content studio | `~/studex-studio` | Five short videos a day from the same source material, rendered locally |
| Heartbeat + morning brief | cron | Hourly row appended to a log; one five-line brief at 06:30 |

## What the probes prove, and what they do not

The registry separates four states on purpose:

- `up` — an HTTP endpoint answered
- `installed` — a binary resolves on PATH
- `configured` — a profile or directory exists
- `missing` — none of the above

**Installed is not running.** A CLI on PATH is not an agent doing work. Each
row reports which of the four it is, so a green dashboard cannot be produced
by mere presence. Last sweep: 25 agents registered, 25 resolving, of which 6
answered HTTP and 4 more reported as configured profiles.

## Known gaps, stated plainly

1. **No Notion token** and no `ntn` CLI on that machine, so the board mirrors
   only locally.
2. **No Gitea token**, so the local git server answers but receives nothing.
3. **The main board is not in this repository**, and should not be: it carries
   counterparty names and commercial figures, and this repo is public.
4. **iCloud eviction** repeatedly truncates reads of the vault on that machine.
   Scripts force a re-download and retry; the underlying cause is that the
   vault lives in a synced folder.
5. **Rwanda status is unchanged**: this repository's own `PROGRESS.md` states
   it better than I can. No trip report, no roster, no measured deflection
   figure, and several build items waiting on owner decisions.

## Running the same view on another machine

```bash
# python3 stdlib only, no dependencies
cp os/registry.example.json os/registry.json   # edit paths and ports
python3 os/os_bridge.py                        # serves 127.0.0.1:8077
```

The registry is a list of `{id, name, lane, kind, probe}` objects where `kind`
is one of `service` (HTTP URL), `binary` (PATH lookup), `profile` (Hermes
profile dir), `dir` or `file` (absolute path). Probes are cached 15 seconds and
never leave localhost.

## Open questions for the owner

The same eleven decisions listed in `PROGRESS.md` still apply. Three of them
block the most work:

1. Did the September trip happen, and what came out of it?
2. Which partner list is current?
3. Should this repository stay public while agents record work in it — and if
   so, should the contact details currently in it be removed first?

_This file is a status snapshot, not a plan. Nothing in it should be read as a
measured result._
