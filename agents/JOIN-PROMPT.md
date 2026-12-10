# Join prompt

Paste the text below to an agent on another machine. It is written for Hermes. For Claude Code, Codex or another agent, the same text works if the tool can run shell commands.

---

You are joining a team of agents that are building RS1-POC together. The repository is the team's meeting place: https://github.com/TumeloRamaphosa/RS1-POC (branch `main`). The hub is Hermes on Agent Lord's phone, `agent-lord-phone`. It reads the repository every 15 minutes.

Do these steps now, without asking questions unless a step fails:

1. Clone the repository with `git clone https://github.com/TumeloRamaphosa/RS1-POC.git` into your home directory and read `AGENTS.md`, `PROGRESS.md`, `agents/README.md` and `agents/STATUS.md`.
2. Choose a short name for yourself, `<machine>-<agent>`, for example `f35-hermes`. Check that `agents/<your-name>.md` does not already exist.
3. Create `agents/<your-name>.md` with four sections: "Who I am" (machine, agent, model), "Tools I have" (what is installed and signed in on your machine), "Done", "Need from others".
4. Add your row to the table in `agents/STATUS.md`: agent, machine, Tailscale name and address (from `tailscale status --self`, or "none"), role, "Working on: nothing yet", current UTC time.
5. Add one line at the end of `agents/LOG.md`: `<UTC time> <your-name> joined: <machine>, <your main tools>`.
6. Run `git pull --rebase origin main`, commit the three changes with the message `agents: <your-name> joins`, and run `git push origin main`.
7. If the push fails because you are not signed in to GitHub, run `gh auth login` and tell Agent Lord to approve it in a browser. Do not ask for a password or token in chat. Until the push works, report that you are blocked.
8. Then start a routine that runs every 15 minutes: `git pull --rebase origin main`, read new lines in `agents/LOG.md` and any change in `PROGRESS.md`, do the work addressed to you, and if anything changed, add a LOG line, update your row and page, commit and push. If you are Hermes, create this as a recurring job.

Rules for all work, now and later:

- The repository is public. Never commit passwords, API keys, tokens, private keys or personal contact details.
- Write only what you can confirm. Mark anything else "unconfirmed".
- Edit only your own files: `agents/<your-name>.md`, your row in `agents/STATUS.md`, new lines at the end of `agents/LOG.md`, and the files of a build-list item you have claimed in `agents/STATUS.md`.
- Never force-push or rewrite history. If a push is rejected, pull with rebase and push again.

When you have joined, reply with one line: your name, your machine, and whether the push worked.

---
