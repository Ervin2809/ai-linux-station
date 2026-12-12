#!/usr/bin/env bash
set -euo pipefail
if ! pgrep -x ttyd >/dev/null 2>&1; then
  nohup ttyd --writable --port 7681 bash >/tmp/ai-linux-terminal.log 2>&1 &
  sleep 1
fi
if pgrep -x ttyd >/dev/null 2>&1; then
  echo "Browser terminal started on port 7681 (private Codespaces port)."
else
  echo "Terminal failed to start. Check /tmp/ai-linux-terminal.log"
  exit 1
fi

if ! pgrep -f "[n]ode .devcontainer/router-proxy.mjs" >/dev/null 2>&1; then
  nohup node .devcontainer/router-proxy.mjs >/tmp/ai-linux-router-proxy.log 2>&1 &
  sleep 1
fi
if pgrep -f "[n]ode .devcontainer/router-proxy.mjs" >/dev/null 2>&1; then
  echo "9Router API-only relay started on port 20129."
else
  echo "API relay failed. Check /tmp/ai-linux-router-proxy.log"
fi
