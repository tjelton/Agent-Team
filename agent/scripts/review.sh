#!/usr/bin/env bash
# Independent review by a different vendor from the lead.
# Set REVIEW_TOOL in tools.env (claude, codex or agy) to choose; otherwise tries
# Codex, then Antigravity (Gemini), then a fresh Claude session.
set -u
[ -f tools.env ] && . ./tools.env
prompt="$(cat prompts/review.md)"
tool="${REVIEW_TOOL:-}"
if [ -z "$tool" ]; then
  for t in codex agy claude; do command -v "$t" >/dev/null && { tool="$t"; break; }; done
fi
case "$tool" in
  codex)  echo "Reviewer: Codex" > review.md
          codex exec "$prompt" >> review.md ;;
  agy)    echo "Reviewer: Antigravity (Gemini)" > review.md
          agy -p "$prompt" --print-timeout 600s >> review.md ;;
  claude) echo "Reviewer: Claude (claude -p)" > review.md
          # Read and run (checks, browser scripts) inside the project; no file edits.
          claude -p "$prompt" --allowedTools "Read Grep Glob Bash" --disallowedTools "Edit Write" >> review.md ;;
  *) echo "No reviewer CLI found" >&2; exit 1 ;;
esac
echo "Review written to review.md"
