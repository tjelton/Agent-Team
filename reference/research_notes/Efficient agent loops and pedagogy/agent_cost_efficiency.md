# Token, Cost and Time Efficiency for AI Coding/Content Agents (Claude Code on a subscription, Codex on ChatGPT Plus, Gemini/Antigravity on Google AI Pro)

All sources were retrieved on **2026-12-20** unless marked otherwise. Prices and plan figures come from the earlier background note (`research_notes/Multi agent AI team approaches/plans_costs_efficiency.md`, retrieved 2026-12-19) and are not repeated here except where they matter to a mechanism. Vendor docs change monthly, so re-check them before relying on any specific number.

## 1. Prompt caching: mechanics across Claude, OpenAI and Gemini, and how loop design affects hit rate

### Takeaway
All three vendors cache by **exact prefix match**. A request is reused only up to the first byte that differs, so any change early in the prompt (tools → system → messages) invalidates everything after it. Cached input costs **5–10% of normal input** (Claude Opus 5.5 0.05x; OpenAI up to 95% off; Gemini 4 95% off). In an agent loop that re-sends 50–200k tokens on every tool call, **cache hit rate is the single biggest cost lever**. Anthropic treats cache-hit-rate drops in Claude Code as production incidents.

### Cited Findings

**Claude API mechanics** ([Anthropic prompt caching docs](https://platform.claude.com/docs/en/build-with-claude/prompt-caching))
- The cache covers the full prefix in a fixed order, **`tools` → `system` → `messages`**, up to the block marked with `cache_control`.
- Changing **tool definitions invalidates the whole cache**. Toggling web search or citations, or switching fast/standard speed, invalidates the system and messages layers. Changing `tool_choice`, adding or removing images, or changing thinking parameters invalidates the messages layer. Changing `output_config.effort` can invalidate messages, and on some models system/tools too. Setting effort explicitly to the model's default does not invalidate.
- **Automatic caching**: a single top-level `cache_control` moves the breakpoint forward as the conversation grows. It uses one of 4 breakpoint slots.
- **20-block lookback window**: if a turn adds ≥20 blocks past the last write, the cache misses. A run of consecutive `tool_use` or `tool_result` blocks counts as one position.
- Put the breakpoint on the **last block that stays identical** across requests. A timestamp in the final block means "a fresh cache write on every request and never a read."
- **Minimum cacheable prefix**: 512 tokens for Opus 5.5 / Sonnet 5.5 / Haiku 5.5 / Fable 5.x. 1,024 for Sonnet 5 / 4.6 and Opus 4.8. 4,096 for Opus 4.5/4.6 and Haiku 4.5. Below the minimum, nothing is cached and **no error** is returned.
- **TTL** is 5 minutes by default, or 1 hour. Write cost is 1.25x base (5m) or 2x base (1h). A 5m write pays back after one read, a 1h write after two (background note).
- **Isolation**: caches are per organization and per workspace on the Claude API, and need 100% identical segments. Some languages (Swift, Go) randomise JSON key order, which **breaks caches**.
- **Mid-conversation changes without busting the cache**: append a `{"role":"system"}` message, or add tools via `tool_addition` blocks (beta `inline-tools-2026-09-15`), instead of editing the top-level system prompt or tool list. On models with preserved thinking, editing earlier content can also cause a 400 error.
- Thinking blocks are preserved by default on Opus ≥4.5, Sonnet ≥4.6, Haiku 5.5 and all Fable models, so adding user content keeps the cache valid.

**Claude Code specifics** ([How Claude Code uses prompt caching](https://code.claude.com/docs/en/prompt-caching))
- Request layering: system prompt plus tool definitions, then project context (CLAUDE.md, auto memory, rules), then the conversation.
- **Editing CLAUDE.md mid-session does *not* bust the cache.** The file is read at session start and only reloads on `/clear`, `/compact` or restart. Nested and path-scoped CLAUDE.md files load on demand as conversation messages.
- **Cache-busting actions**:
  - switching models, which includes `opusplan` plan-mode toggles and skills/commands that set a different `model`
  - changing effort, except on Fable ≥5.1 / Opus 5.5 / Sonnet 5.5 / Haiku 5.5 with an API key or subscription, where the cache is kept
  - turning fast mode on or off; the first enable bills the whole conversation as a cache write at fast-mode price
  - connecting or removing MCP servers when tool search is off
  - enabling a plugin that provides MCP servers
  - denying a whole tool when tool search is off
  - compaction
  - many accumulated images
  - upgrading Claude Code
- **Cache-safe actions**: editing repo files, editing CLAUDE.md, changing permission mode, changing output style, invoking skills/commands, `/recap`, `/rewind`, spawning a subagent. A subagent has its own cache and doesn't disturb the parent's.
- **TTL on a subscription**: the main conversation gets **1 hour** while within plan usage. Subagents, workflows, teammates, compaction and titles get **5 minutes**. Once usage credits, an API key or a cloud provider apply, everything drops to 5 minutes. Overrides: `promptCacheTtl` / `CLAUDE_CODE_PROMPT_CACHE_TTL`, `subagentPromptCacheTtl` / `CLAUDE_CODE_SUBAGENT_PROMPT_CACHE_TTL`, `ENABLE_PROMPT_CACHING_1H=1`, `FORCE_PROMPT_CACHING_5M=1`.
- **Cache scope is effectively one machine plus one directory**, because the system prompt embeds memory paths and the working directory. Parallel sessions in the same directory can share a cache. Sequential sessions share only if the git-status snapshot matches.
- **Forks** inherit the parent prefix and read its cache. **Workflow fan-outs** hold all but the first same-prefix agent for up to 5 seconds so the others can read its cache.
- `/rewind` truncates to a prefix that is already cached, so it is cheaper than compaction for abandoning a wrong path.
- `/usage` shows a "Prompt cache (main)" line, e.g. "14 requests · 91% of input tokens from cache · 2 misses … likely cause: tool definitions changed" (v2.1.251+, likely-cause text v2.1.260+) ([Claude Code costs](https://code.claude.com/docs/en/costs)).

**Anthropic design lessons** ([Shihipar, "Prompt caching is everything", Claude blog, 30 Apr 2026](https://claude.dev/blog/lessons-from-building-claude-code-prompt-caching-is-everything/))
- Claude Code "runs alerts on prompt cache hit rate and declares SEVs if the rate is too low". "A few percentage points of cache miss rate can dramatically affect cost and latency."
- Rules:
  - Order the prompt static → dynamic.
  - Put updates (date, changed files, mode) into the next message as `<system-reminder>`, not into the system prompt.
  - Don't switch models mid-session. Use a subagent instead; the Explore agents run on Haiku.
  - Don't add or remove tools. Plan mode is implemented as `EnterPlanMode`/`ExitPlanMode` *tools*, and MCP tools are deferred stubs (`defer_loading: true`) kept in stable order.
  - Run compaction as a cache-sharing fork, so only the compaction prompt is uncached.
- Worked example: at **100k tokens into an Opus conversation, switching to Haiku for a simple question costs more than letting Opus answer**, because Haiku's cache has to be rebuilt. The compaction summary is ~20k tokens, and the compaction call reads the prefix at 1/10 of the input rate.

**OpenAI** ([OpenAI prompt caching guide](https://developers.openai.com/api/docs/guides/prompt-caching); page undated)
- Caching is **on by default**, with a 1,024-token minimum for GPT-5.6+. Requests are routed by a hash of the initial tokens, including tool definitions, plus `prompt_cache_key`. Above ~15 requests/minute per prefix, traffic can overflow-route and miss.
- Discount: "up to 95%". GPT-5.6+ cache reads cost 0.1x input, or 0.05x on some models such as GPT-6.2 Sol.
- GPT-5.6+ TTL options: `"30m"` (default, 1.25x write) or `"12h"` (2.5x write). Explicit breakpoints and `prompt_cache_options.prewarm` are also available. Older models offered `in_memory` (~5–10 min) or `24h`.
- Best practice:
  - Put stable content first.
  - **Append, don't rewrite history**; summarisation and truncation reset reuse.
  - Keep tool definitions and order stable. Use `tool_choice: "none"` or `allowed_tools` instead of removing tools, and `defer_loading` for tool search.
  - Monitor `cached_tokens` and `cache_write_tokens`.

**Gemini** ([Gemini API caching docs](https://aistudio.google.com/docs/caching))
- **Implicit caching is on by default for Gemini 2.5+**, with no storage fee. Explicit caches are available only on Gemini 3 and 2.5, **not Gemini 4**.
- Minimum prefix is **4,096 tokens** for Gemini 4 / 3.x and 2,048 for Gemini 2.5.
- Discount: **95% for Gemini 4**, 90% for Gemini 3.8 / 3.6 Flash.
- Gemini 4 evicted prefixes can move to SSD for up to 12h, with no fee and the same discount.
- **From 12 Jan 2027**, Gemini 4 cache writes cost 1.25x input and get a default minimum 5-minute TTL. Opt out per request with `cache_control={"mode":"off"}`. Batch jobs are excluded from the write charge for now.
- **Gemini 4 recomputes a trailing 2,050-token window at the standard rate**, so short follow-ups always pay for ~2k fresh tokens.
- Maximising hits:
  - Order the prompt as `thinking_level` → non-deferred `tools` → `system_instruction` → shared files.
  - Keep `thinking_level`, tools and file order identical.
  - Sort JSON keys.
  - Send same-prefix requests close together.
  - Track `total_cached_tokens / total_input_tokens`.

### Inferences
- **Illustrative arithmetic** (Opus 5.5 list prices from the background note): re-sending a 100k-token context costs $0.40 uncached ($4/MTok) vs $0.02 as a cache read ($0.20/MTok), **20x cheaper per turn**. A 50-tool-call task at 100k context costs ~$20 of input uncached vs ~$1 cached. Subscription allowance appears to be consumed on a similar basis: the Claude Code docs say long sessions "re-read that history at the cached token rate".
- Cache-friendly habits for this user:
  - Set model, effort and fast mode **at session start** and leave them.
  - Never put dates or volatile status in CLAUDE.md or AGENTS.md headers.
  - Keep MCP servers stable within a session.
  - Use subagents (not `/model`) to involve Haiku.
  - `/rewind` rather than re-prompt to abandon a path.
  - `/compact` at natural breaks while the cache is still warm (within the TTL), never after a long idle.
- For education content generation (lesson plans, item banks, rubrics), keep the large static material in a **stable cached prefix**: curriculum standards (e.g., Australian Curriculum descriptors), style guide, pedagogy rules and output schema. Put only the per-item request at the end. On Gemini 4 that prefix must be ≥4,096 tokens to cache at all; on Claude it must be ≥512.
- Gemini 4's 2,050-token recompute window and the new 1.25x write charge (Jan 2027) make very short, chatty turns relatively costlier on Gemini than on Claude.

### Gaps
- No vendor publishes typical cache hit rates for its own coding agent. The only figure found is the illustrative "91%" example line in Claude Code docs. No published cache hit-rate data was found for Codex or Antigravity.
- How exactly subscription allowances weight cached vs uncached tokens (Claude, ChatGPT, Google) is not published. Codex credits do price cached input at 1/20 of fresh input (e.g., Astra 200 vs 10 credits/MTok, background note), which suggests caching matters for Codex allowance too.

## 2. Context management: compaction vs /clear vs fresh sessions, tool-result clearing, memory, subagents, context rot

### Takeaway
Every token in context is re-paid on every turn, and longer context measurably degrades quality ("context rot"). Cheapest to most expensive: **`/clear` (free) < `/rewind` (reuses the cached prefix) < `/compact` at a warm cache (~1/10 input rate plus a ~20k summary) < compaction after the cache expires (full uncached re-read)**. Subagents keep verbose exploration out of the main context, but they spend their own tokens, so they save main-context tokens and quality more than total tokens. On the API, server-side tool-result clearing and the memory tool automate this, with a cache-invalidation trade-off.

### Cited Findings
- `/clear` "costs nothing". `/compact` "reads the conversation it summarizes, so compacting a large context is itself a large request" ([Claude Code costs](https://code.claude.com/docs/en/costs)). With a warm cache, a mid-session `/compact` "costs a fraction of what the context size suggests". After a break longer than the TTL it reprocesses history uncached, which is why compaction is most expensive on resumed sessions ([Claude Code prompt caching](https://code.claude.com/docs/en/prompt-caching)).
- Custom compaction focus: `/compact Focus on code samples and API usage`, or a "# Compact instructions" section in CLAUDE.md ([Claude Code costs](https://code.claude.com/docs/en/costs)).
- Idle compaction can run on 1-hour-TTL sessions. Disable it with `idleCompaction: false` (v2.1.290+) ([Claude Code prompt caching](https://code.claude.com/docs/en/prompt-caching)).
- **Background drains**:
  - session recap
  - idle compaction
  - prompt suggestions (mostly cache reads)
  - `/loop` scheduled tasks (full context each fire)
  - background-command check-ins
  - cross-session messages (`crossSessionInbound: hold` stops them)
  - goal check-ins (`CLAUDE_CODE_GOAL_CHECKIN_MINUTES=0` turns them off)
  - Source: [Claude Code costs](https://code.claude.com/docs/en/costs).
- **API tool-result clearing** (`clear_tool_uses_20250919`, beta `context-management-2025-06-27`):
  - It triggers at 100k input tokens by default, keeps the last 3 tool uses, and supports `clear_at_least` and `exclude_tools`.
  - Clearing **invalidates the cached prefix**. Anthropic advises using `clear_at_least` so the clear is "worth breaking your prompt cache".
  - Thinking-block clearing (`clear_thinking_20251015`) similarly trades cache hits for context space; `keep: "all"` maximises cache hits.
  - The token-counting example shows 70,000 → 25,000 input tokens after clearing.
  - Anthropic now recommends **server-side compaction (`compact_20260112`)** as the primary strategy, with context editing for fine control.
  - Combining clearing with the **memory tool** lets Claude write key details to files before results are cleared, and the API warns Claude as the threshold nears.
  - Source: [Anthropic context editing docs](https://platform.claude.com/docs/en/build-with-claude/context-editing).
- Compaction summary structure (task overview, current state, discoveries, next steps, context to preserve). The example compacts ~100k → ~2–3k tokens. Poor fits for compaction: tasks needing precise early recall, heavy server-side tool use, or exact state across many variables ([context editing docs](https://platform.claude.com/docs/en/build-with-claude/context-editing)).
- **Subagents**: "verbose output stays in the subagent's context while only a summary returns". However, "the subagent's own requests still draw on your usage", so pick a smaller model for subagents ([Claude Code costs](https://code.claude.com/docs/en/costs)). On a subscription, subagents get only a 5-minute cache TTL by default ([prompt caching](https://code.claude.com/docs/en/prompt-caching)).
- **Context rot** ([Chroma, 14 Jul 2025](https://www.trychroma.com/research/context-rot)):
  - 18 LLMs tested (GPT-4.1, Claude 4, Gemini 2.5, Qwen3). "Across all experiments, model performance consistently degrades with increasing input length."
  - "Even a single distractor reduces performance relative to the baseline", and four compound the effect.
  - On LongMemEval, focused prompts (~300 tokens) scored "significantly higher" than full prompts (~113k tokens) across all models.
  - Exact accuracy numbers are given only in charts.
- **Where agent tokens go**:
  - Bai et al. (arXiv 2604.22750, v1 Apr 2026, v4 10 Dec 2026; Brynjolfsson, Pentland, Mihalcea et al.) studied up to 12 frontier LLMs across 2 harnesses and 4 environments.
  - **Input tokens, not output, dominate cost.**
  - The most expensive run on a task typically uses ~2x the cheapest, and more tokens don't guarantee higher accuracy.
  - Similarly accurate models differ by **up to 3x** in consumption, and **the harness can change consumption several-fold** and reorder rankings.
  - Pre-execution budget alerts avoided ~31% of execution cost.
  - Source: [arXiv abstract](https://arxiv.org/abs/2604.22750).
  - A search snippet reported a larger 30x run-to-run variance; the abstract does not support it, so **do not cite 30x**.
- The SWE-Pruner paper reportedly finds Claude Sonnet 4.5 spends **76.1% of its token budget on read operations** on SWE-bench Verified (GLM-4.6: 67.5%) ([arXiv 2601.16746](https://arxiv.org/pdf/2601.16746)). This comes from a search summary and was not verified in the PDF.

### Inferences
- Exploration and reading, not writing, is where coding-agent tokens go. The biggest context wins are therefore **narrower reads**: specific prompts, LSP/code-intelligence plugins, codebase-overview skills, and grep-before-read. This matters more than squeezing the output.
- A practical policy for this user's education projects:
  - One task per session. `/clear` between unrelated lessons or modules.
  - A persistent `PROGRESS.md` / memory file so a fresh session restarts cheaply.
  - Subagents on Haiku/Sonnet for curriculum lookups, test runs and log triage.
  - `/compact` with explicit focus only when continuity really matters.
- On the API (e.g., a custom content-generation pipeline), prefer server-side compaction. Use tool-result clearing with a large `clear_at_least` so the cache isn't broken for small gains.

### Gaps
- No controlled measurement was found of total-token savings from subagent delegation vs a single agent in Claude Code. The vendor docs claim main-context savings only.
- No vendor-published figure was found for Claude Code's auto-compact threshold as a percentage. The docs refer to a configurable "auto-compact window" without a default value on the pages retrieved.
- No comparable compaction/caching documentation was retrieved for Codex CLI or the Antigravity CLI.

## 3. Model routing, cascades and effort/reasoning budgets

### Takeaway
Routing easy work to cheap models saves **2–4x (RouteLLM) up to 50–98% (FrugalGPT)** in research settings. The savings hinge entirely on a reliable quality check. In agent loops the cheapest "router" is structural: run the orchestrator on Opus at default/medium effort, and send exploration and bulk work to Haiku/Sonnet subagents, GPT-6 Luna or Gemini Flash. Effort/reasoning level is the second dial. Opus 5.5 now **defaults to `medium`**, Anthropic says most of the gain is already present at `high`, and `max` "often [gives] only a small gain". Don't switch models or effort mid-session in ways that break the cache.

### Cited Findings
- **FrugalGPT** cascade (cheap model first, escalate when a learned scorer rejects): cost savings of **50–98%** vs the best single LLM at matched accuracy, dataset-dependent ([arXiv 2305.05176](https://arxiv.org/pdf/2305.05176)).
- **RouteLLM** (router trained on preference data): "over 2x cost savings" with minimal quality loss in the paper ([arXiv 2406.18665](https://arxiv.org/html/2406.18665v2)). A Stanford review reports **3.66x savings at 95% of GPT-4 quality on MT-Bench**, from a different setup ([Stanford review](https://web.stanford.edu/~shuhuiq/blog/review-routing-cascades.html)). The same review concludes "everything rests on the quality estimate", and API-price savings may not transfer to latency-based settings ([arXiv 2606.27457](https://arxiv.org/pdf/2606.27457)).
- **Claude effort levels** ([Anthropic effort docs](https://platform.claude.com/docs/en/build-with-claude/effort)):
  - Levels are `low` / `medium` / `high` / `xhigh` / `max`. **Opus 5.5 and Haiku 5.5 default to `medium`**; other models default to `high`.
  - Opus 5.5: "Start with `medium`, the default"; adaptive thinking is always on.
  - Sonnet 5.5: for agentic coding, "start with `medium` for well-specified tasks and move to `high` for harder or longer ones".
  - Haiku 5.5: `medium` for most work including agentic coding; at `low`, in long agent prompts, "the model is more likely to skip a search, stop early, or skip a check".
  - Fable 5.2: "Most of the gain in capability is already present at `high`"; `max` "runs slower and costs more than at `xhigh`, often for only a small gain".
  - Effort applies to **all output tokens**, including tool calls. Lower effort means "fewer and terser tool calls".
  - Per-message effort (system message in `messages`) **preserves the cache** on Opus 5.5, Sonnet 5.5, Haiku 5.5 and Fable.
  - **Task budgets** give an advisory token budget for a whole agent loop.
- Claude Code: thinking tokens are billed as output, and "the default budget can be tens of thousands of tokens per request". Lower it with `/effort`. Use `MAX_THINKING_TOKENS` only for fixed-budget models ([Claude Code costs](https://code.claude.com/docs/en/costs)). `/usage` may recommend e.g. "40% Switch from max to high effort · /effort high", and the `f` key applies it ([Claude Code costs](https://code.claude.com/docs/en/costs)).
- Use `model: haiku` for simple subagents, because subagents otherwise inherit Opus. `opusplan` (Opus in plan mode, Sonnet for execution) is a model switch on each toggle and starts a fresh cache ([Claude Code costs](https://code.claude.com/docs/en/costs); [prompt caching](https://code.claude.com/docs/en/prompt-caching)).
- **Codex**: on Plus, GPT-6 Luna allows ~350–3,000 local messages per 5h vs ~18–150 for GPT-6.3 Astra, roughly a **20x difference in allowance**. "If ChatGPT switches to higher reasoning, that step counts toward your allowance". Fast mode costs 2x and Ultrafast 6–8x ([ChatGPT Codex pricing](https://learn.chatgpt.com/docs/pricing)).
- **Gemini**: `thinking_level` sits at the very front of the cacheable prefix, so changing it busts the implicit cache ([Gemini caching docs](https://aistudio.google.com/docs/caching)). Antigravity quota is "task-complexity-weighted" (background note, [antigravity.google/docs/plans](https://antigravity.google/docs/plans)).
- **Overthinking evidence** (from search summaries; abstracts not individually verified):
  - A benchmark of 53 LLMs found reasoning models averaged ~6,780 output tokens vs 378 for standard models, without accuracy gains ([arXiv 2507.04023](https://arxiv.org/pdf/2507.04023v3)).
  - OckBench defines an "overthinking tax": a smaller model can cost more if it emits long, low-yield traces ([arXiv 2511.05722](https://arxiv.org/pdf/2511.05722)).
  - "The Danger of Overthinking" studies the reasoning-action trade-off in agentic tasks ([arXiv 2502.08235](https://arxiv.org/pdf/2502.08235)).
  - Survey: [Stop Overthinking, arXiv 2503.16419](https://arxiv.org/pdf/2503.16419).
- Anthropic's general guidance: start with Opus, then try lower effort or Sonnet/Haiku and "compare the cost per completed task" (background note, [Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing)).

### Inferences
- For a subscription user, "routing" means:
  - Opus 5.5 at **medium** as controller.
  - `high` only for hard architecture or debugging sessions, chosen *at session start*.
  - Haiku 5.5 subagents for search/read/summarise.
  - Sonnet 5.5 subagents for routine implementation.
  - Codex on **GPT-6 Luna / Terra** for bulk content (question variants, alt-text, translations), keeping GPT-6.3 Astra for the domains where it is clearly stronger.
  - Gemini Flash (cheap until 31 Dec 2026; price doubles 1 Jan 2027) for long-document reading.
- Cascades with automated checks fit education content well: run a cheap model first and escalate on failure. Example checks: schema validation, answer-key verification by executing code, readability-level checks, rubric-alignment checks by a second model.
- Effort is a stronger lever than model choice *within* a cached session. On Opus 5.5 / Sonnet 5.5 / Haiku 5.5 in Claude Code, effort changes no longer break the cache, but model changes still do.

### Gaps
- No public cost/quality curves per effort level were found for Opus 5.5, GPT-6.x reasoning effort or Gemini 4 `thinking_level` on coding benchmarks. Vendors publish qualitative guidance only.
- No published study applies RouteLLM/FrugalGPT-style routing *inside* coding-agent loops (vs single-turn QA) with 2025–2026 frontier models.

## 4. Tool and output efficiency: tool definitions, tool search, code execution, hooks, batch

### Takeaway
Tool definitions can eat **55–134k tokens** before a conversation starts. **Tool search / deferred loading cuts this by ~85%** and *improved* accuracy in Anthropic's tests. **Code execution / programmatic tool calling** cuts tokens 37% on average (and up to 98.7% in a best-case example) by filtering data in a sandbox. CLI tools beat MCP servers on context cost. Hooks that pre-filter output reduce "tens of thousands of tokens to hundreds". For non-interactive bulk work, **batch APIs give 50% off and stack with caching**.

### Cited Findings
- **Tool definition bloat** ([Anthropic, "Advanced tool use", 24 Nov 2025](https://www.anthropic.com/engineering/advanced-tool-use)):
  - 5 MCP servers / 58 tools ≈ **55k tokens** (GitHub 35 tools ≈ 26k; Slack ≈ 21k). Jira alone ≈ 17k.
  - Anthropic has seen **134k tokens** of definitions before optimisation.
- **Tool Search Tool** ([same](https://www.anthropic.com/engineering/advanced-tool-use)):
  - Upfront cost drops to ~500 tokens, ~8.7k total with 3–5 tools loaded. That is an **85% reduction in token usage** (191.3k vs 122.8k context left).
  - MCP-eval accuracy rose: Opus 4 49% → 74%, Opus 4.5 79.5% → 88.1%.
  - Use it when definitions exceed ~10k tokens or there are 10+ tools.
- **Programmatic Tool Calling**: average tokens on complex research tasks went from 43,588 → 27,297 (**−37%**). Orchestrating 20+ calls in one code block eliminates 19+ inference passes. Accuracy rose (internal retrieval 25.6% → 28.5%; GIA 46.5% → 51.2%). Use it for ≥3 dependent calls or large datasets where only aggregates are needed ([same](https://www.anthropic.com/engineering/advanced-tool-use)).
- **Tool use examples**: 72% → 90% accuracy on complex parameters, using 1–5 examples per tool ([same](https://www.anthropic.com/engineering/advanced-tool-use)).
- **Code execution with MCP** ([Anthropic, 4 Nov 2025](https://www.anthropic.com/engineering/code-execution-with-mcp)):
  - MCP tools are presented as code files; the agent reads only the files it needs and filters data in the sandbox.
  - Example: **150,000 → 2,000 tokens (−98.7%)**. A 10,000-row sheet is reduced to 5 rows seen by the model.
  - Caveats: this is one illustrative example, not a benchmark, and it needs a secure sandbox with "operational overhead".
- **Claude Code**:
  - "MCP tool definitions are deferred by default", so only names and server instructions enter context.
  - CLI tools (`gh`, `aws`, `gcloud`) "are still more context-efficient than MCP servers".
  - Disable unused servers via `/mcp` and check `/context`.
  - Code-intelligence (LSP) plugins replace "a grep followed by reading multiple candidate files" with a single go-to-definition call.
  - Hooks: grep a 10,000-line log for ERROR "reducing context from tens of thousands of tokens to hundreds". The doc gives an example PreToolUse hook that pipes test output through `tail -n 100`.
  - Keep CLAUDE.md under 200 lines and move workflows into on-demand skills.
  - Source: [Claude Code costs](https://code.claude.com/docs/en/costs).
- **Codex** tips: "Reduce the size of your AGENTS.md" (nest files per directory), "Disable MCP servers when you don't need them", "Limit source material", "Match the output to the need" ([ChatGPT Codex pricing](https://learn.chatgpt.com/docs/pricing)). OpenAI's API supports `defer_loading` for tool search ([OpenAI prompt caching](https://developers.openai.com/api/docs/guides/prompt-caching)).
- **Batch**:
  - Claude, OpenAI and Gemini batch APIs are all **50% off**. Claude caching and batch discounts **stack**; for example, Opus 5.5 batch costs $2/$10 per MTok vs $4/$20 (background note, [Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing)).
  - OpenAI Flex is also 50% off.
  - Gemini 3.1 Pro's cache discount is 80% on Batch/Flex vs 90% on Standard ([Gemini caching](https://aistudio.google.com/docs/caching)).
- Web fetch: cap with `max_content_tokens`. A docs page is ~25k tokens and a PDF ~125k (background note, [Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing)).

### Inferences
- For education projects, the non-interactive bulk jobs should go through **Batch API plus a cached prefix** on API credits (Max/Ultra include API credits), not through the interactive subscription agent. That covers generating 500 quiz items, rewriting texts at multiple reading levels, and producing feedback exemplars. This gives roughly a 50% discount on top of a ~90–95% input discount.
- Keep the MCP footprint minimal: use `gh` instead of a GitHub MCP server, and load education-specific MCPs (LMS, Google Classroom) only in sessions that need them, set at session start.
- A "test-output filter" hook and a "codebase/curriculum overview" skill are cheap, one-off investments with recurring savings.

### Gaps
- No independent (non-Anthropic) replication of the tool-search or code-execution savings was found.
- No published token-cost figures were found for Antigravity tool or MCP overhead.

## 5. Stretching subscription allowances (Claude Pro/Max, ChatGPT Plus Codex, Google AI Pro)

### Takeaway
None of the three vendors publishes token allowances. All use 5-hour windows plus weekly caps (Claude Ultra and ChatGPT Pro have no 5-hour limit). Allowance burns fastest with:
- big models
- high effort / reasoning
- fast modes (Codex 2–8x)
- long uncleared sessions
- cache misses after idle
- parallel agents and teams (Claude agent teams ≈7x)
- cloud tasks (Codex)
- images (Codex 3–5x)

Every vendor's own tips amount to: smaller context, smaller model, fewer tools, local over cloud, and watching the usage dashboard.

### Cited Findings
- **Claude**:
  - Session and weekly limits are shared across all models and with claude.ai, so switching model doesn't restore access. Only the model-specific "Opus/Sonnet limit" can be worked around by switching family.
  - Usage credits continue past the limit (`/usage-credits`). Claude Code v2.1.234+ can **wait and auto-continue after reset** (`autoContinueAtUsageLimit`).
  - `/usage` attributes recent usage to skills, subagents, plugins, MCP servers and `/loop` tasks, with 24h/7d views and fix recommendations.
  - Source: [Claude Code costs](https://code.claude.com/docs/en/costs).
- Claude agent teams use "approximately 7x more tokens than standard sessions when teammates run in plan mode", scaling roughly with team size ([Claude Code costs](https://code.claude.com/docs/en/costs)).
- Going over plan limits drops Claude Code's main conversation to a **5-minute cache TTL**, which raises the miss rate after short breaks unless you set `promptCacheTtl: 1h` ([prompt caching](https://code.claude.com/docs/en/prompt-caching)).
- **Codex on Plus**:
  - Per 5h: Astra 18–150, Sol 17–180, Terra 35–285, Luna 350–3,000 local messages. "Weekly limits may also apply."
  - Local messages and cloud chats share one allowance. "Cloud tasks may use more of your allowance than local messages."
  - Image generation costs 3–5x and audio counts as 20 input tokens per second.
  - "Prompt length alone isn't a reliable estimate", because model, context, reasoning, tools, retrieval and caching all matter.
  - Source: [ChatGPT Codex pricing](https://learn.chatgpt.com/docs/pricing).
- **Google AI Pro / Antigravity**: Pro refreshes every 5 hours up to a weekly cap, and quota is task-complexity-weighted. Pro/Ultra can buy AI credits, and a personal AI Studio key can be plugged in (BYOK) (background note, [Antigravity plans](https://antigravity.google/docs/plans)). Gemini CLI no longer serves consumer subscriptions as of 18 Jun 2026 (background note).

### Inferences
- **Practical playbook**:
  1. Run Opus 5.5 at the default medium effort. Raise to `high` only for specific hard sessions.
  2. Use Haiku subagents for exploration.
  3. `/clear` between tasks.
  4. Avoid leaving sessions idle with `/loop`, background commands or goals running.
  5. Avoid agent teams except for clearly parallel, high-value work.
  6. Push bulk generation to Codex on Luna/Terra (local, not cloud, standard speed) or to batch API jobs.
  7. Use Antigravity for long-document reading and Deep Research.
- Stagger work across vendors' independent 5-hour windows. When Claude's window is exhausted, switch to Codex/Antigravity rather than buying usage credits. Use Claude Code's auto-continue for long unattended tasks.
- Check `/usage` (Claude) and the Codex dashboard weekly. Act on any `/usage` recommendation row above 10%.

### Gaps
- No official token or hour equivalents exist for any plan's 5-hour or weekly window in Dec 2026. Anthropic's 2025 hour estimates are outdated (background note).
- Whether cached tokens count less against Claude/ChatGPT subscription allowances (as they do for Codex credits) is not documented.
- No published Antigravity per-request quota numbers were found.

## 6. Measuring efficiency: metrics and tooling

### Takeaway
The right unit is **cost (or allowance) per completed, verified task**, not tokens per message. Research shows token use varies up to ~2x run-to-run, up to 3x between similarly accurate models, and several-fold by harness, so measure on your own tasks. Claude Code has strong built-in telemetry: `/usage` with cache stats and attribution, `/insights`, the status line `prompt_cache` fields, OpenTelemetry, and `--max-budget-usd`. ccusage reconstructs 5-hour blocks from local logs.

### Cited Findings
- Anthropic: "compare the cost per completed task" when choosing model and effort (background note, [Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing)).
- Bai et al.: token use only weakly tracks human-labelled difficulty. Harness choice changes consumption several-fold. Pre-execution prediction with budget alerts avoided ~31% of cost ([arXiv 2604.22750](https://arxiv.org/abs/2604.22750)).
- **Claude Code tools** ([Claude Code costs](https://code.claude.com/docs/en/costs); [prompt caching](https://code.claude.com/docs/en/prompt-caching)):
  - `/usage` session block shows estimated cost, API vs wall time, and usage by model (input/output/cache read/cache write).
  - "Prompt cache (main)" line: hit %, misses with likely cause, warm/cold.
  - Plan breakdown with attribution and recommendations.
  - Spinner token count (live output tokens for the current turn).
  - `/insights` HTML report on friction across up to 200 sessions. Its tokens count against your plan.
  - Status line `current_usage` / `prompt_cache` fields.
  - `claude -p ... --output-format json` exposes `usage.cache_creation.ephemeral_1h_input_tokens` / `ephemeral_5m_input_tokens`.
  - `--max-budget-usd` caps spend.
  - OpenTelemetry exports per-user/session token, cost and cache read/creation metrics.
  - On subscriptions, the `/usage` "Estimated cost" figure is at list price and "isn't your bill".
- **ccusage** (community, ryoppippi): reads local Claude Code JSONL logs and gives daily, monthly, session and **`blocks`** reports grouped into 5-hour windows, plus a `--live` burn-rate dashboard. Its 5-hour grouping is a local reconstruction, not Anthropic's official window. An unrelated PyPI package shares the name ([ccusage docs](https://www.mintlify.com/ryoppippi/ccusage/features/blocks-reports); [ccusage blocks command](https://www.mintlify.com/ryoppippi/ccusage/api/commands/blocks)).
- OpenAI: track `cached_tokens` / `cache_write_tokens` ([OpenAI caching](https://developers.openai.com/api/docs/guides/prompt-caching)). Codex: "Check the dashboard every week or two" ([Codex pricing](https://learn.chatgpt.com/docs/pricing)). Gemini: track `total_cached_tokens / total_input_tokens` ([Gemini caching](https://aistudio.google.com/docs/caching)).
- Enterprise Claude Code baseline is ~$13 per developer per active day and $150–250/month, under $30/day for 90% of users ([Claude Code costs](https://code.claude.com/docs/en/costs)).

### Inferences
- Suggested metric set for this user's agent team:
  1. **Cost or allowance-% per accepted deliverable**, e.g. per lesson module passing tests and pedagogy review.
  2. **Cache-read share of input** (target 85–90%+; the docs' example shows 91%).
  3. **Tokens per task by role** (controller vs subagents), from `/usage` attribution.
  4. **Rework rate**, i.e. tasks needing a second session.
  5. **Wall time vs API time**.
- Log these per project in a simple CSV from `claude -p --output-format json` and the Codex dashboard. Re-run an effort sweep (medium vs high) on 5–10 representative education tasks before standardising.

### Gaps
- No equivalent built-in telemetry was documented for Codex CLI or Antigravity CLI beyond usage dashboards; these were not researched in depth.
- No public benchmark was found that reports cost per *pedagogically validated* education artefact. That would need the user's own evaluation harness.
