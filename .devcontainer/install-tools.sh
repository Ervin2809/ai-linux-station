#!/usr/bin/env bash
set -euo pipefail
sudo apt-get update
sudo apt-get install -y curl ca-certificates git python3 python3-venv python3-pip build-essential
arch="$(uname -m)"
case "$arch" in
  x86_64) asset="ttyd.x86_64" ;;
  aarch64|arm64) asset="ttyd.aarch64" ;;
  *) echo "Unsupported architecture for automatic ttyd install: $arch"; exit 1 ;;
esac
sudo curl -fsSL "https://github.com/tsl0922/ttyd/releases/latest/download/$asset" -o /usr/local/bin/ttyd
sudo chmod +x /usr/local/bin/ttyd
echo "Tools installed. ttyd: $(ttyd --version 2>&1 | head -n 1)"
