#!/usr/bin/env bash
set -euo pipefail
if pgrep -x ttyd >/dev/null 2>&1; then
  echo "ttyd already running"
  exit 0
fi
nohup ttyd --writable --port 7681 bash >/tmp/ai-linux-terminal.log 2>&1 &
sleep 1
if pgrep -x ttyd >/dev/null 2>&1; then
  echo "Browser terminal started on port 7681 (private Codespaces port)."
else
  echo "Terminal failed to start. Check /tmp/ai-linux-terminal.log"
  exit 1
fi
