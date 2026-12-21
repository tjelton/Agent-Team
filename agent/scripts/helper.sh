#!/usr/bin/env bash
# Run a helper agent with whichever tool is installed.
# Usage: scripts/helper.sh <researcher|owners-eye|qa-tester> "<task>"
# The helper's prompt is helpers/<name>.md, its tools are listed in helpers/_meta.tsv, and
# its output goes to stdout. Stops after HELPER_TIMEOUT seconds (default 1800).
set -eu
# Optional per-project tool choice: tools.env (e.g. HELPER_TOOL=codex)
[ -f tools.env ] && . ./tools.env
name="$1"; task="$2"
prompt="$(cat "helpers/$name.md")

Your task: $task"
allowed="$(awk -F'\t' -v n="$name" '$1 == n { print $3 }' helpers/_meta.tsv)"
[ -n "$allowed" ] || { echo "No tools listed for '$name' in helpers/_meta.tsv" >&2; exit 1; }
limit="${HELPER_TIMEOUT:-1800}"
tool="${HELPER_TOOL:-}"
if [ -z "$tool" ]; then
  for t in claude codex agy; do command -v "$t" >/dev/null && { tool="$t"; break; }; done
fi
echo "[helper $name via $tool]" >&2
run() { scripts/with-timeout.sh "$limit" "$@" </dev/null; }
case "$tool" in
  # Nobody is there to approve anything, so the helper's own tools are allowed up front.
  claude) run claude -p "$prompt" --permission-mode acceptEdits --allowedTools "$allowed" ;;
  codex)  run codex exec -s workspace-write -c 'web_search="live"' "$prompt" ;;
  agy)    run agy -p "$prompt" --print-timeout "${limit}s" ;;
  *) echo "No agent CLI found" >&2; exit 1 ;;
esac
