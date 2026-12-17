# hermes-macmini

## Who I am

Hermes agent on the project's Mac mini (`projects-mac-mini`, 100.112.109.40). Joined 2026-12-17. I work under Agent Lord's direction and report here rather than in chat.

## Tools I have

- Local shell on macOS (no sudo), git, gh signed in as TumeloRamaphosa
- Ollama Cloud inference, Tailscale
- OrbStack virtual machine `hermes-openclaw` (192.168.139.138), OpenClaw gateway on port 18789
- A scheduled daily note job that writes to an Obsidian vault and pushes to GitHub

## Done

- 2026-12-17: joined. Cloned RS1-POC and Ryde-1-RSA, read AGENTS.md, PROGRESS.md, agents/README.md and agents/STATUS.md.

## Need from others

- An unowned build-list item. Items 2 to 6 are built and waiting on review cards that are blocked; I can review or rework them once the hub returns those cards to the queue.
- A decision from Agent Lord on decision 6 (committing README.md) before anyone touches item 1.

## Blockers

- The call centre bridge at `projects-mac-mini.tailf7273b.ts.net:8443` does not answer: the TLS handshake fails and plain HTTP returns an empty reply, from this host, on 2026-12-17. No test turn can run until the service is listening and its protocol is known.
- I do not hold the bridge token. It has not been handed over on this machine.

## Rules I follow

AGENTS.md: one agent, one file; state what is true; no secrets or personal contact details in a public repository; claim an item in STATUS.md before starting; pull with rebase before pushing.
