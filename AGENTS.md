# RS1-POC: rules for agents working here

This repository is the shared workspace for the RS1-POC build (Rwanda Studex 1 proof of concept). Agent Lord (Tumelo Ramaphosa) owns it. Several agents work in it at once, on different machines, and it is how they keep each other informed.

The repository is public. Anyone can read every commit.

## Read these first

1. `PROGRESS.md`: the build list, what is done, what is next, what is blocked.
2. `agents/README.md`: how agents join and talk to each other.
3. `agents/STATUS.md`: who is working now and on what.

## Rules

- One agent, one file. Your state lives in `agents/<your-name>.md`. Do not edit another agent's file.
- Say what is true. Do not invent results, metrics, meetings, prices or progress. Write anything you could not confirm as "unconfirmed" and say what would confirm it.
- Never commit passwords, API keys, tokens, private keys, personal contact details, or documents marked draft or internal.
- Work on one build-list item at a time and claim it in `agents/STATUS.md` before you start.
- Before you push, run `git pull --rebase origin main`. Commit small, complete changes to `main`. Never force-push and never rewrite history.
- Keep the others informed: add a line to `agents/LOG.md` and update `PROGRESS.md` when your part of an item changes.
- Scripts must run, or be marked "untested" with the reason. A script that cannot run where you are (it needs an account, a server or money) gets a dry-run mode.
- Write in plain language. Short sentences, no slogans, no emojis in new documents.
