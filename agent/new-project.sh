#!/usr/bin/env bash
# Usage: agent/new-project.sh <folder>
# Copies the generic agent into a new project folder and starts a git repo there.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
dst="$1"
mkdir -p "$dst"
cp -R "$src/AGENTS.md" "$src/CLAUDE.md" "$src/helpers" "$src/playbooks" "$src/prompts" "$src/scripts" "$dst/"
# Claude Code adapter: build .claude/agents/ from the plain helper prompts
mkdir -p "$dst/.claude/agents"
while IFS=$'\t' read -r name desc tools; do
  { printf -- '---\nname: %s\ndescription: %s\ntools: %s\n---\n' "$name" "$desc" "$tools"
    cat "$src/helpers/$name.md"; } > "$dst/.claude/agents/$name.md"
done < "$src/helpers/_meta.tsv"
[ -f "$dst/BRIEF.md" ] || cp "$src/BRIEF.template.md" "$dst/BRIEF.md"
[ -f "$dst/BRIEF-HISTORY.md" ] || printf '# Brief history\n\nEverything the user said about the brief, word for word, oldest first. Append only.\n' > "$dst/BRIEF-HISTORY.md"
mkdir -p "$dst/research"
[ -d "$dst/.git" ] || git -C "$dst" init -q
echo "Ready: fill in $dst/BRIEF.md, then cd $dst && claude, and type Start"
