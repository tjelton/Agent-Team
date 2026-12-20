# Multi-Agent LLM System Architecture Patterns and Evidence (as of Dec 2026)

## What are the canonical patterns, and how do leading labs describe them?

### Takeaway
The three labs use much the same pattern vocabulary: chain or pipeline, router or handoff, parallel fan-out with gather or vote, orchestrator-workers (manager plus agents-as-tools), generator-critic (evaluator-optimizer) loops, and autonomous agents. All three tell builders to start with one agent and add structure only when it clearly pays. Role-based "company" teams (MetaGPT, ChatDev) and free-form swarms are mostly academic or demo patterns. Production systems converge on a central lead with workers, plus verifier loops.

### Cited Findings
**Anthropic, "Building effective agents" (Dec 19, 2024; older but still the baseline reference)**
- Draws a line between *workflows*, "systems where LLMs and tools are orchestrated through predefined code paths", and *agents*, "systems where LLMs dynamically direct their own processes and tool usage" — [Anthropic](https://www.anthropic.com/engineering/building-effective-agents)
- Patterns, each with when-to-use guidance:
  - **Prompt chaining:** fixed sequential subtasks, trading latency for accuracy.
  - **Routing:** classify the input, then send it to a specialist.
  - **Parallelization:** *sectioning* runs independent subtasks at once; *voting* runs the same task N times for confidence.
  - **Orchestrator-workers:** "subtasks aren't pre-defined, but determined by the orchestrator based on the specific input". Multi-file code changes are the example given.
  - **Evaluator-optimizer:** a generate-and-critique loop, for when there are "clear evaluation criteria".
  - **Autonomous agents:** higher cost, compounding errors, needs sandboxed testing.

  Source: [Anthropic](https://www.anthropic.com/engineering/building-effective-agents)
- Principles: keep it simple, make the agent's planning visible, and design the agent-computer interface (tools and their docs) carefully. "add multi-step agentic systems only when simpler solutions fall short". Start with direct API calls, and if you use a framework, understand its underlying code — [Anthropic](https://www.anthropic.com/engineering/building-effective-agents)

**OpenAI (Agents SDK orchestration docs; "A practical guide to building agents", 2025)**
- Two multi-agent patterns:
  - **Manager / agents-as-tools:** a central agent keeps control and calls specialists as tools.
  - **Decentralized handoffs:** peers transfer control to one another one way.

  Sources: [OpenAI practical guide PDF](https://cdn.openai.com/business-guides-and-resources/a-practical-guide-to-building-agents.pdf); details via secondary summaries, since the guide's own text on the decentralized pattern was not retrieved — [OpenAI Orchestration docs](https://developers.openai.com/api/docs/guides/agents/orchestration)
- The key design question is "who owns the final user-facing answer". "Handoffs are the clearest fit when a specialist should own the next response rather than merely helping behind the scenes." Agents-as-tools fit when a manager should synthesize the final answer — [OpenAI Orchestration docs](https://developers.openai.com/api/docs/guides/agents/orchestration)
- "Start with a single agent." "Splitting too early creates more prompts, more traces, and more approval surfaces." Split only for capability isolation, policy isolation, prompt clarity or trace legibility — [OpenAI Orchestration docs](https://developers.openai.com/api/docs/guides/agents/orchestration)

**Google (ADK developer guide, Dec 16, 2025; Cloud architecture docs)**
- Eight ADK multi-agent patterns:
  - Sequential ("assembly line", `SequentialAgent`, data passed through shared state via output keys).
  - Parallel fan-out/gather (each sub-agent writes to a unique state key to avoid race conditions).
  - Loop (repeats until a max-iteration or state-based exit).
  - Generator and critic (critic checks against hard-coded criteria, e.g. SQL generation).
  - Dispatcher/router.
  - Human-in-the-loop.
  - Composite / coordinator patterns.

  Sources: [Google Developers Blog](https://developers.googleblog.com/developers-guide-to-multi-agent-patterns-in-adk/); [Google Cloud architecture guide](https://docs.cloud.google.com/architecture/choose-design-pattern-agentic-ai-system); [InfoQ summary](https://infoq.com/news/2026/01/multi-agent-design-patterns)
- Trade-offs Google calls out: loops risk running forever, so cap iterations. Parallel runs raise immediate resource use and token cost — [Google Cloud architecture guide](https://docs.cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)
- Google Research's scaling study classifies architectures as Single-agent (SAS), Independent (parallel, no communication), Centralized (orchestrator), Decentralized (peer) and Hybrid — [Google Research blog, Jan 28, 2026](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)

**Role-based "company" teams (2023 academic work; older)**
- MetaGPT encodes SOPs: product manager → architect → engineer → QA roles exchanging structured documents. ChatDev uses a "chat chain" of CEO/CTO/programmer/tester roles. Both are among the 7 frameworks analyzed in the MAST failure study — [MAST, arXiv 2503.13657](https://arxiv.org/html/2503.13657)
- Original headline claims (2023, recalled from the papers and not re-fetched this session): MetaGPT reported about 85.9% / 87.7% Pass@1 on HumanEval / MBPP — [MetaGPT, arXiv 2308.00352](https://arxiv.org/abs/2308.00352). ChatDev reported building small software in under about 7 minutes for under about $1 — [ChatDev, arXiv 2307.07924](https://arxiv.org/abs/2307.07924). These are toy-scale benchmarks from the GPT-3.5/4 era.

**Debate (2023 origin)**
- Multi-agent debate, in which several model instances argue over rounds and then converge, was proposed in [Du et al., arXiv 2305.14325](https://arxiv.org/abs/2305.14325) (older). The skeptical evidence is in the next section.

**Peer/parallel "swarm" without an orchestrator (2026 example)**
- Anthropic's C-compiler experiment (Feb 5, 2026) ran 16 parallel Claude Opus 4.6 agents in a loop harness. It had "no orchestration agent", no inter-agent messaging and no formal goal management. Coordination was:
  - git as shared state;
  - text-file task locks in `current_tasks/`;
  - each agent picking the "next most obvious" problem.

  Source: [Anthropic Engineering](https://www.anthropic.com/engineering/building-c-compiler)

### Inferences
- In practice the useful taxonomy reduces to two axes:
  1. Who controls the flow: code-defined workflow vs. a lead LLM vs. peers.
  2. Who writes: a single writer vs. many writers.
- Most production successes are lead-LLM plus single writer, or lead plus read-only workers.
- "Company role-play" teams look like an orchestrator-worker pipeline with personas added. The evidence does not suggest that personas themselves add value; structured artifacts and verification do (see MAST interventions below).

### Gaps
- Could not retrieve the full text of OpenAI's practical guide in this session. The manager vs. decentralized description is partly from secondary summaries.
- No 2025–2026 re-evaluation of MetaGPT/ChatDev on modern benchmarks (e.g. SWE-bench) was found.

## What quantitative evidence exists on gains vs single agents?

### Takeaway
Gains are real but conditional. They are large on parallelizable, breadth-first, read-heavy tasks:
- Anthropic: +90.2% on internal research evals.
- Google: +80.9% on Finance-Agent.

They are neutral to strongly negative on sequential or tightly coupled tasks (Google: −39% to −70% on PlanCraft). They come at a steep token cost: about 15× chat, and 2–20× a single agent on coding builds. Much of the multi-agent gain is explained simply by spending more tokens.

### Cited Findings
**Anthropic multi-agent research system (June 2025)**
- A lead agent (Claude Opus 4) with Sonnet 4 subagents beat single-agent Opus 4 by **90.2%** on Anthropic's internal research eval — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)
- On BrowseComp, 3 factors explained **95%** of performance variance, and **token usage alone explained 80%**. Number of tool calls and model choice were the other two. Upgrading to Sonnet 4 beat doubling the token budget on Sonnet 3.7 — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)
- Cost: agents use about **4×** the tokens of chat; multi-agent systems about **15×** — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)
- Parallelization (3–5 subagents, each making 3+ parallel tool calls) cut research time by **up to 90%** on complex queries — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)

**Google Research / MIT, "Towards a Science of Scaling Agent Systems" (arXiv 2512.08296; blog Jan 28, 2026)**
- Study design:
  - 180 configurations across GPT, Gemini and Claude models.
  - 5 architectures.
  - 4 benchmarks: Finance-Agent, BrowseComp-Plus, PlanCraft and Workbench.

  Source: [Google Research blog](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/); [arXiv](https://arxiv.org/abs/2512.08296)
- Results by task type:
  - **Parallelizable (Finance-Agent):** centralized coordination gave **+80.9%**.
  - **Sequential planning (PlanCraft):** *every* multi-agent variant lost **39–70%**.

  Source: [Google Research blog](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)
- Error amplification: independent (non-communicating) agents amplified errors up to **17.2×**; centralized designs held this to **4.4×**. The orchestrator acts as a validation bottleneck — [Google Research blog](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)
- Capability ceiling: in v2, coordination gave diminishing or negative returns once single-agent baselines passed about **45%** success. Tool-heavy tasks (e.g. 16+ tools) carry disproportionate coordination overhead. Detail from search summaries of [arXiv v2](https://arxiv.org/html/2512.08296v2); the full PDF was not read.
- Predictive model: R² = 0.513. It picks the best architecture for **87%** of held-out configurations — [Google Research blog](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)

**MAST, "Why Do Multi-Agent LLM Systems Fail?" (Cemri et al., UC Berkeley; v1 Mar 2025, v3 Oct 2025)**
- Corpus: 1,642 annotated traces across 7 frameworks (MetaGPT, ChatDev, HyperAgent, AppWorld, AG2, Magentic-One, OpenManus) — [arXiv 2503.13657](https://arxiv.org/html/2503.13657)
- Failure rates: **41% to 86.7%** across the 7 open-source MAS — [arXiv](https://arxiv.org/html/2503.13657)
- MAS gains over single-agent or simple baselines (e.g. best-of-N sampling) on popular benchmarks are "often minimal" — [arXiv](https://arxiv.org/abs/2503.13657)
- 14 failure modes in 3 categories:
  - **System design (FC1):** disobey task spec 11.8%, step repetition 15.7%, unaware of termination conditions 12.4%, loss of history 2.8%, disobey role spec 1.5%.
  - **Inter-agent misalignment (FC2):** reasoning–action mismatch 13.2%, task derailment 7.4%, fail to ask for clarification 6.8%, conversation reset 2.2%, ignored another agent's input 1.9%, information withholding 0.85%.
  - **Task verification (FC3):** incorrect verification 9.1%, no or incomplete verification 8.2%, premature termination 6.2%.

  Source: [arXiv](https://arxiv.org/html/2503.13657). My own summing of those figures gives roughly 44% / 32% / 24% by category.
- Annotation reliability: human inter-annotator κ = 0.88; the LLM-judge annotator reached 94% accuracy, κ = 0.77 — [arXiv](https://arxiv.org/html/2503.13657)
- Interventions on ChatDev:
  - Better role specs / workflow: **+9.4%** task success.
  - Adding a high-level objective-verification step: **+15.6%** on ProgramDev.

  The authors call these "insufficient" and say structural redesign is needed. MetaGPT had 60–68% fewer FC1/FC2 failures than ChatDev but 1.56× more verification failures — [arXiv](https://arxiv.org/html/2503.13657)

**Multi-agent debate**
- "Stop Overvaluing Multi-Agent Debate" (Zhang et al., Feb 2025, v3 June 2025) tested 5 debate methods × 9 benchmarks × 4 models. Debate often **fails to beat Chain-of-Thought and Self-Consistency** despite using more compute. **Model heterogeneity** (debaters on different base models) consistently helps — [arXiv 2502.08788](https://arxiv.org/abs/2502.08788)
- Older (2023) finding: on GSM8K, debate underperformed plain majority-vote self-consistency at an equal number of responses. The gains come from consistency, not self-correction — [Huang et al., arXiv 2310.01798](https://arxiv.org/pdf/2310.01798)

**Software development benchmarks (2026)**
- Vals AI, "Do Agent Teams Pay Off?" (Oct 9, 2026): Vibe Code Bench, 50 full-stack apps, a lead plus up to 5 subagents — [Vals AI](https://www.vals.ai/research/multi-agent-vibe-code-bench)
  - Accuracy, single agent → team:
    - GPT 6 Sol, medium effort: 77.6% → 84.9% (+7.3 points, p = 0.005; the only significant gain).
    - Sol, max effort: 89% → 90.4% (not significant).
    - Claude Opus 5.5, medium: 91.5% → 91.2% (not significant).
    - Opus 5.5, max: 89.8% → 93.2% (not significant).
  - Cost was **1.8–5.1×** higher; Opus max went from $23.77 to $122 per app. Opus teams ran up to 2.3× longer because they worked in sequential waves.
  - For Sol, raising reasoning effort beat adding a team: +11.4 points, p < 0.001.
  - Caveats: one run per configuration, a single benchmark, and different harnesses for each model.
- Anthropic harness design (Mar 24, 2026), planner → generator → evaluator on an app build:

  | Run (Opus 4.5) | Duration | Cost | Outcome |
  |---|---|---|---|
  | Solo agent | 20 min | $9 | Core feature broken |
  | Full harness | 6 hr | $200 (over 20× the solo cost) | Playable game, rough physics |
  | Simplified harness | 3 hr 50 min | $124.70 | — |

  Source: [Anthropic Engineering](https://www.anthropic.com/engineering/harness-design-long-running-apps)
- Anthropic C compiler (Feb 2026): 16 agents, nearly 2,000 Claude Code sessions over about 2 weeks, "just under $20,000", about 2B input / 140M output tokens. Results:
  - About 100k lines of Rust.
  - Builds Linux 6.9 on x86/ARM/RISC-V.
  - About 99% pass on most compiler test suites, including GCC torture tests.

  Limits: it uses GCC for 16-bit x86, the assembler and linker, and its output is less efficient than GCC with optimizations off — [Anthropic Engineering](https://www.anthropic.com/engineering/building-c-compiler)
- Cognition (Apr 2026): the Devin Review agent catches on average **about 2 bugs per PR, about 58% severe**, in coder↔reviewer loops — [Cognition](https://cognition.com/blog/multi-agents-working)
- Smaller or weaker evidence:
  - Bernstein pilot (n = 25, Mar 2026): single agent 40% vs multi-agent 48%, p = 0.569, not significant — [Bernstein docs](https://bernstein.readthedocs.io/en/latest/compare/bernstein-vs-single-agent/) (vendor documentation; low weight).
  - AssetOpsBench challenge: multi-agent runs used *fewer* tokens on average (63K vs 121K), an artifact of scenario mix — [arXiv 2605.08518](https://arxiv.org/pdf/2605.08518).
  - Routing between SAS and MAS for cost-effectiveness — [Gao et al., arXiv 2505.18286](https://arxiv.org/pdf/2505.18286v1) (2025).

### Inferences
- Anthropic's own data says token spend explains 80% of variance. Many "multi-agent wins" are therefore partly "more test-time compute wins". Fair comparisons need compute-matched baselines: a single agent at higher effort, best-of-N, or self-consistency. Vals AI and the debate literature both show those baselines often close the gap.
- The benefit of a team shrinks as the base model gets stronger:
  - Google's roughly 45% ceiling.
  - Opus 5.5 showing no significant team gain on Vibe Code Bench.
  - Anthropic removing harness components as Opus 4.5 and then 4.6 improved.

  The value of a team is relative to what the model can do solo.
- For software, the most robust quantified gains come from a separate verifier or evaluator (MAST +15.6% from a verification step, Cognition's review bugs, Anthropic's evaluator), not from parallel writers.

### Gaps
- No peer-reviewed, compute-matched 2026 SWE-bench comparison of single vs multi-agent was found. A claimed "72.2% vs 65%" SWE-bench figure on a blog could not be verified and is excluded.
- Anthropic's 90.2% is on an internal, unpublished eval. Its absolute scores are not disclosed.
- Did not retrieve per-benchmark numbers for BrowseComp-Plus and Workbench from the Google paper.

## What are the counterarguments, and what is the emerging consensus on when to use multiple agents?

### Takeaway
Consensus by late 2026:
- Use multiple agents for **breadth-first, parallelizable, read-heavy work** (research, search, investigation, review) and to **separate generation from verification**.
- Keep **writes single-threaded**, or strictly partitioned by tests, task locks and merge discipline, for tightly coupled work like most coding.
- Avoid unstructured swarms and debate-as-default.

Cognition, the most prominent critic, softened its position in April 2026, but only for "intelligence-contributing" agents (reviewers, advisors, managers), not for parallel writers.

### Cited Findings
- Cognition, "Don't Build Multi-Agents" (Walden Yan, June 12, 2025), sets out two principles:
  1. "Share context, and share full agent traces, not just individual messages".
  2. "Actions carry implicit decisions, and conflicting decisions carry bad results."

  The Flappy Bird example: parallel subagents built a Mario-style background and a mismatched bird. The recommended architecture is a single-threaded linear agent, plus a dedicated context-compression model for long tasks — [Cognition](https://cognition.com/blog/dont-build-multi-agents)
- That 2025 post praised Claude Code's subagents for not running in parallel with the main writer. They mostly answer well-defined questions rather than write code, keeping investigation out of the main context — [Cognition](https://cognition.com/blog/dont-build-multi-agents)
- Cognition, "Multi-Agents: What's Actually Working" (Apr 22, 2026):
  - The original view "still holds" for parallel-writer swarms.
  - Multi-agent works when "writes stay single-threaded" and extra agents contribute intelligence.
  - Working patterns: (1) coder + clean-context reviewer loop; (2) "smart friend", a cheap fast model consulting a frontier model via a forked full context; (3) manager Devins spawning child Devins over an internal MCP.
  - Unstructured negotiating swarms are "mostly a distraction". The practical shape is "map-reduce-and-manage".

  Source: [Cognition](https://cognition.com/blog/multi-agents-working)
- Cognition's observed manager/child failures (2026):
  - Managers become overly prescriptive without deep codebase context.
  - Agents assume they share state with their children.
  - Children don't report back by default.
  - The smart-friend pattern failed when the primary model was too weak to know when to escalate: "the quality ceiling was set by the primary".

  Source: [Cognition](https://cognition.com/blog/multi-agents-working)
- Cognition: impressive multi-agent demos (200k-LOC browser, 100k-LOC C compiler) share "a simple, verifiable success criterion; most real software lacks one" — [Cognition](https://cognition.com/blog/multi-agents-working)
- Anthropic (2025): multi-agent is a poor fit where "all agents need shared context" or there are many inter-agent dependencies. "Most coding tasks involve fewer truly parallelizable tasks than research." Agents are not yet good at real-time coordination and delegation. Task value must justify the token cost — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)
- Google (2026) principles:
  - **Alignment:** helps on parallelizable tasks.
  - **Sequential penalty:** hurts on strict sequential reasoning.
  - **Tool-use bottleneck:** overhead grows with the number of tools.
  - **Architecture as safety:** a centralized orchestrator contains errors.
  - "More agents" hits a ceiling.

  Source: [Google Research blog](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)
- OpenAI: start with a single agent; splitting early adds prompts, traces and approval surfaces — [OpenAI docs](https://developers.openai.com/api/docs/guides/agents/orchestration)
- Compounding errors: Anthropic notes that "minor failures can derail long-running agents", stateful errors compound, and non-determinism makes debugging hard — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system). Google measured error amplification of up to 17.2× without coordination — [Google Research](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)

### Inferences
**Research tasks:** the evidence strongly favors orchestrator-worker fan-out:
- a lead plans and saves the plan;
- 3–5+ parallel read-only subagents each own a distinct sub-question;
- they write findings to files;
- the lead synthesizes;
- a separate citation or verification pass checks the result.

This is the setting with the best-documented gains (Anthropic +90%, Google +81% on parallelizable finance).

**Software development:** the evidence favors:
- (a) a single writer agent with read-only helper subagents for search and investigation;
- (b) generator plus independent clean-context reviewer/evaluator loops;
- (c) parallel writers *only* when work can be partitioned by strong automated tests, task locks and git (C compiler), or into separate repos or modules with clear interfaces;
- (d) a planner/spec agent up front.

Parallel writers on coupled code is the documented anti-pattern.

**Heterogeneous models help** in debate (Zhang et al.) and in cross-frontier delegation (Cognition: Claude + GPT as a "capability router"). This supports a mixed Claude / Gemini / OpenAI team in which models are used as reviewers or advisors for each other rather than as parallel writers.

### Gaps
- Did not retrieve Simon Willison's or Latent Space's 2025–2026 commentary directly in this session.
- No quantitative study isolates "single writer + reviewers" vs "parallel writers" on the same coding benchmark.

## What design principles do the labs recommend for context, memory, decomposition, verification and human oversight?

### Takeaway
The recurring principles:
- Isolated, lean contexts for workers.
- Rich, explicit task briefs.
- Durable shared artifacts (plans, progress files, git, task locks) instead of chatty messaging.
- Effort scaled to task complexity.
- Independent, skeptical verification with hard thresholds.
- Checkpoint/resume.
- Humans at spec and merge gates.

### Cited Findings
**Context isolation vs sharing**
- Subagents keep investigative noise out of the main context (Anthropic; Cognition on Claude Code).
- Cognition argues for sharing *full traces or a forked context* when an agent must make decisions, and a *clean context* for reviewers: "Clean context leads to a notable improvement in capabilities when using a generator-verifier loop."

Sources: [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system); [Cognition 2025](https://cognition.com/blog/dont-build-multi-agents); [Cognition 2026](https://cognition.com/blog/multi-agents-working)

**Delegation briefs**
- Each subagent needs an objective, an output format, guidance on tools and sources, and clear task boundaries. Vague briefs caused duplicated and gapped work — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)

**Scaling effort**
- Embed explicit rules:
  - Simple fact-finding: 1 agent, 3–10 tool calls.
  - Comparisons: 2–4 subagents, 10–15 calls each.
  - Complex research: 10+ subagents.
- Observed failures include spawning 50 subagents for simple queries and searching endlessly for sources that don't exist.

Source: [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)

**Shared memory and artifacts**
- Research system: the lead saves its plan to Memory to survive truncation past 200k tokens. Subagents write outputs to external storage and pass back lightweight references, avoiding a "game of telephone" — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)
- Harness design (2026): agents communicate through files. Sprint contracts are negotiated in files before building, and structured handoff artifacts carry state across context resets — [Anthropic](https://www.anthropic.com/engineering/harness-design-long-running-apps)
- Long-running coding harness (Nov 2025): an initializer agent sets up `init.sh`, a `claude-progress.txt` log, a feature list and an initial git commit. Later coding agents orient themselves from the progress file and git history — [Anthropic](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents). Details partly via secondary summaries; the claim that the feature list is JSON is unconfirmed against the primary text.
- C compiler: git is the shared state, `current_tasks/` lock files prevent duplicate work, and agents merge their own changes — [Anthropic](https://www.anthropic.com/engineering/building-c-compiler)
- ADK: parallel agents must write to unique state keys to avoid race conditions — [Google Developers Blog](https://developers.googleblog.com/developers-guide-to-multi-agent-patterns-in-adk/)

**Verification**
- MAST: weak or superficial verification is a major failure class (about 24% of failures). An objective-level verification step gave +15.6% — [arXiv](https://arxiv.org/html/2503.13657)
- Separate evaluator: "agents reliably skew positive when grading their own work". A skeptical standalone evaluator, driving the app through Playwright, with hard per-criterion thresholds, was easier to tune than self-critique. Early QA agents found real bugs and then talked themselves into approving anyway — [Anthropic](https://www.anthropic.com/engineering/harness-design-long-running-apps)
- C compiler:
  - Verifiers must be near-perfect or Claude "will solve the wrong problem".
  - CI was added to stop regressions.
  - Test output was kept to a few lines, with logs written to files.
  - A `--fast` mode samples 1–10% of tests to deal with agents' lack of a sense of time.
  - GCC served as a known-good oracle, so a monolithic task could be split into parallel pieces.

  Source: [Anthropic](https://www.anthropic.com/engineering/building-c-compiler)
- Research evaluation: an LLM-as-judge with a single rubric call (factual accuracy, citation accuracy, completeness, source quality, tool efficiency; scored 0–1) aligned best with humans. About 20 queries were enough to start. Humans caught agents preferring SEO content farms — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)

**Reliability and operations**
- Checkpoint and resume rather than restart. Tell agents when a tool fails. Use full tracing and rainbow deploys.
- Synchronous lead-waits-for-batch is a bottleneck; asynchronous execution adds problems with state consistency and error propagation.

Source: [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)

**Human-in-the-loop**
- Google lists human-in-the-loop as a first-class ADK pattern — [Google Developers Blog](https://developers.googleblog.com/developers-guide-to-multi-agent-patterns-in-adk/)
- Carlini warns that passing tests can be mistaken for a finished job, and that deploying unverified autonomous code is a real concern — [Anthropic](https://www.anthropic.com/engineering/building-c-compiler)
- Cognition frames the goal as "a coordinated system that scales human taste", with coder–review loops running before a human opens the PR — [Cognition](https://cognition.com/blog/multi-agents-working)

**Simplify over time**
- Remove harness components one at a time as models improve:
  - Opus 4.5 removed the need for context resets.
  - Opus 4.6 removed the need for sprints.
  - The evaluator became a single pass, "worth the cost when the task sits beyond what the current model does reliably solo".

  Source: [Anthropic](https://www.anthropic.com/engineering/harness-design-long-running-apps)

### Inferences
- A practical template for a user with Claude, Gemini and OpenAI accounts:
  1. One lead/orchestrator agent, likely the strongest model, that plans and writes the plan to a file.
  2. Read-only parallel research workers, which can be mixed vendors, writing to separate files or keys.
  3. One writer per code area.
  4. A clean-context reviewer from a *different* model family. This is motivated by the heterogeneity findings; it is not directly benchmarked.
  5. Automated tests as the arbiter.
  6. Human approval at spec and PR/merge.
- Communicate through files, git and task lists rather than agent-to-agent chat. MAST failure modes such as information withholding, conversation reset and ignored input are chat-coordination failures.

### Gaps
- No controlled study found that quantifies the benefit of human checkpoints, or the best checkpoint placement, in multi-agent pipelines.
- The primary text of Anthropic's Nov 2025 long-running harness post was only partly retrieved.

## What newer 2025–2026 developments or findings should be noted?

### Takeaway
2025–2026 moved the field from "multi-agent vs single" to "which topology for which task property":
- A predictive science of agent scaling (Google).
- Harnesses that shrink as models improve (Anthropic).
- Practitioners converging on map-reduce-and-manage, plus single writer, plus independent verifier (Cognition).
- Cross-vendor benchmarks showing that team gains are model-dependent and often matched by simply raising reasoning effort (Vals AI).

### Cited Findings
- Google/MIT scaling study (Dec 2025 arXiv; Jan 2026 blog): 87% accurate architecture prediction from task properties (tool count, decomposability, sequential dependency). In an out-of-sample check on GPT-5.2, MAE was 0.071 and 4 of 5 principles were confirmed (per search summaries of the arXiv versions) — [Google Research](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/); [arXiv](https://arxiv.org/abs/2512.08296)
- Anthropic "agent teams" (Feb 2026): parallel Claude Code instances on a shared repo, demonstrated by the C compiler. One secondary source says the Claude Code feature is gated behind `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` (unverified) — [Anthropic](https://www.anthropic.com/engineering/building-c-compiler); [InfoQ](https://www.infoq.com/news/2026/02/claude-built-c-compiler)
- Anthropic harness design (Mar 2026): planner/generator/evaluator with sprint contracts, later simplified for Opus 4.6 — [Anthropic](https://www.anthropic.com/engineering/harness-design-long-running-apps)
- Cognition (Mar–Apr 2026): "Devin can now Manage Devins"; the multi-agent reversal for review, smart-friend and manager patterns. Enterprise Devin usage grew about 8× in 6 months — [Cognition](https://cognition.com/blog/multi-agents-working); [Cognition, Devin manages Devins](https://cognition.ai/blog/devin-can-now-manage-devins)
- Vals AI (Oct 2026): first cross-vendor (GPT 6 Sol vs Claude Opus 5.5) single vs team study on app building. Teams cost 1.8–5.1× more, and only 1 of 4 configurations showed a significant gain — [Vals AI](https://www.vals.ai/research/multi-agent-vibe-code-bench)
- MAST v3 (Oct 2025): an expanded dataset (1,642 traces) and an LLM-judge pipeline for automatically diagnosing MAS failures — [arXiv](https://arxiv.org/abs/2503.13657)
- Debate re-evaluation (2025): model heterogeneity is the lever that makes debate worthwhile — [arXiv 2502.08788](https://arxiv.org/abs/2502.08788)

### Inferences
- Trend: as single agents get stronger and longer-running (compaction, million-token contexts, higher effort settings), the case for multi-agent narrows to three things:
  1. Parallel breadth (speed and coverage).
  2. Independent verification.
  3. Routing to cheaper or specialist models for cost and capability.

  General "team of personas" role-play is losing ground.
- "Raise reasoning effort on one agent" is now a serious baseline to test before building a team.

### Gaps
- No primary source found for Claude Code's agent teams documentation or for the OpenAI or Gemini equivalents of parallel agent teams in late 2026. These would need direct checks of the vendors' docs.
- Not covered: OpenAI Codex or Google Jules/Antigravity multi-agent features, and the A2A protocol's role in cross-vendor agent teams. These are likely relevant to a multi-vendor setup but were out of scope for the tool-call budget.
