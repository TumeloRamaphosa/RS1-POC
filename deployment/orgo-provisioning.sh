#!/usr/bin/env bash
#
# orgo-provisioning.sh: create the planned RS1-POC machines on Orgo.ai.
# Build-list item 4. Run it from the administrator's computer.
#
# STATUS
#   Planned. The real run (--apply) is UNTESTED.
#   Why: no Orgo account or API key exists yet, and a real run creates machines
#   that cost money. Only the dry run (the default mode) was run, on
#   10 December 2026. It sent no request.
#
# MODES
#   Dry run (default): checks the inputs and prints, for each machine, the
#     request it would send. It sends nothing.
#   --apply: sends one create request per machine to the Orgo API. This can
#     create machines that cost money. While it runs, the API key is in a
#     temporary file on this computer. The file is readable by its owner only
#     and is removed when the script ends.
#
# INPUTS
#   All inputs are environment variables. Keep them out of the repository.
#   An input that is not set is printed as <<NAME>>.
#
#     ORGO_API_KEY                  Secret. Sent as "Authorization: Bearer".
#                                   This script never prints it.
#     ORGO_WORKSPACE_ID             ID of the Orgo workspace that will own the
#                                   machines.
#     ORGO_REGION                   Region for every machine. NOT DECIDED.
#     ORGO_DISK_GB_RW_TEMPLATE      Disk size in GB. NOT DECIDED.
#     ORGO_DISK_GB_RW_ARCADE_1       Disk size in GB. NOT DECIDED.
#     ORGO_DISK_GB_RW_AGENTIC_1      Disk size in GB. NOT DECIDED.
#     ORGO_DISK_GB_RW_BUSINESS_GHOST Disk size in GB. NOT DECIDED.
#
# ARGUMENTS
#     --dry-run            Print the plan and send nothing. This is the default.
#     --apply              Send the create requests.
#     --machines "<names>" The machines to create, separated by spaces.
#                          Names: rw-template, rw-arcade-1, rw-agentic-1,
#                          rw-business-ghost.
#     --help               Print this header and exit.
#
# EXIT CODES
#   0  The dry run found every input set, or the real run sent its requests.
#   2  Usage error, or an input is missing or wrong. Nothing was sent.
#
# WHAT THIS SCRIPT DOES NOT DECIDE
#   - The region. ORGO_REGION must be set by the operator.
#   - The disk sizes. One ORGO_DISK_GB_<MACHINE> must be set per machine.
#   - The size of each machine. It uses the vCPU and RAM numbers from
#     architecture/vm-specs.md (4 vCPU and 8 GB for rw-template and
#     rw-agentic-1, 2 vCPU and 4 GB for rw-arcade-1 and rw-business-ghost).
#   - Whether rw-business-ghost runs on Orgo.ai or on a server in Rwanda.
#     The plan leaves this open, so the default machine list leaves it out.
#     Add it with --machines when that is decided.
#
# THE MACHINE NAME OF THE FOURTH MACHINE
#   architecture/vm-specs.md and README.md call it RW-Business-Ghost.
#   architecture/network-topology.md and architecture/agent-os-config.yaml
#   call it RW-Business-Guest. This script uses the name from vm-specs.md.
#   The two names should be made the same in a review.
#
# WHAT COMES FROM WHERE
#   A number in square brackets is a source in architecture/fact-sheet.md.
#   - API address and the fields of the request body: [2][3][6].
#   - "Authorization: Bearer" header: [2].
#   - The Idempotency-Key header: [6].
#   - RAM values and disk steps of 20 GB: [1][2].
#   - Region values: [3], as listed on 2026-12-10.
#
# UNCONFIRMED
#   Each line says what would confirm it.
#   - The "Content-Type: application/json" header. The fact sheet does not
#     name it. It is used because the body is JSON. The Orgo API reference
#     would confirm it.
#   - The curl options (-sS, -w, -d, -X, -H). They are curl's own options, not
#     Orgo's. They were checked against the curl manual on the machine used
#     for the dry run (curl 8.23.0), not against Orgo.
#   - That the curl on the administrator's computer can read a header from a
#     file (-H @file). The output of "curl --help all" on that computer would
#     confirm it: the line must read "-H, --header <header/@file>".
#   - Where the workspace ID is shown. The Orgo dashboard would confirm it.
#   - How long Orgo remembers an Idempotency-Key. The Orgo API reference would
#     confirm it. If it is no longer remembered, a repeated run could create
#     a second machine.
#   - The name of the field that holds the computer ID in the answer. The Orgo
#     API reference would confirm it. This script therefore does not read it.
#   - Whether Orgo has added a region since 2026-12-10. The answer of
#     GET /api/billing/compute-limits?workspace_id=... would confirm it [3].

set -euo pipefail

MODE=dry-run
MACHINES="rw-template rw-arcade-1 rw-agentic-1"
ALL_MACHINES="rw-template rw-arcade-1 rw-agentic-1 rw-business-ghost"

API_URL="https://www.orgo.ai/api/computers"
# Region values the API accepted on 2026-12-10 (fact-sheet.md [3]).
KNOWN_REGIONS="us nyc ash mia chi dal lax sjc eu lon apac syd"

MISSING=0
PROBLEMS=0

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
    --machines)
      shift
      [ $# -gt 0 ] || die "--machines needs a list of names"
      MACHINES=$1
      ;;
    --help|-h) usage; exit 0 ;;
    *) die "unknown argument: $1. Run with --help for the usage." ;;
  esac
  shift
done

for m in $MACHINES; do
  case " $ALL_MACHINES " in
    *" $m "*) ;;
    *) die "unknown machine name: $m" ;;
  esac
done
[ -n "$MACHINES" ] || die "--machines was given an empty list"

# Prints the value of an input, or its placeholder when it is not set.
show() {
  if [ -n "${!1:-}" ]; then
    printf '%s' "${!1}"
  else
    printf '<<%s>>' "$1"
  fi
}

# Uppercase name of a machine, used in variable names: rw-template -> RW_TEMPLATE.
upper() {
  printf '%s' "$1" | tr '[:lower:]-' '[:upper:]_'
}

# vCPU for a machine, from architecture/vm-specs.md.
plan_cpu() {
  case $1 in
    rw-template|rw-agentic-1) printf 4 ;;
    rw-arcade-1|rw-business-ghost) printf 2 ;;
  esac
}

# RAM in GB for a machine, from architecture/vm-specs.md.
# 4 and 8 are RAM values Orgo accepts (fact-sheet.md [1][2]).
plan_ram() {
  case $1 in
    rw-template|rw-agentic-1) printf 8 ;;
    rw-arcade-1|rw-business-ghost) printf 4 ;;
  esac
}

# True when a value is a plain token that is safe inside the JSON body.
is_token() {
  [[ $1 =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]]
}

# True when a value is a disk size Orgo accepts: a multiple of 20 (fact-sheet.md [1][2]).
is_disk_size() {
  [[ $1 =~ ^[0-9]+$ ]] && [ "$1" -gt 0 ] && [ $(( $1 % 20 )) -eq 0 ]
}

# Prints the steps after creation that this script does not do.
print_followups() {
  local m=$1 u
  u=$(upper "$m")
  cat <<EOF
  Steps after creation that this script does not do:
    1. Wait until the machine reports status "running". The fact sheet names
       GET /api/computers/{id} for this [2][3][6]. The script does not read the
       computer ID from the answer, because the name of that field is
       unconfirmed.
    2. Add the public SSH key of the administrator in the computer's
       settings [10]. The SSH port of this machine is <<ORGO_SSH_PORT_${u}>>.
    3. Open a public URL for the WhatsApp gateway port [9]. Public URLs need a
       paid plan or bought credit [1]. How the URL is set up is unconfirmed;
       the Orgo public URL guide would confirm it.
    4. Connect over SSH, then run tailscale-setup.sh and agent-install.sh on
       the machine.
EOF
}

if [ "$MODE" = dry-run ]; then
  printf 'orgo-provisioning.sh: dry run. No request is sent and nothing is created.\n'
else
  printf 'orgo-provisioning.sh: APPLY. One create request is sent for each machine listed below.\n'
fi
printf 'Machines: %s\n' "$MACHINES"
printf 'Inputs:\n'
if [ -n "${ORGO_API_KEY:-}" ]; then
  printf '  ORGO_API_KEY: set (not printed)\n'
else
  MISSING=$((MISSING + 1))
  printf '  ORGO_API_KEY: <<ORGO_API_KEY>>\n'
fi
if [ -z "${ORGO_WORKSPACE_ID:-}" ]; then
  MISSING=$((MISSING + 1))
fi
printf '  ORGO_WORKSPACE_ID: %s\n' "$(show ORGO_WORKSPACE_ID)"
if [ -z "${ORGO_REGION:-}" ]; then
  MISSING=$((MISSING + 1))
fi
printf '  ORGO_REGION: %s\n' "$(show ORGO_REGION)"
if [ -n "${ORGO_WORKSPACE_ID:-}" ] && ! is_token "$ORGO_WORKSPACE_ID"; then
  PROBLEMS=$((PROBLEMS + 1))
  printf '  [error] ORGO_WORKSPACE_ID may contain only letters, digits, "_", "." and "-".\n' >&2
fi
if [ -n "${ORGO_REGION:-}" ] && ! is_token "$ORGO_REGION"; then
  PROBLEMS=$((PROBLEMS + 1))
  printf '  [error] ORGO_REGION may contain only letters, digits, "_", "." and "-".\n' >&2
elif [ -n "${ORGO_REGION:-}" ]; then
  case " $KNOWN_REGIONS " in
    *" $ORGO_REGION "*)
      printf '  [check] The region %s is one of the values listed on 2026-12-10.\n' "$ORGO_REGION"
      ;;
    *)
      printf '  [warning] The region %s is not in the list from 2026-12-10 (fact-sheet.md [3]).\n' "$ORGO_REGION"
      printf '          Orgo may have added it since. The answer of GET /api/billing/compute-limits would confirm the list.\n'
      ;;
  esac
fi

# Pass 1: check every input for every machine before anything is sent.
# Pass 2 (below) prints or sends the requests.
DISK=()
for m in $MACHINES; do
  disk_var="ORGO_DISK_GB_$(upper "$m")"
  disk=${!disk_var:-}
  if [ -z "$disk" ]; then
    MISSING=$((MISSING + 1))
    printf '  %s: <<%s>>\n' "$disk_var" "$disk_var"
  elif is_disk_size "$disk"; then
    DISK+=("$disk")
    printf '  %s: %s\n' "$disk_var" "$disk"
    if [ "$disk" -gt 80 ]; then
      printf '  [note] A disk above 80 GB on one machine is above the per-computer maximum of the Starter plan (40 GB) and of the Growth plan (80 GB). The Scale plan allows 150 GB (fact-sheet.md [1]). This script does not know the plan of the account.\n'
    fi
  else
    PROBLEMS=$((PROBLEMS + 1))
    printf '  %s: %s\n' "$disk_var" "$disk"
    printf '  [error] %s must be a multiple of 20. Orgo sells disk in steps of 20 GB (fact-sheet.md [1][2]).\n' "$disk_var" >&2
  fi
done

printf '\n'
if [ "$MISSING" -gt 0 ] || [ "$PROBLEMS" -gt 0 ]; then
  printf '[result] Input values not set: %s. Input values that are wrong: %s.\n' "$MISSING" "$PROBLEMS" >&2
  if [ "$MODE" = dry-run ]; then
    printf '[result] The dry run sent nothing. Exit code 2 means the inputs are not ready.\n' >&2
  fi
  die "Nothing was sent or created. Set the inputs listed above, then run the dry run again."
fi

if [ "$MODE" = apply ]; then
  command -v curl >/dev/null 2>&1 || die "curl is not installed on this computer. Nothing was sent."
fi

if [ "$MODE" = apply ]; then
  command -v curl >/dev/null 2>&1 || die "curl is not installed on this computer. Nothing was sent."
  # The key is written to a temporary file and read from there with -H @file.
  # So it is not on the command line, where other programs could read it.
  # mktemp makes the file readable by its owner only. The file is removed
  # when the script ends.
  HEADER_FILE=$(mktemp) || die "mktemp could not make a file. Nothing was sent."
  trap 'rm -f "$HEADER_FILE"' EXIT
  printf 'Authorization: Bearer %s\n' "$ORGO_API_KEY" > "$HEADER_FILE"
fi

printf 'Requests, one per machine:\n'
i=0
for m in $MACHINES; do
  cpu=$(plan_cpu "$m")
  ram=$(plan_ram "$m")
  disk=${DISK[$i]}
  i=$((i + 1))
  printf '\nMachine %s (%s vCPU, %s GB RAM, from architecture/vm-specs.md)\n' "$m" "$cpu" "$ram"
  printf '  [would run] curl -sS -X POST %s -H "Authorization: Bearer ***" -H "Content-Type: application/json" -H "Idempotency-Key: rs1-poc-%s" -d <request body> -w "\\nHTTP status: %%{http_code}\\n"\n' "$API_URL" "$m"
  body=$(printf '{"workspace_id":"%s","name":"%s","cpu":%s,"ram":%s,"disk_size_gb":%s,"os":"linux","region":"%s"}' \
    "$ORGO_WORKSPACE_ID" "$m" "$cpu" "$ram" "$disk" "$ORGO_REGION")
  printf '  Request body: %s\n' "$body"

  if [ "$MODE" = apply ]; then
    printf '  [run] curl, with the command printed above, except that the Authorization header is read from a temporary file.\n'
    # The key is read from HEADER_FILE. It is not printed and not on the command line.
    curl -sS -X POST "$API_URL" \
      -H "@${HEADER_FILE}" \
      -H "Content-Type: application/json" \
      -H "Idempotency-Key: rs1-poc-${m}" \
      -d "${body}" \
      -w '\nHTTP status: %{http_code}\n' \
      || die "The request for ${m} did not get through. The machines after it were not requested."
    printf '  An HTTP status of 201 means the machine was created (fact-sheet.md [2][3][6]).\n'
    printf '  The API answers 403 with code CONTACT_US_FOR_SIZE for a size it does not allow [1][2], and 503 with code REGION_UNAVAILABLE when the region is full [3].\n'
  fi
  print_followups "$m"
done

printf '\n'
if [ "$MODE" = dry-run ]; then
  printf '[result] The dry run finished with every input set. Nothing was sent or created.\n'
else
  printf '[result] The create requests were sent for: %s. Read the answer of each one above.\n' "$MACHINES"
fi
