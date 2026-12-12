#!/usr/bin/env bash
set -Eeuo pipefail

export PATH="$HOME/.local/bin:$PATH"

start_if_missing() {
  local pattern="$1"
  shift
  if ! pgrep -f "$pattern" >/dev/null 2>&1; then
    nohup "$@" >/tmp/ai-linux-router.log 2>&1 </dev/null &
    sleep 2
  fi
}

# Browser terminal
if ! pgrep -x ttyd >/dev/null 2>&1; then
  nohup ttyd --writable --port 7681 bash >/tmp/ai-linux-terminal.log 2>&1 </dev/null &
  sleep 1
fi
if pgrep -x ttyd >/dev/null 2>&1; then
  echo "Browser terminal started on port 7681."
else
  echo "Terminal failed to start. Check /tmp/ai-linux-terminal.log"
fi

# Start 9Router before the API relay.
if command -v 9router >/dev/null 2>&1; then
  start_if_missing '[9]router' 9router --no-browser --skip-update
  if curl -fsS --max-time 2 http://127.0.0.1:20128/health >/dev/null 2>&1; then
    echo "9Router is responding on port 20128."
  else
    echo "9Router launch requested; check /tmp/ai-linux-router.log if it does not become ready."
  fi
else
  echo "9Router is not installed yet. Reopen/rebuild the Codespace after install-tools.sh finishes."
fi

# Start the authenticated API-only relay.
if ! pgrep -f '[r]outer-proxy.mjs' >/dev/null 2>&1; then
  nohup node .devcontainer/router-proxy.mjs >/tmp/ai-linux-router-proxy.log 2>&1 </dev/null &
  sleep 1
fi
if pgrep -f '[r]outer-proxy.mjs' >/dev/null 2>&1; then
  echo "9Router API relay started on port 20129."
else
  echo "API relay failed. Check /tmp/ai-linux-router-proxy.log"
fi
