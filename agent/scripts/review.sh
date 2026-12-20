#!/usr/bin/env bash
# Independent review by a different vendor from the lead.
# Uses Codex if installed, else Antigravity (Gemini), else a fresh Claude session.
# When Codex or Antigravity leads instead, put claude -p first.
set -u
prompt="$(cat prompts/review.md)"
if command -v codex >/dev/null; then
  echo "Reviewer: Codex" > review.md
  codex exec "$prompt" >> review.md
elif command -v agy >/dev/null; then
  echo "Reviewer: Antigravity (Gemini)" > review.md
  agy -p "$prompt" --print-timeout 600s >> review.md
else
  echo "Reviewer: fresh Claude session (not cross-vendor)" > review.md
  claude -p "$prompt" >> review.md
fi
echo "Review written to review.md"
