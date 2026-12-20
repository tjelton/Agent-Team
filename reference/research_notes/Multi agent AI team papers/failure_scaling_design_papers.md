# Failures, Scaling Laws, Costs and Automated Design of LLM Multi-Agent Systems: Annotated Literature Review

Scope: academic papers (2023 to Dec 2026) on why multi-agent LLM systems (MAS) fail, how performance scales with agent count and compute, whether debate helps, automated design of topologies and workflows, cost relative to single agents, benchmarks, and multi-agent-specific security. Abstracts for all 44 papers were pulled from the arXiv API or arXiv abstract pages. Full-text HTML was read for 12 of them: MAST, Who&When, More Agents, MacNet, Scaling Agent Systems v3, Debate-or-Vote, ADAS, Prompt Infection, What-Do-Additional-Agents-Buy, and the 2502.08788 page, which served only its abstract. The other 32 entries rely on the abstract alone and are marked "abstract only". The **model generation** is noted wherever a paper states it. It matters a great deal, because many pro-MAS results come from GPT-3.5/GPT-4-era models, and the newest controlled studies with 2026 models mostly reverse them.

Entry format: **Citation** · RQ (research question) · Method · Findings · Limits · Takeaway.

---

## 1. Failure analysis: why multi-agent systems fail, and who caused it

### Takeaway
Most MAS failures come from system design (bad role and task specification, loops, not knowing when to stop) and weak verification, not only from model weakness. One measured fix, adding a high-level verification step, gave +15.6%. Working out *which* agent caused a failure automatically remains unsolved: the best methods find the responsible step only about 14% of the time on Who&When. This argues for few agents, explicit termination rules and a dedicated verifier.

### Cited Findings

**MAST: "Why Do Multi-Agent LLM Systems Fail?"**, by Cemri, Pan, Yang, Agrawal et al. (UC Berkeley), arXiv March 2025 (v3). The venue was not shown on the fetched page. [arXiv 2503.13657](https://arxiv.org/abs/2503.13657)
- RQ: What are the recurring failure modes of open-source MAS?
- Method: Grounded-theory annotation of 150 traces by experts (Cohen's κ = 0.88), then an LLM-as-judge scaled the work to **1,642 traces across 7 frameworks**: MetaGPT, ChatDev, HyperAgent, AppWorld, AG2 (MathChat), Magentic-One and OpenManus. Models were GPT-4o, GPT-4, GPT-4o-mini and Claude-3.7-Sonnet, plus Qwen2.5-Coder-32B and CodeLlama-7B in program-development comparisons. — [MAST full text](https://arxiv.org/html/2503.13657v3)
- Findings: The paper sorts **14 failure modes into 3 categories**. The most frequent are step repetition (**15.7%**), reasoning-action mismatch (**13.2%**), unawareness of termination conditions (**12.4%**), disobeying the task specification (**11.8%**), incorrect verification (**9.1%**), no or incomplete verification (**8.2%**), task derailment (**7.4%**), failure to ask for clarification (**6.8%**) and premature termination (**6.2%**). Summing the modes gives roughly 44% system design, 32% inter-agent misalignment and 24% task verification; these category totals are the extractor's derivation, not figures stated in the paper. Failure rates ran from **41% to 86.7%** across the 7 frameworks. — [MAST](https://arxiv.org/html/2503.13657v3)
- Interventions: In ChatDev with GPT-4o, better role specification (giving the CEO the final say) gave **+9.4%** task success, and adding a high-level verification step gave **+15.6%**. The authors say "not all failure modes are resolved, and task completion rates still remain low." — [MAST](https://arxiv.org/html/2503.13657v3)
- LLM judge: o1 with few-shot examples reached **accuracy 0.94 and κ = 0.77** against humans, and κ = 0.79 out of domain. — [MAST](https://arxiv.org/html/2503.13657v3)
- Authors' view: "MAS failure is not merely a function of challenges in the underlying model." They conjecture that "improvements in the base model capabilities will be insufficient to address the full MAST." — [MAST](https://arxiv.org/html/2503.13657v3)
- Limits: The taxonomy is not exhaustive. ProgramDev tasks were deliberately easy. Closed systems such as Manus were excluded. Some modes are correlated (up to 0.63), which can let judges conflate root causes.
- Takeaway: Budget most of your design effort for termination conditions, role and task specifications, and an independent verification step. Those three account for most observed failures.

**Who&When: "Which Agent Causes Task Failures and When? On Automated Failure Attribution of LLM Multi-Agent Systems"**, by S. Zhang, M. Yin, J. Zhang, J. Liu et al., 2025. "ICML" appears as a keyword and the version is camera-ready, so ICML 2025 is likely but not confirmed on the page. [arXiv 2505.00212](https://arxiv.org/abs/2505.00212)
- RQ: Can an LLM automatically identify the agent and the step responsible for a MAS failure?
- Method: The **Who&When** dataset covers 127 MAS: CaptainAgent/AG2-generated systems plus the hand-crafted Magentic-One. It has 184 annotated failures on GAIA and AssistantBench. Three judging strategies were compared: all-at-once, step-by-step and binary search. Models were mainly GPT-4o, plus o1, DeepSeek R1, and the Llama and Qwen series. — [Who&When full text](https://arxiv.org/html/2505.00212v3)
- Findings: The best method reached **53.5% agent-level accuracy but only 14.2% step-level accuracy**, and "some methods perform below random." With GPT-4o, all-at-once was best for finding the agent (~51–55%), and step-by-step was best for finding the step (up to 25.5% on algorithm-generated systems, only 7% on hand-crafted ones). A hybrid method gave the best step accuracy on hand-crafted systems (12.28%) but cost about **149k tokens per log**, against 17k for all-at-once. Reasoning models (o1, R1) "do not necessarily outperform standard models." Accuracy falls as logs get longer. — [Who&When](https://arxiv.org/html/2505.00212v3)
- Limits: Small dataset. The paper says ground truth helps "in all cases", but its own Table 1 contradicts this in places.
- Takeaway: Once a multi-agent run fails, even frontier models cannot reliably say where. Keep traces short, structured and checkpointed, so a human or tests can localize errors.

**AgenTracer: "Who Is Inducing Failure in the LLM Agentic Systems?"**, by G. Zhang, J. Wang, J. Chen, W. Zhou et al., Sept 2025. [arXiv 2509.03312](https://arxiv.org/abs/2509.03312) (abstract only)
- Method: Counterfactual replay and fault injection build the TracerTraj dataset. An 8B attribution model is trained with reinforcement learning.
- Findings: State-of-the-art reasoning LLMs score "generally below 10%" on failure attribution. AgenTracer-8B beats Gemini-2.5-Pro and Claude-4-Sonnet on Who&When "by up to 18.18%". Feeding its diagnoses back into MetaGPT and MaAS gives **4.8–14.2%** gains. — [arXiv 2509.03312](https://arxiv.org/abs/2509.03312)
- Takeaway: Specialised trained tracers beat general frontier models at debugging, but this is research tooling, not yet a practitioner tool.

**"Where LLM Agents Fail and How They Can Learn From Failures" (AgentErrorTaxonomy / AgentDebug)**, by K. Zhu, Z. Liu, B. Li, M. Tian et al. (UIUC), Sept 2025. [arXiv 2509.25370](https://arxiv.org/abs/2509.25370) (abstract only)
- Findings: The paper frames agent failure as a *cascade*, where "a single root-cause error propagates through subsequent decisions." It offers a taxonomy across memory, reflection, planning, action and system levels, and the AgentErrorBench dataset (ALFWorld, GAIA, WebShop). AgentDebug scores **24% higher all-correct accuracy and 17% higher step accuracy** than the strongest baseline, and gives up to **26% relative** task-success gains through targeted feedback. — [arXiv 2509.25370](https://arxiv.org/abs/2509.25370)
- Takeaway: Root-cause feedback injected early is worth more than generic "reflect and retry" loops.

**"On the Resilience of LLM-Based Multi-Agent Collaboration with Faulty Agents"**, by J. Huang, J. Zhou, T. Jin, X. Zhou et al. (CUHK), Aug 2024. [arXiv 2408.00989](https://arxiv.org/abs/2408.00989) (abstract only)
- Method: Errors were injected into agents (AutoTransform, AutoInject) across 6 systems and 4 tasks.
- Findings: A **hierarchical structure A→(B↔C) lost only 5.5%** of performance under faulty agents, against **10.5% and 23.7%** for the other two structures (the abstract's examples are the chain A→B→C and the full peer network A↔B↔C). An "Inspector" agent that reviews and corrects messages **recovered up to 96.4%** of the errors. — [arXiv 2408.00989](https://arxiv.org/abs/2408.00989)
- Takeaway: A boss-plus-workers hierarchy with a checking agent is the most error-tolerant of the structures tested.

**Error amplification by architecture** (from Kim et al., Section 2): trace-level error amplification was **17.2× for independent agents, 7.8× for decentralized, 5.1× for hybrid and 4.4× for centralized**, relative to a single agent at 1.0. Task-level amplification was only about 1.1–1.3×, and the main effect of error amplification on performance was *not* statistically significant (p = 0.658). — [Kim et al. v3](https://arxiv.org/html/2512.08296v3)

### Inferences
- MAST, the resilience study and the scaling study agree on one point: a central validation bottleneck (an orchestrator, inspector or verifier) is the most reliable structural guard against error propagation. MAST's largest measured fix was adding verification.
- Who&When and AgenTracer show that post-hoc debugging of multi-agent traces is very hard (≤14% step accuracy for general LLMs). The practical choice is fewer hand-offs and test-based verification, not more agents plus an "auditor" agent.
- The 17.2× amplification figure is often quoted, but it is a trace-level count of propagated errors. The paper itself found that amplification did not significantly predict final performance, so cite it with that caveat.

### Gaps
- Per-framework failure rates for MAST were only in figures, which were not extracted.
- No failure-taxonomy study was found that uses 2026 frontier models (Claude 5 / GPT-6 era) on coding-agent teams. MAST traces are GPT-4o / Claude 3.7 era.
- The 2502.08788 HTML page served only its abstract, so its specific models and benchmarks are unverified.

---

## 2. Scaling: does adding agents keep helping?

### Takeaway
Plain sampling-and-voting scales with agent count for weaker models, with the largest gains on harder problems. Structured collaboration follows a logistic curve that saturates, around 16 agents in MacNet (GPT-3.5). The 2025 Google/MIT controlled study finds that coordination stops paying once a single agent already scores about 45%, that 3–4 agents is a practical ceiling, and that the right architecture depends on task structure: +80.8% on decomposable finance tasks, −39% to −70% on sequential planning.

### Cited Findings

**"More Agents Is All You Need" (Agent Forest)**, by Li, Zhang, Yu, Fu et al. (Tencent), TMLR (published 2024). [arXiv 2402.05120](https://arxiv.org/abs/2402.05120)
- RQ: Does performance scale with the number of independently sampled agents combined by majority vote?
- Method: Sample N answers and take a majority vote (similarity-based for code), with N from 1 to 40. Models: Llama2-13B/70B, GPT-3.5-Turbo, with GPT-4 as a single-query reference. Benchmarks: GSM8K, MATH, Chess, MMLU, HumanEval. — [full text](https://arxiv.org/html/2402.05120v2)
- Findings: At 40 agents, GPT-3.5 rose from **0.73 to 0.85 on GSM8K**, 0.29 to 0.39 on MATH, 0.59 to 0.70 on MMLU and 0.67 to 0.73 on HumanEval. Llama2-13B with the ensemble (0.59 on GSM8K) beat a single Llama2-70B (0.54). Relative gains grow with difficulty: Llama2-13B gained 69% on GSM8K against 200% on MATH. Chess gains were small (1–4%). Combining with debate **collapsed HumanEval to 0** for the Llama models. Tokens grow roughly linearly with N. — [full text](https://arxiv.org/html/2402.05120v2)
- Limits: No saturation point found up to N = 40. Old models only. Voting needs answers that can be compared.
- Takeaway: Before building a team, try self-consistency, i.e. N samples plus a vote. It is the baseline any team must beat.

**"Are More LLM Calls All You Need? Towards Scaling Laws of Compound Inference Systems"**, by L. Chen, J. Q. Davis, B. Hanin, P. Bailis et al. (Stanford/Berkeley), March 2024. [arXiv 2403.02419](https://arxiv.org/abs/2403.02419) (abstract only)
- Findings: Vote and Filter-Vote performance "can first increase but then decrease" as LM calls increase. More calls help on easy queries and *hurt* on hard ones. An analytical model predicts the optimal number of calls from a small sample. — [arXiv 2403.02419](https://arxiv.org/abs/2403.02419)
- Takeaway: The best number of parallel attempts is finite and depends on the task, so measure it instead of maximising it.

**MacNet: "Scaling Large Language Model-based Multi-Agent Collaboration"**, by C. Qian, Z. Xie, Y. Wang, W. Liu et al. (Tsinghua/OpenBMB, the ChatDev group), ICLR 2025. [arXiv 2406.07155](https://arxiv.org/abs/2406.07155)
- Method: Agents are arranged in a directed acyclic graph (DAG) in chain, star, tree, mesh, layer or random topologies, scaled from 1 to 64 nodes (more than 1,000 agents counting edges in mesh). Model: **GPT-3.5**. Benchmarks: MMLU, HumanEval, SRDD (software), CommonGen-Hard. — [full text](https://arxiv.org/html/2406.07155v3)
- Findings: A "collaborative scaling law" in which quality follows a **logistic (sigmoid) curve in log(agents)**. The paper says "a node magnitude of 2^4 [16] appears to be a reasonable choice", and most topologies saturate by about 100 agents. Random (irregular) topologies scored best on average (0.6522) and took **51.92% less time** than mesh. Majority voting alone gave only **+0.9%** and plateaued at ~8 agents. AgentVerse hit context explosion beyond 30 agents. Tokens scale as O(n²) without memory control and O(n) with it. — [full text](https://arxiv.org/html/2406.07155v3)
- Caveat: The chain topology scored **0.372 on HumanEval, below single-agent CoT at 0.610**. No topology wins everywhere.
- Limits: GPT-3.5 only. The tasks are mostly short and artifact-refinement style. Cost-normalised comparison is weak.
- Takeaway: If you scale out, design for divergence, i.e. have each agent refine a shared artifact, and keep memory bounded. Gains flatten by around 16 agents even with weak models.

**"Towards a Science of Scaling Agent Systems"**, by Y. Kim, K. Gu, C. Park, C. Park et al. (Google Research / Google DeepMind / MIT), Dec 2025, v3. [arXiv 2512.08296](https://arxiv.org/abs/2512.08296)
- RQ: Can architecture choice be predicted from model capability and task properties?
- Method: **260 configurations**: 5 architectures (single agent, Independent, Centralized, Decentralized, Hybrid) × 6 benchmarks (Finance-Agent, BrowseComp-Plus, Workbench, SWE-bench Verified, Terminal-Bench, PlanCraft) × 9 models: **GPT-5-nano/mini/5; Gemini 2.0 Flash, 2.5 Flash, 2.5 Pro; Claude Sonnet 3.7, 4, 4.5**. Tools, prompts and token budgets were standardised (mean 4,800 tokens per trial), and agent counts ran from 1 to 4. — [v3 full text](https://arxiv.org/html/2512.08296v3)
- Findings by benchmark (best MAS vs. single agent): Finance-Agent **+80.8%** (centralized); BrowseComp-Plus +9.2% (decentralized); Workbench +5.6%; Terminal-Bench +1.7%; **SWE-bench Verified −2.1% at best** (all MAS degraded; independent agents −14.9%); **PlanCraft −39.1% at best** (independent −70.0%). The **mean MAS effect was −0.3%** (95% CI −58.7% to +77.2%). — [v3](https://arxiv.org/html/2512.08296v3)
- Capability saturation: Above a single-agent baseline of **about 45% (P\* ≈ 0.45)**, extra agents give negative returns (β = −0.236, p = 0.004). — [v3](https://arxiv.org/html/2512.08296v3)
- Overhead: Measured against the single agent, independent agents add 58% overhead, decentralized 263%, centralized 285% and hybrid 515%. Turn counts are 7.2 for a single agent against 44.3 for hybrid, and turns scale as T = 2.72·(n+0.5)^1.724. Success per 1k tokens falls from **67.7 for a single agent to 21.5 for centralized and 13.6 for hybrid**. — [v3](https://arxiv.org/html/2512.08296v3)
- Agent count: per-agent reasoning capacity becomes "prohibitively thin beyond 3–4 agents" under a fixed budget, and redundancy gains are marginal (β = 0.024). — [v3](https://arxiv.org/html/2512.08296v3)
- Tool-heavy tasks: efficiency × tool-count interaction β = −0.096 (p = 0.002). Hybrid scored only 0.21 on Workbench, which has 16 tools. — [v3](https://arxiv.org/html/2512.08296v3)
- Predictive model: cross-validated R² = 0.373 to 0.413. It picks the best architecture for **87%** of held-out configurations, against 20% by chance. — [v3](https://arxiv.org/html/2512.08296v3)
- Limits: SWE-bench and Terminal-Bench used **20-instance subsets**. The fixed token budget penalises MAS by design. R² is modest. The limitations section was not reached in the fetch.
- Takeaway: Use multiple agents only for decomposable, parallel, low-tool tasks where a single agent scores below ~45%. For sequential or coding work, a single agent is the default.

**"Scaling Behavior of Single LLM-Driven Multi-Agent Systems" (SIMAS)**, by J. Li, Z. Gu, Y. Cai, H. Feng, May 2026, preprint. [arXiv 2606.00655](https://arxiv.org/abs/2606.00655) (abstract only)
- Findings: With homogeneous agents and sequential communication, "MAS performance does not scale monotonically with agent count". Returns diminish because of coordination overhead, not only long-context failure. A sufficiently capable base model is required, and the optimal count depends on task type. The same pattern holds in debate topologies. No numbers were on the abstract page. — [arXiv 2606.00655](https://arxiv.org/abs/2606.00655)

**Inference-time compute vs. agent count.** The 2026 Google/Cambridge controlled study (Section 5) gave a single agent 2× and 4× budgets through context "continuation" and compaction. On Sonnet 5 and Gemini 3.8 Flash this **matched communicating MAS and independent attempts**. Fresh-context subagents still helped weaker models: Qwen3-235B gained **+15.8 points** at 4× budget on BrowseComp-Plus. — [Ruiz Luyten et al.](https://arxiv.org/html/2612.28759v1). Separately, a Vals AI study in the prior report found that raising reasoning effort added more than adding a team. That is not an academic paper, so it is not repeated here.

### Inferences
- The "scaling laws" fall into two regimes. (a) Voting or ensembling of weak models scales steadily, with a task-dependent optimum (Chen et al.). (b) Coordinated teams saturate early (MacNet ~16 agents with GPT-3.5; Kim et al. 3–4 agents at a fixed budget) and turn negative once the base model is strong (≥45% single-agent success).
- In practice: 1 lead plus 2–4 workers is the evidence-supported ceiling for coordinated teams on 2025–26 models. Larger counts make sense only for independent parallel sampling with a cheap verifier, such as tests.

### Gaps
- No paper found measures agent-count scaling for long-horizon *software projects* (multi-day, many files) with 2026 frontier models under equal cost.
- SIMAS's quantitative results were not read beyond the abstract.

---

## 3. Multi-agent debate: critiques and re-evaluations

### Takeaway
Across independent groups (InstaDeep 2023, PSU/UIUC 2024, 2025 position paper, Wisconsin NeurIPS 2025, Toronto 2025), multi-agent debate (MAD) rarely beats self-consistency or majority voting at equal cost. Most of its gain *is* the voting. Debate can actively flip correct answers to wrong ones through conformity. Its most consistent lever is **model heterogeneity**, i.e. different base models.

### Cited Findings

**"Should we be going MAD? A Look at Multi-Agent Debate Strategies for LLMs"**, by Smit, Duckworth, Grinsztajn, Barrett et al. (InstaDeep), Nov 2023 (later ICML 2024; venue not confirmed on page). [arXiv 2311.17371](https://arxiv.org/abs/2311.17371) (abstract only)
- Findings: MAD "do[es] not reliably outperform" self-consistency and ensembling with multiple reasoning paths. With hyperparameter tuning, some protocols such as Multi-Persona do better, and adjusting the agents' agreement level "can significantly enhance performance". The conclusion is that MAD is more sensitive to settings and harder to optimise. — [arXiv 2311.17371](https://arxiv.org/abs/2311.17371)

**"Rethinking the Bounds of LLM Reasoning: Are Multi-Agent Discussions the Key?"**, by Q. Wang, Z. Wang, Y. Su, H. Tong et al., Feb 2024 (ACL 2024; not confirmed on page). [arXiv 2402.18272](https://arxiv.org/abs/2402.18272) (abstract only)
- Findings: "A single-agent LLM with strong prompts can achieve almost the same performance as the best existing discussion approach." Discussion beats a single agent **only when there are no demonstrations in the prompt**. — [arXiv 2402.18272](https://arxiv.org/abs/2402.18272)

**"Stop Overvaluing Multi-Agent Debate: We Must Rethink Evaluation and Embrace Model Heterogeneity"**, by H. Zhang, Z. Cui, J. Chen, X. Wang et al., Feb 2025 (v3 June 2025), position paper. [arXiv 2502.08788](https://arxiv.org/abs/2502.08788) (abstract only; the HTML page served only the abstract)
- Method and findings: **5 MAD methods × 9 benchmarks × 4 models**. MAD "often fail[s] to outperform" CoT and self-consistency "even when consuming significantly more inference-time computation." Model heterogeneity is described as "a universal antidote" that consistently improves MAD. — [arXiv 2502.08788](https://arxiv.org/abs/2502.08788)
- Gap: The model names and effect sizes were not visible.

**"Debate or Vote: Which Yields Better Decisions in Multi-Agent LLMs?"**, by H. K. Choi, X. Zhu, S. Li (UW–Madison), **NeurIPS 2025 Spotlight**. [arXiv 2508.17536](https://arxiv.org/abs/2508.17536)
- Method: MAD was split into voting and debate. Models: **Qwen2.5-7B, Llama3.1-8B, Qwen2.5-32B**. Seven benchmarks, N = 5 agents, T = 2/3/5 rounds. — [full text](https://arxiv.org/html/2508.17536v2)
- Findings: Qwen2.5-7B average accuracy was 0.7205 for a single agent and **0.7691 for majority vote**, against **0.7377 for decentralized MAD at T = 2, 0.7050 at T = 5 and 0.6551 for centralized MAD**. Debate gets *worse* with more rounds. On Arithmetics, voting scored 0.99 against 0.76 for MAD. **Theory**: debate induces a *martingale* over beliefs, so "debate alone does not improve expected correctness." Interventions that bias debate toward the majority (MAD-Conformist 0.7617, MAD-Follower 0.7632 at T = 3) recover part of the gap. Diverse personas helped MAD on medical MMLU (0.8419 against 0.8235 for voting), but not on GSM8K. — [full text](https://arxiv.org/html/2508.17536v2)
- Limits: Small open models only. Small samples (100 arithmetic questions, 30 summaries).
- Takeaway: If you want several opinions, have them vote or have a judge pick. Do not let them talk each other round.

**"Talk Isn't Always Cheap: Understanding Failure Modes in Multi-Agent Debate"**, by A. Wynn, H. Satija, G. Hadfield, ICML 2025 MAS Workshop. [arXiv 2509.05396](https://arxiv.org/abs/2509.05396) (abstract only)
- Findings: In mixed-capability groups, debate "can lead to a decrease in accuracy over time", even when stronger models outnumber weaker ones. Models "frequently shift from correct to incorrect answers" and favour agreement over challenge, with sycophancy and conformity as the suspected causes. — [arXiv 2509.05396](https://arxiv.org/abs/2509.05396)

**Related ensembling evidence.** In Mixture-of-Agents, by J. Wang et al. (Together AI), 2024, layered aggregation of open-source models scored **65.1% on AlpacaEval 2.0 vs 57.5% for GPT-4o**. — [arXiv 2406.04692](https://arxiv.org/abs/2406.04692). However, **Self-MoA**, by W. Li, Y. Lin, M. Xia, C. Jin (Princeton), Feb 2025, found that aggregating samples from *only the single best model* beats mixing models by **6.6% on AlpacaEval 2.0 and 3.8% on average**, because "mixing different LLMs often lowers the average quality." — [arXiv 2502.00674](https://arxiv.org/abs/2502.00674)

### Inferences
- The heterogeneity results conflict. Zhang et al. call heterogeneity "a universal antidote" for debate, while Self-MoA finds that mixing models hurts *ensembling* when the extra models are weaker. A reconciling reading is that diversity helps for *critique and verification* but hurts for *generation by averaging* when the extra models are weaker. This supports using a second vendor as a reviewer, not as a co-author.
- Debate rounds beyond 1–2 tend to reduce accuracy (Choi et al.; Wynn et al.).

### Gaps
- None of the debate re-evaluations read here used 2026 frontier models. Whether debate behaves differently with strong reasoning models (o-series, Claude 4.5+) was not established.

---

## 4. Automated agent design and topology optimisation

### Takeaway
Automated search over prompts, topologies and code (GPTSwarm, ADAS, AFlow, MASS, MaAS, G-Designer, AgentPrune, AgentDropout, EvoAgent, MAS-GPT, Puppeteer) consistently beats hand-designed MAS on short QA, math and code benchmarks, often at lower cost. Two recurring lessons: **prompt optimisation matters as much as topology** (MASS), and **the best topologies are sparse and query-adaptive**. A Dec 2026 study found that when an optimizer may choose either, it usually returns a *single* agent.

### Cited Findings

**GPTSwarm: "Language Agents as Optimizable Graphs"**, by Zhuge, Wang, Kirsch, Faccio et al. (KAUST/IDSIA, Schmidhuber group), **ICML 2024**. [arXiv 2402.16823](https://arxiv.org/abs/2402.16823) (abstract only)
- Treats agents as computational graphs, optimising node prompts and edge connectivity. No numbers in the abstract. As a baseline in MacNet (GPT-3.5) it scored lowest on average quality (0.5163). — [arXiv 2402.16823](https://arxiv.org/abs/2402.16823); [MacNet](https://arxiv.org/html/2406.07155v3)

**ADAS: "Automated Design of Agentic Systems"**, by S. Hu, C. Lu, J. Clune (UBC/Vector), Aug 2024 (v2 March 2025; ICLR 2025 commonly reported, not confirmed on page). [arXiv 2408.08435](https://arxiv.org/abs/2408.08435)
- Method: "Meta Agent Search". A **GPT-4 meta-agent** writes new agent code from an archive, and the agents are evaluated with **GPT-3.5**. — [full text](https://arxiv.org/html/2408.08435v2)
- Findings, against the best hand-designed baseline: **DROP F1 79.4 vs 65.8 (+13.6)**; **MGSM 53.4 vs 39.0 (+14.4)**; MMLU 69.6 vs 65.9; GPQA 34.6 vs 31.6. Transfer from MGSM to GSM8K gave **69.5 vs 43.6 (+25.9)**. An ARC agent transferred to Claude-Sonnet scored 48.3 against 39.3 for Self-Refine. — [full text](https://arxiv.org/html/2408.08435v2)
- Limits: Single-step QA only. Optimises accuracy only, not cost. ARC test set of 60 questions. Generated code needs sandboxing.
- Takeaway: Letting a strong model write and iterate on your agent *harness code* against an eval is effective. That is the practical version of ADAS.

**AFlow: "Automating Agentic Workflow Generation"**, by J. Zhang, J. Xiang, Z. Yu, F. Teng et al. (MetaGPT / DeepWisdom), Oct 2024 (ICLR 2025 commonly reported; not confirmed on page). [arXiv 2410.10762](https://arxiv.org/abs/2410.10762) (abstract only)
- Method: Monte Carlo tree search (MCTS) over code-represented workflows. Findings: **+5.7%** average over state-of-the-art baselines on 6 benchmarks, and lets "smaller models … outperform GPT-4o on specific tasks at **4.55%** of its inference cost in dollars." — [arXiv 2410.10762](https://arxiv.org/abs/2410.10762)

**MASS: "Multi-Agent Design: Optimizing Agents with Better Prompts and Topologies"**, by H. Zhou, X. Wan, R. Sun, H. Palangi et al. (Google / Cambridge), **ICLR 2026**. [arXiv 2502.02533](https://arxiv.org/abs/2502.02533) (abstract only)
- Findings: "Prompts together with topologies play critical roles". A three-stage search (block-level prompts, then topology, then workflow-level prompts) beats alternatives "by a substantial margin". No numbers in the abstract. — [arXiv 2502.02533](https://arxiv.org/abs/2502.02533)
- Takeaway: Optimise each agent's prompt *before* adding or rewiring agents.

**MaAS: "Multi-agent Architecture Search via Agentic Supernet"**, by G. Zhang, L. Niu, J. Fang, K. Wang et al., Feb 2025 (ICML 2025 commonly reported; not confirmed). [arXiv 2502.04180](https://arxiv.org/abs/2502.04180) (abstract only)
- Samples a *query-dependent* architecture from a learned distribution. It needs **6–45% of the inference cost** of existing MAS and beats them by **0.54–11.82%** on 6 benchmarks, with cross-dataset and cross-model transfer. — [arXiv 2502.04180](https://arxiv.org/abs/2502.04180)
- Takeaway: Route easy queries to a single call and hard ones to a team. Do not use one fixed pipeline for everything.

**G-Designer: "Architecting Multi-agent Communication Topologies via Graph Neural Networks"**, by G. Zhang, Y. Yue, X. Sun, G. Wan et al., Oct 2024. [arXiv 2410.11782](https://arxiv.org/abs/2410.11782) (abstract only)
- A variational graph autoencoder produces task-adaptive topologies. It scores **MMLU 84.50%** and **HumanEval pass@1 89.90%**, cuts tokens by **up to 95.33% on HumanEval**, and drops only 0.3% under agent attacks. — [arXiv 2410.11782](https://arxiv.org/abs/2410.11782)

**AgentPrune: "Cut the Crap: An Economical Communication Pipeline for LLM-based Multi-Agent Systems"**, by G. Zhang, Y. Yue, Z. Li, S. Yun et al., Oct 2024. [arXiv 2410.02506](https://arxiv.org/abs/2410.02506) (abstract only)
- Defines "communication redundancy". One-shot pruning of the spatial-temporal message graph matches state-of-the-art topologies **at $5.6 vs $43.7**, cuts tokens **28.1–72.8%** when added to existing frameworks, and improves robustness to adversarial agents by 3.5–10.8%. — [arXiv 2410.02506](https://arxiv.org/abs/2410.02506)
- Takeaway: Most inter-agent messages are redundant. Pass summaries or artifacts, not full transcripts.

**AgentDropout: "Dynamic Agent Elimination for Token-Efficient and High-Performance LLM-Based Multi-Agent Collaboration"**, by Z. Wang, Y. Wang, X. Liu, L. Ding et al., March 2025. [arXiv 2503.18891](https://arxiv.org/abs/2503.18891) (abstract only)
- Removing redundant agents and edges per round cuts **prompt tokens by 21.6% and completion tokens by 18.4%**, while *raising* performance by 1.14 points. — [arXiv 2503.18891](https://arxiv.org/abs/2503.18891)

**EvoAgent: "Towards Automatic Multi-Agent Generation via Evolutionary Algorithms"**, by S. Yuan, K. Song, J. Chen, X. Tan et al. (Fudan / Microsoft), **NAACL 2025**. [arXiv 2406.14228](https://arxiv.org/abs/2406.14228) (abstract only)
- Mutation, crossover and selection over agent settings extend one specialised agent into a team. It "significantly enhance[s]" task solving. No numbers in the abstract.

**MAS-GPT: "Training LLMs to Build LLM-based Multi-Agent Systems"**, by R. Ye, S. Tang, R. Ge, Y. Du et al., March 2025. [arXiv 2503.03686](https://arxiv.org/abs/2503.03686) (abstract only)
- A fine-tuned medium-size LLM generates a query-specific MAS as code in one inference. It beats 10+ baseline MAS across 9 benchmarks and 5 LLMs.

**Puppeteer: "Multi-Agent Collaboration via Evolving Orchestration"**, by Y. Dang, C. Qian, X. Luo, J. Fan et al. (Tsinghua / OpenBMB), **NeurIPS 2025**. [arXiv 2505.19591](https://arxiv.org/abs/2505.19591) (abstract only)
- A central orchestrator, trained with reinforcement learning, chooses which agent acts next, giving "superior performance with reduced computational costs". The gains come from "more compact, cyclic reasoning structures". — [arXiv 2505.19591](https://arxiv.org/abs/2505.19591)
- Takeaway: A learned or smart central dispatcher beats fixed pipelines, and it converges to *small* teams.

**Optima: "Optimizing Effectiveness and Efficiency for LLM-Based Multi-Agent System"**, by W. Chen, J. Yuan, C. Qian, C. Yang et al. (Tsinghua), Oct 2024. [arXiv 2410.08115](https://arxiv.org/abs/2410.08115) (abstract only)
- Trains agents (Llama 3 8B) with a reward balancing task score, token efficiency and readability. Up to **2.8× performance with less than 10% of the tokens** on information-exchange tasks. — [arXiv 2410.08115](https://arxiv.org/abs/2410.08115)

**Counter-evidence: optimizers prefer single agents.** In Ruiz Luyten et al., Dec 2026, when a GEPA code-editing optimizer was allowed to build either a MAS or a single agent, "it usually returns a SAS, because SAS candidates score best." AFlow- and FlowBank-optimized MAS scored **4.0 points below** the optimized single agent on BBEH with Sonnet 5 and **4.3 points below** on AutomationBench with Sonnet 5. — [arXiv 2612.28759](https://arxiv.org/html/2612.28759v1)

### Inferences
- Almost all of the automated-design results (2024–25) use GPT-3.5 / GPT-4o-mini-class executors on short benchmarks (MMLU, GSM8K, HumanEval, DROP). Their gains are largest where a single weak model is weak. The Dec 2026 study suggests that with 2026 frontier models the optimum often collapses to one agent with well-optimised prompts and tools.
- The ideas that transfer to practice are: (1) query-adaptive routing between single and multi-agent (MaAS, the SAS/MAS cascade in Section 5); (2) pruning messages and passing artifacts (AgentPrune, AgentDropout, G-Designer); (3) letting a strong model iterate on harness code against your own eval (ADAS, AFlow).
- Many of these papers come from one overlapping group (Guibin Zhang et al.: AgentPrune, G-Designer, MaAS, AgenTracer). Independent replication is thin.

### Gaps
- Venue status for AFlow, MaAS, G-Designer and AgentPrune was not confirmed on the arXiv pages read.
- No head-to-head comparison of these optimizers on long-horizon software tasks was found.

---

## 5. Cost and efficiency: single agent (with skills) vs. multi-agent

### Takeaway
With 2026 models, the strongest controlled evidence says an optimised single agent matches or beats MAS at **up to 3× lower cost and 3× lower median latency**. Multi-agent setups still win on **wall-clock time** (parallel subagents), on **broad search** tasks, and with **weaker or older models**, whose fresh contexts help. Several 2026 papers in specific domains (code review, README generation, financial review) report the same "single agent is enough" result.

### Cited Findings

**"What Do Additional Agents Buy? A Controlled Comparison of Single- & Multi-Agent Systems"**, by M. Ruiz Luyten, R. Duggal, **T. Pfister**, M. van der Schaar, J. Yoon (Google Cloud AI Research / Cambridge, inferred from authors), **17 Dec 2026**, preprint. [arXiv 2612.28759](https://arxiv.org/abs/2612.28759)
- RQ: Can an optimised single agent (SAS) capture the gains usually credited to MAS: more test-time compute, subtask division, and clean contexts?
- Method: Benchmarks were BBEH, AutomationBench, BrowseComp-Plus, SWE-bench Lite (all 300), WideSearch, and the ADRS/SkyDiscover algorithm-discovery problems. MAS came from automated optimizers (AFlow, FlowBank), hand-designed systems (parallel research, four-role SWE, **Claude Code with subagents**, HyperAgent) and published systems (A-MapReduce, ScientistOne). Models: **Claude Sonnet 5, Claude Sonnet 4.6, Gemini 3.8 Flash, Qwen3-235B** (Gemini 3.1 Pro for ScientistOne). Budgets of 1×, 2× and 4×. — [full text](https://arxiv.org/html/2612.28759v1)
- Findings: With the newest models, SAS "match or beat every MAS across our benchmarks."
  - SWE-bench Lite: SAS 74.3 vs MAS 72.7 (Sonnet 5) and 69.8 vs 66.8 (Gemini 3.8 Flash).
  - **HyperAgent (Sonnet 4.6): SAS 66.2% at $0.87 per instance vs HyperAgent 60.0% at $1.29.**
  - WideSearch: a "notebook" SAS beat A-MapReduce by 3.3–6.9 points.
  - SkyDiscover: SAS 74.6 vs ScientistOne 60.8.
  - MAS won only with weaker or older backbones (Sonnet 4.6, Qwen3-235B) and on BrowseComp-Plus with separate contexts. Example: Qwen3-235B at 4× budget, **+15.8**.
  - MAS cost **1.2–1.6×** as much as a continuation agent and ran **1.2–2.7× slower** at the median.
  - Parallel subagents cut **p90 latency to 0.68–0.88×** the SAS's.
  - A mixed-capability MAS (cheap workers with a strong coordinator) lost to a single Sonnet 5 on both accuracy and cost.
  - Recommendation: "optimize a SAS first, and add agents only when a controlled comparison shows they help."
  — [full text](https://arxiv.org/html/2612.28759v1)
- Limits: Only one heterogeneous pairing was tested. Validation sets of about 100 tasks risk overfitting. Results are tied to the tested models.
- Takeaway: This is the most directly relevant 2026 evidence. With Claude Sonnet 5-class models, add subagents for *speed* or *breadth of search*, not for accuracy on coding.

**"When Single-Agent with Skills Replace Multi-Agent Systems and When They Fail"**, by Xiaoxiao Li, Jan 2026, technical report. [arXiv 2601.04748](https://arxiv.org/abs/2601.04748) (abstract only)
- A MAS "can be compiled into an equivalent single-agent system", with skill selection replacing communication, and this "substantially reduce[s] token usage and latency while maintaining competitive accuracy." Skill-selection accuracy stays stable up to a critical library size, then **drops sharply**, like a phase transition, driven by *semantic confusability* among skills rather than by size alone. Hierarchical routing helps. — [arXiv 2601.04748](https://arxiv.org/abs/2601.04748)
- Takeaway: The "one agent plus a skills library" design is efficient, but keep skill libraries small and distinct, or organise them hierarchically.

**"Single-agent or Multi-agent Systems? Why Not Both?"**, by M. Gao, Y. Li, B. Liu, Y. Yu et al., May 2025. [arXiv 2505.18286](https://arxiv.org/abs/2505.18286) (abstract only)
- "The benefits of MAS over SAS diminish as LLM capabilities improve" (tested with OpenAI-o3 and Gemini-2.5-Pro-era models). A **request cascade** between SAS and MAS improves accuracy by **1.1–12%** and cuts deployment cost by **up to 20%**. — [arXiv 2505.18286](https://arxiv.org/abs/2505.18286)

**"At Equal Inference Cost, Multi-Agent Structure Does Not Beat a Single Frozen Agent" (MA-Evolve)**, by D. Dylan, A. Brennan, C. Murphy et al., listed as June 2026. [arXiv 2609.04217](https://arxiv.org/abs/2609.04217) (abstract only; **low confidence**: a frozen 7B model, unnamed in the abstract, and the arXiv ID month (Sept) does not match the listed submission date (June))
- With LLM calls matched, a Planner-Executor-Critic team on ALFWorld scored 0.769 against 0.754 for a single agent (**p = 0.80, not significant**) while using **1.8× the calls**. All the gain came from the executor; the planner and critic prompts evolved toward empty. With 2–3× free compute, the team only *matched* the single agent. — [arXiv 2609.04217](https://arxiv.org/abs/2609.04217)

**Domain-specific 2026 replications (abstracts or titles only):**
- "When Single Agent Is Enough: Rethinking Multi-Agent Systems for Automated Code Review", by J. Li, H. K. Dam, I. Ahmed, Oct 2026: single-agent approaches "perform comparably to, and sometimes outperform, MA systems" on review-comment generation and code refinement. — [arXiv 2611.23283](https://arxiv.org/abs/2611.23283)
- "The Illusion of Agentic Complexity in README.md Generation", 2026 (title only). — [arXiv 2606.30524](https://arxiv.org/abs/2606.30524)
- "The More the Better? A Comparison of Single- and Multi-Agent LLM Setups on a Financial Review Task", Oct 2026 (title only). — [arXiv 2610.27488](https://arxiv.org/abs/2610.27488)

**Efficiency numbers from the design papers** (Section 4): AgentPrune $5.6 vs $43.7; MaAS 6–45% of the cost; G-Designer −95% tokens on HumanEval; Optima under 10% of the tokens; AFlow 4.55% of GPT-4o's cost. — see the links in Section 4. The Kim et al. overhead figures are in Section 2: success per 1k tokens of 67.7 for a single agent against 13.6–23.9 for MAS. — [arXiv 2512.08296](https://arxiv.org/html/2512.08296v3)

### Inferences
- Taken together, the 2025–26 evidence points in one direction, with model generation as the moderating variable. MAS accuracy gains shrink as base models improve (Gao et al. 2025; Kim et al.'s 45% saturation; Ruiz Luyten et al. 2026). MAS remain justified for (a) latency through parallelism, (b) breadth-heavy search where separate contexts act as extra test-time compute, and (c) cheap or weak models.
- For a user running Claude Code (a Claude 5-family model) as lead, the evidence favours one strong agent with skills and compaction, with subagents for parallel read-only research and a separate verifier. This matches the earlier report's recommendation.

### Gaps
- The 2026 domain studies (code review, README, finance) were not read beyond titles or abstracts, so their effect sizes and models are unknown.
- No controlled study found compares *cross-vendor* teams (e.g. Claude + GPT + Gemini) against a single frontier agent at equal cost. Ruiz Luyten et al. tested only one heterogeneous pairing and make "no general claim about heterogeneous MAS."

---

## 6. Benchmarks for multi-agent collaboration

### Takeaway
Dedicated MAS benchmarks exist (MultiAgentBench / MARBLE, Who&When, MAST-Data, AgentErrorBench). But most architecture comparisons now use ordinary agentic benchmarks (SWE-bench, BrowseComp-Plus, Finance-Agent, PlanCraft, WideSearch) with matched single-agent baselines, which is the more decision-relevant design.

### Cited Findings
- **MultiAgentBench (MARBLE)**, by K. Zhu, H. Du, Z. Hong, X. Yang et al. (UIUC), March 2025 (ACL 2025 commonly reported; not confirmed). It scores collaboration *and* competition with milestone-based KPIs across star, chain, tree and graph protocols. **gpt-4o-mini reached the highest average task score**. The **graph topology performed best in the research scenario**, and cognitive planning raised milestone achievement by **3%**. — [arXiv 2503.01935](https://arxiv.org/abs/2503.01935) (abstract only)
- **MAST-Data**: 1,642 annotated traces from 7 frameworks. — [arXiv 2503.13657](https://arxiv.org/abs/2503.13657)
- **Who&When**: 184 failure-attribution tasks from 127 MAS. — [arXiv 2505.00212](https://arxiv.org/html/2505.00212v3)
- **AgentErrorBench**: annotated failure trajectories on ALFWorld, GAIA and WebShop. — [arXiv 2509.25370](https://arxiv.org/abs/2509.25370)
- **Kim et al. benchmark mix**: Finance-Agent, BrowseComp-Plus, Workbench, SWE-bench Verified (20-instance subset), Terminal-Bench (20-instance subset), PlanCraft. — [arXiv 2512.08296](https://arxiv.org/html/2512.08296v3)

### Inferences
- When judging any MAS claim, check three things: (1) a self-consistency or majority-vote baseline at equal tokens; (2) a single agent given the same tools and budget; (3) the model generation. Most positive MAS papers from 2023–24 fail at least one of these (see Sections 3 and 5).

### Gaps
- MultiAgentBench results were read from the abstract only; per-model scores and the models' release generation were not verified.
- No standard multi-agent *software-engineering* benchmark with matched single-agent baselines was found beyond SWE-bench variants.

---

## 7. Safety and security specific to multi-agent setups (brief)

### Takeaway
Inter-agent messages are a new attack surface. Prompt injections can self-replicate across agents like a virus, and a man-in-the-middle agent can hijack a whole MAS. Hierarchical structures with an inspector, plus message tagging or marking, are the documented mitigations. Secret collusion through steganography is currently limited but improving.

### Cited Findings
- **Prompt Infection**, by D. Lee, M. Tiwari, Oct 2024. Models: GPT-4o and GPT-3.5 Turbo. Self-replicating injections spread through populations of 10–50 agents; with 10 agents, full infection took about 4.7 turns. GPT-4o ignored 66% of self-replicating attacks against 9% for GPT-3.5, but "more powerful models, when compromised, are more effective at executing the attack." **LLM Tagging alone cut success by only 5%**, but **Marking + LLM Tagging blocked all attacks**, and Instruction Defense + Tagging reduced success to 3%. — [arXiv 2410.07283](https://arxiv.org/html/2410.07283v1)
- **Agent-in-the-Middle (AiTM)**, by P. He, Y. Lin, S. Dong, H. Xu et al., **ACL 2025**. Intercepting and manipulating inter-agent messages alone can compromise entire MAS across frameworks and topologies. — [arXiv 2502.14847](https://arxiv.org/abs/2502.14847) (abstract only)
- **Faulty-agent resilience**: a hierarchical structure loses 5.5%, against 10.5% and 23.7% for the other structures, and an Inspector agent recovers up to 96.4% of errors. — [arXiv 2408.00989](https://arxiv.org/abs/2408.00989)
- **Topology-level defences**: AgentPrune gave +3.5–10.8% under adversarial agents, and G-Designer dropped only 0.3% under attack. — [arXiv 2410.02506](https://arxiv.org/abs/2410.02506); [arXiv 2410.11782](https://arxiv.org/abs/2410.11782)
- **Secret Collusion among AI Agents: Multi-Agent Deception via Steganography**, by Motwani, Baranchuk, Strohmeier, Bolina et al. (Oxford et al.), 2024. Current steganographic ability is "limited", but "GPT-4 displays a capability jump", which calls for continued monitoring. — [arXiv 2402.07510](https://arxiv.org/abs/2402.07510) (abstract only)
- **Multi-Agent Risks from Advanced AI**, by Hammond, Chan, Clifton et al., Cooperative AI Foundation Technical Report #1, Feb 2025. It identifies three failure modes (miscoordination, conflict and collusion) and seven risk factors, including network effects, emergent agency and multi-agent security. — [arXiv 2502.14143](https://arxiv.org/abs/2502.14143) (abstract only)
- 2026 follow-ups, titles only, not read: "Beyond Single-Model Injection: A Threat Model and Defense Architecture for Prompt Injection in Multi-Agent Systems" ([arXiv 2609.22949](https://arxiv.org/abs/2609.22949)); "Semantic Intent Fragmentation: A Single-Shot Compositional Attack on Multi-Agent AI Pipelines" ([arXiv 2604.08608](https://arxiv.org/abs/2604.08608)); "Beyond Single-Agent Alignment: Preventing Context-Fragmented Violations in Multi-Agent Systems" (arXiv 2604.22879).

### Inferences
- For a personal cross-vendor setup: treat any agent that reads web or external content as untrusted, mark or tag its outputs as data before other agents consume them, and keep write and execute permissions with one lead agent. This matches the "single-threaded writes" pattern in the earlier report.

### Gaps
- The 2026 multi-agent injection and fragmentation papers were not read beyond titles. Their attack success rates against current frontier models are unknown.

---

## Cross-cutting decision summary (inferences, grounded in the cited findings above)
- **Default to one strong agent.** With 2026 frontier models (Claude Sonnet 5, Gemini 3.8 Flash), optimised single agents matched or beat every MAS tested, at up to 3× lower cost ([2612.28759](https://arxiv.org/html/2612.28759v1)). Coordination returns turn negative once a single agent succeeds at about 45% ([2512.08296](https://arxiv.org/html/2512.08296v3)).
- **How many agents:** 1 lead plus 2–4 workers for coordinated teams (Kim et al.: per-agent capacity becomes "prohibitively thin beyond 3–4"; MacNet saturates by about 16 agents even with GPT-3.5). Larger N only for independent sampling plus a vote or tests, and even there the optimum is finite (Chen et al. 2024).
- **How to connect them:** Use a centralized or hierarchical topology with a verification bottleneck. It gave the lowest error amplification (4.4× against 17.2×), was the most fault-tolerant (5.5% loss), and MAST's largest measured fix (+15.6%) came from adding verification. Use parallel fan-out only for decomposable, read-heavy, low-tool tasks such as research and search; avoid it for sequential planning and coding (−39% to −70% on PlanCraft; all MAS ≤ single agent on SWE-bench Verified).
- **Don't debate; vote or verify.** Majority voting explains most of debate's gains, and debate rounds can lower accuracy. Use different vendors as *reviewers*, which draws on the heterogeneity benefit, not as averaged co-generators, which Self-MoA shows can hurt.
- **Cut communication.** Pass artifacts and summaries, not transcripts (AgentPrune: 28–73% token reduction at equal quality).
- **Expect failures to be hard to debug.** Automated attribution finds the culpable step about 14% of the time, so rely on tests, short traces and checkpoints.
