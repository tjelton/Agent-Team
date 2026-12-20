#!/usr/bin/env bash
# Run a helper agent with whichever tool is installed.
# Usage: scripts/helper.sh <researcher|qa-tester> "<task>"
# The helper's prompt is helpers/<name>.md; output goes to stdout.
set -eu
name="$1"; task="$2"
prompt="$(cat "helpers/$name.md")

Your task: $task"
tool="${HELPER_TOOL:-}"
if [ -z "$tool" ]; then
  for t in claude codex agy; do command -v "$t" >/dev/null && { tool="$t"; break; }; done
fi
echo "[helper $name via $tool]" >&2
case "$tool" in
  claude) claude -p "$prompt" --permission-mode acceptEdits ;;
  codex)  codex exec "$prompt" ;;
  agy)    agy -p "$prompt" --print-timeout 900s ;;
  *) echo "No agent CLI found" >&2; exit 1 ;;
esac
