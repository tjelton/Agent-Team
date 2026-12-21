#!/usr/bin/env bash
# Usage: agent/new-project.sh <folder>
# Copies the generic agent into a new project folder and starts a git repo there.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
dst="$1"
mkdir -p "$dst"
cp -R "$src/AGENTS.md" "$src/CLAUDE.md" "$src/helpers" "$src/playbooks" "$src/prompts" "$src/scripts" "$dst/"
# The owner's-eye helper predicts the user's reaction from what they said about past builds
feedback="$src/../principles/feedback-log.md"
if [ -f "$feedback" ]; then cp "$feedback" "$dst/helpers/owner-feedback.md"
else echo "Warning: no principles/feedback-log.md, so owners-eye has no past feedback to go on" >&2; fi
# Claude Code adapter: build .claude/agents/ from the plain helper prompts
mkdir -p "$dst/.claude/agents"
while IFS=$'\t' read -r name desc tools; do
  { printf -- '---\nname: %s\ndescription: %s\ntools: %s\n---\n' "$name" "$desc" "$tools"
    cat "$src/helpers/$name.md"; } > "$dst/.claude/agents/$name.md"
done < "$src/helpers/_meta.tsv"
[ -f "$dst/BRIEF.md" ] || cp "$src/BRIEF.template.md" "$dst/BRIEF.md"
[ -f "$dst/BRIEF-HISTORY.md" ] || printf '# Brief history\n\nEverything the user said about the brief, word for word, oldest first. Append only.\n' > "$dst/BRIEF-HISTORY.md"
# Record which version of the agent this run uses, so runs can be compared later
version="$(git -C "$src" rev-parse --short HEAD 2>/dev/null || echo unknown)"
[ -z "$(git -C "$src" status --porcelain -- "$src" "$src/../principles" 2>/dev/null)" ] || version="$version + uncommitted changes"
[ -f "$dst/RUN-INFO.md" ] || cat > "$dst/RUN-INFO.md" <<'INFO'
# Run info

The lead fills this in when it starts. Write "unknown" rather than guess.

- Lead tool (e.g. Claude Code, Codex):
- Lead model:
- Effort level:
- Started:
- Finished:

## Agent version copied in
INFO
echo "- $(date '+%Y-%m-%d %H:%M'): Agent-Team $version" >> "$dst/RUN-INFO.md"
mkdir -p "$dst/research"
[ -d "$dst/.git" ] || git -C "$dst" init -q
echo "Ready: fill in $dst/BRIEF.md, then cd $dst && claude, and type Start"
