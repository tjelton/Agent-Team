#!/usr/bin/env bash
# Independent review by a different vendor from the lead.
# Set REVIEW_TOOL in tools.env (claude, codex or agy) to choose; otherwise tries
# Codex, then Antigravity (Gemini), then a fresh Claude session.
# Writes review.md only if the review really ran; otherwise exits with an error and keeps
# what the reviewer said in review-failed.log. Stops after REVIEW_TIMEOUT seconds
# (default 1800).
set -u
[ -f tools.env ] && . ./tools.env
prompt="$(cat prompts/review.md)"
limit="${REVIEW_TIMEOUT:-1800}"
tool="${REVIEW_TOOL:-}"
if [ -z "$tool" ]; then
  for t in codex agy claude; do command -v "$t" >/dev/null && { tool="$t"; break; }; done
fi
# Codex's sandbox can't open a browser on macOS, so it is handed the QA tester's key screenshots.
images=()
for f in qa/key/*.png; do [ -f "$f" ] && images+=(-i "$f"); done
[ ${#images[@]} -gt 0 ] || echo "Warning: no screenshots in qa/key/, so the reviewer may not see the app" >&2

out="$(mktemp)"; err="$(mktemp)"
trap 'rm -f "$out" "$err"' EXIT
run() { scripts/with-timeout.sh "$limit" "$@" </dev/null >"$out" 2>"$err"; }
case "$tool" in
  codex)  label="Codex"
          run codex exec ${images[@]+"${images[@]}"} -- "$prompt" ;;
  agy)    label="Antigravity (Gemini)"
          run agy -p "$prompt" --print-timeout "${limit}s" ;;
  claude) label="Claude (claude -p)"
          # Read and run (checks, browser scripts) inside the project; no file edits.
          run claude -p "$prompt" --allowedTools "Read Grep Glob Bash" --disallowedTools "Edit Write" ;;
  *) echo "REVIEW FAILED: no reviewer CLI found" >&2; exit 1 ;;
esac
code=$?
if [ "$code" -ne 0 ] || ! grep -q '[^[:space:]]' "$out"; then
  { echo "Reviewer: $label, exit code $code, $(date)"; cat "$err" "$out"; } > review-failed.log
  echo "REVIEW FAILED ($label, exit code $code). review.md was not updated. See review-failed.log:" >&2
  tail -n 5 review-failed.log >&2
  exit 1
fi
{ echo "Reviewer: $label"; echo; cat "$out"; } > review.md
echo "Review written to review.md"
