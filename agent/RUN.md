# Starting a run

How to set up a project and start its lead, with any tool. Run from the Agent-Team folder.

## 1. Make the project

```
agent/new-project.sh experiments/<name>
```

This copies the agent in, creates `BRIEF.md` (with an Inbox), `BRIEF-HISTORY.md` and
`RUN-INFO.md` (agent version now, model and effort filled in by the lead), and starts a git
repo. It also copies your feedback log to `helpers/owner-feedback.md` for the owner's-eye
helper, so the helper and review tools you choose below can read it.

Fill in the brief by dictating (see the rules at the top of `BRIEF.md`), then commit the
starting point:

```
cd experiments/<name> && git add -A && git commit -m "Starting point"
```

## 2. Choose who does what

`tools.env` in the project says which tool runs the helpers and the independent review.
The reviewer should be a different vendor from the lead. With no file, helpers use
whatever is installed (Claude first) and the review tries Codex, then Antigravity, then
Claude.

| Lead | tools.env |
|---|---|
| Claude | `REVIEW_TOOL=codex` (helpers run as Claude subagents) |
| Codex (GPT) | `HELPER_TOOL=codex` and `REVIEW_TOOL=claude` |

Helpers and the review stop after 30 minutes. To change that, set `HELPER_TIMEOUT` or
`REVIEW_TIMEOUT` (seconds) in `tools.env`. Run by script, a Claude helper can use its listed
tools without asking, which for `qa-tester` includes running commands.

## 3. Start the lead

Keep anything the lead shouldn't see (other runs, your notes on them) out of its
folder's parent, or move it aside for the run.

**Claude Code**
```
cd experiments/<name> && claude
```
Check `/model` (e.g. Opus, medium effort), then type **Start**.

**Codex**
```
cd experiments/<name> && codex -m gpt-6.3-astra -c model_reasoning_effort="medium" --search --approve-for-me --disable external_agent_memory_import
```
Type **Start**. `--search` turns on web search for research; `--disable
external_agent_memory_import` stops it importing other agents' memory. If it gets stuck on
a permission, approve it; if its shell hangs, quit (Ctrl+C twice) and run
`codex resume --last` with the same flags.

## 4. After the run

The lead ends by asking for your feedback and saving it in `FEEDBACK.md`. Then, from the
Agent-Team folder, follow `agent/RETRO.md`.
