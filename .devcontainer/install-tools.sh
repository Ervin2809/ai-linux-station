#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing Linux utilities"
sudo apt-get update
sudo apt-get install -y curl ca-certificates git python3 python3-venv python3-pip build-essential xz-utils

echo "==> Checking Node.js and npm"
node --version
npm --version

echo "==> Installing 9Router"
sudo npm install -g 9router

echo "==> Installing Hermes Agent (browser automation skipped)"
curl -fsSL https://hermesagent.com/install.sh | bash -s -- --skip-browser
echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
export PATH="$HOME/.local/bin:$PATH"

echo "==> Installing ttyd web terminal"
arch="$(uname -m)"
case "$arch" in
  x86_64) asset="ttyd.x86_64" ;;
  aarch64|arm64) asset="ttyd.aarch64" ;;
  *) echo "Unsupported architecture for automatic ttyd install: $arch"; exit 1 ;;
esac
sudo curl -fsSL "https://github.com/tsl0922/ttyd/releases/latest/download/$asset" -o /usr/local/bin/ttyd
sudo chmod +x /usr/local/bin/ttyd

echo
echo "INSTALLATION COMPLETE"
9router --version
hermes --version
ttyd --version
