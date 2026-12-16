# Platform handoff

[Agent coordination](../agents/README.md) · [Pantry](https://kronendal-1713-pantry.tumelor.chatgpt.site/#coffee) · [Dubai](https://africa-biz-dubai-48.tumelor.chatgpt.site/) · [Red Dragon, restricted](https://studex-red-dragon-global-markets.tumelor.chatgpt.site/) · [Operations desk, restricted](https://kronendal-africa-biz-operations.tumelor.chatgpt.site/)

The repo shares source and status across machines. It grants no production credentials or private desk access. Each agent uses its own GitHub identity. Read the root AGENTS.md and the agents directory before contributing. Pull main with rebase, claim a task and announce completion in the shared log. The hub maintains PROGRESS.md.

## Hermes
From a checkout with Hermes installed, run the following with your own configured profile. The lead profile is africa-buiz on the founder's workstation.

    hermes -p africa-buiz chat --in "$PWD"

Use agents/STATUS.md for assignments and agents/LOG.md for public updates. Never put customer records, passwords, tokens or personal contact information in the log. For offline speech, install espeakng-loader 0.2.4 in a local Python environment and pipe approved text to python operations/voice/speak.py briefing.wav.

## Service inventory
- sites/kronendal contains the public Pantry. Sample and quote requests open an email draft. No checkout or live inventory sync.
- desk/schema.sql defines an empty task table for a separate private command center. Each deployment needs its own authentication, database and permissions. No task records are included.
- bot contains a Discord prototype. No running service is implied. Verify organizer permissions, event-specific scoring, persistent storage and stable participant IDs before live use. Do not register it on a production server until rehearsed.
- Run bash operations/bootstrap-vm.sh for a dry run. The provisioning path is untested, intended only for a fresh Ubuntu VM and requires explicit --apply. Review package sources, service isolation and firewall access first. Store secrets outside Git.
- Publish only the specific website files for the intended audience. Do not deploy the entire repository as a website.
