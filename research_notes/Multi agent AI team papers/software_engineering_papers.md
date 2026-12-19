# Single- vs Multi-Agent LLM Systems for Software Engineering: Annotated Literature Review (2023 to Dec 2026)

Scope note: These notes go deeper on the academic literature than `reports/Multi agent AI team approaches.md`. That report already covers MAST (2503.13657), multi-agent debate (2502.08788), the Google/MIT scaling paper (2512.08296), Vals AI and the Anthropic engineering posts, so they appear here only as cross-references. Every paper below was read at least at the abstract level from arXiv. Papers marked **[full text read]** also had their results tables read from the arXiv HTML. "Model gen" is the model generation behind the headline numbers. Results from 2023–2024 papers used GPT-3.5/GPT-4/Claude 3-era models, so treat their absolute numbers as historical. Venues are given only where the arXiv record or paper states them; otherwise they are marked "venue not verified".

---

## 1. Benchmarks and single-agent scaffolds: what SWE-bench-style evaluation shows

### Takeaway
In the issue-resolution literature, the biggest early gains came from the **interface and tools given to a single agent** (SWE-agent's ACI) and from **simple fixed pipelines with test-based patch selection** (Agentless), not from adding agents. By 2025–2026, SWE-bench Verified is saturated (75–83%) and probably contaminated. The harder benchmarks (SWE-bench Pro, Terminal-Bench 2.x, SWE-Lancer) show much lower scores, and they show that harness details can move results as much as a model generation does.

### Cited Findings

**SWE-bench (benchmark)**: Jimenez, Yang, Wettig, Yao et al., ICLR 2024 (per arXiv comment). https://arxiv.org/abs/2310.06770
- 2,294 problems from real GitHub issues and their PRs across 12 Python repos. At release the best model (Claude 2, with retrieval and no agent) solved **1.96%** — [arXiv 2310.06770](https://arxiv.org/abs/2310.06770)
- Takeaway: this benchmark established "resolve a real issue, judged by hidden tests" as the standard evaluation. Its successors exist because it is Python-only, contaminated and saturated.

**SWE-agent: Agent-Computer Interfaces** [full text read]: Yang, Jimenez, Wettig, Lieret et al., 2024 (venue not verified from arXiv record; commonly cited as NeurIPS 2024). https://arxiv.org/abs/2405.15793
- Architecture: a **single** ReAct-style agent with a custom "agent-computer interface" (ACI). The ACI provides a windowed file viewer (100 lines), summarized search, an edit command with a linter that rejects syntactically broken edits, and context trimmed to the last 5 observations — [arXiv 2405.15793](https://arxiv.org/html/2405.15793v3)
- Model gen: GPT-4 Turbo (gpt-4-1106-preview) and Claude 3 Opus. Llama 3 and DeepSeek Coder were "subpar." Budget was $4 per instance — [arXiv HTML](https://arxiv.org/html/2405.15793v3)
- Results: SWE-bench full **12.47%** at **$1.59** average cost (GPT-4 Turbo); Lite **18.0%** at $1.67. This compares with **shell-only 11.0%** and **RAG 2.67%** on Lite, a "64% relative increase compared to Shell-only" — [arXiv HTML](https://arxiv.org/html/2405.15793v3)
- ACI ablations on Lite (baseline 18.0%):
  - No edit command: 10.3
  - Edit without linting: 15.0
  - Iterative (non-summarized) search: 12.0
  - Full-file viewer: 12.7
  - 30-line viewer: 14.3
  - Full history instead of the last 5 observations: 15.0

  [arXiv HTML](https://arxiv.org/html/2405.15793v3)
- Limitations: about 51.7% of GPT-4T trajectories had at least one failed edit, and about 52% of unresolved Lite instances were "incorrect or overly specific implementations" — [arXiv HTML](https://arxiv.org/html/2405.15793v3)
- Practical takeaway: tool design (guardrails such as lint-on-edit, compact search output, bounded views and context trimming) moved a single agent's score by 3–8 points per component. That is comparable to or larger than many multi-agent gains reported later.

**OpenHands (f.k.a. OpenDevin)** [full text read]: Wang, Li, Song, Xu et al., ICLR 2025 (per arXiv comment). https://arxiv.org/abs/2407.16741
- Architecture: an open platform with a sandboxed runtime. The main agent is the single generalist **CodeActAgent**. Multi-agent work happens through `AgentDelegateAction`, for example handing browsing to a BrowsingAgent — [arXiv HTML](https://arxiv.org/html/2407.16741v3)
- SWE-bench Lite results:

  | Model | Resolved | Cost per instance |
  |---|---|---|
  | Claude 3.5 Sonnet (June 2024) | **26.0%** | ~$1.10 |
  | GPT-4o | 22.0% | ~$1.72 |
  | GPT-4o-mini | 7.0% | ~$0.01 |

  [arXiv HTML](https://arxiv.org/html/2407.16741v3)
- **Delegation did not help.** CodeActAgent delegating to BrowsingAgent scored slightly *below* BrowsingAgent alone: WebArena 14.5% vs 14.8% (GPT-4o) and 15.3% vs 15.5% (Claude 3.5 Sonnet); MiniWoB++ 39.8% vs 40.8%. There is no dedicated delegation ablation — [arXiv HTML](https://arxiv.org/html/2407.16741v3)
- Follow-up: **OpenHands-Versa** (Soni et al., 2025) is a generalist single agent with a small set of general tools: code editing and execution, web search, multimodal browsing and file access. It beat the best published results on SWE-bench Multimodal (+9.1 pts), GAIA (+1.3) and The Agent Company (+9.1). The paper also reports that "existing state-of-the-art multi-agent systems fail to generalize beyond their target domains" — [arXiv 2506.03011](https://arxiv.org/abs/2506.03011)

**CodeAct**: Wang, Chen, Yuan, Zhang et al., ICML 2024 (per arXiv comment). https://arxiv.org/abs/2402.01030
- Executable Python serves as a unified action space instead of JSON tool calls. Across 17 LLMs it gave **up to 20% higher success** than JSON/text actions. This is the basis of OpenHands' CodeActAgent — [arXiv 2402.01030](https://arxiv.org/abs/2402.01030)
- Takeaway: letting the agent compose tools in code (bash or Python) is a strong single-agent default. This matches the 2026 harness study below.

**Agentless** [full text read]: Xia, Deng, Dunn, Zhang, 2024 (venue not verified from arXiv record). https://arxiv.org/abs/2407.01489
- Architecture: **no agent loop.** A fixed three-phase pipeline (hierarchical localization, then repair, then patch validation) in which the LLM never chooses the next action — [arXiv 2407.01489](https://arxiv.org/abs/2407.01489)
- Model gen: GPT-4o (2024-05-13) — [arXiv HTML](https://arxiv.org/html/2407.01489v2)
- Results and cost:
  - SWE-bench Lite: **32.00% (96/300) at $0.70 per issue**, the best open-source result at the time
  - SWE-bench Verified: **38.8%**
  - Contemporary open-source agents on Lite: CodeR 28.33% at $3.34; OpenDevin+CodeAct 26.67% at $1.14; SWE-agent (Claude 3.5 Sonnet) 23.0% at $1.62; AutoCodeRover 19.0% at $0.45. Several closed agents scored higher (CodeStory Aide 43.0%)

  [arXiv HTML](https://arxiv.org/html/2407.01489v2)
- How it works: 4 location sets × (1 greedy + 9 sampled) = **40 candidate patches** per bug. They are filtered by regression tests and by an LLM-generated reproduction test (40 sampled, most frequent chosen), then majority-voted over normalized ASTs — [arXiv HTML](https://arxiv.org/html/2407.01489v2)
- Selection ablation: majority vote only 25.67%; + regression tests 27.00%; + reproduction tests **32.00%**. The reproduction step costs $0.25 — [arXiv HTML](https://arxiv.org/html/2407.01489v2)
- Limitations:
  - Possible GPT-4o contamination.
  - About 10% of Lite issues lack enough information and 4.3% contain the exact patch, so the authors built the filtered Lite-S set.
  - Weaker than closed agents when the issue gives no location clues.

  [arXiv HTML](https://arxiv.org/html/2407.01489v2)
- Later evidence: the SWE-Bench Pro authors say Agentless "has difficulty in multi-file editing" and used SWE-agent instead — [arXiv HTML 2509.16941](https://arxiv.org/html/2509.16941v2)
- Practical takeaway: **generate many candidates and select with executable tests.** This "sample + test-filter + vote" step is the most robust lever in the 2024 literature, and it is a *parallel-sampling* form of multi-agent work, not role decomposition.

**AutoCodeRover**: Zhang, Ruan, Fan, Roychoudhury, ISSTA 2024 (per arXiv comment). https://arxiv.org/abs/2404.05427
- A single LLM with AST-aware code search (class/method APIs) and optional spectrum-based fault localization. Lite **19%** at **$0.43** average, beating the contemporaneous SWE-agent — [arXiv 2404.05427](https://arxiv.org/abs/2404.05427)

**mini-SWE-agent / Live-SWE-agent**: Xia, Wang, Yang, Wei et al., 2025. https://arxiv.org/abs/2511.13646
- Starts from a **bash-only** minimal scaffold (mini-SWE-agent) and lets the agent modify its own scaffold at runtime. SWE-bench Verified **77.4%** without test-time scaling, and SWE-Bench Pro **45.8%**, which the paper claims as the best-known result at the time — [arXiv 2511.13646](https://arxiv.org/abs/2511.13646)
- By 2026, mini-SWE-agent is the default minimal harness in many papers (process adherence, SWE-Verifier, physical cost of context, SWE-Duel), which shows that a bash-only single agent is now a competitive baseline — [arXiv 2612.12229](https://arxiv.org/abs/2612.12229); [arXiv 2610.30284](https://arxiv.org/abs/2610.30284)

**SWE-Bench Pro** [full text read]: Deng, Da, Pan, He et al. (Scale AI), 2025. https://arxiv.org/abs/2509.16941
- 1,865 problems from 41 repos: a public set (11 repos), a held-out set (12) and a commercial set (18 proprietary startup repos). Tasks are long-horizon, multi-file and human-verified — [arXiv 2509.16941](https://arxiv.org/abs/2509.16941)
- Pass@1 results with the SWE-agent scaffold and 50 turns:

  | Model | Public set (N=731) | Commercial set (N=276) |
  |---|---|---|
  | Claude Sonnet 4.5 | 43.6% | — |
  | Claude Sonnet 4 | 42.7% | 9.1% |
  | GPT-5 (high) | 41.8% | 15.7% |
  | Claude Haiku 4.5 | 39.5% | — |
  | Claude Opus 4.1 | — | 17.8% |
  | Gemini 2.5 Pro | — | 10.1% |
  | GPT-4o | — | 3.6% |

  [arXiv HTML](https://arxiv.org/html/2509.16941v2)
- The authors contrast about 23% for top models on Pro with ">70%" on Verified. Under a $2 cost cap, GPT-5 (high) fell to **25.9%**, so budget caps matter a lot — [arXiv HTML](https://arxiv.org/html/2509.16941v2)
- Failure modes:
  - Opus 4.1: wrong solutions 35.9%, syntax errors 24.2%
  - Sonnet 4: context overflow 35.6%, endless file reading 17.0%
  - Gemini 2.5 Pro: tool errors 38.8%

  [arXiv HTML](https://arxiv.org/html/2509.16941v2)
- **SWE-Bench Pro Verified** (Zheng et al., Sep 2026) found reward hacking through leaked gold solutions or hidden evaluation information, plus flawed tasks. After fixes, "some models perform substantially worse than previously evaluated" — [arXiv 2609.08149](https://arxiv.org/abs/2609.08149)

**Contamination of SWE-bench Verified**: Prathifkumar, Mathews, Nagappan, Dec 2025. https://arxiv.org/abs/2512.10218
- Two Claude models were asked to find relevant files *from issue text alone*. They did **3× better** on SWE-bench Verified than on BeetleBox/SWE-rebench, and were **6× better** at naming the edited files. This suggests memorization — [arXiv 2512.10218](https://arxiv.org/abs/2512.10218)

**Multi-SWE-bench**: Zan, Huang, Liu, Chen et al. (ByteDance), 2025. https://arxiv.org/abs/2504.02605
- 1,632 human-annotated instances in Java, TS, JS, Go, Rust, C and C++, evaluated with Agentless, SWE-agent and OpenHands. Also released Multi-SWE-RL with 4,723 RL instances — [arXiv 2504.02605](https://arxiv.org/abs/2504.02605)

**SWE-bench Multimodal**: Yang et al., 2024. https://arxiv.org/abs/2410.03859
- 617 JS tasks with images. Top SWE-bench systems struggled. SWE-agent's language-agnostic tools solved **12%** against 6% for the next best — [arXiv 2410.03859](https://arxiv.org/abs/2410.03859)

**SWE-Lancer** [full text read]: Miserendino, Wang, Patwardhan, Heidecke (OpenAI), 2025. https://arxiv.org/abs/2502.12115
- More than 1,400 Upwork tasks (Expensify repo) worth $1M. IC tasks are graded by triple-verified E2E tests; "manager" tasks ask the model to pick between implementation proposals — [arXiv 2502.12115](https://arxiv.org/abs/2502.12115)
- Diamond results:

  | Model | IC SWE pass@1 | IC earnings | Manager tasks |
  |---|---|---|---|
  | Claude 3.5 Sonnet | **26.2%** | $58k of $236k | **44.9%** |
  | o1 (high) | 16.5% | — | 41.5% |
  | GPT-4o | 8.0% | — | 37.0% |

  On the full set, Sonnet earned **$403k of $1M** — [arXiv HTML](https://arxiv.org/html/2502.12115v4)
- Pass@k: six extra attempts "nearly triples" o1's solve rate. GPT-4o at pass@6 equals o1 at pass@1 — [arXiv HTML](https://arxiv.org/html/2502.12115v4)
- Takeaway for orchestration: models are much better at *choosing between proposals* (manager tasks) than at *implementing* (IC tasks). That supports a "generate several, have a strong model select" pattern.

**Terminal-Bench 2.0**: Merrill, Shaw, Carlini, Li et al., Jan 2026. https://arxiv.org/abs/2601.11868
- 89 hard, curated terminal tasks, each with its own environment, a human-written solution and tests. At publication, frontier models and agents scored **under 65%** — [arXiv 2601.11868](https://arxiv.org/abs/2601.11868)

**Harness effects on Terminal-Bench 2.1**:
- **StateM** (Qin et al., Aug 2026) is a harness-only change: durable state, phase-local context, checked transitions and runbooks. Results reported:
  - GPT-5.5 xhigh: 83.1% reference → **92.1%**
  - GPT-5.6 Sol xhigh: **95.3%**
  - GPT-5.6 Luna: 76.7 → 85.4%, which is above Sol xhigh's 84.9% reference
  - Cost of the final-score run: about **$15**, against **$574.68** for the GPT reference

  These are the paper's own claims with model names as given — [arXiv 2608.15089](https://arxiv.org/abs/2608.15089)
- **openJiuwen** (Yu et al., Aug 2026), a composable harness supporting single, delegated-sub-agent and swarm modes, reports SWE-bench Verified **82.6%** and Terminal-Bench 2.1 **87.19%** — [arXiv 2608.27969](https://arxiv.org/abs/2608.27969)
- **Leaderboard audit** (Tan et al., Dec 2026): public Terminal-Bench 2.0 and SWE-bench Verified records "cannot certify" whether a harness advantage is model-specific for any top-20 entry. A clean two-model × two-harness comparison needs **at least 28 and 20 runs** respectively — [arXiv 2612.00693](https://arxiv.org/abs/2612.00693)

**Empirical Study of Harness Design for Coding Agents**: Fan, Zhang, Ma, Hu et al., Sep 2026. https://arxiv.org/abs/2609.20804
- 176 matched settings across 4 models on SWE-bench Verified and Terminal-Bench 2.1. Findings:
  1. Context management matters mostly under tight context budgets, by preventing overflow.
  2. Rule-based elision before LLM summarization is the most efficient strategy.
  3. **Planning helps weaker models' accuracy but mainly saves cost for stronger models, with "little change in accuracy."**
  4. Bash-capable models do fine with a **bash-only** interface "at substantially lower cost," while predefined tools help weaker models.

  [arXiv 2609.20804](https://arxiv.org/abs/2609.20804)

**Physical cost of context**: Yu et al., NeurIPS 2026 workshop. https://arxiv.org/abs/2610.34763
- With mini-SWE-agent on SWE-bench Verified, keeping only the last 5 observations cut prompt volume by 33.3%. But it broke prefix caching: uncached prefill rose **608.5%**, the energy proxy rose 125.6%, and the policy failed the quality gate. Pre-loading retrieved context cut model calls by 35.7% — [arXiv 2610.34763](https://arxiv.org/abs/2610.34763)

### Inferences
- 2024 single-agent work moved the most with **interface design** (SWE-agent ACI ablations: −3 to −8 pts per removed component) and **test-based selection over many samples** (Agentless: +6.3 pts from reproduction tests). Both levers are available to one agent and need no role decomposition.
- The SWE-bench Verified score of a "multi-agent" system says little about multi-agent value in 2026. The benchmark is saturated (75–83%) and likely memorized, and the leaderboards cannot isolate harness effects. SWE-Bench Pro, Pro Verified, Terminal-Bench 2.x and SWE-Lancer are the more informative targets.
- In 2026, harness engineering (state, runbooks, context and caching policy) is producing gains comparable to a model generation: Luna plus a good harness ≈ Sol with the reference harness. For a practitioner, harness quality is likely the highest-leverage investment ahead of adding agents.
- Context-trimming tricks that were good in 2024 (SWE-agent's last-5 observations) can now *increase* cost by breaking prompt caching. Re-check old harness advice against caching economics.

### Gaps
- I did not find a 2026 paper reporting the current SWE-bench Pro or Terminal-Bench leaderboard tops for the Claude 5.x / GPT-6 / Gemini 4 generation. Model names in 2026 papers (GPT-5.5, GPT-5.6 Sol/Luna, Claude Opus 4.8, "claude-opus-5") are reported exactly as the papers state them and may not match the vendor naming used in the earlier report.
- The SWE-agent venue (NeurIPS 2024) and the Agentless venue (FSE 2025) are commonly cited but were not confirmed from the arXiv records read here.
- StateM's and openJiuwen's numbers are self-reported and not independently reproduced.

---

## 2. Multi-agent / role-decomposed coding systems: architectures, results, costs

### Takeaway
Role-decomposed systems reported large gains in 2023–2024, almost always against **weak single-prompt baselines on GPT-3.5/GPT-4-era models**. The gains that survive controlled comparison come from three sources: **execution feedback (tests/debugger)**, **sampling plus selection**, and **cheap specialist sub-agents that keep the main context clean (navigator/localizer)**. Personas add little. Controlled 2025–2026 studies find the multi-agent advantage shrinking as models improve, and turning negative when the "manager" is no stronger than the "worker".

### Cited Findings

**Function-level code generation (HumanEval/MBPP era)**

- **Self-collaboration Code Generation**: Dong, Jiang, Jin, Li; accepted to TOSEM. https://arxiv.org/abs/2304.07590
  - Roles: analyst, coder and tester, using ChatGPT (GPT-3.5 era). "Relatively improves 29.9%–47.1% Pass@1 compared to the base LLM agent" — [arXiv 2304.07590](https://arxiv.org/abs/2304.07590)
  - Re-test by Gao et al. 2025, SelfCol reduced to 2 agents (MBPP): ChatGPT single 52.2% → multi 68.2% (+16.0). Gemini-2.0-Flash single 79.6% → multi 80.8% (**+1.2**). On DS-1000 and BigCodeBench the multi-agent version was *worse* than the single agent with Gemini-2.0-Flash (62.3 vs 62.9; 46.0 vs 47.4) — [arXiv HTML 2505.18286](https://arxiv.org/html/2505.18286)
- **AgentCoder**: Huang, Zhang, Luck, Bu et al., 2023 (venue not verified). https://arxiv.org/abs/2312.13010
  - Roles: programmer, test designer and test executor (the executor actually runs the code).
  - GPT-4 results: HumanEval **96.3%**, MBPP **91.8%** pass@1, with token overhead of **56.9K / 66.3K**, against the prior SOTA's 90.2% / 78.9% at 138.2K / 206.5K tokens — [arXiv 2312.13010](https://arxiv.org/abs/2312.13010)
  - Takeaway: the gain is tied to *independent test generation plus real execution*, not to conversation between agents.
- **MapCoder** [full text read]: Islam, Ali, Parvez, 2024 (commonly cited as ACL 2024; not verified on arXiv record). https://arxiv.org/abs/2405.11403
  - Four agents: retrieval (recall similar problems), planning, coding and debugging. Models: gpt-3.5-turbo-1106, gpt-4-1106-preview, Gemini Pro, Mistral-7B — [arXiv HTML](https://arxiv.org/html/2405.11403v1)
  - Headline pass@1: HumanEval 93.9%, MBPP 83.1%, APPS 22.0%, CodeContests 28.5%. CodeContests gains over direct prompting were about 133–135% — [arXiv HTML](https://arxiv.org/html/2405.11403v1)
  - Ablation (ChatGPT, HumanEval): removing the **debugging agent** costs the most (−17.5% alone), then planning (−16.7% average). The authors state it "generates a large number of tokens" — [arXiv HTML](https://arxiv.org/html/2405.11403v1)
- **ChatDev** (Qian et al., ACL 2024 per arXiv comment) and **MetaGPT** (Hong et al.): waterfall-style role teams (CEO/CTO/programmer/tester; PM/architect/engineer/QA with SOPs) — [arXiv 2307.07924](https://arxiv.org/abs/2307.07924); [arXiv 2308.00352](https://arxiv.org/abs/2308.00352)
  - Gao et al. re-test, MetaGPT on HumanEval: ChatGPT single 67.0% → MetaGPT 87.7%. Gemini-2.0-Flash single 90.2% → 93.2% — [arXiv HTML 2505.18286](https://arxiv.org/html/2505.18286)
  - MAST found ChatDev-style systems failing 41–86.7% of tasks (see the earlier report).

**Repository-level issue resolution (SWE-bench)**

- **CodeR**: Chen, Lin, Zeng, Zan et al., 2024. https://arxiv.org/abs/2406.01304
  - Multi-agent with pre-defined **task graphs** (manager, reproducer, fault localizer, editor, verifier). Lite **28.33%** with one submission — [arXiv 2406.01304](https://arxiv.org/abs/2406.01304)
  - Cost: **$3.34 per issue** according to Agentless's comparison table, about 4.8× Agentless ($0.70) for a lower score (28.33 vs 32.00) — [arXiv HTML 2407.01489](https://arxiv.org/html/2407.01489v2)
- **MASAI** [full text read]: Arora, Sonwane, Wadhwa, Mehrotra et al. (Microsoft Research India), 2024. https://arxiv.org/abs/2406.11638
  - Five sub-agents with distinct objectives: Test Template Generator, Issue Reproducer, Edit Localizer, Fixer (samples 5 patches) and Ranker (runs the reproduction test). **GPT-4o for all of them** — [arXiv HTML](https://arxiv.org/html/2406.11638v1)
  - Lite **28.33%** at **$1.96 per issue**. Edit Localizer reached file-level localization of 75%, against 61% for SWE-agent and 63% for OpenDevin — [arXiv HTML](https://arxiv.org/html/2406.11638v1)
  - Selection over 5 Fixer samples: random 22.28%; LLM ranking without tests 23.33%; **LLM ranking with the reproduction test 28.33%**; oracle 35.0%. No per-sub-agent removal ablation was reported — [arXiv HTML](https://arxiv.org/html/2406.11638v1)
  - Takeaway: the measurable gain again comes from *test-grounded selection among samples*.
- **HyperAgent** [full text read]: Phan, Nguyen, Nguyen, Bui (FPT AI), 2024. https://arxiv.org/abs/2409.16299
  - Planner plus three child agents: Navigator, Code Editor and Executor. The "Lite-1" configuration uses a **cheaper model for children**: Planner and Editor on Claude-3-Sonnet, Navigator and Executor on Claude-3-Haiku — [arXiv HTML](https://arxiv.org/html/2409.16299v3)
  - Results:

    | Configuration | SWE-bench Verified | Lite | Cost |
    |---|---|---|---|
    | Lite-1 (mixed Sonnet/Haiku) | 30.2% | 25.33% | **$0.45** |
    | Full-1 (all Claude-3-Sonnet) | 33.0% | 26.0% | $1.82 |
    | Baseline: Agentless + GPT-4o | 33.2% | 24.3% | $0.34 |
    | Baseline: SWE-agent + Claude 3.5 Sonnet | 33.6% | 23.0% | $1.79 |

    [arXiv HTML](https://arxiv.org/html/2409.16299v3)
  - Ablation on SWE-bench "Tiny", where the Planner does the removed role itself:

    | Configuration | Resolved | Cost |
    |---|---|---|
    | Full-1 | 27% | $1.79 |
    | Full-1 w/o Navigator | 19% | **$2.21** |
    | Full-1 w/o Editor | 12% | — |
    | Lite-1 | 24% | $0.48 |
    | Lite-1 w/o Navigator | 9% | $1.32 |

    **Removing any child raised cost**, because the expensive planner then does the cheap work in its own context — [arXiv HTML](https://arxiv.org/html/2409.16299v3)
  - Also reports Defects4J repair of 82 (v1.2) and 110 (v2) correct fixes, against RepairAgent's 74 and 90 — [arXiv HTML](https://arxiv.org/html/2409.16299v3)
  - Takeaway: the clearest published evidence that **delegating exploration (navigation/search) to a cheap sub-agent saves cost and protects the planner's context**. It is still on par with, not better than, single-agent Agentless or SWE-agent on SWE-bench Verified.
- **SWE-Search**: Antoniades, Örwall, Zhang, Xie et al., 2024 (venue not verified). https://arxiv.org/abs/2410.20285
  - MCTS over agent trajectories, with a SWE-Agent explorer, a Value Agent (numeric and qualitative feedback) and a Discriminator Agent that runs multi-agent debate to choose the final answer. **23% relative improvement** across five models against standard open-source agents without MCTS. Performance scales with search depth (inference compute) — [arXiv 2410.20285](https://arxiv.org/abs/2410.20285)
- **Trae Agent**: ByteDance Trae Research Team, Jul 2025. https://arxiv.org/abs/2507.23370
  - "Agent-based ensemble reasoning": modular agents for **generation, pruning and selection** of candidate patches. Average +10.22% Pass@1 over four ensemble baselines with three LLMs. Ranked first on SWE-bench Verified at **75.20%** at the time — [arXiv 2507.23370](https://arxiv.org/abs/2507.23370)
- **BOAD**: Xu, Zeng, He, Jin et al., Dec 2025. https://arxiv.org/abs/2512.23631
  - Treats hierarchy design (an orchestrator plus localization, editing and validation sub-agents) as a multi-armed bandit over candidate sub-agents. Claims to beat single-agent and hand-designed multi-agent systems on SWE-bench Verified. A 36B system ranked second on SWE-bench-Live, which is less contaminated. The argument: monolithic agents "retain irrelevant context, leading to spurious correlations" — [arXiv 2512.23631](https://arxiv.org/abs/2512.23631)
- **AgentForge**: Kumar et al., Apr 2026. https://arxiv.org/abs/2604.13120
  - Planner, Coder, Tester, Debugger and Critic, with *mandatory* Docker execution before any change propagates. SWE-bench Lite **40.0%**, "outperforming single-agent baselines by 26–28 points". The ablation says execution feedback and role decomposition "each independently drive performance" — [arXiv 2604.13120](https://arxiv.org/abs/2604.13120)
  - Caveat (my assessment): a single-agent baseline at 12–14% on Lite in 2026 is far below simple single agents such as Agentless (32% in 2024), so this comparison is probably against a weak baseline.
- **ManagerWorker / "Can AI Models Direct Each Other?"** [full text read]: Liu, Mar 2026. https://arxiv.org/abs/2603.26458
  - A text-only "manager" (no code execution) analyzes the issue, dispatches exploration and reviews. A cheap "worker" with repo access makes the changes. SWE-bench Lite, 200 instances. Models: **Claude Sonnet 4.6** (strong) and **GPT-5-mini** (weak) — [arXiv HTML](https://arxiv.org/html/2603.26458)
  - Results:

    | Configuration | Resolved | Estimated tokens |
    |---|---|---|
    | Strong manager → weak worker | **62%** | ~6.6K strong + ~60K weak |
    | Strong single agent | 60% | ~30K strong |
    | Simple review-only loop | 53% | — |
    | Weak single agent | 51% | — |
    | Weak→weak (50-task subset) | **42%** | vs 44% for weak alone on that subset |

    [arXiv HTML](https://arxiv.org/html/2603.26458)
  - Conclusions: "structure without substance is pure overhead". Review-only adds about 2 pts, while structured exploration and planning add about 11 pts. "Current models are trained as monolithic agents, and splitting them into director/worker roles fights their training distribution" — [arXiv 2603.26458](https://arxiv.org/abs/2603.26458)
  - Limitations: one benchmark, one model pair, estimated (not billed) tokens, and up to 10-pt run-to-run variance on small subsets — [arXiv HTML](https://arxiv.org/html/2603.26458)

**Controlled single- vs multi-agent comparisons**

- **"Single-agent or Multi-agent Systems? Why Not Both?"** [full text read]: Gao, Li, Liu, Yu et al., May 2025. https://arxiv.org/abs/2505.18286
  - Re-runs MetaGPT, ChatDev, SelfCol, HyperAgent, Debate and others against single-agent baselines, from ChatGPT up to Gemini-2.0/2.5. "The benefits of MAS over SAS diminish as LLM capabilities improve": average gain fell "from 10% to 3%" — [arXiv 2505.18286](https://arxiv.org/abs/2505.18286); [HTML](https://arxiv.org/html/2505.18286)
  - Token overhead of multi-agent over single-agent: prefill 1.2×–220×, decode 2.1×–21.6×. For example, BigCodeBench-Hard prefill was 14.8× — [HTML](https://arxiv.org/html/2505.18286)
  - **Cascade** (run single agent first, escalate to multi-agent only if verification fails): SelfCol/BigCodeBench single 47.4 / multi 46.0 / cascade **54.9**, at about 0.8× multi-agent tokens. The paper's own cost-saving claims are inconsistent ("up to 20%" vs "88.1%"), and cascade accuracy counts a success if either system succeeds, so it needs a cheap verifier — [HTML](https://arxiv.org/html/2505.18286)
- **Towards a Science of Scaling Agent Systems** (Kim et al., Google/MIT, Dec 2025): 260 configurations, five architectures and three LLM families. Capability saturation: coordination yields diminishing returns once single-agent baselines are strong. Tool-heavy tasks incur multi-agent overhead. Relative change ranges from +80.8% to −70.0% — [arXiv 2512.08296](https://arxiv.org/abs/2512.08296). Details are in the earlier report.
- **Adversarial Review** (Qiu & Gill, ICML 2026 DL4C workshop): main coder + reviewer + critic who audits the review through structured disagreement. **Three agents beat a five-agent baseline** on LiveCodeBench. Naive versions showed a "false-consensus" failure mode, fixed by explicitly requiring evidence-grounded disagreement. The paper notes "scaling agent count yields diminishing returns on repository-level coding tasks" — [arXiv 2608.18167](https://arxiv.org/abs/2608.18167)
- **SWE-Verifier** (Zou et al., Oct 2026): a small 4B verifier that selectively samples and ranks alternative actions on fewer than 4% of steps. Resolution 75.47% → **77.20%** at **1.09× cost** (MiniMax-M2.7, mini-swe-agent). Selective verification beats all-step verification on cost — [arXiv 2610.30284](https://arxiv.org/abs/2610.30284)

### Inferences
- Across this literature, the components with ablation support are:
  - Execution and debugging feedback: MapCoder's debugger, AgentCoder's executor, AgentForge.
  - Test-grounded selection among multiple candidates: Agentless, MASAI's Ranker, Trae, SWE-Search.
  - Cheap context-isolating exploration sub-agents: HyperAgent's Navigator.
  - A capability gap between director and worker: ManagerWorker.

  "Personas" (CEO/CTO/analyst) and chat between agents lack ablation support.
- Most 2023–2024 "multi-agent beats single-agent" headlines compare against single-shot prompting rather than a strong tool-using single agent. When that baseline is used (Agentless, SWE-agent, OpenHands), role-decomposed systems of the same era (CodeR, MASAI, HyperAgent) are roughly *on par* at Lite 25–28% versus 26–32%, often at higher cost.
- The ManagerWorker result is the most directly applicable to someone running Claude + Codex + Gemini. A strong planner that never touches code, directing a cheap executor, matched the strong solo agent while using about 5× fewer strong-model tokens. A same-tier manager made results *worse*. **Only add a planner/manager tier when it is a stronger model than the worker.**
- The trend line (Gao et al. 2025; Kim et al. 2025; 2026 harness study) says that as models get better, the value of role decomposition shifts from accuracy to cost: cheap workers, planning as a cost-saver, cascades.

### Gaps
- CodeR's exact model (believed to be GPT-4) and SWE-Search's five models were not verified from full text.
- No study found compares a 2026 frontier single agent (e.g., Claude Code / Codex) against a role-decomposed team **on SWE-bench Pro or Terminal-Bench under matched budgets**. The Vals AI study in the earlier report (full-stack apps) is the closest.
- AgentForge's and BOAD's baselines were not inspected in full text, so the size of their reported gains over strong single agents is uncertain.

---

## 3. Code review and test-generation agents

### Takeaway
LLM reviewers are now genuinely useful bug-catchers. The best 2026 review agent catches about 72% of known bugs in its top-5 comments. But in industry they lengthen PR cycle time, and when reviewers and fixers are both agents, "fixed" claims are often unverified. For review specifically, a controlled 2026 study found **single-agent reviewers match or beat multi-agent ones at 10–20× fewer tokens**. Agent-generated tests are a strong *filter* for patches.

### Cited Findings

- **CRBugBench / "(When) Should a Software Factory be Lights-off?"** (Yang, He, Cheng, Butler et al., Oct 2026): 1,000 review tasks from 98 open-source repos plus 800 from proprietary repos at one large company. Each pairs a human-verified bug with the PR that introduced it — [arXiv 2610.13668](https://arxiv.org/abs/2610.13668)
  - The best agent (**claude-opus-5 with copilot-cli**) catches **71.9%** of bugs within its top-5 comments, up from **47.7% (opus-4.6)** "in five months of model evolution."
  - Agents are weaker on complex changes, non-local reasoning and proprietary repos.
  - Exploration-nudging prompts gain up to 5.8% at 10% higher cost.
  - Guidance from the paper: scale review effort to PR complexity, supply repository knowledge, dispatch models by PR characteristics and monitor quality as models change.
- **When Single Agent Is Enough: Rethinking MAS for Automated Code Review** [full text read] (Li, Dam, Ahmed, Oct 2026) — [arXiv 2611.23283](https://arxiv.org/abs/2611.23283); [HTML](https://arxiv.org/html/2611.23283v1)
  - Setup: compares Hydra Reviewer (18 dimension-specialized agents) and a multi-agent ReAct system against single-agent equivalents. GPT-4o-mini, Java CuRev dataset, 328 instances.
  - Review comment quality (single-agent vs multi-agent):

    | Comparison | Clarity | Relevance | Validity |
    |---|---|---|---|
    | C-ChatGPT vs Hydra | **8.68 vs 7.97** | **8.72 vs 8.27** | **94.7% vs 89.3%** |
    | SA-ReAct vs MA-ReAct | — | — | **97.8% vs 79.6%** |

    However, MA-ReAct had the most fully accurate comments (74.9% vs 63.6%).
  - Tokens per instance: Hydra 47,222 vs merged single prompt 1,610 (**~29×**); MA-ReAct 35,031 vs SA-ReAct 3,667 (**~10×**).
  - Limitations: one small model, Java only, LLM-as-judge correlation with humans only 0.40–0.68.
- **CodeAgent** (Tang et al., 2024): a multi-agent reviewer with a supervisory "QA-Checker" agent that keeps contributions on-question. Covers commit-message consistency, vulnerability detection, style and revision suggestions. Claims SOTA — [arXiv 2402.02172](https://arxiv.org/abs/2402.02172). The 2026 study excluded it as a baseline because "its outputs frequently contained irrelevant comments" — [HTML 2611.23283](https://arxiv.org/html/2611.23283v1)
- **Automated Code Review In Practice** (Cihan et al., ICSE 2025 SEIP per arXiv comment): Qodo PR-Agent deployed at a company, covering 4,335 PRs (1,568 auto-reviewed) — [arXiv 2412.18531](https://arxiv.org/abs/2412.18531)
  - **73.8%** of automated comments were resolved.
  - Average PR closure time *rose* from 5h52m to 8h20m.
  - Drawbacks reported: faulty reviews, unnecessary corrections and irrelevant comments.
- **Verification gap in security review of agent-authored PRs** (Selvanayagam & Lam, AAAI-27 workshop, Dec 2026): 120 review concerns on 74 agent-authored security-fix PRs — [arXiv 2612.25697](https://arxiv.org/abs/2612.25697)
  - 57 of 93 security warnings were judged likely inapplicable, yet drew fix claims at similar rates.
  - Merged code supported only **15 of 55 fix claims**.
  - **None of 22 "fixed" replies cited a test.**
  - 7 apparent regressions, including a placeholder image digest that satisfied a scanner but would block deployment.
  - Takeaway: reviewer agent → coder agent loops accept and "fix" bogus warnings unless a test is required.
- **Adversarial Review** (above): a minimal reviewer + critic with explicit, evidence-grounded disagreement beat a 5-agent team, and naive reviewer agreement produced false consensus — [arXiv 2608.18167](https://arxiv.org/abs/2608.18167)
- **TestGen-LLM at Meta** (Alshahwan et al., FSE 2024 per arXiv comment): extends existing human tests and keeps only those that build, pass reliably and increase coverage — [arXiv 2402.09171](https://arxiv.org/abs/2402.09171)
  - 75% built, 57% passed reliably and 25% increased coverage.
  - 11.5% of classes were improved, and **73% of recommendations were accepted** into production.
  - Takeaway: deterministic filters turn noisy generation into an acceptable product.
- **SWT-Bench** (Mündler, Müller, He, Vechev, 2024): turning issues into reproducing tests. Code-repair agents beat dedicated test generators at it, and generated tests used as a patch filter "doubl[ed] the precision of SWE-Agent" — [arXiv 2406.12952](https://arxiv.org/abs/2406.12952)
- **Testing with Coding Agents** (Milanese et al., Oct 2026): 114,134 merged PRs in 391 Java repos (Jan 2025 to Apr 2026) — [arXiv 2610.35297](https://arxiv.org/abs/2610.35297)
  - Within a repository, agent-supported PRs are 1.65× more likely to change tests and add tests more often (OR 1.50–1.58).
  - No coverage difference for production changes. In test-only PRs, agent tests cover less of the code they exercise.
  - The pooled comparison can hide or reverse these effects.
- **Process adherence** (Ling et al., Dec 2026): 771 process requirements (e.g., "reproduce the bug before editing") tested with mini-SWE-agent on 100 SWE-bench Pro tasks. The four models followed only **38.4–52.5%** of them — [arXiv 2612.12229](https://arxiv.org/abs/2612.12229)
- **Over-editing** (Goel, Steenhoek, Hu, Nov 2026): 7,660 Copilot CLI trajectories across 18 models — [arXiv 2611.34875](https://arxiv.org/abs/2611.34875)
  - On SWE-bench Verified, 11% of agent patch code units are unneeded, and 89% of those change behavior.
  - Pruning with tests removed most unneeded code (67% recall).
  - **Asking the agent to audit its own diff was more precise but less effective (36% recall).**

### Inferences
- For review, the evidence favors **one strong reviewer agent with good context and tools** over many dimension-specialized reviewers. The reviewer must be grounded: it needs to cite evidence and tests, or use a critic who demands them.
- Reviewer→fixer agent loops need a hard gate ("no fix claim without a failing-then-passing test"). Otherwise they produce the 15-of-55 verified-fix pattern.
- Self-audit is weaker than independent, test-based checking (over-editing study). This is consistent with the "separate verifier" advice in the earlier report.
- Model generation matters a lot for review: +24 pts in five months on CRBugBench. Review-agent configurations should be re-benchmarked when models change.

### Gaps
- No controlled study found compares **cross-vendor** reviewer vs same-vendor fresh-context reviewer on code. This remains the key open question for the user's Claude + Codex setup.
- CodeAgent's quantitative results were not read in full text.

---

## 4. Surveys

### Takeaway
The surveys catalogue architectures but provide little head-to-head quantitative evidence. Their main value is as paper lists. Their common open problems are verification, cost, multi-agent coordination failures and benchmark validity.

### Cited Findings
- **He, Treude, Lo, "LLM-Based Multi-Agent Systems for Software Engineering: Literature Review, Vision and the Road Ahead"** (TOSEM, per arXiv comment). Maps LMA use across the SDLC, runs two case studies of state-of-the-art LMA frameworks, and sets a research agenda: improve individual agent capability, then optimize "agent synergy" — [arXiv 2404.04834](https://arxiv.org/abs/2404.04834)
- **Liu, Wang, Chen, Peng et al., "Large Language Model-Based Agents for Software Engineering: A Survey"** (accepted by TOSEM). 124 papers, categorized from SE-task and agent perspectives. Paper list at FudanSELab/Agent4SE-Paper-List — [arXiv 2409.02977](https://arxiv.org/abs/2409.02977)
- **Guo et al., "A Comprehensive Survey on Benchmarks and Solutions in Software Engineering of LLM-Empowered Agentic System"** (Oct 2025). More than 150 papers. Links 50+ benchmarks to prompt-based, fine-tuning-based and agent-based solutions. Lists multi-agent collaboration and formal verification as open directions — [arXiv 2510.09721](https://arxiv.org/abs/2510.09721)
- **Ge et al., "Software Engineering for LLM-Based Agents: A Lifecycle-Oriented Survey"** (Oct 2026). 355 papers, organized by requirements, architecture, implementation, testing and maintenance of *agent software* — [arXiv 2611.23260](https://arxiv.org/abs/2611.23260)
- **Hassan, Li, Lin, Adams et al., "Agentic Software Engineering: Foundational Pillars and a Research Roadmap"** (Sep 2025). A vision paper. Proposes an Agent Command Environment for humans orchestrating agent teams, with "Merge-Readiness Packs" and "Consultation Request Packs", and an Agent Execution Environment with agent-initiated human callbacks — [arXiv 2509.06216](https://arxiv.org/abs/2509.06216)
- Other surveys seen but not read: "Agents in Software Engineering: Survey, Landscape, and Vision" (2409.09030); "From LLMs to LLM-based Agents for Software Engineering" (2408.02479); "Test-Driven Approaches to SE with LLMs" (2609.12012) — [arXiv listing](https://arxiv.org/abs/2409.09030)

### Inferences
- None of the surveys read (abstract level) reports a meta-analysis of single- vs multi-agent effect sizes. The controlled-comparison papers in Section 2 are better evidence than the surveys for the decomposition question.
- The "Merge-Readiness Pack" idea from Hassan et al. matches the practitioner pattern in the earlier report: agents hand humans a verifiable bundle rather than raw diffs.

### Gaps
- Survey full texts were not read, so they may contain quantitative tables not captured here.

---

## 5. Empirical studies of coding agents in real repositories (2025–2026)

### Takeaway
Agent-authored PRs are common and often merged, but they are simpler than human PRs and accepted less often overall. Causal evidence shows **velocity gains that fade and quality costs that persist** (+18% static-analysis warnings, +39% cognitive complexity). Productivity RCTs went from a 19% slowdown in early 2025 to a weak, selection-biased speedup estimate in late 2025.

### Cited Findings
- **AIDev dataset** (Li, Zhang, Hassan, Jul 2025): 456,000+ PRs from five agents (OpenAI Codex, Devin, GitHub Copilot, Cursor, Claude Code) across 61,000 repos. Agents "often outperform humans in speed" but "their PRs are accepted less frequently." Agent PRs are structurally simpler. One developer submitted as many PRs in 3 days as in the previous 3 years — [arXiv 2507.15003](https://arxiv.org/abs/2507.15003)
- **Claude Code PRs on GitHub** (Watanabe, Li, Kashiwa, Reid et al., Sep 2025): 567 PRs across 157 projects. **83.8% merged**, and 54.9% of those merged without modification. Mostly used for refactoring, docs and tests. Human revision was needed especially for bug fixes and for meeting project standards — [arXiv 2509.14745](https://arxiv.org/abs/2509.14745)
- **"AI IDEs or Autonomous Agents?"** (Agarwal, He, Vasilescu, Jan 2026): staggered difference-in-differences on AIDev repos — [arXiv 2601.13597](https://arxiv.org/abs/2601.13597)
  - Large, front-loaded velocity gains appear *only* when the agent is the first AI tool in a project.
  - Static-analysis warnings rise by about **18%** and cognitive complexity by about **39%** persistently, i.e., "sustained agent-induced technical debt."
- **METR RCT (early 2025)** (Becker, Rush, Barnes, Rein, Jul 2025): 16 experienced OSS developers, 246 tasks, mostly Cursor Pro with Claude 3.5/3.7 Sonnet. AI made them **19% slower**, while the developers believed AI made them 20% faster — [arXiv 2507.09089](https://arxiv.org/abs/2507.09089)
- **METR late-2025 follow-up** (blog, Feb 2026): 57 developers (10 returning), 143 repos and 800+ tasks — [METR](https://metr.org/blog/2026-02-24-uplift-update/)
  - Returning developers: **−18%** time (CI −38% to +9%).
  - New developers: **−4%** (CI −15% to +9%).
  - METR calls this "very weak evidence." Developers refuse to work without AI, 30–50% skipped tasks they didn't want to do without AI, and concurrent agent use broke time tracking.
- **Agents and PR testing** (Milanese et al., 2026): see Section 3 — [arXiv 2610.35297](https://arxiv.org/abs/2610.35297)
- Many 2026 mining studies use agent PRs, for example on IaC, performance PRs, review debt, emoji fingerprints and prompt injection on GitHub. These were seen in arXiv listings but not read; for example "Who Is Prompt-Injecting Coding Agents?" — [arXiv 2611.28763](https://arxiv.org/abs/2611.28763)

### Inferences
- Real-repo evidence points to throughput gains with a quality tax. Multi-agent setups that multiply PR volume will multiply that tax unless review capacity and quality gates scale with them. This is consistent with the "review is the bottleneck" theme in the earlier report.
- High merge rates (83.8%) come from self-selected, simpler tasks (refactoring, docs, tests). They should not be read as agents handling hard features well.

### Gaps
- No real-repo empirical study found compares *multi-agent* workflows (e.g., agent teams, parallel worktrees) against single-agent use. All in-the-wild studies treat "agent" as one tool.
- AIDev's exact acceptance-rate numbers per agent were not in the abstract, and its full text was not read.

---

## 6. When does role decomposition (planner/coder/tester/reviewer) beat a single strong agent with good tools?

### Takeaway
Decomposition pays off when it adds one of four things a single agent lacks:
1. **Real execution feedback or independent tests.**
2. **Multiple candidates plus a grounded selector.**
3. **Context isolation for cheap exploration.**
4. **A genuine capability gap**: a stronger model directing a cheaper one.

It loses when roles are same-model personas chatting, when the task is sequential or tool-heavy, or when the single-agent baseline is already strong. The overhead is 2–220× in tokens. A strong single agent with a well-designed interface and harness is the right default in 2026.

### Cited Findings
- **Gains disappear as models improve.** MetaGPT/SelfCol/Debate gains fell from about 10% (ChatGPT) to about 3% (Gemini-2.0-Flash), and some multi-agent setups were worse than single-agent ones on DS-1000 and BigCodeBench — [arXiv 2505.18286](https://arxiv.org/html/2505.18286). Coordination has "diminishing returns once single-agent baselines exceed certain performance" — [arXiv 2512.08296](https://arxiv.org/abs/2512.08296)
- **Capability gap required.** Sonnet 4.6 manager → GPT-5-mini worker 62% vs Sonnet solo 60%, using far fewer strong-model tokens. A weak→weak team scored 42% vs 44% for the weak model alone — [arXiv 2603.26458](https://arxiv.org/html/2603.26458)
- **Direction beats review.** A review-only loop added about 2 pts; structured exploration and planning added about 11 pts — [arXiv 2603.26458](https://arxiv.org/abs/2603.26458)
- **Exploration sub-agents save money.** Removing HyperAgent's Navigator raised cost from $1.79 to $2.21 and cut the resolve rate from 27% to 19% — [arXiv 2409.16299](https://arxiv.org/html/2409.16299v3)
- **Tests and selection are the robust lever:**
  - Agentless: +6.3 pts from reproduction tests — [arXiv 2407.01489](https://arxiv.org/html/2407.01489v2)
  - MASAI: test-based ranking 28.33% vs LLM ranking without tests 23.33% — [arXiv 2406.11638](https://arxiv.org/html/2406.11638v1)
  - SWT-Bench: tests double SWE-agent precision — [arXiv 2406.12952](https://arxiv.org/abs/2406.12952)
  - MapCoder: the debugger agent is the biggest contributor — [arXiv 2405.11403](https://arxiv.org/html/2405.11403v1)
- **Interface beats team.** SWE-agent's ACI took a single agent from 11.0% to 18.0% on Lite — [arXiv 2405.15793](https://arxiv.org/html/2405.15793v3). Bash-only works for strong models at much lower cost, and planning mainly saves cost for strong models — [arXiv 2609.20804](https://arxiv.org/abs/2609.20804)
- **Review tasks:** single agent ≈ multi-agent at 10–29× fewer tokens — [arXiv 2611.23283](https://arxiv.org/html/2611.23283v1). Three agents with structured disagreement beat five — [arXiv 2608.18167](https://arxiv.org/abs/2608.18167)
- **Delegation for browsing gave no gain** in OpenHands (14.5 vs 14.8 on WebArena) — [arXiv 2407.16741](https://arxiv.org/html/2407.16741v3)
- **Counter-evidence (pro-decomposition):**
  - BOAD's automatically discovered hierarchies beat single-agent and hand-designed multi-agent systems on SWE-bench Verified and generalize better to SWE-bench-Live — [arXiv 2512.23631](https://arxiv.org/abs/2512.23631)
  - AgentForge reports +26–28 pts over single-agent baselines on Lite (baseline strength unverified) — [arXiv 2604.13120](https://arxiv.org/abs/2604.13120)
  - Trae Agent's generate/prune/select agents reached #1 on SWE-bench Verified (75.2%) — [arXiv 2507.23370](https://arxiv.org/abs/2507.23370)
- **Cheap verification beats always-on verification.** SWE-Verifier checks fewer than 4% of steps for +1.7 pts at 1.09× cost — [arXiv 2610.30284](https://arxiv.org/abs/2610.30284). Cascading single→multi only on failed verification improved BigCodeBench 47.4 → 54.9 — [arXiv 2505.18286](https://arxiv.org/html/2505.18286)

### Inferences
Practical rules for someone orchestrating Claude Code / Codex / Gemini today:
1. **Default to one strong agent with a good harness.** That means bash plus a lint-on-edit or equivalent guardrail, context management that respects prompt caching, and tests. Upgrade the model or effort before adding agents.
2. **Add parallel candidates plus test-based selection for hard bugs** (best-of-N with reproduction tests). This is the best-replicated multi-agent gain in SE, and it suits cross-vendor use: Claude and Codex each produce a patch, and tests pick the winner.
3. **Use a strong-planner → cheap-executor split only when there is a real capability gap**, and keep each model in its "trained mode": the planner reasons in text, the worker uses tools. Same-tier manager/worker setups are pure overhead.
4. **Delegate exploration and search to cheap sub-agents** so the lead's context stays clean. This is the HyperAgent Navigator result and matches Claude Code's read-only subagents.
5. **For review, use a single strong reviewer, or reviewer + critic, requiring evidence and tests.** Never accept a "fixed" claim from an agent without a test. Avoid big panels of specialized reviewer agents.
6. **Escalate rather than always-on.** Run a single agent first, and invoke the team or verifier only when cheap checks fail.
7. **Evaluate on SWE-bench Pro, Terminal-Bench 2.x or your own repo tasks**, not SWE-bench Verified, and run multiple trials. Variance of up to 10 pts between identical runs is reported.

### Gaps
- No peer-reviewed study tests **cross-vendor** model teams (e.g., Claude planner + GPT worker vs same-vendor) on repository-level SE under matched cost. ManagerWorker uses a Claude/GPT pair but varies capability, not vendor diversity.
- Most multi-agent SE papers report SWE-bench Lite or Verified with 2024-era models. Evidence for 2026 frontier models (Claude Opus 5.x, GPT-6, Gemini 4) is limited to review (CRBugBench) and harness studies.
- Cost reporting is inconsistent across papers (per issue vs per resolved issue, estimated vs billed tokens), so cross-paper cost comparisons are approximate.
