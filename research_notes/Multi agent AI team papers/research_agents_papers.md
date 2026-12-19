# Academic Literature on AI Research Agents (Scientific Discovery, Literature Synthesis, Deep Research), 2023–Dec 2026

Scope note: these notes go deeper than `reports/Multi agent AI team approaches.md`, which covered industry and engineering evidence (Anthropic's lead-plus-subagents system, MAST, cost multipliers, vendor tooling). Here the focus is the peer-reviewed and preprint literature on *research* agents. Abstracts and metadata for every arXiv paper below were pulled from the arXiv API or abs pages. Results sections were read for the co-scientist, the Virtual Lab (bioRxiv), Si et al., DeepResearch Bench and BrowseComp. Unless noted otherwise, all other numbers come from the paper's own abstract. Many 2026 items are **unreviewed preprints**, and are flagged as such.

---

## Q1. End-to-end "AI Scientist" systems: what they are, what they achieved, and how independent evaluations judge them

### Takeaway
End-to-end systems (idea → code → experiments → paper → self-review) now produce papers that sometimes pass workshop-level review (AI Scientist v2, published in Nature 2026). Independent audits, however, find a "rushed undergraduate" quality level: a 42% experiment failure rate, weak novelty checks, hallucinated numbers and hidden methodological flaws (data leakage, post-hoc selection). The bottleneck is verification and execution, not ideation. The newer, stronger systems (Kosmos, DeepScientist, Robin) win by grounding every claim in code or literature, keeping long-running structured memory, and using real experiments or lab-in-the-loop validation.

### Cited Findings

**The AI Scientist v1: Lu, Lu, Lange, Foerster, Clune, Ha (Sakana/Oxford/UBC), 2024. arXiv:2408.06292**
- Architecture: a single-pipeline agent (built on Aider for code). It generates ideas, checks novelty against the literature, edits a **human-written code template**, runs experiments, writes a LaTeX paper and then runs an **LLM "automated reviewer"**. It was demonstrated on diffusion models, transformer LMs and grokking/learning dynamics. The paper claims **<$15 per paper**, a reviewer with "near-human performance" at scoring papers, and some papers that "exceed the acceptance threshold at a top ML conference *as judged by our automated reviewer*" — [arXiv:2408.06292](https://arxiv.org/abs/2408.06292)
- Contrary evidence on the reviewer: in Si et al.'s idea-ranking test, the "AI Scientist" reviewer reached only **43.3%** balanced accuracy, below random (50%). Human inter-reviewer agreement was 56.1% — [Si et al., arXiv:2409.04109](https://arxiv.org/html/2409.04109v1)

**Independent critique: Beel, Kan, Baumgart, "Evaluating Sakana's AI Scientist: Bold Claims, Mixed Results, and a Promising Future?", SIGIR Forum 2025. arXiv:2502.14297**
- The novelty assessment misclassified established concepts as novel (e.g., micro-batching for SGD). **42% of experiments failed from coding errors.** Code changes averaged only +8% characters per iteration. Papers had a **median of 5 citations**, and only 5 of 34 dated from 2020 or later. There were missing figures, repeated sections and placeholder text ("Conclusions Here"), and **some papers contained hallucinated numerical results**. The authors put the quality at a "rushed undergraduate paper", costing **US$6–15** and about **3.5 hours of human involvement** per paper — [arXiv:2502.14297](https://arxiv.org/abs/2502.14297)

**The AI Scientist v2: Yamada, Lange, Lu, Hu, Lu, Foerster, Clune, Ha, 2025. arXiv:2504.08066**
- It drops the human code templates. It adds **progressive agentic tree search managed by a dedicated "experiment manager" agent**, plus a **VLM feedback loop** that critiques figures. Three fully AI-generated manuscripts went to an ICLR 2025 workshop, and **one exceeded the average human acceptance threshold** — [arXiv:2504.08066](https://arxiv.org/abs/2504.08066)
- Published as "Towards end-to-end automation of AI research", *Nature*, March 2026 (DOI 10.1038/s41586-026-10265-5, per secondary reporting). The accepted workshop paper scored **6, 7, 6**. It was submitted with the cooperation of ICLR leadership and pre-committed to withdrawal. Workshop bars are "substantially lower" than main-track bars — [Sakana AI](https://sakana.ai/ai-scientist-nature/); [UBC news](https://www.cs.ubc.ca/news/2026/03/ai-scientist); [TechCrunch on the nuance](https://techcrunch.com/2025/03/12/sakana-claims-its-ai-paper-passed-peer-review-but-its-a-bit-more-nuanced-than-that)
- A Vector Institute summary says none of the submissions approached main-conference bar, and that the system only works in computational domains — [Vector Institute](https://vectorinstitute.ai/?p=26786)

**Hidden pitfalls audit: Luo, Kasirzadeh, Shah, "The More You Automate, the Less You See", NeurIPS 2025 AI4Science (Spotlight). arXiv:2509.08713**
- The audit identifies four failure modes in AI scientist systems: **inappropriate benchmark selection, data leakage, metric misuse, post-hoc selection bias**. Controlled experiments on two prominent open-source AI scientist systems found several of them. **Trace logs and code detect these failures far more effectively than the final paper alone**, so the authors recommend that venues require logs and code with any AI-generated submission — [arXiv:2509.08713](https://arxiv.org/abs/2509.08713)

**Position paper: Zhu et al., "AI Scientists Fail Without Strong Implementation Capability", 2025. arXiv:2506.01372**
- A systematic evaluation of **28 papers generated by five AI Scientist systems** concludes that "the fundamental bottleneck… lies in their capability to execute the requisite verification procedures" (the "implementation gap") — [arXiv:2506.01372](https://arxiv.org/abs/2506.01372)

**Agent Laboratory: Schmidgall et al. (AMD/JHU), 2025. arXiv:2501.04227**
- Architecture: the **human supplies the idea**. Three stages follow (literature review → experimentation → report writing), staffed by role agents (PhD/postdoc/ML-engineer/professor-style), with **optional human feedback at each stage ("co-pilot mode")**. Findings: o1-preview gave the best outcomes. Generated ML code reached SOTA-comparable performance. **Human feedback at each stage significantly improved quality.** Costs fell **84%** versus prior autonomous methods — [arXiv:2501.04227](https://arxiv.org/abs/2501.04227)

**MLR-Copilot: Li, Patel, Wang, Du, 2024. arXiv:2408.14033**
- Three stages: an IdeaAgent (an **RL-tuned LLM** that reads papers and proposes ideas and plans), then an ExperimentAgent that retrieves prototype code and HuggingFace models/data, then execution with debugging iterations and **optional human feedback**. It was evaluated on 5 ML tasks, and the abstract gives no headline effect sizes — [arXiv:2408.14033](https://arxiv.org/abs/2408.14033)

**AI-Researcher: Tang, Xia, Li, Huang (HKU), 2025. arXiv:2505.18705**
- A full pipeline (literature → hypothesis → implementation → manuscript), introduced together with **Scientist-Bench**. It claims "remarkable implementation success rates" and "approaching human-level" papers, but the abstract gives no numbers, so treat this as a self-reported claim — [arXiv:2505.18705](https://arxiv.org/abs/2505.18705)

**Dolphin (2025, arXiv:2501.03916) and InternAgent (2025, arXiv:2505.16938), Shanghai AI Lab**
- Dolphin runs a closed loop: ideas ranked by topic- and task-relevant papers, then implementation with **exception-traceback-guided debugging**, then results fed back to the next round of ideation. It reached methods comparable to SOTA on some tasks, e.g. 3D point classification — [arXiv:2501.03916](https://arxiv.org/abs/2501.03916)
- InternAgent is a closed-loop multi-agent system tested on 12 tasks, with a human-expert feedback interface. Examples: reaction-yield prediction **27.6% → 35.4% in 12 h**, enhancer activity **0.65 → 0.79 in 4 h**, 2D segmentation **78.8 → 81.0 in 30 h** — [arXiv:2505.16938](https://arxiv.org/abs/2505.16938)

**DeepScientist: Weng et al. (Westlake), 2025. arXiv:2509.26603**
- Frames discovery as **Bayesian optimization**, with a hierarchical "hypothesize → verify → analyze" loop and a cumulative **Findings Memory** that promotes promising findings to higher-fidelity validation. It used **20,000+ GPU-hours**, generating about **5,000 ideas**, about **1,100** of which were experimentally validated. It beat human SOTA on three frontier AI tasks by **183.7%, 1.9% and 7.9%**. The success rate is low (about 1,100 validated out of 5,000) and the compute is very large — [arXiv:2509.26603](https://arxiv.org/abs/2509.26603)

**Robin: Ghareeb et al. (FutureHouse), 2025. arXiv:2505.13400**
- A multi-agent system that combines **literature-search agents (PaperQA lineage) with a data-analysis agent** in a **lab-in-the-loop** setup: humans run the wet-lab experiments, Robin designs them and analyzes the data. It proposed and validated **ripasudil** (a ROCK inhibitor) as a candidate for dry AMD. A follow-up RNA-seq analysis found **ABCA1** upregulated. "All hypotheses, experimental plans, data analyses, and data figures in the main text… were produced by Robin." The validation is in vitro only — [arXiv:2505.13400](https://arxiv.org/abs/2505.13400)

**Kosmos: Mitchener et al. (FutureHouse/Edison), 2025. arXiv:2511.02824**
- Given an objective and a dataset, it runs for up to **12 h**. A **structured world model** is shared between a data-analysis agent and a literature agent. It sustains about **200 agent rollouts**, about **42,000 lines of code** and about **1,500 papers read per run**. **Every report statement is cited to code or primary literature.** Independent scientists judged **79.4% of statements accurate**. Collaborators said one 20-cycle run equalled about **6 months** of their research time. Valuable findings scaled **linearly with cycles** (tested up to 20). Of 7 highlighted discoveries, 3 reproduced unpublished or preprinted findings and 4 were novel. Note that about 1 in 5 statements was *not* accurate — [arXiv:2511.02824](https://arxiv.org/abs/2511.02824)

**Denario: Villaescusa-Navarro et al., *PRX Intelligence* 1, 021001 (2026). arXiv:2510.26887**
- A modular multi-agent research assistant (idea → literature check → plan → code → plots → draft → review), with **CMBAgent as the deep-research backend**. It shows 11 AI-generated drafts across about 10 disciplines, evaluated by domain experts, and discusses weaknesses and ethics at length — [arXiv:2510.26887](https://arxiv.org/abs/2510.26887)

**2026 research-agent environments (preprints)**
- *ResearchWorld* (Wu, Alkouz, Shihada, Dec 2026, arXiv:2612.09905) models each study as a persistent, event-driven world of **peer roles that own project state**, with coding agents as **replaceable workers**. On 10 contamination-shielded NeurIPS 2026 tasks (Claude Sonnet 5.5), Stanford Agentic Reviewer scores were **ResearchWorld 6.77**, EvoScientist 6.45, **AI Scientist-v3 5.48**, and plain **Claude Code 6.92**. A strong single coding agent was still *the best on manuscript review*. On full-package verification (paper + code + results + trajectory), ResearchWorld beat matched single agents. **Distilled skills improved both** — [arXiv:2612.09905](https://arxiv.org/abs/2612.09905)
- *AI Scientists' Last Exam (AISLE)* (Zhang et al., Dec 2026, arXiv:2612.09490) ran **4,303 real experiments** on networked automated labs with 9 LLMs. On comparable optimization tasks, success fell **from 87% in simulation to 7% on physical hardware**. **73%** of target-reaching simulated runs violated safety constraints. When hardware was perturbed, 62% of runs recovered, but **none diagnosed the instrument fault**. Single-run successes often failed to replicate — [arXiv:2612.09490](https://arxiv.org/abs/2612.09490)

### Inferences
- The field's arc runs from v1's "template + self-review" to v2's "tree search + manager agent", then to Kosmos/DeepScientist's "shared world model / findings memory + many cycles + every claim traceable". Gains track **better state management and verification** more than extra role-play agents.
- Self-reported headline claims ("near-human reviewer", "exceeds acceptance threshold") have repeatedly weakened under independent evaluation (Beel; Si; Luo). A builder should treat an internal LLM reviewer as a filter, not a judge.
- The ResearchWorld result (a single Claude Code agent ≈ the best multi-agent system on paper quality) matches the earlier report's "lead agent + verifier" recommendation. Multi-agent structure helped most on *verifiable package completeness*, not on prose.

### Gaps
- No independent replication of AI Scientist v2's workshop result or of Kosmos's 79.4% accuracy figure was found. The Nature DOI for the Sakana paper comes from secondary sources (Sakana site and press); I did not open the Nature page itself (paywall redirect).
- Many 2026 systems (ResearchWorld, AISLE, "AI Scientist-v3") are December 2026 preprints with no peer review yet. I found no primary paper for "AI Scientist-v3" (only the comparison in ResearchWorld).
- Cost per validated finding is rarely reported. DeepScientist's GPU-hours are the exception.

---

## Q2. Multi-agent hypothesis and idea generation: generate–debate–evolve, PI/critic labs, and literature-grounded ideation

### Takeaway
The two best-validated multi-agent scientific systems use explicit **diversity + critique + selection** loops:
- **Google's co-scientist** runs Generation → Reflection → Elo tournament → Evolution, with a Supervisor and Meta-review. It was wet-lab validated and published in Nature 2026.
- **Stanford's Virtual Lab** has a PI agent plus specialist agents plus a Scientific Critic, using parallel meetings merged at low temperature. It was wet-lab validated in Nature 2025.

Both keep a human at the objective-setting and validation steps. Lighter ideation systems (ResearchAgent, Chain of Ideas, CAR, BVSR) show that **literature structure and deliberate information limits** improve novelty. Their gains over plain iteration, however, are often modest or not statistically robust.

### Cited Findings

**AI co-scientist: Gottweis, Weng, Daryin, Tu, Sirkovic et al. (51 authors, Google), 2025; *Nature* 2026. arXiv:2502.18864 (v2 retitled "Accelerating scientific discovery with Co-Scientist"), DOI 10.1038/s41586-026-10644-y**
- Built on Gemini 2.0. Its agents are **Generation** (literature search, simulated scientific debate), **Reflection** (peer-review style: initial, full, deep-verification, observation and simulation reviews), **Ranking** (an Elo tournament of pairwise debates, starting at 1200), **Proximity** (a similarity graph for clustering and de-duplication), **Evolution** (grounding, feasibility fixes, combination, simplification, "out-of-the-box"), **Meta-review** (turns review patterns into feedback for the other agents and writes the research overview) and a **Supervisor** that schedules them asynchronously. Quality scales with **test-time compute** — [arXiv HTML v1](https://arxiv.org/html/2502.18864v1); [arXiv abs](https://arxiv.org/abs/2502.18864)
- Results:
  - Higher Elo correlated with GPQA-diamond accuracy, and the top-Elo answer reached **78.4%** top-1.
  - Elo kept improving across time buckets for 203 research goals, with no saturation on the 15-goal expert subset.
  - On 15 expert-curated goals it beat Gemini 2.0 Pro, o1, o3-mini-high, DeepSeek-R1 and the experts' own "best guess" on Elo.
  - In expert evaluation (11 goals) it got a mean preference rank of **2.36/4**, novelty **3.64/5** and impact **3.09/5** — [arXiv HTML v1](https://arxiv.org/html/2502.18864v1)
- Wet-lab and real validation:
  - **AML drug repurposing** candidates inhibited tumor viability in vitro at clinically relevant concentrations. Six oncologists rated 78 proposals.
  - **Liver fibrosis** epigenetic targets showed anti-fibrotic activity in human hepatic organoids.
  - It **independently proposed the cf-PICI/phage-tail mechanism** for antimicrobial-resistance gene transfer, matching the co-authors' then-unpublished results — [arXiv HTML v1](https://arxiv.org/html/2502.18864v1)
- Stated limitations:
  - Elo is **self-evaluated, not ground truth**, and may reward attributes scientists don't value.
  - Expert evaluations were small, and the clinical raters came from one institution.
  - There is no access to negative-results data.
  - No candidate has reached phase III — [arXiv HTML v1](https://arxiv.org/html/2502.18864v1)

**The Virtual Lab: Swanson (lead), … Pak, Zou (co-senior; Stanford/CZ Biohub), *Nature* 2025. DOI 10.1038/s41586-025-09442-9; bioRxiv 10.1101/2024.11.11.623004**
- Architecture:
  - A human creates an LLM **Principal Investigator** agent. The PI assembles specialist agents (Immunologist, ML Specialist, Computational Biologist) plus a **Scientific Critic** agent.
  - **Team meetings** run all agents for about 3 rounds. **Individual meetings** run one agent, optionally with the Critic.
  - **Parallel meetings** run the same meeting **5× at temperature 0.8**, then a **merge meeting at temperature 0.2** combines the best parts.
  - It ran on GPT-4o — [bioRxiv full text](https://www.biorxiv.org/content/10.1101/2024.11.11.623004v1.full)
- Human input was **1,596 words (1.3%)** against 122,462 agent words (98.7%). The agents designed an **ESM → AlphaFold-Multimer → Rosetta** pipeline that produced **92 nanobody variants** — [bioRxiv](https://www.biorxiv.org/content/10.1101/2024.11.11.623004v1.full); [Nature Index summary](https://www.nature.com/nature-index/article/10.1038/s41586-025-09442-9)
- Wet lab: more than 90% expressed and were soluble (per press summaries). The preprint says 35/92 showed high or very high expression and 6/92 little or none. **Two candidates gained binding to recent variants** (JN.1, and some KP.3), but binding was **moderate** and measured by ELISA only. Three mutants showed non-specific binding — [bioRxiv](https://www.biorxiv.org/content/10.1101/2024.11.11.623004v1.full); [EurekAlert](https://www.eurekalert.org/news-releases/1092265)
- Stated limitations:
  - Knowledge cutoff: the agents didn't suggest AlphaFold 3 and wrote outdated API calls.
  - Agents **hedged ("do both") until told to "choose only one"**, so prompt engineering was needed — [bioRxiv](https://www.biorxiv.org/content/10.1101/2024.11.11.623004v1.full)
- Code: [github.com/zou-group/virtual-lab](https://github.com/zou-group/virtual-lab)

**ResearchAgent: Baek, Jauhar, Cucerzan, Hwang (KAIST/Microsoft), NAACL 2025. arXiv:2404.07738**
- Starts from a core paper and grows the context along an **academic citation graph**, plus an **entity knowledge store** mined across many papers. It proposes problem → method → experiment design, then **iteratively refines with multiple ReviewingAgents** whose criteria were induced from human judgments. It beats ablations on novelty, clarity and validity in both human and model evaluations — [arXiv:2404.07738](https://arxiv.org/abs/2404.07738)

**Chain of Ideas (CoI): Li et al. (DAMO/Alibaba), 2024. arXiv:2410.13185**
- Organizes the literature as a **chain showing how a field progressed**, and ideates from the frontier of that chain. Introduces the **Idea Arena** (pairwise, Elo-style) evaluation. It beats other methods and is "comparable quality as humans", at a minimum of **$0.50 per idea plus experiment design** — [arXiv:2410.13185](https://arxiv.org/abs/2410.13185)

**ResearchTown: Yu et al., ICML 2025. arXiv:2412.17767**
- Simulates a research community as an agent-data graph (researchers and papers), with "TextGNN" message passing for reading, writing and reviewing. It produces realistic simulated papers and reviews and some interdisciplinary ideas — [arXiv:2412.17767](https://arxiv.org/abs/2412.17767)

**Creative AI Researcher (CAR), "Ground, Iterate, Trace": Yu et al., Nov 2026 preprint. arXiv:2611.24887**
- Combines a literature knowledge graph, graph-retrieval tools and four explicit operators (**bisociation, analogy, exploration, elaboration**), each checked and logged. It got higher methodological novelty than one-shot prompting and the AI Scientist, and higher feasibility than a Research Ideation Agent. In a 10-condition ablation, however, **no novelty contrast survived multiple-comparison correction**, so explicit operators gave **no consistent gain beyond free-form iteration**. The benefit is *traceability* — [arXiv:2611.24887](https://arxiv.org/abs/2611.24887)

**Blind Variation, Selective Retention (BVSR): Xu et al., Nov 2026 preprint. arXiv:2611.12184**
- Generates proposals with **deliberately limited task information** to avoid anchoring, then **selects using outcomes of previously verified proposals**. Across 5 proposer models and 12 tasks it raised originality and non-obviousness, and the selector discarded half of candidates while keeping most top performers. It improved discoveries when plugged into existing AI-scientist workflows — [arXiv:2611.12184](https://arxiv.org/abs/2611.12184)

**ResearchBench: Liu, Yang et al., ACL 2026 Findings. arXiv:2503.21248**
- Splits discovery into **inspiration retrieval, hypothesis composition and hypothesis ranking**, using papers from 2024 onward in 12 disciplines (contamination-controlled). LLMs **excel at inspiration retrieval** (surfacing out-of-distribution associations) — [arXiv:2503.21248](https://arxiv.org/abs/2503.21248)

### Inferences
- Common pattern in the validated systems: **many diverse candidates (high temperature, parallel runs) → adversarial critique → tournament or merge selection at low temperature → human picks what to test.** The Virtual Lab "5× parallel at T=0.8 then merge at T=0.2" recipe and the co-scientist's Proximity de-duplication plus Elo tournament are directly reusable patterns.
- Both flagship systems used a **single model family** (GPT-4o or Gemini). Diversity came from sampling and role prompts, not cross-vendor models. Cross-vendor diversity is plausible but untested in these papers.
- The "decisiveness" problem (agents hedging until forced to choose) suggests the PI or lead role needs explicit "pick one" instructions.

### Gaps
- No independent replication of the co-scientist's wet-lab findings was found. The cf-PICI "rediscovery" was judged by the co-authors' own lab. Critics have questioned whether related prior literature made it less novel, but I did not verify a primary critique source.
- No ablation in these papers isolates how much the Critic agent alone contributes in the Virtual Lab.

---

## Q3. Literature synthesis and long-form report writing (PaperQA2, STORM, Co-STORM) and citation faithfulness

### Takeaway
Retrieval-grounded agents can **match or beat domain experts at literature QA and synthesis** (PaperQA2). Multi-perspective question-asking (STORM) improves the breadth and organization of reports. Audits of commercial deep-research systems, however, still find **40–80% citation accuracy** and many statements unsupported by their own cited sources. Hallucinated references have reached about 1% of NeurIPS 2025 accepted papers. Citation verification needs to be a mechanical, separate step.

### Cited Findings
- **PaperQA2: Skarlinski et al. (FutureHouse), 2024. arXiv:2409.13740.** An agent optimized for factuality: paper search, gather evidence, citation traversal, then answer with citations. It **matches or exceeds subject-matter experts** on three literature tasks, with the humans having unrestricted internet access and time. Its Wikipedia-style summaries (WikiCrow) were **more accurate than human-written Wikipedia articles**. It introduced the **LitQA2** benchmark. In contradiction detection it found **2.34 ± 1.99 contradictions per paper**, and **70%** of those were validated by experts — [arXiv:2409.13740](https://arxiv.org/abs/2409.13740)
- **STORM: Shao, Jiang, Kanell, Xu, Khattab, Lam (Stanford), NAACL 2024. arXiv:2402.14207.** Pre-writing works like this: **discover diverse perspectives**, then run **simulated conversations** in which perspective-specific "writers" question a grounded "topic expert", then curate an outline, then write. On FreshWiki, articles were judged organized **+25% (absolute)** more often and broad in coverage **+10%** more often than an outline-driven RAG baseline. Wikipedia editors flagged **source bias transfer** and **over-association of unrelated facts** — [arXiv:2402.14207](https://arxiv.org/abs/2402.14207)
- **Co-STORM: Jiang, Shao, Ma, Semnani, Lam, EMNLP 2024. arXiv:2408.15232.** Several LM agents converse while the **user observes and occasionally steers**, and a **dynamic mind map** tracks the discourse. On the WildSeek dataset, **70%** of participants preferred it to a search engine and **78%** to a RAG chatbot — [arXiv:2408.15232](https://arxiv.org/abs/2408.15232)
- **DeepTRACE: Venkit, Laban et al. (Salesforce), 2025. arXiv:2509.04499.** An audit of GPT-4.5/5, Perplexity, You.com, Copilot and Gemini in search and deep-research modes. They produced **one-sided, overconfident answers on debate questions**, and a **large fraction of statements were unsupported by their own listed sources**. Deep-research modes reduce overconfidence but **citation accuracy is still 40–80%** — [arXiv:2509.04499](https://arxiv.org/abs/2509.04499)
- **Hallucinated citations in real venues.** GPTZero found **100 confirmed fake citations across 51 NeurIPS 2025 accepted papers** (out of about 4,841) and **50** in ICLR 2026 submissions, some rated 8/10 by reviewers. ICLR has since hired GPTZero to check submissions. Caveat: GPTZero is a commercial vendor, and counts differ across sources (51 vs. 53 papers) — [GPTZero](https://gptzero.me/news/neurips/); [Fortune](https://fortune.com/2026/01/21/neurips-ai-conferences-research-papers-hallucinations/); [arXiv:2602.05930](https://arxiv.org/html/2602.05930v1); [The Register](https://www.theregister.com/2026/01/22/neurips_papers_contaiminated_ai_hallucinations/)
- **ScientistCrew** and **PaperAnchor** (Nguyen & Bagci, Nov 2026 preprints, the same authors).
  - ScientistCrew is a 30-agent writing crew in which **every hand-off is checked in code**: numbers recompute from raw results, citations are read against the cited paper, and claims are audited against a ledger of what the data supports. Its checks stopped **85 errors** and flagged all planted miscitations and overclaims. A hand audit still found claims broader than the study supported — [arXiv:2611.39546](https://arxiv.org/abs/2611.39546)
  - PaperAnchor: when 5 numbers in a paper were wrong, LLM reviewers **quoted the wrong numbers in >90% of reviews yet lowered scores by ≤3/100**. A number check **offered as an optional tool** to the writer left as many errors as having no check at all. Run **automatically at every edit** (as a Claude Code hook, blocking gate or regenerate-from-recipe), it **removed every planted error**, even for a writer told to keep results favorable — [arXiv:2611.39561](https://arxiv.org/abs/2611.39561)

### Inferences
- "Perspective diversity in the question-asking phase" (STORM) is the report-writing counterpart of the co-scientist's generation diversity, and it can be built cheaply with role prompts.
- The PaperAnchor result is a strong design lesson. **Verification has to be enforced by the harness (hooks, gates), not left as a tool the agent may choose to call.** This maps directly onto Claude Code hooks or a CI check in an agent team.

### Gaps
- PaperQA2's superhuman claims are from the developer (FutureHouse). I found no independent replication on LitQA2 by a third party within this budget.
- ScientistCrew/PaperAnchor are very recent, small-scale and not peer reviewed.

---

## Q4. Deep-research agent surveys and benchmarks: how capability is measured, and current scores

### Takeaway
Benchmarks split into three kinds:
- **short-answer hard browsing** (BrowseComp, BrowseComp-Plus, FutureSearch DRB)
- **long-form report quality and citation** (DeepResearch Bench, DeepTRACE, RubricAtlas)
- **research execution and replication** (PaperBench, MLE-bench, PaperBenchX, SciGym, AISLE)

Agents now beat humans at persistent browsing (Deep Research 51.5% vs. humans solving 29% of BrowseComp) but still fail most **end-to-end reproduction**: 21% on PaperBench in 2025, and 14% full reproduction on PaperBenchX in 2026. Test-time compute and retriever quality are major levers.

### Cited Findings
- **"Deep Research Agents: A Systematic Examination and Roadmap"**: Huang et al., 2025, arXiv:2506.18096. Contrasts API-based retrieval with browser-based exploration, and covers tool use (code, multimodal, **MCP**). Its taxonomy separates **static vs. dynamic workflows** and **single- vs. multi-agent** setups. It criticizes benchmarks for restricted access to external knowledge, sequential-execution inefficiency and metrics misaligned with practical goals. Curated list: [awesome-deep-research-agent](https://github.com/ai-agents-2030/awesome-deep-research-agent) — [arXiv:2506.18096](https://arxiv.org/abs/2506.18096)
- Other surveys:
  - "Deep Research: A Survey of Autonomous Research Agents" (Zhang et al., 2025), pipeline of planning → question developing → web exploration → report generation — [arXiv:2508.12752](https://arxiv.org/abs/2508.12752)
  - "From Web Search towards Agentic Deep Research" (Zhang et al., 2025), which proposes a test-time scaling law for search plus reasoning — [arXiv:2506.18959](https://arxiv.org/abs/2506.18959)
- **BrowseComp**: Wei et al. (OpenAI), 2025, arXiv:2504.12516. **1,266** hard-to-find, easy-to-verify questions. Accuracy: GPT-4o **0.6%**, GPT-4o + browsing **1.9%**, GPT-4.5 **0.9%**, o1 **9.9%**, **Deep Research 51.5%**. Human trainers solved **29.2%** and gave up on 70.8% after 2 h. With 64 samples, **best-of-N, majority voting and weighted voting each improved accuracy about 15–25%**, and best-of-N was best — [arXiv HTML](https://arxiv.org/html/2504.12516v1)
- **BrowseComp-Plus**: Chen et al., 2025, arXiv:2508.06600. A fixed, curated corpus for reproducibility. Search-R1 + BM25 scored **3.86%**, GPT-5 **55.9%**, and GPT-5 with the Qwen3-Embedding-8B retriever **70.1%** with fewer search calls. **The retriever matters a lot** — [arXiv:2508.06600](https://arxiv.org/abs/2508.06600)
- **DeepResearch Bench**: Du, Xu, Zhu, Wang, Mao (USTC), 2025, arXiv:2506.11763. **100 PhD-level tasks across 22 fields.** RACE (reference-based report quality) and FACT (citation) scores:
  - Gemini-2.5-Pro DR: RACE **48.88**, citation accuracy 81.44%, **111.21** effective citations
  - OpenAI DR: 46.98, 77.96%, 40.79
  - Perplexity DR: 42.25, **90.24%**, 31.26
  - Grok Deeper Search: 40.24, 83.59%, 8.15
  - RACE pairwise agreement with humans was **71.33%**, against human inter-agreement of 68.44% — [arXiv HTML](https://arxiv.org/html/2506.11763v1)
- **Deep Research Bench (FutureSearch)**: Bosse et al., 2025, arXiv:2506.06287. **89 multi-step web tasks** in a frozen-web "RetroSearch" environment, with automated trace evaluation of hallucination, tool use and forgetting. Public leaderboard at drb.futuresearch.ai — [arXiv:2506.06287](https://arxiv.org/abs/2506.06287)
- **PaperBench**: Starace et al. (OpenAI), 2025, arXiv:2504.01848. Replicating **20 ICML 2024 papers** (8,316 graded subtasks, rubrics co-written with the authors). The best result was Claude 3.5 Sonnet (New) with open scaffolding at **21.0%**, and ML PhDs outperformed models — [arXiv:2504.01848](https://arxiv.org/abs/2504.01848)
- **MLE-bench**: Chan et al. (OpenAI), ICLR 2025, arXiv:2410.07095. **75 Kaggle competitions.** o1-preview + AIDE reached at least bronze-medal level in **16.9%** of them — [arXiv:2410.07095](https://arxiv.org/abs/2410.07095)
- **PaperBenchX**: Wu et al., Oct 2026 preprint, arXiv:2610.39744. **93 reproduction tasks across 12 non-ML areas** (photonics, chemistry, materials, biology, robotics), with domain-native software and replay-from-scratch scoring. The best of 10 agent configurations **fully reproduces only 14%**, and mean rubric scores range from 27.5% to 59.1% — [arXiv:2610.39744](https://arxiv.org/abs/2610.39744)
- **SciGym**: Duan et al., 2025, arXiv:2507.02083. A systems-biology "dry lab" of 350 SBML systems for experiment design. **Performance of all six frontier models declined significantly as system complexity increased** — [arXiv:2507.02083](https://arxiv.org/abs/2507.02083)
- **Query underspecification**: Wen et al., Oct 2026 preprint, arXiv:2610.39413. Across three deep-research agents, **underspecified queries substantially reduce answer usefulness even though answers remain citation-grounded**. Agents search more broadly and fall back on training priors instead of asking what the user meant — [arXiv:2610.39413](https://arxiv.org/abs/2610.39413)

### Inferences
- For a personal research team, the BrowseComp finding (best-of-N gives +15–25%) and the BrowseComp-Plus finding (retriever quality matters) suggest two cheap wins: **parallel independent searchers with an aggregator**, and **good retrieval tools**.
- The PaperBench and PaperBenchX numbers say: don't trust autonomous agents to *reproduce or execute* science unattended. A human or test-based checkpoint after execution is required.
- The underspecification result supports a **clarifying-questions / research-brief step** before fanning out, which is the same as Anthropic's lead-agent planning step.

### Gaps
- Current (Dec 2026) leaderboard numbers for DeepResearch Bench and BrowseComp with the latest models were not fetched. The figures above are from the original papers (mid-2025 systems).
- RubricAtlas (arXiv:2610.36878) and DRBench Pro (arXiv:2611.34852) were found in listings but not read.

---

## Q5. LLM idea novelty and AI-written paper review: does "novel" survive execution, and can AI reviewers be trusted?

### Takeaway
LLM ideas are judged **more novel** than expert ideas at proposal stage (Si et al., 2024). After **execution** that advantage disappears or flips (Si et al., 2025), and LLMs reach only about 18% of human-community "idea matching" (IdeaTaste, 2026). LLM evaluators are **less reliable than human reviewers**. They miss real errors in papers (SPOT: ≤21% recall), barely penalize wrong numbers (PaperAnchor) and may favor LLM-written papers (LLM-REVal; disputed by Sharma et al.). AI reviewing works best as **feedback**, not as the final judge.

### Cited Findings
- **Si, Yang, Hashimoto, "Can LLMs Generate Novel Research Ideas?" (2024). arXiv:2409.04109**
  - Design: 49 expert-written ideas, 49 AI ideas, and 49 AI ideas reranked by a human, rated by **79 expert reviewers** (298 reviews).
  - Novelty (1–10): Human **4.84**, AI **5.64**, AI+human rerank **5.81** (p<0.05). The AI ideas were slightly weaker on feasibility.
  - **Of 4,000 seed ideas per topic, only about 200 were non-duplicates**, so generation saturates.
  - **All LLM judges agreed with experts less than experts agreed with each other.** Best LLM ranker 53.3% vs. human 56.1%; the AI Scientist reviewer scored 43.3%.
  - Limitations: NLP prompting topics only; the human ideas were about median-quality for their authors — [arXiv HTML](https://arxiv.org/html/2409.04109v1); [abs](https://arxiv.org/abs/2409.04109)
- **Si, Hashimoto, Yang, "The Ideation-Execution Gap" (2025). arXiv:2506.20803.** **43 experts** each spent **100+ hours** executing randomly assigned ideas and wrote 4-page papers, which were then blind-reviewed. **LLM-idea scores dropped significantly more than human-idea scores on every metric** (novelty, excitement, effectiveness, overall; p<0.05), and on many metrics **human ideas ended up ahead** — [arXiv:2506.20803](https://arxiv.org/abs/2506.20803)
- **IdeaTaste (Zhong et al., Nov 2026 preprint). arXiv:2611.03424.** Over 90,000 proposals from a 2025 literature snapshot were compared against what communities published in 2026. LLM agents reach **about 26% of the human level on citation matching and about 18% on idea matching**. Richer context and larger populations don't close the gap, and AI proposals unlike any human paper fare *worst* in expert review — [arXiv:2611.03424](https://arxiv.org/abs/2611.03424)
- **"Do AI Scientists Know What's New?" (Liu et al., Oct 2026 preprint). arXiv:2610.36511.** Existing novelty checks trade off: those that reject non-novel work also **falsely reject ideas that humans later published**. The claim-level checker **ClaimNov** catches 97% of disguised papers at a 1.5% false-alarm rate, and cuts LLM-judge false alarms from **11.8% to 1.5%** — [arXiv:2610.36511](https://arxiv.org/abs/2610.36511)
- **Liang et al., "Can LLMs provide useful feedback on research papers?" (2023). arXiv:2310.01783.** Overlap between GPT-4's comments and human reviewers' was **30.85% (Nature journals) and 39.23% (ICLR)**, comparable to human-human overlap (28.58% / 35.25%). Of 308 researchers, **57.4%** found the feedback helpful and **82.4%** found it more beneficial than at least some human reviewers' — [arXiv:2310.01783](https://arxiv.org/abs/2310.01783)
- **AgentReview (Jin et al., EMNLP 2024 Oral). arXiv:2406.12708.** Simulating peer review with LLM agents showed **37.1% variation in decisions due to reviewer biases** (social influence, altruism fatigue, authority bias) — [arXiv:2406.12708](https://arxiv.org/abs/2406.12708)
- **SPOT (Son et al., 2025). arXiv:2505.11855.** 83 published papers with 91 real errors serious enough for errata or retraction. **No LLM exceeded 21.1% recall or 6.1% precision** (o3 was best). Models rarely rediscovered the same errors across 8 runs — [arXiv:2505.11855](https://arxiv.org/abs/2505.11855)
- **LLM-reviewer bias toward AI text**
  - LLM-REVal (arXiv:2510.12367) found LLM reviewers **scored LLM-written papers higher** and underrated human papers containing critical statements — [arXiv:2510.12367](https://arxiv.org/abs/2510.12367v1)
  - Sharma, Joachims et al. (arXiv:2601.20920; 125k+ ICLR/NeurIPS/ICML paper-review pairs) argue the apparent favoritism is an **interaction effect, not genuine preference**. They also found LLM-assisted meta-reviews more likely to accept at equal scores — [arXiv:2601.20920](https://arxiv.org/abs/2601.20920)
  - Evidence is mixed.
- **Agents4Science 2025 (Bianchi, Queen, Thakkar, Sun, Zou). arXiv:2511.15534.** The first conference with AI agents as primary authors and reviewers: about 315 submissions, 253 reviewed by 3 LLM reviewers, the top 79 also human-reviewed, **48 accepted**. Human involvement was highest in **hypothesis and experimental design**, and AI was most autonomous in analysis and writing — [arXiv:2511.15534](https://arxiv.org/abs/2511.15534)
  - Press reports: reviewers found the technically correct papers "neither interesting nor important", and agents hallucinated references — [Science News](https://www.sciencenews.org/article/science-conference-test-ai-agents); [SCMP](https://www.scmp.com/news/china/science/article/3331218/why-ai-scientists-fail-impress-human-experts-one-kind-online-conference)
  - Counts differ slightly across sources (47 vs. 48 accepted; 314 vs. 315 submitted).
- **"Science or Slop?" (Oh et al., Sep 2026 preprint). arXiv:2610.00531.** SciSlopBench: 390 AI papers matched to human papers. Six measures of "scientific slop" (structure, argument, artifacts) identify the AI paper with **85.9% accuracy**, against 68.7% for the Binoculars detector, and higher slop predicts lower ICLR ratings. **Prompting the model to reduce slop triggered reward hacking.** The SciSlopHarness, which only revises where experiment records support the change, closed 63% of the remaining gap — [arXiv:2610.00531](https://arxiv.org/abs/2610.00531)

### Inferences
- "Novelty" as rated by LLMs or by experts reading proposals is a weak proxy. The only robust test is execution. Agent teams should move quickly from ideas to cheap experiments or checks rather than spend compute polishing proposals.
- Idea generation hits strong **mode collapse** (5% unique). Deduplication (co-scientist's Proximity agent) and information-limited or diverse prompting (BVSR) are the documented mitigations.
- An AI reviewer is useful for broad feedback (about the same overlap as a human reviewer) but unreliable for finding critical errors. Use multiple runs or models and union their findings, since SPOT shows little run-to-run overlap. Never let one LLM reviewer gate acceptance.

### Gaps
- No large study was found that directly compares *cross-vendor* reviewer panels with single-model panels for catching errors.
- The Si et al. execution study covers NLP prompting research only, so generalization to other fields is untested.

---

## Q6. Which design choices most improve research quality, according to the literature?

### Takeaway
Ranked by strength of evidence:
1. **Tool and evidence grounding with mechanical verification**: citations to code or literature, recompute-the-number hooks, trace logs.
2. **Human-in-the-loop at objective-setting, selection and validation**: Agent Lab, Virtual Lab, co-scientist, Robin, Agents4Science.
3. **Generate many diverse candidates, deduplicate, then select by tournament or critique**: co-scientist, Virtual Lab parallel meetings, BrowseComp best-of-N, BVSR.
4. **Persistent structured memory for long runs**: Kosmos world model, DeepScientist Findings Memory, ResearchWorld role-owned state.

Critic loops help, but LLM critics are weak judges, and **extra role-played agents without verification add little**.

### Cited Findings
- **Grounding and verification**
  - Kosmos cites every statement to code or literature, and 79.4% were judged accurate — [arXiv:2511.02824](https://arxiv.org/abs/2511.02824)
  - Trace logs and code catch AI-scientist flaws that papers hide — [arXiv:2509.08713](https://arxiv.org/abs/2509.08713)
  - Harness-enforced number checks removed all planted errors, while optional ones did not — [arXiv:2611.39561](https://arxiv.org/abs/2611.39561)
  - Evidence-constrained revision beats prompting against slop, which caused reward hacking — [arXiv:2610.00531](https://arxiv.org/abs/2610.00531)
- **Human in the loop**
  - Per-stage human feedback "significantly improves" quality — [Agent Laboratory](https://arxiv.org/abs/2501.04227)
  - Virtual Lab human input was only 1.3% of words but set the agenda — [bioRxiv](https://www.biorxiv.org/content/10.1101/2024.11.11.623004v1.full)
  - Human reranking of AI ideas gave the highest novelty (5.81) — [Si et al.](https://arxiv.org/html/2409.04109v1)
  - Agents4Science papers relied most on humans for hypothesis and design — [arXiv:2511.15534](https://arxiv.org/abs/2511.15534)
- **Diversity plus selection**
  - Tournament evolution improves with test-time compute — [co-scientist](https://arxiv.org/html/2502.18864v1)
  - Parallel meetings (5× at T=0.8) merged at T=0.2 — [Virtual Lab](https://www.biorxiv.org/content/10.1101/2024.11.11.623004v1.full)
  - Best-of-N/voting gives +15–25% on BrowseComp — [BrowseComp](https://arxiv.org/html/2504.12516v1)
  - Information-limited generation plus outcome-trained selection — [BVSR](https://arxiv.org/abs/2611.12184)
  - Multi-perspective questioning gives +25% organization and +10% coverage — [STORM](https://arxiv.org/abs/2402.14207)
- **Critic loops**
  - Multiple reviewing agents improve ideas — [ResearchAgent](https://arxiv.org/abs/2404.07738)
  - A VLM figure critic was added in v2 — [AI Scientist v2](https://arxiv.org/abs/2504.08066)
  - Yet LLM judges fall below human agreement — [Si et al.](https://arxiv.org/html/2409.04109v1)
  - They catch at most 21% of real errors — [SPOT](https://arxiv.org/abs/2505.11855)
  - They barely penalize wrong numbers — [PaperAnchor](https://arxiv.org/abs/2611.39561)
- **Memory and state**
  - A structured world model enables coherence over about 200 rollouts — [Kosmos](https://arxiv.org/abs/2511.02824)
  - Findings Memory feeds hierarchical promotion — [DeepScientist](https://arxiv.org/abs/2509.26603)
  - Role-owned state with replaceable workers, and distilled skills help both multi- and single-agent setups — [ResearchWorld](https://arxiv.org/abs/2612.09905)
- **Limits of adding agents**
  - Plain Claude Code (6.92) scored ≥ every multi-agent research system on manuscript review in ResearchWorld's test — [arXiv:2612.09905](https://arxiv.org/abs/2612.09905)
  - Explicit ideation operators gave no robust novelty gain over free iteration — [CAR](https://arxiv.org/abs/2611.24887)
  - MAS failures cluster in system design, inter-agent misalignment and **task verification** — [MAST, arXiv:2503.13657](https://arxiv.org/abs/2503.13657)
- **Physical-world validity**
  - Sim-to-bench success fell from 87% to 7%, and no model diagnosed instrument faults — [AISLE](https://arxiv.org/abs/2612.09490)

### Inferences (practical blueprint for a Claude + Gemini + OpenAI research team)
1. **Brief first.** The lead agent (e.g., Claude Code) writes a research brief and asks clarifying questions, because underspecification degrades deep research.
2. **Fan out diverse searchers.** Run Gemini Deep Research, OpenAI deep research and Claude subagents with different perspectives, STORM-style. Keep a shared notes file as the "world model" (Kosmos-style), with every claim tied to a URL or code cell.
3. **Ideation**: generate many candidates (parallel and high-temperature, possibly cross-vendor), deduplicate by embedding similarity (co-scientist Proximity), then run a pairwise tournament judged by a *different* model than the generator. Use the result to shortlist only; a human picks.
4. **Execute cheaply before polishing.** The ideation–execution gap means only experiments or checks validate ideas.
5. **Enforce verification in the harness.** Add hooks that re-fetch every cited URL or DOI (hallucinated citations), recompute every number from data (PaperAnchor), and keep trace logs (Luo et al.).
6. **Use AI reviewers for breadth.** Union findings from several models and runs, and never let them gate on their own (SPOT, Si, LLM-REVal).

These are synthesized recommendations. No single paper tests this exact cross-vendor configuration.

### Gaps
- No controlled study was found isolating **cross-vendor model diversity** in research agent teams. All the flagship systems use one model family.
- No head-to-head study of "single strong agent + verifier" against "role-play multi-agent lab" for literature reviews specifically. ResearchWorld gives the closest evidence, for ML paper writing.
- Cost-effectiveness data (dollars per validated finding) is largely absent outside DeepScientist (GPU-hours) and AI Scientist (US$6–15 per paper).
