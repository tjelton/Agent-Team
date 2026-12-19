# Plans, Costs & Efficiency for an Individual Multi-Agent AI Setup (Claude + Google + OpenAI), as of Dec 2026

All figures below were retrieved on **2026-12-19** from the URL cited, unless another date is given. Prices and limits in this market change monthly. Model names have moved on a lot since 2025: Claude Fable/Opus/Sonnet/Haiku 5.x; Gemini Carbon/Neon/Helium/Hydrogen and Gemini 3.x Flash; GPT-6.x Astra/Sol/Terra/Luna. Re-check the official pages before buying anything.

## 1. Consumer/dev subscription plans and the agentic usage they include

### Takeaway
All three vendors now use the same structure: a ~US$20 tier, a ~US$100 "5x" tier, and a ~US$200 "20x" tier, each with rolling 5-hour windows plus a weekly cap. None of them publishes exact token allowances. Claude's $20 Pro and ChatGPT's $20 Plus both include a serious coding agent (Claude Code, Codex). Google AI Pro now includes Antigravity (agent IDE + CLI). Since June 2026, Gemini CLI no longer serves consumer subscriptions.

### Cited Findings

**Anthropic / Claude** ([claude.com/pricing](https://claude.com/pricing))
- Free: $0, "limited usage" per 5 hours and per week, **no Claude Code**.
- Pro: **$20/mo** ($17/mo billed annually at $200). Includes Claude Code. This is the 1x base usage, per 5 hours and per week.
- Max: **$100/mo**, "5x Pro usage" per 5 hours and per week, **plus $100/mo of API credits**.
- **"Ultra": $200/mo**. "No 5-hour limit" for verified accounts and "10x Pro usage" every week, **plus $200/mo of API credits**. (This looks like the old Max 20x tier under a new name. The fetch summarised it as "Max 20x (listed as 'Ultra')". The Claude Code docs refer to "Pro, Max, and Ultra" plans: [code.claude.com/docs/en/costs](https://code.claude.com/docs/en/costs).)
- Team Standard: $25/seat monthly ($20 annual). Team Premium: $125/seat ($100 annual) with 5x the Standard usage. Team includes up to $500/mo of pooled API credits.
- Usage limits "depend on the model used, chat length, and file size", and **no absolute token or message counts are published** ([claude.com/pricing](https://claude.com/pricing)).
- Limits are shared across claude.ai and Claude Code. Session limits and weekly limits apply "across all models", so switching models does not restore access. A model-specific "Opus limit"/"Sonnet limit" can be worked around by switching model family. **Usage credits** (pay-as-you-go past the limit, with an optional monthly spend cap) are managed via `/usage-credits`. `/usage` shows which subagents, skills, MCP servers and loops are consuming the plan ([Claude Code costs doc](https://code.claude.com/docs/en/costs)).
- The Claude API itself has **no free tier**. Minimum credit purchase is $5. Max/Ultra/Team subscribers can claim their monthly included API credits ([platform.claude.com pricing](https://platform.claude.com/docs/en/about-claude/pricing)).
- Historical context: weekly limits started on Aug 28, 2025. Anthropic's original estimates were $100 Max ≈ 140–280 h Sonnet 4 / 15–35 h Opus 4 per week, and $200 Max ≈ 240–480 h Sonnet / 24–40 h Opus ([TechCrunch, Jul 2025](https://techcrunch.com/2025/07/28/anthropic-unveils-new-rate-limits-to-curb-claude-code-power-users/)). These are **outdated**. A DataCamp guide says Anthropic doubled subscription limits in May 2026 and removed peak-hour reductions, but I could not verify this against Anthropic ([DataCamp](https://www.datacamp.com/tutorial/claude-code-usage-limits)).

**Google AI** ([gemini.google/subscriptions](https://gemini.google/subscriptions/), which served AU pricing)
- Free: A$0, auto model selection, Deep Research included (no limits stated).
- Google AI Plus: **A$7.99/mo**, Gemini Helium plus limited Omni Flash, 2x Free limits, 400 GB.
- Google AI Pro: **A$32.99/mo**, Helium/Neon/Omni Flash, "entry rate limits to agent model in Google Antigravity", 4x Free limits, 5 TB, 1,000 Flow credits.
- Google AI Ultra: **A$149.99/mo (5x Pro limits)** or **A$329.99/mo (20x Pro limits)**, highest Carbon access, 20 TB+, YouTube Premium Family, Project Genie.
- USD for Ultra (third-party): $100/mo (5x) and $200/mo (20x, down from $250) since May 2026 ([topai.one](https://topai.one/gemini/google-ai-pro-vs-ultra/); [enjoy.dev](https://enjoy.dev/blog/google-ai-pro-vs-ultra-antigravity/)). Business: Team Standard US$25/seat monthly ($20 annual), Team Premium $125 ($100 annual), Enterprise from $35 ($30 annual) ([gemini.google/subscriptions](https://gemini.google/subscriptions/)).
- **Antigravity quotas** ([antigravity.google/docs/plans](https://antigravity.google/docs/plans)):
  - Free/Plus: "a meaningful quota, refreshed weekly", Helium + Hydrogen models only.
  - Pro: refreshes every 5 hours up to a weekly cap, and includes frontier Gemini (Neon, Carbon, Helium, Hydrogen) plus paid-tier third-party models.
  - Ultra: "highest weekly rate limits", full frontier + partner models.
  - All plans include Antigravity CLI. Quota is task-complexity-weighted ("more complex tasks consume more quota").
  - Pro/Ultra can buy AI credits for overage at "standard Gemini Enterprise consumption pricing".
  - Personal AI Studio API keys can be plugged in (BYOK) for local conversations; the CLI accepts `GEMINI_API_KEY`.
  - **Google Workspace subscriptions do not include Antigravity usage.**
- **Gemini CLI**: replaced by Antigravity CLI on **June 18, 2026** for unpaid-tier and Google One (AI Pro/Ultra) users. It still works with paid Gemini API / Vertex keys ([The Register, May 20 2026](https://www.theregister.com/ai-ml/2026/05/20/bye-bye-gemini-cli-google-nudges-devs-toward-antigravity/5243605); [geminicli.com/plans](https://geminicli.com/plans/)). Gemini CLI quota docs list 250 requests/user/day (Flash only) for a free API key, but that page appears stale and conflicts with other sources ([geminicli.com quota docs](https://geminicli.com/docs/resources/quota-and-pricing)). Free users report aggressive 429 rate limits after the migration ([Google AI dev forum](https://discuss.ai.google.dev/t/feature-request-add-gemini-3-5-flash-minimal-lite-for-free-tier-antigravity-cli-and-app-workflows/168437)).
- **Jules** (async cloud coding agent): 15 tasks/day free, 100 on Pro, 300 on Ultra, according to third-party summaries only ([search summary of laracopilot / reviewramble etc.](https://www.reviewramble.com/tools/google-antigravity)). Not verified on a Google page.

**OpenAI / ChatGPT** ([chatgpt.com/pricing](https://chatgpt.com/pricing), served in AUD; [learn.chatgpt.com/docs/pricing](https://learn.chatgpt.com/docs/pricing), USD)
- Free: $0, "limited Codex access on desktop", GPT-6 Luna in Codex.
- Go: **US$8 / A$13**, same Codex model access as Free.
- Plus: **US$20 / A$30**, "expanded access to Codex on desktop, web, and mobile", "expanded deep research", GPT-6.3 reasoning.
- Pro: **US$100, $200 or $500 per month** (AU page: "from A$155"). "Pro plans currently have no five-hour limit". Weekly limits exist but are not quantified. Includes "maximum deep research".
- Business: US$25/user monthly ($20 annual), same 5-hour Codex estimates as Plus, with $20 (Standard) / $100 (Premium) per seat of monthly API credits pooled up to $500 ([openai.com/api/pricing](https://openai.com/api/pricing/)).
- **Codex local-message estimates per 5 hours (Plus/Business)**: GPT-6.3 Astra 18–150; GPT-6.2 Sol 17–180; GPT-6.1 Terra 35–285; GPT-6 Luna 350–3,000. Cloud tasks "may use more of your allowance." Weekly figures are not published ([learn.chatgpt.com/docs/pricing](https://learn.chatgpt.com/docs/pricing)).
- **Codex credits** extend usage past limits. "A typical Codex task with GPT-6.2 Sol may use 2–15 credits."
  - Credit rates per 1M tokens (input/cached/output): GPT-6.3 Astra 200/10/1,000; GPT-6.2 Sol 50/2.5/250; GPT-6 Luna 2.5/0.25/12.5.
  - Fast mode costs 2–2.5x allowance and Ultrafast 6–8x (Pro/Enterprise only). Image generation uses 3–5x ([learn.chatgpt.com/docs/pricing](https://learn.chatgpt.com/docs/pricing)).
- Deep research limits per plan are described only qualitatively ("Limited" / "Expanded" / "Maximum") ([chatgpt.com/pricing](https://chatgpt.com/pricing)).

### Inferences
- For a solo developer, the $20 tiers of Claude and ChatGPT each give a real coding agent. Google AI Pro (≈A$33) adds Antigravity plus lots of storage. A "3 x entry tier" stack costs roughly US$60/mo (≈A$95: A$30 ChatGPT + A$32.99 Google + Claude Pro, whose AUD price was not retrieved).
- ChatGPT Pro's $100 tier (no 5-hour limit) and Claude's $100 Max are now directly comparable "heavy-use" tiers. Claude's $100/$200 tiers also bundle equal-value API credits, which matters if you script your own agents against the API.
- Gemini CLI is no longer the free workhorse it was in 2025. The free Google path is now Antigravity's weekly-refreshed quota (Helium/Hydrogen only) or a free AI Studio API key.

### Gaps
- Claude Pro/Max/Ultra prices in AUD were not retrieved, and Anthropic's support article on Max usage returned 404. No current official hours/messages estimates exist for Claude weekly limits.
- USD prices for Google AI Plus/Pro (individual) were not shown, because the page geo-served AUD. Official Antigravity request counts are not published.
- Jules quotas, and whether Jules is still a separate product after the Antigravity consolidation, were not verified on an official page.
- ChatGPT weekly Codex limits and per-plan deep-research counts are not published.

## 2. API pricing: flagship and cheap models, batch and caching discounts

### Takeaway
At the API level, the frontier models of all three vendors cluster at ~$4–10 input / $20–50 output per MTok. The mid-tier "workhorse" models (Claude Sonnet 5.5, GPT-6.x Sol, Gemini Helium/Hydrogen) sit at ~$1.50–2 / $7.50–10. The cheap tiers (Claude Haiku 5.5, GPT-6 Luna, Gemini Flash-Lite) are ~$0.10–0.30 / $0.50–2.50. All three offer **50% off for batch** and **90–97.5% off cached input**. Only Google has a meaningful free API tier.

### Cited Findings

**Claude API** (USD per MTok, [platform.claude.com pricing](https://platform.claude.com/docs/en/about-claude/pricing))

| Model | Input | 5m cache write | Cache hit | Output | Batch in/out |
|---|---|---|---|---|---|
| Fable 5.2 (top) | $8 | $10 | $0.20 (0.025x) | $40 | $4 / $20 |
| Opus 5.5 | $4 | $5 | $0.20 (0.05x) | $20 | $2 / $10 |
| Sonnet 5.5 | $2 | $2.50 | $0.10 (0.05x) | $10 | $1 / $5 |
| Haiku 5.5 (≤100k prompt) | $0.10 | $0.125 | $0.01 | $0.50 | $0.05 / $0.25 |
| Haiku 5.5 (>100k prompt) | $0.50 | $0.625 | $0.05 | $2.50 | $0.25 / $1.25 |

- Cache write costs 1.25x base (5-minute TTL) or 2x (1-hour TTL). A 5-minute cache pays for itself after one read, a 1-hour cache after two. Caching and batch discounts **stack**.
- Claude 4.6+ models (except Haiku 5.5) get the 1M-token context at standard price.
- Fast mode (Opus 5.5: $8/$40) is up to 2.5x faster output.
- Web search costs $10 per 1,000 searches. Web fetch is free beyond token cost.
- Claude 4.7+ tokenizer produces **~30% more tokens** for the same text.
- Managed Agents: tokens plus $0.08 per session-hour runtime.
- Anthropic's own advice: start with Opus 5.5, then try lower effort or Sonnet 5.5 / Haiku 5.5 and "compare the cost per completed task".

**OpenAI API** (Standard tier, ≤272K context, per 1M tokens, [developers.openai.com/api/docs/pricing](https://developers.openai.com/api/docs/pricing))
- Flagships:
  - gpt-6.3-astra $8 in / $0.40 cached / $40 out
  - gpt-6.2-sol & gpt-6.1-sol $2 / $0.10 / $10
  - gpt-6.1-terra $1 / $0.05 / $5
  - **gpt-6-luna $0.10 / $0.01 / $0.50**
  - gpt-5.5-pro $30 / $180
  - gpt-5.3-codex $1.75 / $0.175 / $14
- Cheaper older models: gpt-5.4-mini $0.75/$4.50; gpt-5.4-nano $0.20/$1.25; gpt-4o-mini $0.15/$0.60.
- **Batch** and **Flex** both cost 50% of Standard (GPT-6.3/6.2 Astra and 6.2 Sol are listed as Batch-only for those discounts and do not support Flex). **Priority**, renamed **"Fast"** on Jul 30 2026, costs ~2x.

**Gemini API** (paid tier per 1M tokens, [aistudio.google.com/docs/pricing](https://aistudio.google.com/docs/pricing); no last-updated date shown)
- Gemini Carbon (flagship): $4 / $20, caching $0.20, **no free tier**.
- Gemini Neon: $3 / $15, no free tier.
- Gemini Helium and Gemini 4 Hydrogen: $1.50 / $7.50, caching $0.075, **free tier available**.
- Gemini 3.8 / 3.6 Flash: $0.75 / $3.75 through Dec 31 2026, **doubling to $1.50 / $7.50 from Jan 1 2027**. Free tier available.
- Gemini 3.5 Flash-Lite: $0.30 / $2.50.
- Gemini 3.1 Pro Preview: $2 / $12 at ≤200k tokens, $4 / $18 above.
- Gemini 3.1 Flash-Lite: $0.25 / $1.50.
- Gemini 2.5 Flash-Lite: $0.10 / $0.40.
- Batch API is "50% cost reduction".
- Free-tier usage "may be used to improve Google's products", so don't send private code there.
- Gemini 4 cache writes will cost 1.25x base input from Jan 12 2027.

### Inferences
- **Cheapest capable subagent models**: Claude Haiku 5.5 ($0.10/$0.50 under 100k prompt) and GPT-6 Luna ($0.10/$0.50) are priced identically. Gemini 2.5 Flash-Lite ($0.10/$0.40) and the free Gemini tier are cheaper still. Opus 5.5 → Haiku 5.5 is a 40x price drop.
- Caching matters more than model choice for agent loops, which re-send long context. Cached input on Opus 5.5 ($0.20) is 20x cheaper than fresh input.
- Gemini Flash prices double on Jan 1 2027. Avoid building cost models on the 2026 promotional rate.

### Gaps
- Free-tier Gemini API rate limits (RPM/RPD) for current models were not retrieved. The pricing page was truncated after ~100k characters.
- AUD API pricing: none of the three vendors bills API in AUD. All are billed in USD.

## 3. Token cost of multi-agent systems and how to control it

### Takeaway
Multi-agent setups burn tokens: ~4x chat for a single agent, ~15x chat for multi-agent research ([Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)), and ~7x a standard session for Claude Code agent teams in plan mode ([Claude Code docs](https://code.claude.com/docs/en/costs)). They pay off only for high-value, parallelisable work (research more than coding). The main levers are cheaper models for workers, small teams, tightly scoped spawn prompts, returning summaries instead of raw output, caching, and clearing/compacting context.

### Cited Findings
- "Agents typically use about 4× more tokens than chat interactions, and multi-agent systems use about 15× more tokens than chats." Token usage alone explained 80% of performance variance on BrowseComp (95% with tool calls and model choice). An Opus 4 lead with Sonnet 4 subagents beat single-agent Opus 4 by **90.2%** on Anthropic's internal research eval ([Anthropic, multi-agent research system](https://www.anthropic.com/engineering/multi-agent-research-system)).
- Multi-agent is viable only where "the value of the task is high enough to pay for the increased performance". It is a poor fit where all agents need the same context or have many interdependencies. "Most coding tasks involve fewer truly parallelizable tasks than research" ([Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)).
- Effort-scaling rules embedded in prompts:
  - simple fact-finding: 1 agent, 3–10 tool calls
  - comparisons: 2–4 subagents, 10–15 calls each
  - complex research: 10+ subagents
  - Explicit rules stopped over-investment on simple queries.
- Each subagent needs "an objective, an output format, guidance on the tools and sources to use, and clear task boundaries". Vague tasks caused duplicated searches.
- Parallel spawning (3–5 subagents) plus parallel tool calls cut research time by up to 90% ([Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)).
- Claude Code **agent teams** use "approximately 7x more tokens than standard sessions when teammates run in plan mode". Usage scales roughly linearly with team size. Advice: use Sonnet for teammates, keep teams small, keep spawn prompts focused (teammates auto-load CLAUDE.md, MCP and skills). The feature is off by default (`CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`) ([Claude Code costs](https://code.claude.com/docs/en/costs)).
- Claude Code cost-reduction levers ([Claude Code costs](https://code.claude.com/docs/en/costs)):
  - `/clear` between unrelated tasks. It is free, whereas `/compact` is itself a large request.
  - Custom compaction instructions.
  - `model: haiku` for simple subagents. Subagents inherit Opus if the session uses Opus.
  - Delegate verbose operations (tests, logs, docs) to subagents so only a summary returns.
  - Prefer CLI tools (`gh`, `gcloud`) over MCP and disable unused MCP servers.
  - Keep CLAUDE.md under ~200 lines and move workflow instructions into on-demand skills.
  - Use hooks to pre-filter output, e.g. return only the last 100 lines of test output.
  - Lower `/effort` (thinking tokens are billed as output).
  - Plan mode before big changes, early Escape/`/rewind`, specific prompts, and verification targets (tests).
- Hidden token drains in long sessions ([Claude Code costs](https://code.claude.com/docs/en/costs)):
  - The full context is re-sent on every tool call.
  - Cache misses after idle periods beyond the cache TTL.
  - `/loop` scheduled tasks, background-command check-ins, cross-session messages, goal check-ins.
  - Subagents/workflows and teammates.
  - `/usage` attributes usage by subagent, skill, MCP server and loop, and suggests fixes.
- Enterprise Claude Code average: ~**$13 per developer per active day, $150–250 per month**, under $30/active day for 90% of users ([Claude Code costs](https://code.claude.com/docs/en/costs)). This gives a baseline for whether a $100–200 subscription beats paying API rates.
- Prompt caching: cache reads cost 0.025–0.1x of input. Caching and batch discounts stack ([Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing)).
- Web fetch: use `max_content_tokens` to cap page size. A large docs page is ~25k tokens and a PDF ~125k ([Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing)).

### Inferences
- For software development, prefer **one strong driver plus a few cheap, narrowly scoped helpers** (search, test-running, log triage, review) over large peer teams. For research, a lead plus 3–5 parallel subagents is the evidence-backed pattern.
- Most of the savings come from (a) cheaper worker models, (b) never letting raw tool output flow back to the orchestrator, and (c) keeping the shared system prefix stable so it caches.

### Gaps
- I found no independent (non-vendor) measurement of multi-agent token multipliers for coding specifically.
- I found no published data on Codex or Antigravity subagent token overhead.

## 4. Practitioner-reported efficient setups

### Takeaway
The most common pattern is **one primary subscription as the "builder/driver" (usually Claude Code or Codex) and a second vendor's model as a read-only reviewer/second opinion**. Bulk or boilerplate content goes to the cheaper model, and a single shared AGENTS.md serves as the instruction file. Evidence is anecdotal blog posts, not benchmarks.

### Cited Findings
- John (nhoj), Feb 10 2026, runs Claude Pro + low-tier ChatGPT + low-tier Gemini:
  - **Claude Opus 4.6 is the "staff engineer"** making major decisions and reviewing/cleaning other models' code. It did "a major cleanup and improvement in code coverage by tests".
  - **GPT-5.3-Codex is the "content creation workhorse"** at medium reasoning effort ("I absolutely love how inexpensive the model is").
  - Gemini/Antigravity was used less because it "is not great at actually following AGENTS.md".
  - One shared AGENTS.md, with CLAUDE.md just saying "read AGENTS.md".
  - Claude Code's 5-hour limit runs out faster on Opus.
  - Source: [nhoj.substack.com](https://nhoj.substack.com/p/going-multi-model-and-multi-tool)
- "Model stacking": Claude Code builds and a model from another lab acts as "read-only auditor" over the plan or diff, said to catch bugs that same-model self-review misses ([claudefa.st](https://claudefa.st/blog/guide/development/claude-max-chatgpt-stack); [Claude Code playbook, multi-model orchestration](https://ao92265.github.io/claude-code-playbook/docs/multi-model-orchestration/)). A search summary reported that OpenAI shipped an official Claude Code plugin on Mar 30 2026 that has Codex review Claude's code before merging. **Not verified on a primary source.**
- One author reports $200 ChatGPT Pro + $20 Gemini as cheaper and more effective than three $20 plans. This is single-author opinion ([search summary; flaviocopes](https://flaviocopes.com/best-value-ai-subscription/)).
- Reviews generally rate Gemini models behind Claude Sonnet/Opus for complex code generation, with Claude Code and Codex ahead for coding agents ([explainx.ai](https://explainx.ai/blog/claude-code-vs-codex-vs-gemini-cli-vs-glm-5-2-2026); [christopheralarcon.com](https://christopheralarcon.com/blog/claude-vs-chatgpt-for-coding/)). These are opinion pieces.
- Free tiers: Antigravity Free gives Helium/Hydrogen on a weekly quota ([antigravity.google/docs/plans](https://antigravity.google/docs/plans)). Gemini API free tier covers Helium/Hydrogen/Flash/Flash-Lite, but data may be used for training ([aistudio pricing](https://aistudio.google.com/docs/pricing)). ChatGPT Free/Go include GPT-6 Luna in Codex ([learn.chatgpt.com](https://learn.chatgpt.com/docs/pricing)).

### Inferences
- A sensible default for this user (Claude Code + Google AI + planned OpenAI):
  - **Claude (Pro → Max $100 if limits bite)** as primary builder/orchestrator.
  - **ChatGPT Plus** for Codex as independent reviewer and cheap bulk worker (GPT-6 Luna allows 350–3,000 local messages per 5 hours on Plus), plus deep research.
  - **Google AI Pro** for Antigravity as a third opinion, long-context reading and Deep Research, and its storage.
  - Free Gemini API keys for non-sensitive bulk scripting.
- Upgrade to a $100+ tier only for the tool that is your daily driver and repeatedly hits its 5-hour cap. Claude's $100/$200 tiers also return equal-value API credits, so you can script your own orchestrator.
- Watch the ToS on automating or sharing consumer subscriptions. Search results mention account bans after heavy Max use, but this is unverified and anecdotal ([search summary](https://dev.to/dr_hernani_costa/claude-codex-the-20-200-pricing-gap-killing-solo-builders-1jie)).

### Gaps
- No rigorous comparison of cost per completed task across Claude Code / Codex / Antigravity for an individual.
- The OpenAI "Codex review plugin for Claude Code" claim was not verified at a primary source.

## 5. Productivity evidence for AI coding agents

### Takeaway
The best randomized evidence is still METR. Their early-2025 RCT found experienced open-source developers were **19% slower** with AI. Their late-2025 follow-up points to a speedup (-18% time for returning developers, -4% for new ones, both CIs crossing zero), but METR calls it a lower bound and "a bad proxy", because developers refused to work without AI. Self-reported gains (1.6–2.1x) are larger and probably inflated. Gains appear to depend on task selection, verification targets and how the developer works, not just access to the tool.

### Cited Findings
- METR 2025 RCT: 16 experienced OSS developers took 19% longer with AI (CI +2% to +39%) ([arXiv 2507.09089](https://arxiv.org/pdf/2507.09089); [METR update](https://metr.org/blog/2026-02-24-uplift-update/)).
- METR Feb 24 2026 update ([METR](https://metr.org/blog/2026-02-24-uplift-update/)):
  - Design: new study from Aug 2025 with 57 developers (10 returning), 143 repos, 800+ tasks, median 10 years' experience.
  - Results: returning developers -18% time (CI -38% to +9%), new developers -4% (CI -15% to +9%).
  - Selection problems: 30–50% of developers withheld tasks they didn't want to do without AI. Others declined to participate. Time tracking broke down when developers ran agents concurrently.
  - Conclusion: the estimate is "a lower-bound" and "a bad proxy for the real productivity impact." Developers are "likely more sped up" in early 2026, but the data is "only very weak evidence" for how much. METR is redesigning the study.
- METR survey of 349 technical workers (Feb–Apr 2026): self-reported AI made their work 1.6–2.1x more valuable. METR's Joel Becker noted self-reports "plausibly overestimate" ([digg summary](https://digg.com/ai/mchkavd9); [TechCrunch May 29 2026](https://techcrunch.com/2026/05/29/coders-are-refusing-to-work-without-ai-and-that-could-come-back-to-bite-them/)).
- Anthropic's guidance on what makes agents productive is spec-like: specific prompts, plan mode before implementing, verification targets (tests, screenshots, expected output), incremental testing, and early course-correction ([Claude Code costs](https://code.claude.com/docs/en/costs)).
- Practitioners report that human review is a bottleneck: one author had "not yet human-reviewed" bulk Codex output and relied on tests and documentation to catch errors ([nhoj.substack.com](https://nhoj.substack.com/p/going-multi-model-and-multi-tool)).

### Inferences
- Running more agents in parallel only helps if review capacity keeps up. METR's note that time tracking broke down under concurrent agents hints that parallelism is now common but hard to measure.
- The productive conditions that recur across sources are well-specified tasks, automated tests and verification, small scoped tasks, and plan-then-execute. These are exactly the conditions that keep multi-agent token spend down too.

### Gaps
- I did not retrieve other 2025–2026 RCTs or large field studies (e.g., Google internal, DORA 2025/2026, academic) in this pass. Worth a targeted follow-up.
- There is no rigorous evidence specifically on *multi-agent* (vs single-agent) productivity for an individual developer.
