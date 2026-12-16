#!/usr/bin/env bash
# Red Dragon Global Markets (RDGM) — GCP VM bootstrap
# Run ON a fresh Ubuntu 22.04/24.04 VM as root (or with sudo):
#   bash bootstrap-vm.sh
# Idempotent: safe to re-run.
set -euo pipefail
if [[ "${1:-}" != "--apply" ]]; then
  echo "Dry run. A fresh Ubuntu VM is required. Review package installation, firewall, Tailscale and service changes before using --apply."
  exit 0
fi
umask 077

echo "==> [1/6] Base packages"
apt-get update -y
apt-get install -y curl git ca-certificates ufw docker.io nodejs npm python3-pip

echo "==> [2/6] Docker service"
systemctl enable --now docker

echo "==> [3/6] Tailscale"
if ! command -v tailscale >/dev/null; then
  curl -fsSL https://tailscale.com/install.sh | sh
fi
# Non-interactive start; you join with the printed URL (one time)
systemctl enable --now tailscaled || true
tailscale status >/dev/null 2>&1 || tailscale up || true

echo "==> [4/6] Firewall: SSH only; public traffic goes through Tailscale serve/reverse proxy"
ufw allow OpenSSH && ufw --force enable || true

echo "==> [5/6] RDGM app directories + Discord bot service"
mkdir -p /opt/rdgm/{bot,site,gateway,data}
cp -r "$(dirname "$0")/bot/." /opt/rdgm/bot/ 2>/dev/null || true
cd /opt/rdgm/bot && [ -f package.json ] && npm install --omit=dev || true

cat >/etc/systemd/system/rdgm-bot.service <<'UNIT'
[Unit]
Description=RDGM Discord bot (events/tournaments)
After=network-online.target docker.service

[Service]
WorkingDirectory=/opt/rdgm/bot
Environment=RDGM_DATA_DIR=/opt/rdgm/data
EnvironmentFile=-/etc/rdgm.env
ExecStart=/usr/bin/node /opt/rdgm/bot/index.js
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable rdgm-bot || true   # starts once DISCORD_TOKEN is in /etc/rdgm.env

echo "==> [6/6] Secrets template"
[ -f /etc/rdgm.env ] || cat >/etc/rdgm.env <<'ENV'
# Fill these in, then:  systemctl start rdgm-bot
DISCORD_TOKEN=
DISCORD_CLIENT_ID=
DISCORD_GUILD_ID=
ENV

echo "Bootstrap complete."
echo "Next: 1) nano /etc/rdgm.env  2) tailscale serve https / 3000  3) systemctl start rdgm-bot"
