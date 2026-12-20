# Multi-Agent & AI-Assisted Research Workflows (as of Dec 2026)

Scope: commercial "deep research" products, supporting tools, open-source research-agent architectures, cross-model verification, and best practices — for someone with Claude, Google AI (Gemini) and OpenAI accounts.

Source-quality note: much of the 2026 "comparison" material online is SEO-style blog content with conflicting numbers and some unverifiable model names/dates. Primary sources (vendor engineering blogs, arXiv, GitHub READMEs) are preferred below; secondary numbers are flagged.

---

## 1. How do the major deep research products work and compare (Claude, Gemini, OpenAI, Perplexity)?

### Takeaway
All major products use the same basic loop — plan → many parallel searches → reflect on gaps → synthesize a cited report — and differ mainly in compute budget, data connectors and citation discipline. No independent, apples-to-apples benchmark crowns one winner; vendor benchmark numbers are self-reported and harness-dependent, and **every system still produces a meaningful share of unsupported or fabricated citations**.

### Cited Findings

**Claude Research (Anthropic) — architecture is the best-documented of any vendor**
- Orchestrator–worker design: a lead agent (Claude Opus 4 at time of writing, mid-2025) plans the query and spawns subagents (Claude Sonnet 4) that search different aspects in parallel, each with its own tools, prompt and context window, returning condensed findings — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- The lead saves its plan to external memory because context is truncated past 200K tokens; a separate **CitationAgent** runs after research to attribute each claim to a source — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- Multi-agent system outperformed single-agent Claude Opus 4 by **90.2%** on Anthropic's internal research eval — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- On BrowseComp, **token usage alone explained 80% of performance variance** (three factors explained 95%). Agents use ~4× the tokens of chat; multi-agent systems ~15× — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- Parallelization (lead spawns 3–5 subagents at once; subagents call 3+ tools in parallel) cut research time by up to 90% on complex queries — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- (Older, mid-2025 article; the model names are dated but the architectural lessons are still the canonical reference.)

**Gemini Deep Research / Deep Research Max (Google)**
- Announced April 21, 2026 as public-preview agents in the Gemini API (paid tiers), built on **Gemini 3.1 Pro**, accessed via the **Interactions API** (which launched Dec 2025 with the original developer Deep Research agent and the DeepSearchQA benchmark) — [Google blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/next-generation-gemini-deep-research/); [Google dev blog](https://blog.google/technology/developers/deep-research-agent-gemini-api/); [VentureBeat](https://venturebeat.com/ai/googles-new-deep-research-and-deep-research-max-agents-can-search-the-web-and-your-private-data)
- **Deep Research** = optimized for speed/cost, interactive use. **Deep Research Max** = extended test-time compute that iteratively reasons/searches/refines, aimed at async/background workflows, consults "significantly more sources" — [Google blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/next-generation-gemini-deep-research/)
- Can combine Google Search, **remote MCP servers**, URL Context, Code Execution and File Search simultaneously, or turn off web access to search only private data; multimodal inputs (PDF, CSV, images, audio, video); native charts/infographics; **collaborative planning** (user reviews/edits plan before execution); streaming thought summaries — [Google blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/next-generation-gemini-deep-research/)
- Google's blog shows benchmark results only as chart images (no numbers in text) — [Google blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/next-generation-gemini-deep-research/). Secondary sources attribute to Google 54.6% on Humanity's Last Exam and 93.3% on DeepSearchQA for Max (vendor claims, not independently verified) — [toolbit.ai](https://www.toolbit.ai/blog/deep-research-chatgpt-vs-gemini-vs-perplexity-vs-claude)
- A third-party guide says Max is API-only, not a Gemini app option — [whizi.io](https://whizi.io/resources/gemini-deep-research/) (secondary; unconfirmed)

**OpenAI deep research**
- API access is via the Responses API with `o3-deep-research` or `o4-mini-deep-research`, typically with a web search tool + `code_interpreter`; OpenAI recommends **background mode** (async, poll or webhook) because runs are long — [OpenAI docs](https://developers.openai.com/api/docs/guides/deep-research); [Cookbook](https://developers.openai.com/cookbook/examples/deep_research_api/introduction_to_deep_research_api)
- As of late 2026 the `o3-deep-research` model page lists status **"Shut down"** (snapshot o3-deep-research-2025-06-26; was $10/$40 per M tokens), and OpenAI's web-search guidance points toward newer general models (e.g., GPT-5.5 with high/xhigh reasoning + web search) — [OpenAI model page](https://developers.openai.com/api/docs/models/o3-deep-research.md); [OpenAI web search guide](https://developers.openai.com/api/docs/guides/tools-web-search.md). **Check current docs before building on dedicated deep-research model IDs.**
- Developer forum reports of timeouts with `web_search` vs `web_search_preview` on o3-deep-research (anecdotal) — [OpenAI community](https://community.openai.com/t/web-search-issue-with-o3-deep-research/1365094)

**Perplexity**
- Perplexity Deep Research launched Feb 2025 at 21.1% on HLE (old figure) — [toolbit.ai](https://www.toolbit.ai/blog/deep-research-chatgpt-vs-gemini-vs-perplexity-vs-claude) (secondary)
- Reviewers commonly rate Perplexity best for speed and citation-forward UX — [tech-insider.org](https://tech-insider.org/chatgpt-vs-gemini-vs-perplexity-deep-research-2026/); [agentmarketcap.ai](https://agentmarketcap.ai/blog/2026/04/08/deep-research-agent-benchmark-shootout-2026) — **but** the academic DeepTRACE audit found Perplexity's deep research mode had a **97.5% rate of statements unsupported by its own cited sources** (and YouChat DR 74.6%) — [DeepTRACE arXiv 2509.04499](https://arxiv.org/html/2509.04499v1)

**Comparative reviews (secondary, conflicting)**
- One 2026 composite scorecard: Perplexity 77/100, ChatGPT 73, Gemini 72.5, Claude 67; another gave Gemini 18/20 vs Perplexity 15/20. Consensus on *character*: ChatGPT = depth/report structure; Claude = reasoning/writing quality; Gemini = breadth + Google Workspace integration; Perplexity = speed/citations — [toolbit.ai](https://www.toolbit.ai/blog/deep-research-chatgpt-vs-gemini-vs-perplexity-vs-claude); [nesyona.com](https://nesyona.com/articles/perplexity-vs-claude-vs-chatgpt-deep-research-2026); [wetheflywheel.com](https://wetheflywheel.com/en/guides/best-ai-research-tools/)
- A comparison headline claims ChatGPT deep research uses ~200 sources vs Gemini ~40 — [tech-insider.org](https://tech-insider.org/ca/chatgpt-vs-gemini-deep-research-sources-2026/) — but this predates/conflicts with Google's claim that Max consults far more sources; treat as unreliable.

**Benchmarks**
- **DeepResearch Bench** (USTC; ICLR 2026): 100 PhD-level tasks (50 EN / 50 ZH) across 22 fields; scored with RACE (report quality, LLM-judge) and FACT (citation effectiveness); live leaderboard on Hugging Face — [arXiv 2506.11763](https://huggingface.co/papers/2506.11763); [GitHub README](https://raw.githubusercontent.com/Ayanami0730/deep_research_bench/main/README.md); [HF leaderboard CSV](https://huggingface.co/spaces/muset-ai/DeepResearch-Bench-Leaderboard/blob/main/data/leaderboard.csv); [ICLR 2026](https://iclr.cc/virtual/2026/poster/10008065)
- Separate, similarly named benchmarks: FutureSearch "Deep Research Bench" (web research agents; successor BTF-3) — [futuresearch.ai](https://futuresearch.ai/deep-research-bench); **DeepResearch Bench II** (130 public tasks, top score 56.1% on Mercor's page) — [Mercor](https://www.mercor.com/apex/oss-benchmarks/oss-deepresearch-bench-ii-leaderboard/)
- **BrowseComp** (hard web browsing): spring-2026 vendor figures — Gemini 3.1 Pro 85.9%, GPT-5.5 84.4%, Claude Opus 4.7 79.3%, GPT-5.5 Pro 90.1% — [OpenAI GPT-5.5](https://openai.com/index/introducing-gpt-5-5/); [spectrumailab](https://spectrumailab.com/blog/gemini-3-1-pro-vs-claude-opus-4-7-vs-gpt-5-5-decision-framework-2026). A December 2026 aggregator lists Claude Opus 5 at 90.8% (and a 10-agent prerelease config at 93.6%) — [BenchLM](https://benchlm.ai/benchmarks/browsecomp) (not confirmed against an Anthropic primary source). Opus 4.7's score dropped 4.7 pts vs Opus 4.6, attributed to harness differences — showing scores are setup-dependent — [BenchLM](https://benchlm.ai/benchmarks/browsecomp)

### Inferences
- The products have converged architecturally; differences that actually matter to a multi-account user are: (a) which private data each can reach (Gemini: Workspace/File Search/MCP; Claude: connectors/MCP; OpenAI: its connectors), (b) compute tier (Max/Pro modes), and (c) API availability for automation (Gemini Interactions API is the most clearly productized "deep research as an API" option in late 2026; OpenAI's dedicated DR models appear deprecated in favor of general reasoning models + web search).
- "More sources" ≠ "more accurate": the citation studies (section 4) show deep research modes cite more but hallucinate URLs more.
- Running the same question through 2–3 vendors' deep research and diffing the outputs is cheap relative to the cost of a wrong conclusion (see section 4).

### Gaps
- No primary-source, independent head-to-head of Claude Research vs Gemini Deep Research Max vs ChatGPT deep research vs Perplexity on the same benchmark in late 2026 was found. Current top of the official DeepResearch Bench leaderboard could not be read (HF space not parsed).
- Current state of ChatGPT's consumer deep research (which model powers it in late 2026, how it merged with ChatGPT agent mode) was not verified this session.
- Claude Opus 5 BrowseComp numbers come only from an aggregator.

---

## 2. Supporting tools: NotebookLM, AI Studio long context, OpenAI DR API, Anthropic web search/fetch, Elicit/Consensus

### Takeaway
The most useful "supporting" pattern is a **source-grounded workspace** (NotebookLM / Gemini Notebook, or Claude Projects) fed by deep-research outputs, plus API-level search/fetch tools for building your own pipeline. Anthropic, Google and OpenAI all expose web search/fetch as server-side tools with citations.

### Cited Findings
- **NotebookLM Deep Research** (Nov 13, 2025): builds a research plan, browses many sites, returns a source-grounded report in minutes; report + sources can be imported into the notebook and you can keep adding your own sources while it runs in the background; Fast Research vs Deep Research modes — [Google blog](https://blog.google/technology/google-labs/notebooklm-deep-research-file-types/)
- Claims are linked back to sources like a bibliography — [TechRepublic](https://www.techrepublic.com/de/article/news-google-notebooklm-update-deep-research/)
- A Nov 2026 guide says NotebookLM was renamed **Gemini Notebook** in July 2026 and that grounding makes claims traceable but doesn't guarantee correctness — [leadwithai.co](https://www.leadwithai.co/guides/gemini-notebook-deep-research) (single secondary source; unconfirmed)
- **Anthropic API tools**: server-side **web search tool** returns cited sources with optional dynamic filtering and domain allow/block lists — [Claude docs: web search](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool); **web fetch tool** retrieves full pages and PDFs; latest version `web_fetch_20260318` supports dynamic filtering (Claude writes code to filter fetched content) — [Claude docs: web fetch](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-fetch-tool); **search result content blocks** let Claude cite *your own* RAG content with the same citation mechanics — [Claude docs: search results](https://platform.claude.com/docs/en/build-with-claude/search-results); Managed Agents can restrict web tools to domain lists and cap fetched content — [Claude docs: web restrictions](https://platform.claude.com/docs/en/managed-agents/tools-web-restrictions); programmatic tool calling reduces round trips in multi-tool workflows — [Claude docs](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling)
- **Gemini API**: Deep Research agents accept File Search, URL Context, Code Execution, remote MCP — [Google blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/next-generation-gemini-deep-research/)
- **OpenAI**: deep research via Responses API + background mode/webhooks — [OpenAI docs](https://developers.openai.com/api/docs/guides/deep-research); [background mode](https://developers.openai.com/api/docs/guides/background.md)
- Elicit was included in a 2026 roundup of research tools alongside the big four — [wetheflywheel.com](https://wetheflywheel.com/en/guides/best-ai-research-tools/) (no specifics extracted)

### Inferences
- Practical division of labor for this user: Gemini (Deep Research → Notebook) for broad source gathering and long-document Q&A grounded in a fixed source set; Claude for orchestration, synthesis and writing (and Claude Code for building a custom pipeline); OpenAI as an independent second opinion / verifier.
- Long-context models (Gemini's large context in AI Studio) suit "dump the whole corpus and ask" after sources are collected — but this was not specifically researched this session.

### Gaps
- Elicit and Consensus (academic-paper search tools): no current (2026) primary details gathered — out of tool budget.
- Google AI Studio long-context specifics (current context sizes, pricing) not verified.
- Anthropic web search pricing not retrieved (see [pricing page](https://platform.claude.com/docs/en/about-claude/pricing)).
- Claude Code research-subagent patterns (custom `.claude/agents/` researcher definitions, the deep-research skill) not separately sourced here; the Anthropic engineering post is the closest primary reference.

---

## 3. Open-source research agent architectures: how they structure planner/searcher/writer/critic roles

### Takeaway
Open-source agents fall into three shapes: **(a) iterative single loop with reflection** (Google's Gemini LangGraph quickstart), **(b) supervisor + parallel researcher subagents + compression + writer** (LangChain open_deep_research, GPT Researcher, Anthropic's design), and **(c) perspective/dialogue-driven pre-writing** (Stanford STORM/Co-STORM). Model roles are routinely split so cheap models summarize and stronger models plan/write.

### Cited Findings
- **Gemini Fullstack LangGraph Quickstart (Google)**: query generation → web research per query (Gemini + Google Search) → **reflection / knowledge-gap analysis** → follow-up queries looped up to a limit → answer synthesis with citations. Stack: React/Vite frontend, LangGraph + FastAPI backend, Redis pub-sub + Postgres in production — [GitHub](https://github.com/google-gemini/gemini-fullstack-langgraph-quickstart)
- **LangChain open_deep_research**: separate model roles — summarization (default gpt-4.1-mini), research, compression, final report (gpt-4.1); any LangChain-supported provider (incl. OpenRouter, Ollama) that supports tool calling + structured output; Tavily default search, native Anthropic/OpenAI web search, full MCP support; legacy `multi_agent.py` uses supervisor + parallel researchers — [GitHub](https://github.com/langchain-ai/open_deep_research)
  - DeepResearch Bench RACE scores: GPT-5 0.4943; Claude Sonnet 4 0.4401 ($187, 139M tokens); default GPT-4.1 0.4309 ($46, 58M tokens); #6 on leaderboard (0.4344) as of Aug 2, 2025 — [GitHub](https://github.com/langchain-ai/open_deep_research) (2025 data)
- **GPT Researcher**: planner agent generates research questions → execution/crawler agents per question gather and summarize with source tracking → publisher aggregates report (2,000+ words, 20+ sources). Deep research mode = recursive tree exploration with configurable depth/breadth, ~7–12 min and ~$1.30/run; standard report ~$0.08–0.115 and ~1 min; multi-agent version built on LangGraph and AG2 ("planning to publication", 5–6 page report); MCP client and separate MCP server (gptr-mcp) so Claude etc. can call it — [GitHub](https://github.com/assafelovic/gpt-researcher)
- **Stanford STORM**: pre-writing pipeline — (1) discover diverse perspectives (mined from related Wikipedia articles or user-supplied), (2) simulate conversations where perspective-holding writers question a topic expert grounded in internet sources, (3) curate into an outline, then expand section by section. 25% absolute improvement in "organized" and 10% in "broad coverage" vs an outline-driven RAG baseline; authors say output still needs significant edits — [arXiv 2402.14207](https://arxiv.org/html/2402.14207v2); [Project page](https://storm-project.stanford.edu/research/storm/); [GitHub](https://github.com/stanford-oval/storm)
- **Co-STORM** (EMNLP 2024): human-in-the-loop; multi-agent experts + moderator; maintains a dynamic hierarchical **mind map** as shared conceptual space between user and system — [GitHub](https://github.com/stanford-oval/storm)
- **Hugging Face Open Deep Research** (Feb 2025, built in ~24h on smolagents): 55% pass@1 on GAIA validation vs 67% for OpenAI Deep Research at the time; key design choice was **CodeAgent** (actions written as code) — switching to JSON tool-calling reportedly dropped to 33% — [HF blog](https://huggingface.co/blog/open-deep-research); [TechCrunch](https://techcrunch.com/2025/02/04/hugging-face-researchers-aim-to-build-an-open-version-of-openais-deep-research-tool) (2025; older)
- **Anthropic** (reference design): lead/orchestrator + parallel subagents + memory for plan + CitationAgent post-pass — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)

### Inferences
- Canonical role set to copy: **Planner/Lead** (decompose, assign, track memory) → **Searchers** (parallel, own context, return compressed notes with URLs) → **Compressor/Summarizer** (cheap model) → **Writer** (strong model) → **Citation/Verifier** (separate pass that checks each claim against fetched text). Critic/reviewer roles appear in GPT Researcher's multi-agent mode and Karpathy's council (section 4).
- All of open_deep_research, GPT Researcher and the Gemini quickstart are model-agnostic or easily adapted, so a user with three accounts can assign different vendors to different roles (e.g., Gemini for search-heavy researcher nodes using Google Search grounding, Claude for writing, GPT for verification).
- STORM's "simulate multiple perspectives asking questions" is a cheap trick to boost coverage that can be added to any planner prompt.

### Gaps
- Current (late-2026) DeepResearch Bench standings for open-source agents (e.g., Tongyi DeepResearch, NVIDIA AI-Q) not extracted — leaderboard CSV listed them but columns weren't parsed — [HF CSV](https://huggingface.co/spaces/muset-ai/DeepResearch-Bench-Leaderboard/blob/main/data/leaderboard.csv)
- GPT Researcher's exact multi-agent role names (editor/reviewer/reviser) weren't confirmed from the README.

---

## 4. Cross-model verification patterns (second model fact-checks; vendor triangulation; source grounding)

### Takeaway
Citation failures are well-documented and persistent, so verification must be a **separate, mechanical step**: check URLs resolve, check the cited text actually supports the claim, and use a different model (ideally different vendor) to critique. Deeper research runs degrade fact-check accuracy even while link/relevance metrics look fine.

### Cited Findings
- **DeepTRACE** (Salesforce AI Research + Microsoft Research; ICLR 2026): audits generative search engines and deep research agents on 8 dimensions; deep research modes reduce overconfidence and improve citation thoroughness but **citation accuracy ranges 40–80%**, and many statements are unsupported by their own sources (Perplexity DR 97.5% unsupported; YouChat DR 74.6%) — [arXiv 2509.04499](https://arxiv.org/html/2509.04499v1); [Microsoft Research](https://microsoft.com/en-us/research/publication/deeptrace-auditing-deep-research-ai-systems-for-tracking-reliability-across-citations-and-evidence)
- **Hallucinated URLs study** (arXiv 2604.03173, 2026): 3–13% of citation URLs hallucinated (never existed per Wayback), 5–18% non-resolving. **Deep research agents hallucinate more (10.7% pooled) than search-augmented LLMs (4.8%)** despite producing more citations. Per-system: gemini-2.5-pro-deepresearch 13.3% hallucinated; openai-deepresearch 3.5% hallucinated / 10.1% non-resolving; claude-3.x-sonnet-search ~3%. Medicine/health especially bad — [arXiv 2604.03173](https://arxiv.org/html/2604.03173)
  - Mitigation: their open-source **urlhealth** tool (LIVE / DEAD / LIKELY_HALLUCINATED / UNKNOWN) in an agentic self-correction loop cut non-resolving URLs from 16.0%→0.6% (GPT-5.1), 6.1%→0.1% (Gemini), 4.9%→0.8% (Claude); weak models (gpt-5-nano) kept re-proposing bad URLs. Also recommend restricting citable URLs to pages the agent actually visited — [arXiv 2604.03173](https://arxiv.org/html/2604.03173)
- **"Cited but Not Verified"** (arXiv 2605.06635, May 2026): retrieves cited content to check each citation; **fact-check accuracy drops ~42% on average as search depth grows from 2 to 150 tool calls**, while link/relevance metrics stay stable; cites an 11–57% citation-hallucination range across commercial models — [arXiv 2605.06635](https://arxiv.org/html/2605.06635)
- **Karpathy's llm-council** (Nov 2025): (1) send query to several models via OpenRouter, (2) each model reviews and ranks the others' **anonymized** answers, (3) a designated "chairman" model synthesizes. Observations: models often rate another model's answer above their own; tendency to favor longer answers; output depends heavily on chairman choice — [GitHub](https://github.com/karpathy/llm-council); [VentureBeat](https://venturebeat.com/ai/a-weekend-vibe-code-hack-by-andrej-karpathy-quietly-sketches-the-missing); [Analytics Vidhya](https://www.analyticsvidhya.com/blog/2025/12/llm-council-by-andrej-karpathy/)
- Anthropic's production system uses a dedicated CitationAgent pass and LLM-as-judge rubric covering factual accuracy, citation accuracy, completeness, source quality, tool efficiency; human testers caught agents preferring SEO content farms over authoritative sources — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)

### Inferences
- Recommended verification pipeline for a 3-vendor user: (1) **Mechanical**: resolve every URL (urlhealth or simple HEAD/GET + Wayback); (2) **Grounding check**: a verifier agent fetches each cited page and checks the specific claim is present (quote-level), flagging "unsupported"; (3) **Cross-vendor critique**: give the report to a different vendor's model with an adversarial "find errors, unsupported claims, missing counter-evidence" prompt; (4) **Triangulation**: for key claims, require ≥2 independent sources, or run the same question through two vendors' deep research and investigate disagreements.
- Anonymize which model wrote what when asking models to judge (llm-council pattern) to reduce self-preference/brand bias; control for length bias.
- Because accuracy degrades with depth (2605.06635), prefer several medium-depth subagent runs with verification over one enormous run.

### Gaps
- No controlled study found that quantifies how much cross-vendor critique reduces error vs same-vendor critique.
- Citation accuracy numbers for the newest (late-2026) product versions (Gemini Deep Research Max, Claude Opus 5-era Research) were not found; studies above test 2025-era systems.

---

## 5. Best practices: prompting/decomposing research tasks, notes/memory across agents, avoiding fabricated citations

### Takeaway
The strongest primary guidance (Anthropic) is: give each subagent an explicit objective, output format, tool guidance and boundaries; scale agent count to task complexity; search broad then narrow; persist the plan and findings outside the context window; and run citation attribution as its own step. Let the human review the plan before execution (Gemini's collaborative planning, Co-STORM).

### Cited Findings
- **Delegate explicitly**: vague subtask instructions caused duplicated work; each subagent needs objective, output format, tool/source guidance, and clear task boundaries — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- **Scale effort to complexity**: simple fact-finding = 1 agent, 3–10 tool calls; complex research = 10+ subagents — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- **Search broad, then narrow** (short queries first, then refine); **parallelize** (3–5 subagents, 3+ parallel tool calls each) — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- **Tool descriptions matter**: a tool-testing agent that rewrote bad tool descriptions cut task completion time 40% — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- **Memory**: lead persists its plan to memory to survive context truncation; subagents return condensed findings rather than raw pages — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system). open_deep_research has an explicit "compression" model role for the same reason — [GitHub](https://github.com/langchain-ai/open_deep_research). Co-STORM maintains a hierarchical mind map as shared state — [GitHub](https://github.com/stanford-oval/storm)
- **Evaluate small and early**: ~20 real queries were enough to see effects of prompt changes; single LLM-judge prompt (0.0–1.0 + pass/fail) matched humans best; judge end state, not path — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- **Plan review**: Gemini Deep Research lets users review/refine the plan before execution — [Google blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/next-generation-gemini-deep-research/)
- **Restrict citations to visited pages** and verify URLs/metadata/quoted snippets — [arXiv 2604.03173](https://arxiv.org/html/2604.03173)
- **Domain controls**: Claude web tools support allow/block domain lists (useful to steer away from content farms toward primary sources) — [Claude docs](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool); [Managed Agents restrictions](https://platform.claude.com/docs/en/managed-agents/tools-web-restrictions)
- **Cost awareness**: multi-agent ≈15× chat tokens — [Anthropic Engineering](https://www.anthropic.com/engineering/multi-agent-research-system); a full 100-task DeepResearch Bench run with open_deep_research costs ~$20–$190 depending on model — [GitHub](https://github.com/langchain-ai/open_deep_research)

### Inferences
- A practical file-based memory convention (as used in this very research effort): each subagent writes notes to its own markdown file with a fixed schema (Takeaway / Cited Findings with inline URLs / Inferences / Gaps); a writer agent synthesizes only from those files; a verifier checks claims against URLs. This mirrors the "compressed findings + external memory + citation pass" pattern above and makes cross-vendor handoff trivial (any model can read the files).
- Require every claim to carry an inline URL or be moved to "Gaps" — this structurally discourages fabrication.
- Cap per-subagent tool calls and depth (given accuracy decay with depth) and prefer more, narrower subagents.

### Gaps
- No primary vendor guidance from OpenAI or Google on multi-agent research prompting comparable to Anthropic's engineering post was gathered this session.
- No hard data found on optimal number of subagents vs quality beyond Anthropic's heuristics.
