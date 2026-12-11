#!/usr/bin/env bash
set -Eeuo pipefail

log() { printf '\n==> %s\n' "$1"; }
fail() {
  code=$?
  printf '\nINSTALLATION FAILED (exit %s).\n' "$code" >&2
  printf 'Periksa pesan error beberapa baris di atas. Jalankan ulang script ini setelah koneksi pulih.\n' >&2
  exit "$code"
}
trap fail ERR

export DEBIAN_FRONTEND=noninteractive
export PATH="$HOME/.local/bin:$PATH"

log "Memasang utilitas Linux"
sudo apt-get update
sudo apt-get install -y --no-install-recommends curl ca-certificates git python3 python3-venv python3-pip build-essential xz-utils

log "Memeriksa Node.js"
node --version
npm --version

log "Menyiapkan direktori aplikasi pengguna"
mkdir -p "$HOME/.local/bin"
export PATH="$HOME/.local/bin:$PATH"

log "Memasang 9Router (lewati jika sudah ada)"
if ! command -v 9router >/dev/null 2>&1; then
  npm install --global --prefix "$HOME/.local" 9router
else
  echo "9Router sudah terpasang."
fi

log "Memasang Hermes Agent (lewati jika sudah ada)"
if ! command -v hermes >/dev/null 2>&1; then
  curl -fsSL https://hermesagent.com/install.sh | bash -s -- --skip-browser
else
  echo "Hermes Agent sudah terpasang."
fi
grep -qxF 'export PATH="$HOME/.local/bin:$PATH"' "$HOME/.bashrc" 2>/dev/null || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"

log "Memasang ttyd untuk terminal browser"
if ! command -v ttyd >/dev/null 2>&1; then
  arch="$(uname -m)"
  case "$arch" in
    x86_64) asset="ttyd.x86_64" ;;
    aarch64|arm64) asset="ttyd.aarch64" ;;
    *) echo "Arsitektur tidak didukung: $arch" >&2; exit 1 ;;
  esac
  sudo curl -fL --retry 3 --retry-delay 2 "https://github.com/tsl0922/ttyd/releases/latest/download/$asset" -o /usr/local/bin/ttyd
  sudo chmod 755 /usr/local/bin/ttyd
else
  echo "ttyd sudah terpasang."
fi

log "Pemeriksaan hasil pemasangan"
command -v 9router
command -v hermes
command -v ttyd
echo
echo "INSTALLATION COMPLETE"
echo "Catatan: 9Router dan Hermes belum dikonfigurasi dengan provider/API key."
echo "Jangan masukkan API key atau password ke file GitHub."
