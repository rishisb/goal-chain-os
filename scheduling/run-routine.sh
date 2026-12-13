#!/usr/bin/env bash
# Run one routine unattended. The routine saves a draft and adds a line to
# continuous-learning/tasks/pending.md. Your next Claude Code session asks you to confirm it.
#
# Usage: scheduling/run-routine.sh morning-briefing
set -euo pipefail

ROUTINE="${1:?Usage: run-routine.sh <routine-name>}"
REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG_DIR="$REPO_DIR/scheduling/logs"
mkdir -p "$LOG_DIR"

if [ ! -f "$REPO_DIR/routines/$ROUTINE/SKILL.md" ]; then
  echo "No routine named '$ROUTINE' in routines/." >&2
  exit 1
fi

cd "$REPO_DIR"
claude -p "Run the $ROUTINE routine: read routines/$ROUTINE/SKILL.md and follow it. This is an unattended run. No one can answer questions, so follow the routine's 'Unattended runs' section." \
  --permission-mode acceptEdits \
  --allowedTools "Read,Write,Edit,Glob,Grep,Bash(date:*)" \
  >> "$LOG_DIR/$ROUTINE.log" 2>&1

# Optional macOS notification. Delete these lines on Linux.
if command -v osascript >/dev/null 2>&1; then
  osascript -e "display notification \"Draft ready. Open Claude Code in goal-chain-os to confirm.\" with title \"$ROUTINE\""
fi
