#!/usr/bin/env bash
#
# agent-install.sh: check one RS1-POC machine and install what has a known
# install command. Build-list item 4.
#
# Run it on the machine itself, after you connect to that machine over SSH.
#
# STATUS
#   Planned. The real run (--apply) is UNTESTED.
#   Why: no planned machine exists yet, and a real run installs software on
#   the machine it is run on. Only the dry run (the default mode) was run, on
#   10 December 2026, on a machine that is not one of the planned ones. It
#   installed nothing.
#
# MODES
#   Dry run (default): checks this machine and prints the command it would
#     run. It installs nothing and starts nothing.
#   --apply: installs Ollama, on the machines that the plan gives a local
#     model, when Ollama is not already installed.
#
# ARGUMENTS
#   --machine <name>  Required. The plan for this machine. One of:
#                     rw-template, rw-arcade-1, rw-agentic-1,
#                     rw-business-ghost.
#   --dry-run         Print the plan and change nothing. This is the default.
#   --apply           Install.
#   --help            Print this header and exit.
#
# EXIT CODES
#   0  The dry run finished, or the real run finished.
#   2  Usage error. Nothing was installed.
#
# WHAT THIS SCRIPT DOES NOT DO
#   architecture/fact-sheet.md gives an install command only for Ollama. It
#   gives none for the Agent OS, the WhatsApp gateway, the startup tools
#   (Gitea, Open WebUI, LiteLLM), the game servers or the notes folder sync.
#   This script does not invent them. It lists these parts as steps that are
#   not done by a script yet.
#
# SECRETS
#   This script reads no key, token or password. The planned place for them
#   is a file on each machine, outside git, at <<SECRETS_FILE_PATH>>
#   (architecture/agent-os-config.yaml).
#
# WHAT THIS SCRIPT DOES NOT DECIDE
#   - The share of rw-agentic-1 that each startup gets. The plan gives each of
#     five startups 1 vCPU and 2 GB, which is more than the machine has. The
#     share is not decided, and this script sets none.
#   - Which model the agents on rw-arcade-1 use. The plan lists no model for
#     that machine.
#
# THE MACHINE NAME OF THE FOURTH MACHINE
#   architecture/vm-specs.md and README.md call it RW-Business-Ghost.
#   architecture/network-topology.md and architecture/agent-os-config.yaml
#   call it RW-Business-Guest. This script uses the name from vm-specs.md.
#   The two names should be made the same in a review.
#
# WHAT COMES FROM WHERE
#   A number in square brackets is a source in architecture/fact-sheet.md.
#   - Ollama install command: [29]. Running it again updates Ollama [29].
#   - Local model qwen3:8b and its 5.2 GB download: [32].
#   - Memory: a 7B model generally needs at least 8 GB of RAM [31].
#   - Model folder on Linux: /usr/share/ollama/.ollama/models [30].
#   - "lsb_release -a" is named in the fact sheet as the command that shows
#     the Ubuntu version. That version is unconfirmed [8].
#
# UNCONFIRMED
#   Each line says what would confirm it.
#   - Whether Ollama must be installed as root. The fact sheet gives the
#     command without "sudo". The Ollama Linux documentation would confirm it.
#   - Whether the install script sets up Ollama as a system service under a
#     dedicated "ollama" user, which is what Ollama's docs recommend. This
#     script starts no service itself. The Ollama Linux documentation [29]
#     would confirm it.
#   - Where the models are stored when Ollama is not installed into /usr.
#     This script checks the free space at /usr/share only.
#   - The command that downloads a model. The fact sheet does not give it. The
#     Ollama command reference would confirm it. Until then the model is
#     downloaded by hand.
#   - Whether qwen3:8b runs on a machine with 4 GB of RAM, and whether it runs
#     on rw-template next to the other services. An "ollama ps" reading on the
#     machine would confirm it.

set -euo pipefail

MODE=dry-run
MACHINE=""
ALL_MACHINES="rw-template rw-arcade-1 rw-agentic-1 rw-business-ghost"
OLLAMA_INSTALL="curl -fsSL https://ollama.com/install.sh | sh"
MODEL_DIR_PARENT=/usr/share
LOCAL_MODEL="qwen3:8b"

usage() {
  # Print the comment header at the top of this file.
  sed -n '2,/^set -euo pipefail/p' "$0" | sed '$d' | sed -e 's/^# \{0,1\}//' -e '1{/^$/d}'
}

die() {
  printf '[error] %s\n' "$*" >&2
  exit 2
}

while [ $# -gt 0 ]; do
  case $1 in
    --machine)
      shift
      [ $# -gt 0 ] || die "--machine needs a name"
      MACHINE=$1
      ;;
    --dry-run) MODE=dry-run ;;
    --apply) MODE=apply ;;
    --help|-h) usage; exit 0 ;;
    *) die "unknown argument: $1. Run with --help for the usage." ;;
  esac
  shift
done

[ -n "$MACHINE" ] || die "Give the machine with --machine <name>. Names: $ALL_MACHINES"
case " $ALL_MACHINES " in
  *" $MACHINE "*) ;;
  *) die "unknown machine name: $MACHINE" ;;
esac

# RAM in GB that the plan gives the machine (architecture/vm-specs.md).
plan_ram_gb() {
  case $1 in
    rw-template|rw-agentic-1) printf 8 ;;
    rw-arcade-1|rw-business-ghost) printf 4 ;;
  esac
}

# The local model the plan gives the machine, or nothing when it lists none.
plan_local_model() {
  case $1 in
    rw-template|rw-agentic-1|rw-business-ghost) printf '%s' "$LOCAL_MODEL" ;;
    rw-arcade-1) printf '' ;;
  esac
}

# Prints a step in a dry run. Runs it only with --apply.
run_step() {
  local display=$1
  shift
  if [ "$MODE" = dry-run ]; then
    printf '  [would run] %s\n' "$display"
    return 0
  fi
  printf '  [run] %s\n' "$display"
  if ! "$@"; then
    die "The step above failed. The steps after it were not run."
  fi
}

# Prints what the plan says about a machine and what is still open for it.
print_plan() {
  local m=$1
  case $m in
    rw-template)
      cat <<EOF
  The plan for rw-template (architecture/vm-specs.md):
    Control hub on port 42069, WhatsApp gateway, five agents (ceo, support,
    tech, research, ops), local model qwen3:8b, a second local model as
    fallback (Mistral-7B; its Ollama tag is <<OLLAMA_FALLBACK_MODEL_TAG>>),
    and a notes folder sync every 6 hours.
  Still open for this machine:
    - Whether qwen3:8b fits next to the other services in 8 GB of RAM.
      An "ollama ps" reading on the machine would confirm it.
    - Accounts for Dynatrace, New Relic, ServiceNow and Boltic. None is
      recorded. Each account's own dashboard would confirm it.
EOF
      ;;
    rw-arcade-1)
      cat <<EOF
  The plan for rw-arcade-1 (architecture/vm-specs.md):
    Two agents (ceo, support), a WhatsApp gateway, game servers and no
    local model.
  Still open for this machine:
    - Which model the two agents use. The plan lists none.
    - Where the agents run. The plan lists no control hub on this machine.
    - How players reach a game server. The plan names port 25565 but does
      not say which server uses it.
EOF
      ;;
    rw-agentic-1)
      cat <<EOF
  The plan for rw-agentic-1 (architecture/vm-specs.md):
    Control hub on port 42069, one WhatsApp gateway per startup, one tenant
    per startup, the local model qwen3:8b, and the tools Gitea, Open WebUI
    and LiteLLM.
  Still open for this machine:
    - The share of the machine that each startup gets. The plan gives each
      of five startups 1 vCPU and 2 GB. That is 5 vCPU and 10 GB in total,
      on a machine with 4 vCPU and 8 GB. The share is not decided.
    - Whether each startup needs its own WhatsApp number. The plan does not
      say how many numbers are needed.
    - Whether one local model can serve all the startups. The plan asks for
      one model per startup.
EOF
      ;;
    rw-business-ghost)
      cat <<EOF
  The plan for rw-business-ghost (architecture/vm-specs.md):
    Control hub on port 42069, WhatsApp gateway, four agents (ceo, support,
    research, ops), the local model qwen3:8b as the main model and a cloud
    model as fallback.
  Still open for this machine:
    - Whether this machine runs on Orgo.ai or on a server in Rwanda. Not
      decided.
    - Whether qwen3:8b runs on a machine with 4 GB of RAM. An "ollama ps"
      reading on the machine would confirm it.
EOF
      ;;
  esac
}

RAM_GB=$(plan_ram_gb "$MACHINE")
LOCAL_MODEL_PLAN=$(plan_local_model "$MACHINE")

if [ "$MODE" = dry-run ]; then
  printf 'agent-install.sh: dry run. Nothing is installed or started.\n'
else
  printf 'agent-install.sh: APPLY for %s. Software is installed on the machine this runs on.\n' "$MACHINE"
fi
printf 'Machine profile: %s\n' "$MACHINE"
printf 'Running on: %s\n' "$(hostname 2>/dev/null || printf 'this machine')"
printf '\nChecks on this machine (they change nothing):\n'

# 1. Operating system. The Ubuntu version on an Orgo machine is unconfirmed.
if command -v lsb_release >/dev/null 2>&1; then
  printf '  [check] Operating system (lsb_release -a):\n'
  # The exit code of lsb_release is not known, so its failure must not stop the script.
  lsb_release -a 2>&1 | sed 's/^/          /' || true
else
  printf '  [check] lsb_release is not on this machine, so the operating system version is not read.\n'
fi

# 2. Memory.
# Read from /proc/meminfo, in kB. Rounded to whole GB.
mem_kb=""
while read -r key value _; do
  if [ "$key" = "MemTotal:" ]; then
    mem_kb=$value
    break
  fi
done < /proc/meminfo
if [ -n "$mem_kb" ]; then
  mem_gb=$(( (mem_kb + 524288) / 1048576 ))
  printf '  [check] Memory on this machine: about %s GB. The plan gives %s GB to %s.\n' "$mem_gb" "$RAM_GB" "$MACHINE"
  if [ "$mem_gb" -lt "$RAM_GB" ]; then
    printf '  [warning] This machine has less memory than the plan gives it.\n'
  fi
  if [ "$mem_gb" -lt 8 ] && [ -n "$LOCAL_MODEL_PLAN" ]; then
    printf '  [warning] The plan gives this machine the local model %s. Ollama states that a 7B model generally needs at least 8 GB of RAM, for the model alone (fact-sheet.md [31]).\n' "$LOCAL_MODEL_PLAN"
  fi
else
  printf '  [check] Memory: not read. /proc/meminfo has no MemTotal line.\n'
fi

# 3. Free disk space where Ollama keeps models on Linux (fact-sheet.md [30]).
if [ -d "$MODEL_DIR_PARENT" ]; then
  # df prints a heading and one line of numbers. Read the last line only.
  IFS=' ' read -r _ _ _ free_kb _ < <(df -Pk "$MODEL_DIR_PARENT" 2>/dev/null | tail -n 1) || true
  if [ -n "${free_kb:-}" ]; then
    free_gb=$(( free_kb / 1048576 ))
    printf '  [check] Free disk space at %s: about %s GB. Ollama keeps models in %s/ollama/.ollama/models on Linux (fact-sheet.md [30]).\n' "$MODEL_DIR_PARENT" "$free_gb" "$MODEL_DIR_PARENT"
  else
    printf '  [check] Free disk space at %s: not read.\n' "$MODEL_DIR_PARENT"
  fi
else
  printf '  [check] The folder %s is not on this machine, so free disk space is not checked there.\n' "$MODEL_DIR_PARENT"
fi

# 4. What is installed.
if command -v ollama >/dev/null 2>&1; then
  OLLAMA_PRESENT=1
  printf '  [check] ollama is installed on this machine (%s).\n' "$(command -v ollama)"
else
  OLLAMA_PRESENT=0
  printf '  [check] ollama is not installed on this machine.\n'
fi
if command -v tailscale >/dev/null 2>&1; then
  printf '  [check] tailscale is installed on this machine. If it is not set up yet, run tailscale-setup.sh.\n'
else
  printf '  [check] tailscale is not installed on this machine. The plan reaches the control hub over Tailscale only (architecture/network-topology.md). Run tailscale-setup.sh.\n'
fi

printf '\nPlan and open points:\n'
print_plan "$MACHINE"

printf '\nSteps:\n'
if [ -z "$LOCAL_MODEL_PLAN" ]; then
  printf '  [not run] No install step. The plan gives %s no local model, so this script installs no Ollama here.\n' "$MACHINE"
elif [ "$OLLAMA_PRESENT" -eq 1 ]; then
  printf '  [not run] Ollama is already installed. Running the install command again would update Ollama (fact-sheet.md [29]). This script does not do that.\n'
else
  # The display text is the command from the fact sheet. It is run as given.
  run_step "$OLLAMA_INSTALL" sh -c "$OLLAMA_INSTALL"
fi
if [ -n "$LOCAL_MODEL_PLAN" ]; then
  printf '  [not done by this script] Download the local model %s. Ollama lists a 5.2 GB download for it (fact-sheet.md [32]). The command for the download is not in the fact sheet.\n' "$LOCAL_MODEL_PLAN"
fi

cat <<EOF
  [not done by this script] Steps that have no install command in the fact
  sheet. Each says what would give the command.
    1. Install the Agent OS: the control hub and the agents. The Agent OS
       installation guide would give the command.
    2. Set up the control hub on port 42069. The plan is that it listens on
       the Tailscale address of the machine only. Whether it can be set so
       is unconfirmed.
    3. Install and set up the WhatsApp gateway. It must listen on 0.0.0.0 at
       <<WHATSAPP_GATEWAY_PORT>> so that the Orgo public URL can reach it
       (fact-sheet.md [9]).
    4. Put the keys, tokens and passwords of this machine in the file
       <<SECRETS_FILE_PATH>>, outside git.
    5. Set up the notes folder sync, every 6 hours, to Azure Blob Storage.
       Which tool does the sync is unconfirmed.
EOF
if [ -n "$LOCAL_MODEL_PLAN" ]; then
  cat <<EOF
    6. After the model is loaded, run "ollama ps" on the machine and record
       how much memory it uses (fact-sheet.md [31]).
EOF
fi

printf '\n'
if [ "$MODE" = dry-run ]; then
  printf '[result] The dry run finished. Nothing was installed or started.\n'
fi
