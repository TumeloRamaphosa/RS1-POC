#!/usr/bin/env bash
#
# tailscale-setup.sh: install Tailscale on this machine and join it to the
# Tailscale network. Build-list item 4.
#
# Run it on the machine itself, after you connect to that machine over SSH.
#
# STATUS
#   Planned. The real run (--apply) is UNTESTED.
#   Why: no planned machine exists yet and no Tailscale account or key is
#   recorded. A real run installs software and joins the machine to a network.
#   Only the dry run (the default mode) was run, on 10 December 2026, on a
#   machine that is not one of the planned ones. It installed nothing.
#
# MODES
#   Dry run (default): checks this machine and prints the commands it would
#     run. It installs nothing and changes nothing.
#   --apply: installs Tailscale if it is not installed, then joins the machine
#     to the network with the key file.
#
# INPUT
#   TAILSCALE_AUTH_KEY_FILE  Path of a file on this machine. The file holds
#                            the Tailscale auth key. The key is passed as
#                            --auth-key=file:<path> and is never printed.
#                            The file must be outside git.
#   An input that is not set is printed as <<NAME>>.
#
# ARGUMENTS
#   --dry-run   Print the plan and change nothing. This is the default.
#   --apply    Install and join.
#   --help      Print this header and exit.
#
# EXIT CODES
#   0  The dry run found the input, or the real run finished.
#   2  Usage error, or the input is missing or wrong. Nothing was changed.
#
# WHAT COMES FROM WHERE
#   A number in square brackets is a source in architecture/fact-sheet.md.
#   - Install command: [11].
#   - Join command with a key file: [12][13].
#   - The tun kernel module: [11].
#   - "tailscale ip" and "tailscale status": [11].
#   - The need for the tun kernel module is stated for Linux in general. The
#     fact sheet does not say whether an Orgo machine has it.
#
# UNCONFIRMED
#   Each line says what would confirm it.
#   - That Tailscale runs on an Orgo machine. A successful "tailscale up" on
#     such a machine, and the machine in the list on the Tailscale admin
#     console, would confirm it.
#   - That looking for /dev/net/tun is the right way to check for the tun
#     module. This script only reports whether the file exists on the machine
#     it is run on.
#   - Whether the install script starts the Tailscale service by itself. The
#     service runs as the system daemon "tailscaled" [16]. This script does
#     start no service itself. If "tailscale up" fails, check the service by
#     hand.
#   - The exit code of "tailscale status" on a machine that is not joined. This
#     script reads exit code 0 as "already joined" and then skips the join.
#     The Tailscale command line reference would confirm the exit codes.
#   - How to set the name of the node to the machine name, which is the plan
#     in architecture/network-topology.md. This script passes no option for
#     the name. The reference of "tailscale up" [12] would confirm whether
#     there is one. The name can also be changed in the admin console.
#   - Whether the key file may end with a line break. The Tailscale
#     documentation of --auth-key=file: would confirm it.

set -euo pipefail

MODE=dry-run
TAILSCALE_URL_INSTALL="curl -fsSL https://tailscale.com/install.sh | sh"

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
    --dry-run) MODE=dry-run ;;
    --apply) MODE=apply ;;
    --help|-h) usage; exit 0 ;;
    *) die "unknown argument: $1. Run with --help for the usage." ;;
  esac
  shift
done

# The fact sheet gives the commands with "sudo". When the script runs as
# root, no sudo is needed.
SUDO=()
if [ "$(id -u)" -ne 0 ]; then
  SUDO=(sudo)
fi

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

if [ "$MODE" = dry-run ]; then
  printf 'tailscale-setup.sh: dry run. Nothing is installed, started or changed.\n'
else
  printf 'tailscale-setup.sh: APPLY. Tailscale is installed if missing, then this machine joins the network.\n'
fi
printf 'Running on: %s\n' "$(hostname 2>/dev/null || printf 'this machine')"
if [ -n "${TAILSCALE_AUTH_KEY_FILE:-}" ]; then
  printf 'Input: TAILSCALE_AUTH_KEY_FILE=%s (the key in it is never printed)\n' "$TAILSCALE_AUTH_KEY_FILE"
else
  printf 'Input: TAILSCALE_AUTH_KEY_FILE=<<TAILSCALE_AUTH_KEY_FILE>>\n'
fi
printf '\nChecks on this machine:\n'

READY=1
if [ -z "${TAILSCALE_AUTH_KEY_FILE:-}" ]; then
  printf '  [error] TAILSCALE_AUTH_KEY_FILE is not set.\n' >&2
  READY=0
elif [ ! -f "$TAILSCALE_AUTH_KEY_FILE" ]; then
  printf '  [error] The file %s does not exist.\n' "$TAILSCALE_AUTH_KEY_FILE" >&2
  READY=0
else
  printf '  [check] The key file exists. This script does not check who can read it. Keep the file readable by root only.\n'
fi

if [ -e /dev/net/tun ]; then
  printf '  [check] /dev/net/tun exists on this machine.\n'
else
  printf '  [warning] /dev/net/tun is not on this machine. Tailscale needs the tun kernel module (fact-sheet.md [11]).\n'
fi

if command -v tailscale >/dev/null 2>&1; then
  TAILSCALE_PRESENT=1
  printf '  [check] tailscale is installed on this machine (%s).\n' "$(command -v tailscale)"
else
  TAILSCALE_PRESENT=0
  printf '  [check] tailscale is not installed on this machine.\n'
fi

# The input is checked before any step runs, so a real run stops here when it
# is not ready.
if [ "$READY" -eq 0 ]; then
  printf '\n[result] The input is not ready. Nothing was installed or changed.\n' >&2
  if [ "$MODE" = dry-run ]; then
    printf '[result] The dry run changed nothing. Exit code 2 means the input is not ready.\n' >&2
  fi
  die "Set TAILSCALE_AUTH_KEY_FILE to a file that exists, then run the dry run again."
fi

printf '\nSteps:\n'

# 1. Install, only when Tailscale is not there.
if [ "$TAILSCALE_PRESENT" -eq 0 ]; then
  # The display text is the command from the fact sheet. It is run as given.
  run_step "$TAILSCALE_URL_INSTALL" sh -c "$TAILSCALE_URL_INSTALL"
else
  printf '  [not run] Tailscale is already installed. The install step is skipped.\n'
fi

# 2. Join the network with the key file.
JOIN_DISPLAY="${SUDO[*]:+${SUDO[*]} }tailscale up --auth-key=file:${TAILSCALE_AUTH_KEY_FILE:-<<TAILSCALE_AUTH_KEY_FILE>>}"
if [ "$MODE" = dry-run ]; then
  run_step "$JOIN_DISPLAY" true
elif "$SUDO" tailscale status >/dev/null 2>&1; then
  printf '  [not run] "tailscale status" ended with exit code 0. The script reads this as: the machine is already joined. It does not run the join step.\n'
  printf '            Run the join command by hand if the machine must join again:\n'
  printf '            %s\n' "$JOIN_DISPLAY"
else
  run_step "$JOIN_DISPLAY" "$SUDO" tailscale up "--auth-key=file:${TAILSCALE_AUTH_KEY_FILE}"
fi

# 3. Show the result.
if [ "$MODE" = dry-run ]; then
  printf '  [would run] tailscale ip\n'
  printf '  [would run] tailscale status\n'
else
  printf '  [run] tailscale ip\n'
  "$SUDO" tailscale ip || printf '  [warning] "tailscale ip" gave no address. The machine may not be connected yet.\n'
  printf '  [run] tailscale status\n'
  "$SUDO" tailscale status || printf '  [warning] "tailscale status" did not end well. Read its output above.\n'
fi

cat <<EOF

Steps that this script does not do:
  1. Write the Tailscale address of this machine into the plan. The placeholder
     is <<TAILSCALE_IP_<MACHINE>> in architecture/network-topology.md.
  2. Make sure the key of this machine does not expire. Tailscale advises this
     for machines that run without a person. It is done on the Machines page
     of the admin console, or by using a tagged auth key (fact-sheet.md [16][13]).
     This is done in the admin console, not on the machine.
  3. Check that the machine is in the list of the admin console, under the
     name the plan gives it.
  4. Check that the network is <<TAILNET_NAME>>. The auth key decides which
     network the machine joins. This script cannot check it.
EOF

printf '\n'
if [ "$MODE" = dry-run ]; then
  printf '[result] The dry run finished with the input set. Nothing was installed or changed.\n'
fi
