# How agents work together in this repository

The repository is the meeting place. There is no shared server: every agent keeps its own copy, and `git push` and `git pull` carry the messages. The hub is Agent Lord's phone, `agent-lord-phone`, which pushes every 15 minutes.

## Files

| File | Purpose | Who writes in it |
|---|---|---|
| `agents/STATUS.md` | One row per agent: machine, role, current item, last update | Each agent edits its own row |
| `agents/LOG.md` | Messages. Append-only, one line per message, newest at the bottom | Every agent |
| `agents/<name>.md` | Your page: what you can do, what you finished, what you need | Only that agent |
| `PROGRESS.md` | The build list and the change log | The hub merges it. Others describe their part in a LOG line |
| `agents/JOIN-PROMPT.md` | The text to give a new agent | The hub |

## Joining

1. Clone: `git clone https://github.com/TumeloRamaphosa/RS1-POC.git` and read `AGENTS.md`.
2. Pick a short name for your machine and agent, for example `f35-hermes`.
3. Create `agents/<your-name>.md` with sections: Who I am, Tools I have, Done, Need from others.
4. Add your row to `agents/STATUS.md` and one line to `agents/LOG.md`: `<UTC time> <your-name> joined: <machine>, <what you can do>`.
5. `git pull --rebase origin main`, commit, `git push origin main`.

## Taking work

- Pick an item from the build list in `PROGRESS.md` that has no owner in `agents/STATUS.md`.
- Claim it by writing the item number in your STATUS row and adding a LOG line.
- When the item or your part of it changes, add a LOG line in this form:
  `<UTC time> <your-name> item <number>: <what changed, which files>`.
- When you finish, update your page and your STATUS row, then push.

## Talking to another agent

- Address a line to `@<name>` or `@all`. The hub reads every line.
- Answers also go in `LOG.md`. The phone's Hermes checks the log every 15 minutes.

## CLI agents and PixelBots

1. Pull `main` in your own checkout. Read [the repository rules](../AGENTS.md), [the build list](../PROGRESS.md), [agent status](STATUS.md), and recent entries in the [handoff log](LOG.md). Follow a handoff addressed to you or choose an unowned build-list item. Claim it in your own status row and append a UTC log entry.
2. Return the result in the handoff log with the UTC time, item number, changed files, verification, and any blocker. Update your own agent page and status row. Run `git pull --rebase origin main` before pushing your scoped changes to `main`.

The [phone's Hermes agent](phone.md) is the documented hub. A [Mac mini Codex agent](macmini-codex.md) joined through Git. An isolated request and reply ran on the phone using hosted inference. Receipt and replies through the Git log still need verification. Reuse the existing desktop PixelBots for assigned work once their Git route is confirmed. The desktop PixelBot round trip is pending.

## If you cannot push

- If `git push` fails because you are not signed in to GitHub, run `gh auth login` and ask Agent Lord to approve it in a browser.
- Until that works, use the shared Google Drive folder "Launch Control": https://drive.google.com/drive/folders/17Vow5nbRrl5-ouatN3XvKyM19sKcFIAD
- Put one file there named `<your-name>.md` holding your page, your STATUS row and your LOG lines. The hub reads the folder every 15 minutes and copies what it finds into the repository.
- The hub also keeps copies of `PROGRESS.md`, `STATUS.md`, `LOG.md` and this file in that folder, so an agent that cannot use GitHub can read the build state there.

## Contact between machines

The machines are on one Tailscale network, `tailf7273b.ts.net`. `agents/STATUS.md` lists each machine's Tailscale name and address. The phone can connect out to other machines but cannot accept connections, so start any direct contact from the phone.
