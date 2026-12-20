# Cross-Vendor Multi-Agent Orchestration (Anthropic Claude + Google Gemini + OpenAI), as of Dec 2026

Research date: 2026-12-19. About 30 search/fetch calls. Primary vendor docs were used where reachable: Anthropic's Claude platform docs, Claude Code legal page, OpenAI models/Codex docs, Google AI Studio models page, Google Developers Blog, and the AAIF blog. Several secondary blogs were used for things like dates and adoption. Those are marked as such.

**Big changes since 2025 that the report writer should know about (each sourced below):**
1. Gemini CLI has been replaced by Antigravity CLI (`agy`) for consumer Google AI Pro/Ultra users. Consumer Gemini CLI access ended June 18, 2026.
2. OpenAI has removed `codex mcp-server`, which was the old way to "run Codex as an MCP server". It was replaced by the Codex "app server", a JSON-RPC protocol that is not MCP and is labeled experimental.
3. MCP and A2A now sit under one governance body, the Linux Foundation's Agentic AI Foundation (AAIF).
4. Microsoft AutoGen is in maintenance mode. Its successor is Microsoft Agent Framework 1.0 (GA April 2026).
5. Current model lineups:
   - Claude: Fable 5.2, Opus 5.5, Sonnet 5.5, Haiku 5.5.
   - OpenAI: GPT-6.3 Astra, GPT-6.2 Sol, GPT-6.1 Terra, GPT-6 Luna.
   - Google: Gemini 4 Carbon, Gemini 4 Neon, Gemini Helium, plus Gemini 3.x Flash models.

---

## 1. Interoperability protocols: MCP, A2A, AGENTS.md, AAIF

### Takeaway
Two protocols now matter for a cross-vendor team, and the Linux Foundation's Agentic AI Foundation (AAIF) governs both:
- **MCP** connects an agent to tools and data. It is the practical glue for connecting CLI agents to each other today.
- **A2A** handles communication between agents.

AGENTS.md is the shared convention for instruction files. In late 2026, MCP is mature and enterprise-hardened (2026-07-28 spec). A2A reached 1.0 and joined AAIF in Aug 2026, but I found little evidence that the consumer coding CLIs speak A2A to each other.

### Cited Findings
**AAIF**
- The Linux Foundation announced the AAIF on Dec 9, 2025. Its founding projects were Anthropic's MCP, Block's goose, and OpenAI's AGENTS.md — [AAIF press release](https://aaif.io/news/linux-foundation-announces-formation-of-aaif); [ChatForest review](https://chatforest.com/reviews/agentic-ai-foundation-aaif-mcp-linux-foundation-open-standards-review/)
- AAIF membership was reported at more than 200 organizations by June 3, 2026, and 247 in a Linux Foundation release dated Aug 13, 2026. These figures come from secondary aggregation and I did not verify them against the primary release — [blckalpaca summary](https://blckalpaca.at/en/knowledge-base/ai-agents/a2a-protocol-basics/linux-foundation-aaif-bedeutung); [iceberglakehouse](https://iceberglakehouse.com/posts/state-of-agentic-ai-standards-2026/)
- One secondary source reports that agentgateway joined AAIF on June 4, 2026 as its 4th hosted project — [rpabotsworld](https://rpabotsworld.com/a2a-joins-mcp-aaif-agentic-ai-architects-guide/)

**A2A**
- Google donated A2A to the Linux Foundation in June 2025 as a separate project — [nerdleveltech](https://nerdleveltech.com/a2a-protocol-joins-agentic-ai-foundation)
- "A2A 1.0" formally joined AAIF around Aug 17–20, 2026, putting MCP and A2A under one governance body. Forbes covered it on Aug 19, 2026. Secondary sources differ by a day or two on the exact date, and the Forbes page returned 403 to my fetch — [Forbes](https://www.forbes.com/sites/janakirammsv/2026/08/19/agent2agent-joins-the-agentic-ai-foundation-alongside-mcp/); [dailyaiworld](https://dailyaiworld.com/blogs/a2a-10-joins-agentic-ai-foundation-internet-agents); [nerdleveltech](https://nerdleveltech.com/a2a-protocol-joins-agentic-ai-foundation)
- Division of labor: A2A standardizes communication between independent agents, MCP standardizes agent-to-tool/data connections, and AGENTS.md covers project instructions for agents — [iceberglakehouse](https://iceberglakehouse.com/posts/state-of-agentic-ai-standards-2026/); [ailately](https://ailately.com/articles/mcp-a2a-interoperability-layer)

**MCP spec and governance**
- The 2026-07-28 spec is described as "the largest revision since the initial launch". Its main changes:
  - A **stateless** core with no sticky routing or shared session state, so servers can run behind standard load balancers or on serverless infrastructure.
  - A formal deprecation policy: at least 12 months between deprecation and removal.
  - An extensions framework, with **MCP Apps** (server-rendered UIs) as an official extension.
  - **MCP Tasks** graduated to official. Long-running tool calls return durable handles that clients can poll and resume.
  - OAuth/OIDC hardening, with mandatory `iss` validation.
  - Enterprise-Managed Authorization via the organization's identity provider.
  - Sources: [AAIF blog, Jul 28 2026](https://aaif.io/blog/mcp-graduates-to-enterprise-infrastructure-stateless-architecture-formal-governance-and-security); [MCP blog RC post](https://blog.modelcontextprotocol.io/posts/2026-07-28-release-candidate/); [Anthropic: Bringing MCP 2026-07-28 to Claude](https://claude.com/blog/bringing-mcp-2026-07-28-to-claude); [The Register](https://theregister.com/ai-and-ml/2026/07/29/mcp-gets-an-enterprise-makeover/5280027)
- MCP governance runs through Specification Enhancement Proposals (SEPs) and core maintainers. Examples: SEP-1046 (OAuth client credentials) and SEP-990 (enterprise-managed auth). A Microsoft guide (status as of 2026-11-26) says SEP-3398 sets a March/September release cadence, with the next revisions targeting 2027-03-30 and 2027-09-28 — [Microsoft MCP Azure security guide](https://microsoft.github.io/mcp-azure-security-guide/whats-new/); [towardsai](https://pub.towardsai.net/model-context-protocols-2026-07-28-spec-puts-governance-before-speed-2b240295a1c5)

**MCP adoption by vendors**
- OpenAI: OpenAI's Codex docs say "Model Context Protocol (MCP) lets ChatGPT and Codex use tools and information from other systems." Codex stores MCP config in `config.toml` and has the commands `codex mcp add`, `codex mcp list`, and `codex mcp login` — [OpenAI Codex MCP docs](https://learn.chatgpt.com/docs/extend/mcp?surface=cli)
- Microsoft: Agent Framework 1.0 includes A2A support for "cross-runtime agent collaboration" — [VentureBeat](https://venturebeat.com/orchestration/microsoft-retires-autogen-and-debuts-agent-framework-to-unify-and-govern); [InfoQ](https://infoq.com/news/2026/08/agent-framework-harness-ga)
- Google: Google ADK is reported to have "native A2A protocol support" as its standout feature — [langchain.com framework roundup](https://www.langchain.com/resources/ai-agent-frameworks); [morphllm framework comparison](https://www.morphllm.com/ai-agent-framework)

### Inferences
- For a hobbyist or small team, **MCP is the protocol that actually connects Claude Code, Codex, and Antigravity today**: each CLI is an MCP client, and the community bridge servers (section 4) are MCP servers. A2A matters more if you build hosted agents with ADK or Microsoft Agent Framework that call each other across runtimes.
- The stateless 2026-07-28 MCP spec and MCP Tasks should make long-running "delegate to another vendor's agent" tool calls more robust (poll and resume instead of blocking). Whether a given bridge server has adopted the new spec has to be checked per project.
- An AGENTS.md file at the repo root is the cheapest cross-vendor coordination layer: one instruction file that Codex and the other agents read. Claude Code historically used CLAUDE.md, so I recommend keeping both files or symlinking them. I did not verify Claude Code's current AGENTS.md support in this session; see Gaps.

### Gaps
- I could not fetch the Forbes article or a primary A2A/AAIF announcement for the A2A 1.0 details: what changed in 1.0 and which vendors' products ship A2A clients.
- I found no primary source confirming whether Google's Antigravity CLI, Claude Code, or Codex support A2A natively. I also did not confirm in this session whether Claude Code reads AGENTS.md natively.
- The AAIF membership counts and the agentgateway date come only from secondary blogs.

---

## 2. Agent frameworks and multi-vendor model support

### Takeaway
There are two families of frameworks:
- **Vendor-native SDKs**: Claude Agent SDK, OpenAI Agents SDK, and Google ADK. These are tuned for one vendor's models, though OpenAI's SDK and ADK can reach other models via LiteLLM.
- **Independent frameworks**: LangGraph, CrewAI, Pydantic AI, Mastra, smolagents, and Microsoft Agent Framework. These are model-agnostic.

For a genuinely mixed Claude + Gemini + GPT team in code, an independent framework (LangGraph for Python stateful graphs, Mastra for TypeScript) plus a gateway is the lowest-friction path. Vendor SDKs are best when one vendor is the "hub".

### Cited Findings
- Commentators commonly split the landscape into provider-native SDKs (Claude, OpenAI, Google) "optimized for one model family" and independent frameworks (LangGraph, CrewAI, smolagents, Pydantic AI, AutoGen) "that work across providers" — [morphllm framework comparison](https://www.morphllm.com/ai-agent-framework); [langchain.com](https://www.langchain.com/resources/ai-agent-frameworks)
- Sources disagree on how multi-vendor the vendor SDKs are:
  - **OpenAI Agents SDK**: some call it OpenAI-only, others say it works with 100+ providers via its official LiteLLM extension on a "best-effort" basis.
  - **Google ADK**: works with Vertex AI models and external models via LiteLLM connectors, but is "optimized for Gemini".
  - Sources: [dev.to roundup](https://dev.to/paxrel/top-7-ai-agent-frameworks-in-2026-a-developers-comparison-guide-hcm); [speakeasy comparison](https://www.speakeasy.com/blog/ai-agent-framework-comparison); [rywalker](https://rywalker.com/research/agent-frameworks)
- Multi-agent primitives by framework: [letsdatascience](https://www.letsdatascience.com/blog/ai-agent-frameworks-compared); [rework](https://resources.rework.com/pt/tools/ai-agents/best-multi-agent-frameworks-2026)
  - CrewAI: named roles; often called the best for fast multi-agent prototypes.
  - AutoGen: also built around named roles.
  - LangGraph: subgraphs; often called the best for complex stateful Python workflows.
  - OpenAI Agents SDK: handoffs.
  - Google ADK: hierarchical sub-agents plus Sequential, Parallel, and Loop agents, with native A2A.
  - Mastra: often called the best full-stack TypeScript framework.
- Version snapshot from Oct 2026: google-adk (Python) 2.11.0 and langgraph 1.2.14. Versions move fast — [rework](https://resources.rework.com/pt/tools/ai-agents/best-ai-agent-frameworks-for-developers-2026)
- **Microsoft Agent Framework 1.0** reached GA in early April 2026 (sources say Apr 2 or Apr 3).
  - AutoGen is in maintenance mode: no new features, community-managed, bug and security fixes only. Microsoft points feature work to Agent Framework. Semantic Kernel is also in maintenance mode.
  - Agent Framework includes A2A. Its connectors reportedly cover Foundry, Azure OpenAI, OpenAI, Anthropic, Bedrock, Gemini, and Ollama, but the lists vary by source and Atlan's omits Gemini.
  - Sources: [VentureBeat](https://venturebeat.com/orchestration/microsoft-retires-autogen-and-debuts-agent-framework-to-unify-and-govern); [AutoGen repo](https://github.com/microsoft/autogen); [AutoGen Update #7066](https://github.com/microsoft/autogen/discussions/7066); [InfoQ](https://infoq.com/news/2026/08/agent-framework-harness-ga); [Atlan](https://atlan.com/know/ai-agent/microsoft/agent-framework.md); [Microsoft devblog (Oct 2025 intro)](https://devblogs.microsoft.com/foundry/introducing-microsoft-agent-framework-the-open-source-engine-for-agentic-ai-apps/)
- **Claude Agent SDK**: Anthropic's legal docs say developers building products with the Agent SDK "should use API key authentication through Claude Console or a supported cloud provider". Advertised Pro/Max/Ultra usage limits "assume ordinary, individual usage of Claude Code and the Agent SDK" — [Claude Code legal & compliance](https://code.claude.com/docs/en/legal-and-compliance)
- Claude models are also served on Amazon Bedrock, Google Cloud (both Google-managed and Anthropic-managed), Microsoft Foundry, and Claude Platform on AWS. This means a Google Cloud or Azure-centric framework can call Claude without a separate gateway — [Anthropic models overview](https://platform.claude.com/docs/en/models/overview)

### Inferences
- **Recommended stack for a cross-vendor team in code:**
  - Python: LangGraph or Pydantic AI as the orchestrator, with LiteLLM (or direct SDKs) for model access.
  - TypeScript: Mastra or the Vercel AI SDK.
  - Use MCP for tools and A2A only if agents run as separate services.
- **Flag as deprecated or legacy:** AutoGen (maintenance), Semantic Kernel (maintenance), and the OpenAI Agents SDK + `codex mcp-server` cookbook pattern (removed; see section 4).
- The vendor SDKs give the best access to each vendor's own features, such as Claude's adaptive thinking and effort controls or OpenAI's reasoning levels. Abstracted frameworks may lag on these.

### Gaps
- I did not get primary-doc confirmation of the current provider lists for Pydantic AI, Mastra, smolagents, or CrewAI. The claims above rely on comparison blogs.
- I did not verify whether the Claude Agent SDK can drive non-Claude models. It is assumed to be Claude-only.
- I did not verify MCP client support in Microsoft Agent Framework 1.0 from a primary source.

---

## 3. Model routing and gateways (LiteLLM, OpenRouter, Vercel AI SDK/Gateway, etc.)

### Takeaway
- **LiteLLM**: open-source and self-hostable. Its OpenAI-compatible proxy is the standard choice when you hold your own API keys from all three vendors.
- **OpenRouter**: a managed service with one key and unified billing, at a markup.
- **Vercel AI Gateway** and the **AI SDK**: the TypeScript-native option.

All of these use API keys (pay-per-token). None of them legitimately turns a consumer chat subscription into API access.

### Cited Findings
- OpenRouter is a managed cloud gateway with one API key, unified billing, and a vendor-run proxy. LiteLLM is open source and self-hosted. One analysis suggests running both — [nexos.ai](https://nexos.ai/blog/litellm-vs-openrouter/)
- Vercel says its AI Gateway charges no token markup and offers team-wide routing rules, Vercel OIDC auth, and native AI SDK integration. OpenRouter connects to the AI SDK via a third-party provider package. This is a vendor-authored comparison — [Vercel](https://vercel.com/i/vercel-ai-gateway-vs-openrouter)
- Vercel AI Gateway is a hosted unified API covering OpenAI, Anthropic, and Google AI Studio models — [Vercel best AI gateways](https://vercel.com/i/best-ai-gateways)
- OpenRouter's fee is reported variously: 5.5% (nexos.ai) or "provider price + 5–15%" (FuturMix, a competitor). These sources conflict — [nexos.ai](https://nexos.ai/blog/litellm-vs-openrouter/); [dev.to FuturMix](https://dev.to/futurmix/ai-gateway-comparison-2026-openrouter-vs-litellm-vs-portkey-vs-futurmix-5ad4)
- Other gateways that come up often: Portkey, Cloudflare AI Gateway, and Helicone — [dev.to 8 best gateways](https://dev.to/smakosh/8-best-ai-gateways-in-2026-compared-1jj9)
- The list prices you would route between (per million tokens, input/output):

  | Vendor | Model | Price | Context / max output | Source |
  |---|---|---|---|---|
  | Anthropic | Claude Fable 5.2 | $8/$40 | 1M / 128K (all Claude models) | [Anthropic](https://platform.claude.com/docs/en/models/overview) |
  | Anthropic | Claude Opus 5.5 | $4/$20 | | |
  | Anthropic | Claude Sonnet 5.5 | $2/$10 | | |
  | Anthropic | Claude Haiku 5.5 | from $0.10/$0.50 | | |
  | OpenAI | GPT-6.3 Astra | $8/$40 | 1.05M / 128K (all four) | [OpenAI models](https://developers.openai.com/api/docs/models) |
  | OpenAI | GPT-6.2 Sol | $2/$10 | | |
  | OpenAI | GPT-6.1 Terra | $1/$5 | | |
  | OpenAI | GPT-6 Luna | $0.10/$0.50 | | |
  | Google | Gemini 4 Argon | $2/$10 at GA, with a reported increase to $4/$20 | 1M / 64K for Gemini 4 Carbon, Neon, Helium | Pricing: secondary only, [cellcog](https://cellcog.ai/blog/gemini-4-release-date/). Context: [Google AI Studio models](https://aistudio.google.com/docs/models) |

  Anthropic notes: Batch API is 50% off. Prompt-cache reads cost 10% of the base input price in general, 5% on Opus 5.5 and Sonnet 5.5, and 2.5% on Fable 5.2.

### Inferences
- A gateway is most useful in a programmatic (API-key) orchestrator. It is not needed for the "CLI agents calling CLI agents" approach in section 4, which runs on each vendor's own CLI auth.
- Tier pricing is converging across vendors: $2/$10 for the mid tier (Sonnet 5.5, Sol) and $0.10/$0.50 for the cheap tier (Haiku 5.5, Luna). Cost alone is a weak reason to pick a vendor per role. Benchmark fit and context or caching behavior matter more.

### Gaps
- I found no primary Google pricing page for Gemini 4 Carbon, Neon, or Helium. The AI Studio models page links to a separate pricing page that I did not fetch.
- I did not verify OpenRouter's current fee or Anthropic compatibility from OpenRouter's own docs.

---

## 4. Practical ways to have CLI coding agents call each other

### Takeaway
There are three workable patterns:
- **(a) Subprocess calls:** one agent calls another vendor's CLI in headless mode, e.g. `claude -p`, `codex exec`, or Antigravity/`gemini` headless.
- **(b) Community MCP "bridge" servers** that wrap those CLIs. Examples: PAL (formerly Zen) MCP's `clink`/`consensus`, xagent, subagent-mcp, CLI-Subagents, agent-rack, and subagents-mcp.
- **(c) Programmatic orchestration** via the vendor SDKs.

Two official integration points changed in 2026:
- OpenAI **removed `codex mcp-server`** in favor of an experimental JSON-RPC "app server".
- Google **replaced Gemini CLI with Antigravity CLI (`agy`)** for consumer subscribers. Its extensions are now "plugins".

So most of the 2025-era tutorials are partly stale.

### Cited Findings
**OpenAI Codex**
- OpenAI's docs now state that `codex mcp-server` and the standalone `codex-mcp-server` binary are **removed**. The old MCP tool reference and the Agents SDK examples are "no longer supported."
- The replacement is the **Codex app server**. It handles auth, conversation history, approvals, and streamed events over its own JSON-RPC protocol, not MCP. The docs say it is "experimental and not supported for production workloads."
- Codex still works as an MCP **client**: `codex mcp` manages external servers.
- Source: [OpenAI Codex MCP-server page](https://learn.chatgpt.com/docs/mcp-server)
- The older pattern this replaces exposed `codex()` and `codex-reply()` tools to the OpenAI Agents SDK via `MCPServerStdio`. It appears in the 2025-era cookbook and April/May 2026 community guides, so flag it as **deprecated/removed** — [OpenAI Cookbook](https://developers.openai.com/cookbook/examples/codex/codex_mcp_agents_sdk/building_consistent_workflows_codex_cli_agents_sdk); [Daniel Vaughan guide](https://codex.danielvaughan.com/2026/05/12/codex-cli-agents-sdk-mcp-server-multi-agent-workflows/)
- Codex has its own subagents and multi-agent docs. I saw these pages listed but did not read their contents — [Codex subagents](https://developers.openai.com/codex/subagents.md); [Codex multi-agent](https://developers.openai.com/codex/multi-agent)

**Google Gemini CLI → Antigravity CLI**
- On May 19, 2026, Google announced the transition from Gemini CLI to **Antigravity CLI**:
  - Antigravity CLI is built in Go and shares an agent harness with the Antigravity 2.0 desktop app.
  - It orchestrates multiple agents in the background "without blocking the terminal".
  - Gemini CLI extensions are now "Antigravity plugins".
  - Google AI Pro/Ultra subscribers and free Gemini Code Assist users **lost Gemini CLI access on June 18, 2026**.
  - Gemini CLI "remains accessible through paid Gemini and Gemini Enterprise Agent Platform API keys".
  - Gemini Code Assist Standard/Enterprise customers are unaffected.
  - Source: [Google Developers Blog](https://developers.googleblog.com/an-important-update-transitioning-gemini-cli-to-antigravity-cli/)
- Secondary guides say the command is `agy` and that it has a headless mode and async background subagents. Existing extensions can reportedly be migrated with `agy plugin import gemini`. I did not confirm the headless details in primary docs — [DataCamp](https://www.datacamp.com/tutorial/antigravity-cli); [dev.to Antigravity CLI guide](https://dev.to/arindam_1729/antigravity-cli-a-hands-on-guide-to-googles-terminal-coding-agent-5bc7); [Antigravity CLI features docs](https://www.antigravity.google/docs/cli/features); [virtualizationreview](https://virtualizationreview.com/articles/2026/05/19/google-moves-gemini-cli-into-antigravity-cli-as-agent-platform-expands.aspx)
- Gemini CLI subagents run inside the main session and can be bundled in extensions — [Gemini CLI subagents docs](https://geminicli.com/docs/core/subagents/); [Google blog: subagents in Gemini CLI](https://developers.googleblog.com/subagents-have-arrived-in-gemini-cli/)

**Community MCP bridges (none of these is an official vendor product, and I did not audit their code)**
- **PAL MCP (formerly Zen MCP)**:
  - `clink` reuses external AI CLIs (Gemini CLI, Codex, Qwen) as subagents. For example, "Claude Code can spawn Codex subagents, Codex can spawn Gemini CLI subagents."
  - Subagents "return only final results", which keeps the main context clean.
  - `consensus` runs multi-model debate.
  - Supported hosts include Claude Code, Gemini CLI, Codex CLI, Qwen Code, and Cursor. The license is listed as "Other", so check it before commercial use.
  - Sources: [zen-mcp-server GitHub](https://github.com/beehiveinnovations/zen-mcp-server); [Docker Hub mcp/zen](https://hub.docker.com/mcp/server/zen); [mcpservers.org](https://mcpservers.org/servers/BeehiveInnovations/zen-mcp-server)
- **xagent**: a single-binary CLI and MCP server for cross-model subagent delegation across claude, codex, and agy (Antigravity). It works from Claude Code, Codex, Antigravity, and OpenCode, and uses the flat-rate CLI subscriptions already logged in — [xagent GitHub](https://github.com/atbe/xagent)
- **subagent-mcp**: a stdio MCP server that lets Claude Code, Codex, or Gemini CLI manage local Claude and Codex subagents. It can also route to direct API providers — [Heretyc/subagent-mcp](https://github.com/Heretyc/subagent-mcp); [ntoscano/subagent-mcp](https://github.com/ntoscano/subagent-mcp)
- **CLI-Subagents**: lists `claude -p` and `codex exec` as working and Gemini CLI only as "researched". It routes Gemini through Antigravity — [lunati228/CLI-Subagents](https://github.com/lunati228/CLI-Subagents)
- **agent-rack**: exposes claude, codex, opencode, and agy as MCP tools, with background sessions, a terminal dashboard, and structured code review. The subagent can be a different vendor and model per call — [agent-rack GitHub](https://github.com/lakpriya1s/agent-rack)
- **subagents-mcp** (Show HN, about two weeks old): exposes locally signed-in Codex, Gemini (agy or gemini CLI), Kimi, and Claude CLIs as subagents. It strips all `*_API_KEY` env vars and runs each CLI in an empty 0700 sandbox "to keep billing on subscriptions" — [wpnews Show HN](https://wpnews.pro/news/show-hn-subagents-mcp-gemini-and-codex-subscriptions-in-claude-ai-0-api); [everydev](https://www.everydev.ai/tools/subagents-mcp)

**Practitioner workflow reports (2025–2026)**
- Common splits:
  - Claude Code does design and planning while Codex does implementation.
  - One model family writes code and another reviews it.
  - Gemini and Codex auto-review every PR, because "a single model that writes and reviews its own code is likely to miss its own blind spots".
  - Sources: [freeCodeCamp](https://www.freecodecamp.org/news/agentic-ai-engineering-in-practice-how-to-build-with-claude-code-codex-and-gemini/); [claude-codex.fr cross-model workflow](https://claude-codex.fr/en/advanced/cross-model-workflow/); [david.coffee 4 personas](https://david.coffee/agentic-coding-with-4-personas/)
- Known friction:
  - Claude and Codex may suggest contradictory implementations, with no automatic resolution.
  - There is no automatic file or context sharing between the CLIs. Plans pass through files or copy-paste.
  - Source: [claude-codex.fr](https://claude-codex.fr/en/advanced/cross-model-workflow/)

### Inferences
- **The most robust and least fragile pattern in Dec 2026 is file-based handoff plus headless subprocess calls.** For example, Claude Code (orchestrator) writes `PLAN.md`, then runs `codex exec "review PLAN.md and write REVIEW.md"` and an Antigravity headless call for a second opinion, then reconciles. MCP bridges like PAL `clink` or xagent package this up nicely but add a third-party dependency, and they had to track breaking upstream changes (Gemini CLI → agy, `codex mcp-server` removal).
- Cross-model **review** is the most consistently reported win from practitioners. Cross-model **consensus or debate** is offered by the tools, but I found no rigorous evidence that it improves outcomes.
- Bridges that drive the user's *own* logged-in CLIs on their *own* machine are the pattern most compatible with the ToS findings in section 6. Bridges that extract OAuth tokens into other harnesses are what Anthropic prohibits.

### Gaps
- I found no rigorous evaluation of any bridge's reliability (failure rates, context-loss issues). The evidence is READMEs and anecdote.
- I did not read the exact current headless flags for Antigravity CLI in primary docs. I also did not verify whether `gemini -p` still works on API-key auth after June 2026, though the blog implies Gemini CLI still works with paid API keys.
- I did not research claude-code-router-style proxies (pointing Claude Code at non-Anthropic models via `ANTHROPIC_BASE_URL`) in this session.

---

## 5. Which model or vendor is reportedly best at which role (late 2026)

### Takeaway
The current flagships are close on agentic coding benchmarks. Claude Opus 5.5, Claude Fable 5.2, GPT-6.3 Astra, and Gemini 4 Carbon are reported within a few points of each other on Terminal-Bench 4.1, so no vendor clearly dominates. The vendors' own positioning gives a reasonable role map:
- Claude Opus 5.5 / Fable 5.2: long-running agentic coding and long-horizon work.
- GPT-6.3 Astra: hardest reasoning and coding. GPT-6.2 Sol: agents at scale.
- Gemini 4 Carbon: hardest reasoning and software engineering.
- Cheap tiers for bulk and parallel subagents: Haiku 5.5, GPT-6 Luna, Gemini Helium.

Benchmark numbers in secondary sources conflict, so treat them as rough.

### Cited Findings
**Vendor positioning (primary sources)**
- **Anthropic**: [Anthropic models overview](https://platform.claude.com/docs/en/models/overview)
  - Default recommendation: "start with Claude Opus 5.5 for most workloads" (long-running agentic coding and knowledge work).
  - Fable 5.2 is "for demanding reasoning and long-horizon agentic work, or when your evals on Opus 5.5 at higher effort still fall short".
  - Sonnet 5.5 is "the best combination of speed and intelligence".
  - Haiku 5.5 is for "high-volume, latency-sensitive tasks such as classification, extraction, and routing".
  - All four have 1M context and 128K output.
  - Claude Mythos 5.x is limited-availability, for verified organizations only.
- **OpenAI**: all four flagships have 1.05M context and 128K output — [OpenAI models](https://developers.openai.com/api/docs/models)
  - GPT-6.3 Astra (`gpt-6.3-astra`): complex reasoning and the hardest coding. It is the default starting point.
  - GPT-6.2 Sol: everyday coding and "agents at scale".
  - GPT-6.1 Terra: fast work, visual reasoning, "precise computer use", and natural writing.
  - GPT-6 Luna: cost-sensitive, high-volume tasks.
- **Google**: [Google AI Studio models](https://aistudio.google.com/docs/models)
  - `gemini-4-carbon`: "Our strongest reasoning model", for complex software engineering, science, and cyber defense.
  - `gemini-4-neon`: frontier intelligence with fast task completion.
  - `gemini-helium`: "high-volume work, parallel subagents, everyday tasks".
  - All three: 1M context, 64K output.
  - Previous-gen Gemini 3.8 Flash and 3.5 Flash-Lite are still stable.
  - Gemini 2.5 Pro and 2.5 Flash are deprecated; their requests are auto-routed to 3.8 Flash and 3.5 Flash-Lite.
  - Gemini also has strong dedicated multimodal and media models: Live (real-time audio/video), transcription of audio up to 8 hours, Nano Banana image models, Omni video, and Lyria music.

**Gemini 4 release timeline (secondary, low confidence)**
- Gemini 4 Argon was announced Sep 30, 2026 for "trusted cyber defenders", then reportedly went GA Oct 13, 2026 in the API and to AI Pro/Ultra subscribers.
- A single aggregator timeline lists Carbon (Nov 10), Hydrogen (Nov 12), and Neon (Nov 18).
- Note that the Google AI Studio page lists Carbon, Neon, Helium, and Hydrogen but **not "Argon"**, so naming conflicts across sources.
- Sources: [cellcog](https://cellcog.ai/blog/gemini-4-release-date/); [tech-insider](https://tech-insider.org/gemini-4-google-launch-deepmind-post-training-2026/); [scriptbyai timeline](https://www.scriptbyai.com/google-ai-timeline-biggest-moments/)

**Benchmarks (secondary aggregators; conflicting)**
- Terminal-Bench is now at version **4.1**. Its official leaderboard page reports "Resolution rate of Terminal-Bench 4.1 tasks" with 95% confidence intervals, but the rows did not render for my fetch — [tbench.ai leaderboard](https://www.tbench.ai/leaderboard)
- Reported Terminal-Bench 4.1 scores:

  | Model | Score | Source |
  |---|---|---|
  | GitHub Copilot ("Fusion Max" mode) | 71.2% (reported #1) | [morphllm](https://www.morphllm.com/best-ai-model-for-coding) |
  | Kimi K3.1 Pro (best open-weight, per Artificial Analysis) | 68.2% | [gpuwerk](https://gpuwerk.com/blog/best-open-weight-coding-models/) |
  | GPT-6.3 Astra (OpenAI-reported) | 67.3% | [morphllm](https://www.morphllm.com/best-ai-model-for-coding); [amux](https://amux.io/guides/best-ai-model-for-coding-2026/) |
  | Gemini 4 Carbon | 66.2% | [morphllm](https://www.morphllm.com/best-ai-model-for-coding) |
  | Claude Code + Opus 5.5 | 65.8%, tied with Fable 5.2; Opus 5.5 called "best all-round coding model" at $4/$20 | [morphllm](https://www.morphllm.com/best-ai-model-for-coding) |

- Conflicting figures from other aggregators:
  - Opus 5.5 at "89.9% SWE-bench Pro, 87.6% Terminal-Bench 2.1" (different benchmark versions).
  - Claude Fable 5 "leads SWE-bench Pro at 80.3%".
  - GPT-6.2 Astra at 62.12% on Terminal-Bench 4.0.
  - Gemini 3.1 Pro at 68.5 on the older Terminal-Bench 2.0.
  - Sources: [opulon](https://opulon.org/blog/best-ai-for-coding/); [onyx](https://onyx.app/insights/best-llms-for-coding-2026); [fundesk](https://www.fundesk.io/best-ai-model-for-coding-2026-benchmark-comparison); [techjacksolutions](https://techjacksolutions.com/ai-tools/rankings/best-llms-for-coding/)
- One aggregator's headline is "Top 5 Models Within 3 Points" — [opulon](https://opulon.org/blog/best-ai-for-coding/)

### Inferences
Suggested role map, synthesizing vendor positioning with the benchmark spread:

| Role | Suggested model(s) |
|---|---|
| Orchestrator / planner / long-horizon coder | Claude Opus 5.5, or Fable 5.2 for the hardest cases. Also GPT-6.3 Astra |
| Independent reviewer / second opinion | A *different* vendor's flagship from the author. E.g. Claude writes → Astra or Gemini 4 Carbon reviews |
| Bulk/cheap work and parallel subagents | Haiku 5.5, GPT-6 Luna, Gemini Helium |
| Multimodal / audio / video / transcription | Google's dedicated models; GPT-6.1 Terra for computer use and visual reasoning |
| Long-context ingestion | No longer a clear Gemini advantage: all flagships are ~1M tokens. Gemini's 64K max output is lower than Claude's and OpenAI's 128K |

- Because the top models are within a few points, **harness and workflow (Claude Code vs Codex vs Antigravity) and cross-checking likely matter more than the model pick**. The fact that "Copilot Fusion Max" (a multi-model harness) reportedly tops Terminal-Bench 4.1 is weak evidence that multi-model ensembles help.

### Gaps
- I could not retrieve primary leaderboard rows (Terminal-Bench, SWE-bench, LMArena) for Dec 2026. All scores above are from secondary aggregators and conflict.
- I found no reliable practitioner evidence that uses the late-2026 model names (Opus 5.5, Astra, Gemini 4) for role-specific strengths. Practitioner workflow posts found were mostly about 2025–early 2026 models.
- I found no primary Gemini 4 launch post or pricing.

---

## 6. Terms of service: consumer subscriptions vs API keys for programmatic use

### Takeaway
- **Anthropic is explicit.** Subscription (Free/Pro/Max/Ultra) OAuth is for "ordinary use of Claude Code and other native Anthropic applications". Developers building with the Agent SDK should use API keys. Third parties may not route requests through subscription credentials or intermediate Claude.ai tokens, and Anthropic actively enforces this. Running the **unmodified `claude` binary signed in with your own subscription** is permitted.
- **OpenAI** recommends API keys for programmatic and CI Codex use, but does not explicitly prohibit ChatGPT sign-in in automation on your own machine.
- **Google** moved consumer AI Pro/Ultra coding access to Antigravity. Gemini CLI now needs paid API keys.

### Cited Findings
**Anthropic**
- Official wording, from [Claude Code legal & compliance](https://code.claude.com/docs/en/legal-and-compliance):
  - "OAuth authentication is intended exclusively for purchasers of Claude Free, Pro, Max, Ultra, Team, and Enterprise subscription plans and is designed to support ordinary use of Claude Code and other native Anthropic applications."
  - "Developers building products or services … including those using the Agent SDK, should use API key authentication."
  - "Anthropic does not permit third-party developers to offer Claude.ai login into their own applications, or to route requests through Free, Pro, Max, or Ultra plan credentials on behalf of their users … developers may not collect, store, or intermediate Claude.ai credentials or session tokens."
  - The restriction does not "prevent an end user from signing in to the unmodified Claude Code binary with their own Claude subscription".
  - "Advertised usage limits for Pro, Max, and Ultra plans assume ordinary, individual usage of Claude Code and the Agent SDK."
  - Anthropic "may [enforce] without prior notice."
- History:
  - The docs were updated Feb 19, 2026.
  - Server-side blocking of third-party harnesses using subscription OAuth reportedly began Jan 9, 2026, affecting OpenCode, OpenClaw, Roo Code, and Cline.
  - The Register says the Consumer Terms had barred third-party harnesses without authorization since Feb 2024.
  - Sources: [GIGAZINE](https://gigazine.net/gsc_news/en/20260220-anthropic-third-party-block/); [The Register](https://assets.theregister.com/2026/02/20/anthropic_clarifies_ban_third_party_claude_access/); [WinBuzzer](https://winbuzzer.com/2026/02/19/anthropic-bans-claude-subscription-oauth-in-third-party-apps-xcxwbn/); [Autonomee](https://autonomee.ai/blog/claude-code-account-suspended-banned-safe-usage/)
- Conflicting reports:
  - Engineer's Codex says Anthropic later stated "nothing was changing" for personal and local Agent SDK use.
  - Two blogs claim subscription billing stopped covering third-party tools on Apr 4, 2026. I could not confirm this from a primary source.
  - Sources: [Engineer's Codex](https://www.engineerscodex.com/anthropic-claude-subscription-switcharoo/); [aussieclaw](https://aussieclaw.ai/blog/so-your-claude-oauth-got-banned); [apiyi](https://help.apiyi.com/en/anthropic-claude-subscription-third-party-tools-openclaw-policy-en.html)

**OpenAI**
- From [OpenAI Codex auth docs](https://learn.chatgpt.com/docs/auth):
  - Codex offers "Sign in with ChatGPT for subscription access" or "Sign in with an API key for usage-based access".
  - "Use API key authentication for programmatic Codex CLI workflows, such as CI/CD jobs."
  - "Don't expose Codex execution in untrusted or public environments."
  - "Treat ~/.codex/auth.json like a password."
  - Enterprise admins can issue Codex access tokens "intended for trusted scripts, schedulers, and private CI runners."
  - API-key use is billed at standard API pricing instead of plan credits.
  - The page does not explicitly prohibit ChatGPT sign-in for local scripted use.

**Google**
- Consumer AI Pro/Ultra access to Gemini CLI ended June 18, 2026, and Antigravity CLI is "available to everyone". Gemini CLI remains accessible via paid Gemini or Gemini Enterprise Agent Platform API keys — [Google Developers Blog](https://developers.googleblog.com/an-important-update-transitioning-gemini-cli-to-antigravity-cli/)

### Inferences
- **Safest setup for a personal cross-vendor team using subscriptions:**
  - Each vendor's *official, unmodified* CLI (`claude`, `codex`, `agy`) runs on your own machine, signed in with your own subscription.
  - The CLIs call each other as subprocesses or through a local MCP bridge that shells out to those binaries.
  - Do not extract OAuth tokens into other harnesses, and never share them or serve them to other users.
  - Bridges like subagents-mcp that strip API keys to "keep billing on subscriptions" are designed around this boundary. Whether heavy automated fan-out stays within "ordinary, individual usage" is a judgment call that Anthropic reserves the right to enforce.
- **Anything that is a product, a service for others, CI, or high-volume automation should use API keys**, either direct or through a gateway like LiteLLM or OpenRouter. All three vendors point this way.

### Gaps
- I did not read Google Antigravity's or Google AI Pro/Ultra's terms on automated or headless use of a consumer subscription.
- I did not read OpenAI's consumer Terms of Use beyond the Codex auth page.
- I could not resolve the April 4, 2026 "subscription no longer covers third-party tools" claim.
