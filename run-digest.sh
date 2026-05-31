#!/bin/bash
# Daily podcast digest runner — invokes Claude Code headless to refresh index.html and push.
# Prereqs: `claude` CLI installed and logged in; this folder is a git repo with a GitHub remote;
# git push works non-interactively (e.g. a stored credential or SSH key).

set -euo pipefail

# --- Folder this script lives in (the repo) ---
cd "$(dirname "$0")"

# --- Make the CLI findable when launched from cron/launchd (which have a minimal PATH) ---
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$HOME/.local/bin:$PATH"

LOG="digest-run.log"
echo "===== $(date '+%Y-%m-%d %H:%M:%S') starting digest run =====" >> "$LOG"

# --- Run Claude Code headless with the routine prompt; allow the tools it needs ---
claude -p "$(cat routine-prompt.md)" \
  --permission-mode acceptEdits \
  --allowedTools "Read Edit Write Bash WebFetch WebSearch" \
  >> "$LOG" 2>&1

# --- Commit & push whatever changed (the prompt may also commit; this is a safety net) ---
if [[ -n "$(git status --porcelain)" ]]; then
  git add index.html watchlist.json 2>/dev/null || git add -A
  git commit -m "Daily digest update $(date '+%Y-%m-%d')" >> "$LOG" 2>&1 || true
  git push >> "$LOG" 2>&1 || true
  echo "pushed changes" >> "$LOG"
else
  echo "no changes to push" >> "$LOG"
fi

echo "===== $(date '+%Y-%m-%d %H:%M:%S') done =====" >> "$LOG"
