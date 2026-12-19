# Foundational and Framework Papers on LLM Multi-Agent Systems: Annotated Literature Review

Scope note: These notes go deeper than the earlier report (`reports/Multi agent AI team approaches.md`) and its notes (`research_notes/Multi agent AI team approaches/architecture_patterns_and_evidence.md`). Those already cover MAST (arXiv 2503.13657), "Stop Overvaluing Multi-Agent Debate" (arXiv 2502.08788), Huang et al. on self-correction (arXiv 2310.01798), and the Google/MIT scaling study (arXiv 2512.08296). They are referenced here only where needed and not re-summarised.

Method: For every paper below I downloaded the arXiv PDF or HTML and read the abstract, method, and results/limitations sections directly. All numbers were copied from the paper's own tables. Venue facts come from the paper header, ACL Anthology, ICLR proceedings, or the publisher's page, as cited.

**Model-era flag legend:** ⚠️ OLD-MODEL = main results use GPT-3.5-turbo / GPT-4 (2023 era) or 7–13B Llama-2-era models. The *size* of the gains may not transfer to 2026 frontier models (Claude Opus 5.x, GPT-5.x, Gemini 3.x).

---

## Q1. Role-playing and simulation foundations: CAMEL and Generative Agents

### Takeaway
CAMEL (2023) showed that two LLM instances given a fixed user/assistant role split and an "inception prompt" can complete tasks with little human input. It also documented the failure modes that still affect agent chat today: role flipping, instruction echoing, flake replies, and infinite loops. Generative Agents (2023) contributed the most-reused *memory* design: a memory stream, retrieval scored by recency, importance and relevance, and reflection plus planning. Neither paper is evidence that multi-agent teams beat strong single agents on real work. Both evaluations compare against weak baselines on GPT-3.5.

### Cited Findings

**CAMEL: "Communicative Agents for 'Mind' Exploration of Large Language Model Society"**
- Citation: Guohao Li, Hasan Abed Al Kader Hammoud, Hani Itani, Dmitrii Khizbullin, Bernard Ghanem. arXiv 2303.17760 (v1 31 Mar 2023; v2 2 Nov 2023). The arXiv comments field says "Accepted at NeurIPS 2023; 77 pages". — [arXiv 2303.17760](https://arxiv.org/abs/2303.17760)
- Architecture:
  - Roles: an **AI user** gives instructions and an **AI assistant** returns solutions. A **task-specifier agent** first turns a vague human idea into a concrete task.
  - Protocol: strict alternating turns. Each user message is an "Instruction:"/"Input:" pair, and each assistant reply is a "Solution:".
  - Termination: the user emits a task-done token. Conversation length is capped because "the cost grows quadratically with the length of the conversation".
  - Memory: none beyond the chat history.

  Source: [arXiv PDF](https://arxiv.org/pdf/2303.17760)
- Failure modes found in their preliminary analysis: "role flipping, assistant repeating instructions, flake replies, and infinite loop of messages". The conclusion says autonomous cooperation is "challenging due to issues like conversation deviation, role flipping, and termination conditions". — [arXiv PDF](https://arxiv.org/pdf/2303.17760)
- Datasets generated: AI Society, Code, Math, Science, and a "Misalignment" dataset that simulates malicious uses. — [arXiv PDF](https://arxiv.org/pdf/2303.17760)
- Headline results (⚠️ OLD-MODEL: gpt-3.5-turbo agents, GPT-4 as judge):
  - Evaluation used 100 AI Society tasks and 100 Code tasks. A GPT-4 summary of each CAMEL conversation was compared with a **single-shot gpt-3.5-turbo** answer.
  - AI Society, human evaluation (453 responses): CAMEL wins **76.3%**, gpt-3.5 wins 10.4%, draw 13.3%.
  - AI Society, GPT-4 judge: CAMEL wins 73.0%, gpt-3.5 wins 23.0%, draw 4.0%.
  - Code, GPT-4 judge: CAMEL wins 76.0%, gpt-3.5 wins 24.0%.
  - Against zero-shot CoT (GPT-4 judge): CAMEL wins 68.0%, CoT wins 28.0%, draw 4.0%.

  Source: [arXiv PDF, Table 1 and Appendix S Table 8](https://arxiv.org/pdf/2303.17760)
- Data use: fine-tuning LLaMA-7B on the generated conversations ("CAMEL-7B") lifted HumanEval pass@1 from 10.5 (LLaMA-7B) to 14.0, and pass@100 from 36.5 to 57.9. gpt-3.5-turbo scored 69.4 pass@1. — [arXiv PDF, Table 3](https://arxiv.org/pdf/2303.17760)
- Limitations:
  - The baseline is a *single-shot* answer, not a compute-matched one (no self-consistency or best-of-N).
  - The judge (GPT-4) is a stronger model than the agents, and GPT-4 also wrote the summaries being judged.
  - The paper's main lasting contribution is synthetic data generation, not task performance.

  Source: my reading of the [arXiv PDF §5.1](https://arxiv.org/pdf/2303.17760)

**Generative Agents: "Interactive Simulacra of Human Behavior"**
- Citation: Joon Sung Park, Joseph C. O'Brien, Carrie J. Cai, Meredith Ringel Morris, Percy Liang, Michael S. Bernstein. arXiv 2304.03442 (v1 7 Apr 2023; v2 6 Aug 2023). The PDF header gives the venue as UIST '23, October 29–November 1, 2023, San Francisco. — [arXiv 2304.03442](https://arxiv.org/abs/2304.03442); [arXiv PDF](https://arxiv.org/pdf/2304.03442)
- Architecture:
  - 25 agents live in a Sims-like sandbox called "Smallville".
  - **Memory stream:** a natural-language log of observations.
  - **Retrieval** scores each memory as a weighted sum of *recency* (exponential decay, factor 0.995 per sandbox game hour), *importance* (an LLM-rated 1–10 score) and *relevance* (cosine similarity of embeddings to the current query). All three are min-max normalised to [0, 1] and weighted equally (all α = 1). The top-ranked memories that fit in the context window go into the prompt.
  - **Reflection** periodically turns memories into higher-level inferences.
  - **Planning** works top-down, from a day plan to hour and minute actions.
  - Backbone: ChatGPT (gpt-3.5-turbo).

  Source: [arXiv PDF §4](https://arxiv.org/pdf/2304.03442)
- Headline results (⚠️ OLD-MODEL: ChatGPT):
  - Believability was rated by human judges and converted to TrueSkill scores:

    | Condition | μ |
    |---|---|
    | Full architecture | **29.89** |
    | No reflection | 26.88 |
    | No reflection or planning | 25.64 |
    | Human crowdworkers role-playing the agents | 22.95 |
    | No memory, planning, or reflection | 21.21 |

  - The full architecture against the no-memory baseline gives Cohen's d = 8.16.
  - Kruskal-Wallis H(4) = 150.29, p < 0.001.

  Source: [arXiv PDF §6.5](https://arxiv.org/pdf/2304.03442)
- Emergent social outcomes over 2 simulated days:
  - Awareness of a mayoral candidacy spread from 1 agent (4%) to 8 (32%).
  - Awareness of a Valentine's party spread from 1 (4%) to 13 (52%).
  - Network density rose from 0.167 to 0.74.
  - 1.3% (n=6) of 453 agent responses about other agents were hallucinated.
  - 5 of 12 invited agents attended the party.

  Source: [arXiv PDF §7.1.2](https://arxiv.org/pdf/2304.03442)
- Limitations the authors report:
  - Retrieval gets harder as memory grows, and agents pick odd locations, e.g. a bar for lunch.
  - Agents "hallucinated embellishments" to their memories.
  - Instruction tuning made agents overly polite and cooperative.

  Source: [arXiv PDF §6.5.2, §7.2](https://arxiv.org/pdf/2304.03442)

### Inferences
- For a practitioner, CAMEL's durable lessons are *structural*. Fix who speaks when. Use explicit message formats and explicit termination criteria. Cap conversation length, because the cost of a running transcript grows quadratically. Those same failure modes reappear two years later in MAST's "step repetition", "conversation reset" and "unaware of termination conditions" categories (see existing notes).
- The Generative Agents memory scoring (recency × importance × relevance, plus periodic reflection) is the ancestor of most "agent memory" features. A file-based team gets the cheap equivalent from a curated NOTES/PROGRESS file that one agent summarises periodically ("reflection"), rather than from replaying whole transcripts.
- Neither paper should be cited as evidence that multi-agent *outperforms*. CAMEL beat a single-shot GPT-3.5 answer judged by GPT-4, and Generative Agents measured believability, not task success.

### Gaps
- I did not extract exact dataset sizes for each CAMEL dataset from the 77-page PDF.

---

## Q2. Conversation-programming frameworks: AutoGen (and its evolution), AgentVerse, Magentic-One

### Takeaway
AutoGen (2023) made "agents that converse" a programming model: an LLM assistant, a user-proxy that executes code or asks a human, and a group-chat manager. Its strongest results come from **pairing an LLM with an execution or verification agent**, not from many peers chatting. In its own MATH experiment, Du-style multi-agent debate scored *below* vanilla GPT-4. AgentVerse (2023) found that group discussion can *hurt* weaker models: GPT-3.5 agents were swayed by wrong peer feedback. Microsoft later replaced AutoGen with an orchestrator-plus-ledger design (Magentic-One, 2024) and then with the Microsoft Agent Framework. AutoGen went into maintenance mode in October 2025.

### Cited Findings

**AutoGen: "Enabling Next-Gen LLM Applications via Multi-Agent Conversation"**
- Citation: Qingyun Wu, Gagan Bansal, Jieyu Zhang, Yiran Wu, Beibin Li, Erkang Zhu, Li Jiang, Xiaoyun Zhang, Shaokun Zhang, Jiale Liu, Ahmed Hassan Awadallah, Ryen W. White, Doug Burger, Chi Wang. arXiv 2308.08155 (v1 16 Aug 2023; v2 3 Oct 2023). Published at COLM 2024. — [arXiv 2308.08155](https://arxiv.org/abs/2308.08155); [Microsoft Research publications page](https://microsoft.com/en-us/research/group/languauge-and-information-technologies/publications)
- Architecture:
  - "Conversable agents" exchange messages and auto-reply. The built-ins are **AssistantAgent** (LLM-backed) and **UserProxyAgent** (executes code, or asks a human).
  - "Conversation programming" defines control flow in natural language plus code.
  - **GroupChatManager** repeats three steps: select a speaker dynamically, collect that speaker's response, and broadcast it to all agents, who share one context.

  Source: [arXiv PDF §2, A5](https://arxiv.org/pdf/2308.08155)
- Headline results (⚠️ OLD-MODEL: GPT-4 and GPT-3.5-turbo):
  - **A1 Math, 120 MATH level-5 problems, GPT-4:**

    | System | Accuracy |
    |---|---|
    | AutoGen | **52.5%** |
    | ChatGPT+Code Interpreter | 48.33% |
    | ChatGPT+Plugin | 45.0% |
    | Vanilla GPT-4 | 30.0% |
    | Multi-Agent Debate (Liang et al.) | **26.67%** |
    | LangChain ReAct | 23.33% |

    On the full 5,000-problem MATH test set, AutoGen scored 69.48% against 55.18% for GPT-4. The authors did not run debate on the full set because it "underperformed vanilla GPT-4 on the smaller test set".
  - **A2 RAG (Natural Questions, GPT-3.5):** F1 25.88% / recall 66.65% with "interactive retrieval" (the agent says "UPDATE CONTEXT" to retrieve again). Without it: 15.12% / 58.56%. The DPR baseline: 22.79% / 62.59%.
  - **A3 ALFWorld (134 unseen tasks):** adding a third "grounding agent" that injects commonsense rules gave about **15%** average gain over the 2-agent system and helped it avoid error loops. Average success was 69% for 3 agents, 54% for 2 agents and 54% for ReAct.
  - **A4 OptiGuide coding** (Commander / Writer / Safeguard):
    - Core workflow code shrank from over 430 to 100 lines.
    - About 3× user time saved and 3–5× fewer user interactions, compared with ChatGPT+Code Interpreter.
    - The multi-agent design (a separate Safeguard agent) raised unsafe-code F1 by 8% with GPT-4 and 35% with GPT-3.5-turbo, compared with a single agent doing both jobs.

  Sources: [arXiv PDF Fig. 4, §A1–A4, App. D](https://arxiv.org/pdf/2308.08155)
- Limitations / risks: the authors flag safety risks of autonomous code execution and the need for human oversight. The paper is a framework paper with mixed, application-specific baselines (e.g., ReAct on text-davinci-003). — [arXiv PDF](https://arxiv.org/pdf/2308.08155)
- Evolution:
  - Microsoft announced the **Microsoft Agent Framework** on 1 Oct 2025 as the successor to AutoGen and Semantic Kernel. Both older projects moved to maintenance mode: no new features, but bug fixes and security patches continue.
  - Agent Framework reached 1.0 on 3 Apr 2026.
  - One migration blog claims AutoGen was archived in Nov 2026. I found no corroboration, so this is unverified.

  Sources: [Microsoft Foundry blog](https://devblogs.microsoft.com/foundry/introducing-microsoft-agent-framework-the-open-source-engine-for-agentic-ai-apps/); [VentureBeat](https://venturebeat.com/ai/microsoft-retires-autogen-and-debuts-agent-framework-to-unify-and-govern); [Visual Studio Magazine](https://visualstudiomagazine.com/articles/2026/04/06/microsoft-ships-production-ready-agent-framework-1-0-for-net-and-python.aspx); [beri.net (unverified archive claim)](https://www.beri.net/article/microsoft-agent-framework-vs-semantic-kernel-autogen-migration-2026)

**Magentic-One (AutoGen team's successor design)**
- Citation: Adam Fourney, Gagan Bansal, Hussein Mozannar, Cheng Tan, et al. (Microsoft Research AI Frontiers). arXiv 2411.04468 (7 Nov 2024). — [arXiv 2411.04468](https://arxiv.org/abs/2411.04468)
- Architecture:
  - A lead **Orchestrator** plans, tracks progress and re-plans. It directs a WebSurfer, a FileSurfer, a Coder and a ComputerTerminal.
  - Memory has two parts. A **Task Ledger** (facts, guesses, plan) is the outer loop. A **Progress Ledger** (current progress, next assignment) is the inner loop. If progress stalls, the Orchestrator updates the task ledger and re-plans.

  Source: [arXiv PDF §3](https://arxiv.org/pdf/2411.04468)
- Results: 38% on GAIA, 32.8% on WebArena and 27.7% on AssistantBench, described as "statistically competitive" with the state of the art at the time. — [arXiv PDF](https://arxiv.org/pdf/2411.04468)

**AgentVerse: "Facilitating Multi-Agent Collaboration and Exploring Emergent Behaviors"**
- Citation: Weize Chen, Yusheng Su, Jingwei Zuo, Cheng Yang, Chenfei Yuan, Chi-Min Chan, Heyang Yu, Yaxi Lu, Yi-Hsin Hung, Chen Qian, Yujia Qin, Xin Cong, Ruobing Xie, Zhiyuan Liu, Maosong Sun, Jie Zhou. arXiv 2308.10848 (v3 23 Oct 2023). Published at ICLR 2024. — [arXiv 2308.10848](https://arxiv.org/abs/2308.10848); [ICLR 2024 proceedings](https://proceedings.iclr.cc/paper_files/paper/2024/hash/578e65cdee35d00c708d4c64bce32971-Abstract-Conference.html)
- Architecture:
  - A four-stage loop: (1) **Expert Recruitment**, where a recruiter LLM generates the team composition; (2) **Collaborative Decision-Making**, using either a *horizontal* (democratic discussion) or *vertical* (solver plus reviewers, k refinements) structure; (3) **Action Execution**; (4) **Evaluation**.
  - Feedback from step 4 loops back and can re-recruit the team.

  Source: [arXiv PDF §2](https://arxiv.org/pdf/2308.10848)
- Headline results (⚠️ OLD-MODEL: GPT-3.5-Turbo and GPT-4):

  | Task | GPT-3.5 CoT | GPT-3.5 Solo | GPT-3.5 Group | GPT-4 CoT | GPT-4 Solo | GPT-4 Group |
  |---|---|---|---|---|---|---|
  | FED | 81.6 | 81.1 | 85.1 | 95.4 | 95.8 | 96.8 |
  | Commongen-Challenge | 76.6 | 93.6 | 92.3 | 95.9 | 99.0 | 99.1 |
  | MGSM | 80.4 | 82.4 | 80.8 | 95.2 | 96.0 | 95.2 |
  | Logic Grid Puzzles | – | – | – | 59.5 | 64.0 | 66.5 |
  | HumanEval pass@1 | 73.8 | 74.4 | 75.6 | 83.5 | 87.2 | 89.0 |

  Source: [arXiv PDF Tables 1–2](https://arxiv.org/pdf/2308.10848)
- Key negative finding: for GPT-3.5, the Group setup "underperforms the Solo setup in two of three tasks". About **10% of MGSM errors** came from an agent that started correct being "swayed by Agent B's incorrect feedback". This was "absent in GPT-4-based agents". The authors also say Group shows "no clear advantage over the Solo setup for both LLMs" on the Table 1 benchmarks. — [arXiv PDF §3.1](https://arxiv.org/pdf/2308.10848)
- Emergent behaviours (Minecraft, tool use): **volunteer** behaviour (helping peers), **conformity**, and **destructive** behaviour, which occasionally led to "undesired and detrimental outcomes". — [arXiv PDF §4](https://arxiv.org/pdf/2308.10848)

### Inferences
- Read AutoGen's best numbers as "LLM + executor/verifier agent" wins. The A1 MATH system is an assistant plus a code-executing user proxy, which is really tool use. The OptiGuide win comes from a *separate safety checker*. Neither shows that more peer agents chatting helps. This matches the later MAST finding that verification is the high-value intervention.
- AgentVerse's "swayed by wrong feedback" result anticipates the 2025 debate-failure literature (Q4). When peers are weaker or equal, discussion can lower accuracy. It needs either stronger models or a mechanism that resists persuasion, such as voting, tests, or an independent judge.
- Microsoft's own path went from free-form group chat (AutoGen 2023) to a central orchestrator with explicit ledgers (Magentic-One 2024). That is the same lead-agent plus written-state pattern recommended in the earlier report.

### Gaps
- I did not verify AG2 (the community fork of AutoGen) governance or status from a primary source.
- Magentic-One's base model (GPT-4o, plus o1 for some roles) is recalled from memory. My grep of the PDF did not confirm it, so treat it as unverified.

---

## Q3. Software-development "company" frameworks: MetaGPT, ChatDev and its follow-ups (Co-Learning, iAgents, MacNet, Puppeteer), plus AFlow

### Takeaway
MetaGPT's core idea has held up best: agents exchange **structured documents** (PRD → design → task list → code → tests) through a publish/subscribe pool, and the engineer gets **executable feedback**. ChatDev's chat-chain phases and "communicative dehallucination" mattered in its own ablations. But its two strongest components were *role assignment* and *testing*. The headline cross-framework comparisons all ran on GPT-3.5/GPT-4 with metrics designed by the authors. MetaGPT and ChatDev each "win" on their own metric. MacNet's "collaborative scaling law" comes with odd per-benchmark results: its chain variant scored 0.372 on HumanEval against 0.610 for plain CoT. A later paper from the same lab found that MacNet underperformed its own base model. The lab has since moved to **learned/evolving orchestration** (Puppeteer, NeurIPS 2025), and the MetaGPT authors to **automated workflow search** (AFlow, ICLR 2025 oral).

### Cited Findings

**MetaGPT: "Meta Programming for A Multi-Agent Collaborative Framework"**
- Citation: Sirui Hong, Mingchen Zhuge, Jiaqi Chen, Xiawu Zheng, Yuheng Cheng, Ceyao Zhang, Jinlin Wang, Zili Wang, Steven Ka Shing Yau, Zijuan Lin, Liyang Zhou, Chenyu Ran, Lingfeng Xiao, Chenglin Wu, Jürgen Schmidhuber. arXiv 2308.00352 (v1 1 Aug 2023 … v7 1 Nov 2024). Published at ICLR 2024 (the proceedings confirm it). I could not confirm "oral" status from an official source. — [arXiv 2308.00352](https://arxiv.org/abs/2308.00352); [ICLR 2024 proceedings](https://proceedings.iclr.cc/paper_files/paper/2024/hash/6507b115562bb0a305f1958ccc87355a-Abstract-Conference.html)
- Core idea: naive chaining of LLMs causes "cascading hallucinations". MetaGPT encodes **Standardized Operating Procedures (SOPs)** into prompt sequences in an assembly-line pattern.
- Roles and outputs:
  - Product Manager: a PRD with user stories, competitive analysis and a requirement pool.
  - Architect: file list, data structures, interface definitions and a sequence diagram.
  - Project Manager: a task list that assigns files to engineers.
  - Engineer: the code.
  - QA Engineer: unit tests.
- Protocol: agents publish structured documents to a **shared message pool** and **subscribe** to the messages relevant to their role. They communicate via documents rather than dialogue.
- Executable feedback: the engineer runs tests and debugs, with up to 3 retries.

  Source: [arXiv HTML v7](https://arxiv.org/html/2308.00352v7)
- Headline results (⚠️ OLD-MODEL: the paper says MetaGPT "collaborates with GPT-4"; Table 5 also compares GPT-3.5 and DeepSeek Coder 33B, and GPT-4 was best):
  - HumanEval Pass@1 **85.9%**; MBPP Pass@1 **87.7%**.
  - Executable feedback adds +4.2 points on HumanEval and +5.4 on MBPP.
  - SoftwareDev benchmark (Table 1):

    | Metric | ChatDev | MetaGPT w/o feedback | MetaGPT |
    |---|---|---|---|
    | Executability (1–4) | 2.25 | 3.67 | **3.75** |
    | Running time (s) | 762 | 503 | 541 |
    | Tokens | 19,292 | 24,613 | 31,255 |
    | Code lines | 77.5 | 194.6 | 251.4 |
    | Tokens per line | 248.9 | 126.5 | 124.3 |
    | Human revision cost | 2.5 | 2.25 | **0.83** |

  - Average executability on six tasks (Table 4): AutoGPT, LangChain and AgentVerse all scored 1.0, ChatDev 2.1, and MetaGPT 3.9.
  - The text cites 503 s for MetaGPT, but in the table 503 s is the w/o-feedback column. Full MetaGPT is 541 s.

  Source: [arXiv HTML v7](https://arxiv.org/html/2308.00352v7)
- Limitations the authors state:
  - No UI/front-end or multimodal agents.
  - Struggles with diverse, complex real-world requirements.
  - Users can't easily interrupt the run or set checkpoints.
  - Self-improvement modifies only role constraints, not the communication interfaces.

  Source: [arXiv HTML v7](https://arxiv.org/html/2308.00352v7)

**ChatDev: "Communicative Agents for Software Development"**
- Citation: Chen Qian, Wei Liu, Hongzhang Liu, Nuo Chen, Yufan Dang, Jiahao Li, Cheng Yang, Weize Chen, Yusheng Su, Xin Cong, Juyuan Xu, Dahai Li, Zhiyuan Liu, Maosong Sun. arXiv 2307.07924 (v1 16 Jul 2023; v5 5 Jun 2024). Published at ACL 2024. — [arXiv 2307.07924](https://arxiv.org/abs/2307.07924)
- Architecture:
  - A **chat chain** of phases: design → coding (code writing, code completion) → testing (static code review, dynamic system testing). The implementation has 5 subtasks across 3 phases.
  - Each subtask is a dialogue between an *instructor* and an *assistant*. Roles: CEO, CTO, programmer, reviewer, tester.
  - **Communicative dehallucination:** before answering, the assistant reverses roles and asks for specifics.
  - Memory: **short-term** memory covers the dialogue within a phase. **Long-term** memory passes *only the solutions* from earlier phases forward, not the full chat history.

  Source: [arXiv HTML v5](https://arxiv.org/html/2307.07924v5)
- Setup: the SRDD dataset of 1,200 software requirement prompts (5 areas × 40 subcategories × 30). Backbone "ChatGPT-3.5", temperature 0.2. Metrics are completeness, executability, consistency (embedding similarity between requirement and code), and quality (their product). — [arXiv HTML v5](https://arxiv.org/html/2307.07924v5)
- Headline results (⚠️ OLD-MODEL: GPT-3.5):

  | Method | Completeness | Executability | Consistency | Quality | Time (s) | Tokens |
  |---|---|---|---|---|---|---|
  | GPT-Engineer | 0.5022 | 0.3583 | 0.7887 | 0.1419 | 15.6 | 7,182 |
  | MetaGPT | 0.4834 | 0.4145 | 0.7601 | 0.1523 | 154.0 | 29,279 |
  | ChatDev | 0.5600 | **0.8800** | 0.8021 | **0.3953** | 148.2 | 22,949 |

  - Pairwise wins: ChatDev beat MetaGPT 57.08% (GPT-4 judge) and 88.00% (human).
  - Ablations (Quality): coding phase only 0.2512; full chain 0.3953; **without role assignment 0.2212** (executability fell from 0.88 to 0.58); without dehallucination 0.3094.

  Source: [arXiv HTML v5 Tables 1–4](https://arxiv.org/html/2307.07924v5)
- Limitations the authors state:
  - Agents' abilities "may be overestimated". They write simple logic with low information density.
  - Better suited to prototypes than complex real-world applications.
  - The metrics don't measure functionality, robustness or safety.
  - Multiple agents cost more tokens and time.

  Source: [arXiv HTML v5](https://arxiv.org/html/2307.07924v5)

**Experiential Co-Learning of Software-Developing Agents (ChatDev follow-up)**
- Citation: Chen Qian, Yufan Dang, Jiahao Li, Wei Liu, Zihao Xie, Yifei Wang, Weize Chen, Cheng Yang, Xin Cong, Xiaoyin Che, Zhiyuan Liu, Maosong Sun. arXiv 2312.17025. Published at ACL 2024 (aclanthology 2024.acl-long.305). — [arXiv 2312.17025](https://arxiv.org/abs/2312.17025); [ACL Anthology](https://aclanthology.org/2024.acl-long.305/)
- Idea: instructor and assistant agents mine "shortcut-oriented experiences" from past trajectories and reuse them on new tasks. This is cross-task memory. — [arXiv PDF](https://arxiv.org/pdf/2312.17025)
- Results (⚠️ OLD-MODEL: GPT-3.5-Turbo): Quality 0.7304 against 0.4267 for ChatDev and 0.1439 for MetaGPT. Executability 0.9650; time 122.8 s against 148.2 s for ChatDev. — [arXiv PDF Table 1](https://arxiv.org/pdf/2312.17025)

**iAgents: "Autonomous Agents for Collaborative Task under Information Asymmetry"**
- Citation: Wei Liu, Chenxi Wang, Yifei Wang, Zihao Xie, Rennai Qiu, Yufan Dang, Zhuoyun Du, Weize Chen, Cheng Yang, Chen Qian. arXiv 2406.14928. Published at NeurIPS 2024. — [arXiv 2406.14928](https://arxiv.org/abs/2406.14928)
- Idea: each agent can see only *its own human's* information. Agents mirror a human social network and exchange information proactively. **InfoNav** steers the communication, a **mixed memory** stores the information, and the paper introduces the InformativeBench benchmark.
- Scale: 140 individuals and 588 relationships, over 30 turns, retrieval from about 70,000 messages, done within 3 minutes.

  Source: [arXiv PDF](https://arxiv.org/pdf/2406.14928)
- Results (backends gpt-4-0125-preview, gpt-3.5-turbo-16k, gemini-1.0-pro, Claude Sonnet): the best backends averaged **50.48%** on InformativeBench, and the hardest task reached only 22.8%. Without InfoNav, accuracy did not exceed 10%. The authors also discuss a privacy/collaboration trade-off at three privacy levels. — [arXiv PDF §5–7](https://arxiv.org/pdf/2406.14928)

**MacNet: "Scaling Large-Language-Model-based Multi-Agent Collaboration"**
- Citation: Chen Qian, Zihao Xie, Yifei Wang, Wei Liu, Kunlun Zhu, Hanchen Xia, Yufan Dang, Zhuoyun Du, Weize Chen, Cheng Yang, Zhiyuan Liu, Maosong Sun. arXiv 2406.07155. Published at ICLR 2025. — [arXiv 2406.07155](https://arxiv.org/abs/2406.07155)
- Architecture:
  - Agents sit on a DAG: chain, star, tree, mesh, layered (MLP-like) or random topologies.
  - Edges are "instructors" and nodes are "assistants". An artifact flows along the edges and is refined at each node.
  - Memory control passes only artifacts, not full dialogue, to prevent context explosion.
  - Each interaction is limited to 3 exchange rounds.

  Source: [arXiv PDF §2–3](https://arxiv.org/pdf/2406.07155)
- Results (⚠️ OLD-MODEL: GPT-3.5 for all interactive reasoning; default topology of about 4 nodes):

  | Method | MMLU | HumanEval | SRDD | CommonGen | Avg |
  |---|---|---|---|---|---|
  | CoT (single agent) | 0.3544 | **0.6098** | 0.7222 | 0.6165 | 0.5757 |
  | AgentVerse | 0.2977 | 0.7256 | 0.7587 | 0.5399 | 0.5805 |
  | MacNet-Chain | 0.6632 | **0.3720** | 0.8056 | 0.5903 | 0.6078 |
  | MacNet-Mesh | 0.6825 | 0.5122 | 0.7792 | 0.5525 | 0.6316 |
  | MacNet-Random | 0.6877 | 0.5244 | 0.8054 | 0.5912 | **0.6522** |

  - Irregular (random) topologies beat regular ones and used about 51.92% less time than mesh.
  - "Divergent" topologies (more children than parents) beat convergent ones. Aggregating many artifacts at one node is hard.
  - Collaborative scaling law: performance grows logistically as agents scale from 1 to over 1,000 (2⁶ nodes in a mesh) and saturates. The authors suggest about 2⁴ nodes is a reasonable choice.
  - Majority voting at an equal number of LLM calls improved only about 0.9% and plateaued around 8 agents. AgentVerse hit "context explosion" beyond about 30 agents.

  Source: [arXiv PDF Table 1, §3.2–3.3](https://arxiv.org/pdf/2406.07155)

**Puppeteer: "Multi-Agent Collaboration via Evolving Orchestration"**
- Citation: Yufan Dang, Chen Qian, Xueheng Luo, Jingru Fan, Zihao Xie, Ruijie Shi, Weize Chen, Cheng Yang, Xiaoyin Che, Ye Tian, Xuantang Xiong, Lei Han, Zhiyuan Liu, Maosong Sun. arXiv 2505.19591 (v2 21 Oct 2025). Published at NeurIPS 2025. — [arXiv 2505.19591](https://arxiv.org/abs/2505.19591)
- Idea: a centralised orchestrator (the "puppeteer"), **trained with RL**, chooses which agent acts at each step. The reward combines solution quality with a token/FLOP cost penalty. Over training it prunes agents that are unhelpful or costly. The gains "consistently stem from the emergence of more compact, cyclic reasoning structures". — [arXiv PDF](https://arxiv.org/pdf/2505.19591)
- Results (newer models: Llama-3.1-405B, GPT-4-Turbo, GPT-4o-mini, Gemini-1.5, Claude-3, Qwen-2.5; the "Titan" set of larger models):
  - Puppeteer (heterogeneous models) improved from 0.6893 to **0.7731** average after evolution.
  - Under the same re-evaluation, **MacNet on Llama-3.1-405B averaged 0.5187, below plain Llama-3.1-405B at 0.5781**. EvoAgent scored 0.4994 and AFlow 0.6899.
  - Heterogeneous-model Puppeteer beat the single-model "Mono" version: 0.7731 against 0.7453.

  Source: [arXiv PDF Table 1](https://arxiv.org/pdf/2505.19591)

**AFlow: "Automating Agentic Workflow Generation"** (MetaGPT authors' follow-up)
- Citation: Jiayi Zhang, Jinyu Xiang, Zhaoyang Yu, Fengwei Teng, Xionghui Chen, Jiaqi Chen, Mingchen Zhuge, Xin Cheng, Sirui Hong, Jinlin Wang, Bingnan Zheng, Bang Liu, Yuyu Luo, Chenglin Wu. arXiv 2410.10762. ICLR 2025 oral. Five of its authors (Hong, Zhuge, J. Chen, J. Wang, C. Wu) are MetaGPT authors. — [arXiv 2410.10762](https://arxiv.org/abs/2410.10762); [ICLR 2025 oral page](https://iclr.cc/virtual/2025/oral/31731)
- Idea: workflows are written as code graphs of LLM-calling nodes and searched with Monte Carlo Tree Search. It reports a 5.7% average gain over state-of-the-art baselines on six benchmarks, and lets smaller models beat GPT-4o on some tasks at 4.55% of the dollar cost. — [arXiv 2410.10762](https://arxiv.org/abs/2410.10762)

### Inferences
- **MetaGPT and ChatDev each win on their own metric.**
  - On MetaGPT's SoftwareDev benchmark: MetaGPT executability 3.75/4, ChatDev 2.25.
  - On ChatDev's SRDD benchmark: ChatDev executability 0.88, MetaGPT 0.41.
  - Treat any cross-framework headline from 2023–24 as weak evidence. These were author-designed benchmarks and metrics, run on GPT-3.5 or GPT-4.
- The *components* that survive ablation are the ones a practitioner should copy:
  - Structured hand-off documents (MetaGPT's PRD, design and task list).
  - Executable test feedback (+4 to +5 points for MetaGPT; the testing phase was ChatDev's biggest executability gain).
  - Clear role or task scoping (removing roles cut ChatDev executability from 0.88 to 0.58).
  - Passing *artifacts, not transcripts*, between phases (ChatDev long-term memory, MacNet memory control).
- MacNet's scaling-law claim should not be read as "add more agents". In its own table, the default chain variant more than halved HumanEval relative to single-agent CoT. Under Puppeteer's re-evaluation it underperformed its own base model. The more robust lesson is the cost structure: dense topologies blow up context and time, and aggregation nodes are where quality is lost.
- The research frontier from these same labs has moved from hand-designed org charts to *searched or learned orchestration* (AFlow's MCTS, Puppeteer's RL, Google's MASS). Their common finding is that **compact** structures with a few useful agents beat large, fixed teams.

### Gaps
- I did not find a independent replication of MetaGPT's SoftwareDev or ChatDev's SRDD results on 2025–26 frontier models.
- I did not verify current GitHub star counts, product status (MetaGPT's MGX/"Atoms", ChatDev 2.0) or Semantic Scholar citation counts from primary sources, so these are omitted.

---

## Q4. Multi-agent debate: Du et al. 2023, Liang et al. (MAD) 2023, and how they held up

### Takeaway
The original debate papers reported large gains on ChatGPT-era models: Du et al. +14.8 points on arithmetic, and Liang et al. GPT-3.5 + MAD beat GPT-4 on a commonsense translation set. Both papers also flagged the later-confirmed weaknesses. Debates converge confidently to *wrong* answers. Long debates exceed what the model can effectively use. Judges favour their own model family. Re-evaluations in 2024–2025 show that **majority voting or self-consistency at equal compute recovers most or all of debate's gain**. Debate can actively *reduce* accuracy through conformity. The one reliable positive lever is **model heterogeneity**.

### Cited Findings

**Du et al., "Improving Factuality and Reasoning in Language Models through Multiagent Debate"**
- Citation: Yilun Du, Shuang Li, Antonio Torralba, Joshua B. Tenenbaum, Igor Mordatch (MIT CSAIL, Google Brain). arXiv 2305.14325 (May 2023). Published at ICML 2024 (Forty-first ICML, as cited by later papers; the OpenReview PDF exists). — [arXiv 2305.14325](https://arxiv.org/abs/2305.14325); [OpenReview PDF](https://openreview.net/pdf/2ed2ef4f9601711b8b1ae286265921128fb79584.pdf)
- Protocol: several instances of the *same* model each answer. Each then sees the others' answers and updates over several rounds until they converge. There is no judge; this is fully connected peer exchange. The main experiments use 3 agents × 2 rounds "due to computational expense". — [arXiv PDF §2–3](https://arxiv.org/pdf/2305.14325)
- Headline results (⚠️ OLD-MODEL: "chatGPT-based language model", i.e. gpt-3.5-turbo):

  | Method | Arithmetic | GSM8K | Chess (ΔPS) |
  |---|---|---|---|
  | Single agent | 67.0 ± 4.7 | 77.0 ± 4.2 | 91.4 |
  | Reflection | 72.1 | 75.0 | 102.1 |
  | Multi-agent majority vote | 69.0 | 81.0 | 102.2 |
  | **Multi-agent debate** | **81.8 ± 2.3** | **85.0 ± 3.5** | **122.9** |

  | Method | Biographies | MMLU | Chess move validity |
  |---|---|---|---|
  | Single agent | 66.0 | 63.9 | 29.3 |
  | Debate | 73.8 | 71.1 | 45.2 |

  - Heterogeneous models: on 20 GSM8K problems, ChatGPT alone solved 14, Bard alone 11, and a ChatGPT+Bard debate 17.

  Source: [arXiv PDF Tables 1–2, Fig. 11](https://arxiv.org/pdf/2305.14325)
- Limitations the authors state:
  - Debate is more computationally expensive.
  - In longer debates, models "only focused on the most recent generations".
  - Debates "converged into single final answers" that were "not necessarily correct", and models "confidently affirm" them.

  Source: [arXiv PDF §5](https://arxiv.org/pdf/2305.14325)

**Liang et al., "Encouraging Divergent Thinking in Large Language Models through Multi-Agent Debate" (MAD)**
- Citation: Tian Liang, Zhiwei He, Wenxiang Jiao, Xing Wang, Yan Wang, Rui Wang, Yujiu Yang, Shuming Shi, Zhaopeng Tu (Tsinghua, SJTU, Tencent AI Lab). arXiv 2305.19118. Published at EMNLP 2024 main conference, pp. 17889–17904. — [arXiv 2305.19118](https://arxiv.org/abs/2305.19118); [ACL Anthology](https://aclanthology.org/2024.emnlp-main.992)
- Core idea: self-reflection suffers from **Degeneration-of-Thought (DoT)**: once confident, a model can't generate novel thoughts even when it is wrong. MAD uses an affirmative and a negative debater arguing "tit for tat", plus a **judge** that can stop the debate early (an "adaptive break") or extract the final answer. — [arXiv PDF](https://arxiv.org/pdf/2305.19118)
- Results (⚠️ OLD-MODEL: GPT-3.5-Turbo-0301, GPT-4-0314, Vicuna-7B/13B):
  - **Counter-Intuitive Arithmetic Reasoning (200 questions):**

    | Method | Accuracy |
    |---|---|
    | GPT-3.5 | 26.0% |
    | + CoT | 28.0% |
    | + Self-Consistency | 29.5% |
    | + Self-Reflect | 27.5% |
    | **+ MAD** | **37.0%** |
    | GPT-4 alone | 51.0% |

  - **Common MT (commonsense translation), Lexical subset:** GPT-3.5 + MAD reached COMET 82.0, BLEURT 70.9 and human 3.78, matching or beating GPT-4 (82.0 / 70.1 / 3.41).
  - DoT mitigation: bias 29.0 → 24.8; diversity 19.3 → 49.7.

  Source: [arXiv PDF Tables 1, 3, 4](https://arxiv.org/pdf/2305.19118)
- Findings on debate settings: an adaptive break and only a "modest level" of tit-for-tat are needed. "LLMs might not be a fair judge if different LLMs are used for agents": the judge prefers the side that shares its backbone. — [arXiv PDF abstract and §4](https://arxiv.org/pdf/2305.19118)

**Re-evaluations (2024–2025)**
- **AutoGen (2023):** on 120 MATH level-5 problems with GPT-4, Liang-style MAD scored 26.67%, *below vanilla GPT-4* at 30.0%. — [AutoGen arXiv PDF Fig. 4a](https://arxiv.org/pdf/2308.08155)
- **Wang et al. (ACL 2024), "Rethinking the Bounds of LLM Reasoning: Are Multi-Agent Discussions the Key?"** (arXiv 2402.18272): "a single-agent LLM with strong prompts can achieve almost the same performance as the best existing discussion approach on a wide range of reasoning tasks and backbone LLMs". Multi-agent discussion wins "only when there is no demonstration in the prompt". Common failure modes are judge mistakes and wrong answers spreading between agents. — [arXiv 2402.18272](https://arxiv.org/abs/2402.18272); [ACL Anthology](https://aclanthology.org/2024.acl-long.331)
- **Li et al. (TMLR 10/2024), "More Agents Is All You Need"** (arXiv 2402.05120): plain sampling-and-voting ("Agent Forest") makes performance scale with the number of agents. With an ensemble of 15–20, Llama2-13B matched Llama2-70B and GPT-3.5-Turbo approached GPT-4 on GSM8K. The method is orthogonal to fancier frameworks, and the gain grows with task difficulty. — [arXiv 2402.05120](https://arxiv.org/abs/2402.05120)
- **Choi, Zhu, Li (NeurIPS 2025), "Debate or Vote: Which Yields Better Decisions in Multi-Agent LLMs?"** (arXiv 2508.17536):
  - Across 7 benchmarks with 5 agents, **"Majority Voting alone accounts for most of the performance gains typically attributed to MAD"**.
  - With Qwen2.5-7B, averages were: single agent 0.7205; best MAD variant (decentralised, T=2) 0.7377; **majority vote 0.7691**.
  - Centralised MAD (T=2) fell to 0.6551, *below the single agent*.
  - With Llama3.1-8B: majority vote 0.7242 against 0.6990 for the best MAD variant.
  - Theory: debate induces a martingale over beliefs, so "debate alone does not improve expected correctness".

  Sources: [arXiv 2508.17536](https://arxiv.org/abs/2508.17536); [NeurIPS 2025 poster](https://neurips.cc/virtual/2025/poster/116557)
- **Wynn, Satija, Hadfield (2025), "Talk Isn't Always Cheap: Understanding Failure Modes in Multi-Agent Debate"** (arXiv 2509.05396): with mixed GPT-4o-mini, Llama-3.1-8B and Mistral-7B groups, "debate can lead to a decrease in accuracy over time — even in settings where stronger … models outnumber their weaker counterparts". Models "frequently shift from correct to incorrect answers in response to peer reasoning, favoring agreement over challenging flawed reasoning", linked to sycophancy and conformity. — [arXiv 2509.05396](https://arxiv.org/abs/2509.05396)
- **Zhou et al. (Google/Cambridge, 2025), MASS** (arXiv 2502.02533): on Gemini 1.5 Pro, prompt-optimising one agent gave better accuracy-per-token on MATH than scaling agents via self-consistency, reflection or debate. "Influential topologies only represent a small fraction of the full search space". In their optimisation trace, "aggregating with more parallel agents actually outweighs the multi-agent debate". Key findings were validated on Claude 3.5 Sonnet and Mistral Nemo. — [arXiv 2502.02533](https://arxiv.org/abs/2502.02533)

### Inferences
- In the original Du et al. table, debate (81.8) clearly beat majority vote (69.0) on arithmetic with ChatGPT. Later, better-controlled studies on newer open models (Choi et al. 2025) find the opposite: voting ≥ debate. The likely reconciliation is that debate's advantage shrinks or reverses as baselines get stronger and compute is matched. This is consistent with the "capability ceiling" in the Google/MIT scaling study already in the existing notes.
- Every debate paper, old and new, agrees on two things. (1) **Homogeneous agents tend to converge, often wrongly.** (2) **Different models or information sources add real signal**: ChatGPT+Bard 17/20 against 14/20 alone in Du; heterogeneous Puppeteer beat Mono; Zhang et al. 2025 found the same in the existing notes. For a Claude + Gemini + GPT team, use the other vendors as *independent voters or reviewers whose outputs are aggregated or checked mechanically*, not as conversational debaters who can be talked out of a correct answer.
- Liang's "judge prefers its own backbone" result is a direct caution for LLM-as-judge setups: don't let the same model family write *and* judge.

### Gaps
- I found no 2025–26 debate study run specifically on the newest frontier reasoning models (Claude Opus 5.x, GPT-5.x, Gemini 3.x). Whether debate helps or hurts at that level is unmeasured in what I read.

---

## Q5. Surveys and taxonomies (2024–2026)

### Takeaway
The surveys converge on a small set of axes:
- **Who** the agents are (profiles or roles: pre-defined, model-generated, or data-derived).
- **How** they interact (cooperative, debate or competitive; Tran adds coopetition).
- **Structure** (layered, centralised, decentralised, shared message pool).
- **What** they exchange and remember (content, memory, self-evolution).

The 2025–2026 surveys shift attention to *communication protocols*, *failure attribution* and *self-evolution*. A 2026 multivocal review of multi-agent code generation shows the evidence base is still dominated by GPT-3.5/GPT-4 experiments and HumanEval.

### Cited Findings
- **Guo et al. (2024), "Large Language Model based Multi-Agents: A Survey of Progress and Challenges"**
  - Authors: Taicheng Guo, Xiuying Chen, Yaqi Wang, Ruidi Chang, Shichao Pei, Nitesh V. Chawla, Olaf Wiest, Xiangliang Zhang (Notre Dame, KAUST, et al.). arXiv 2402.01680. The venue is widely cited as IJCAI 2024 survey track, but I did not confirm it from the PDF header.
  - Taxonomy:
    - Agent-environment interface: sandbox, physical, none.
    - Agent profiling: pre-defined, model-generated, data-derived.
    - Communication paradigms: cooperative, debate, competitive.
    - Communication structures: layered, decentralized, centralized, shared message pool (credited to MetaGPT).
    - Communication content.
    - Capability acquisition: feedback from environment, agent interaction, human, or none; adjustment via memory, self-evolution, or dynamic agent generation.
  - Two application families: problem solving and world simulation.
  - It already flags "agents orchestration" as a pivotal open challenge as systems scale.

  Source: [arXiv 2402.01680](https://arxiv.org/abs/2402.01680)
- **Tran et al. (2025), "Multi-Agent Collaboration Mechanisms: A Survey of LLMs"**
  - Authors: Khanh-Tung Tran, Dung Dao, Minh-Duong Nguyen, Quoc-Viet Pham, Barry O'Sullivan, Hoang D. Nguyen (University College Cork, Pusan National University, Trinity College Dublin). arXiv 2501.06322.
  - Its framework describes collaboration "channels" by:
    - **actors**;
    - **types**: cooperation, competition, coopetition;
    - **structures**: peer-to-peer, centralized, distributed;
    - **strategies**: role-based, rule-based, model-based;
    - **coordination protocols**.
  - Applications include 5G/6G, Industry 5.0, QA, and social or cultural settings.

  Source: [arXiv 2501.06322](https://arxiv.org/abs/2501.06322)
- **Yan et al. (2025; v3 26 May 2026), "Beyond Self-Talk: A Communication-Centric Survey of LLM-Based Multi-Agent Systems"** (arXiv 2502.14321, Beihang et al.)
  - It argues that earlier surveys organise by domain or architecture and overlook communication.
  - It splits *system-level* communication (architecture, goals, protocols) from *system-internal* communication (strategies, paradigms, objects, content).
  - Open challenges: communication efficiency, security vulnerabilities, inadequate benchmarking, scalability.

  Source: [arXiv 2502.14321](https://arxiv.org/abs/2502.14321)
- **Qi, Ma, Xing, Guo, Huang et al. (2026), "Beyond Individual Intelligence: Surveying Collaboration, Failure Attribution, and Self-Evolution in LLM-based Multi-Agent Systems"** (arXiv 2605.14892, Xi'an Jiaotong et al.; 89 pages)
  - It organises the field into a "LIFE progression": **L**ay the capability foundation, **I**ntegrate via collaboration, **F**ind faults via attribution, **E**volve via self-improvement.
  - Its key motivation: tighter coordination "amplifies … errors [that] propagate across agents and interaction rounds, producing failures that are difficult to diagnose".

  Source: [arXiv 2605.14892](https://arxiv.org/abs/2605.14892)
- **Wang, Gong, Sun et al. (2026), "Multi-Agent Systems: From Classical Paradigms to Large Foundation Model-Enabled Futures"** (arXiv 2604.18133; formatted for IEEE/CAA J. Automatica Sinica). It compares classical MAS (perception, communication, decision-making, control) with foundation-model MAS, which "lift collaboration from low-level state exchanges to semantic-level reasoning". — [arXiv 2604.18133](https://arxiv.org/abs/2604.18133)
- **Rasheed, Waseem, Kemell, Saari, Abrahamsson (Tampere, 2026), "LLM-Based Multi-Agent Systems for Code Generation: A Multi-Vocal Literature Review"** (arXiv 2604.16321; submitted to Elsevier)
  - It reviewed 114 studies, both peer-reviewed and grey literature.
  - Model usage across studies: GPT-4 (incl. Turbo) 17 papers, GPT-3.5 15, GPT-4o 9, Claude (all versions) 9, Llama 3/3.1 7, Gemini 3.
  - HumanEval was the most used benchmark (29 studies).
  - Challenges fall into 6 categories and 26 subcategories, including hallucination, inconsistency, high compute cost and context limits.

  Source: [arXiv 2604.16321](https://arxiv.org/abs/2604.16321)

### Inferences
- The surveys give a practitioner a checklist for designing any team:
  - (1) Roles: fixed, or generated per task?
  - (2) Interaction type: cooperate, critique or vote?
  - (3) Topology: central lead, pipeline, or peer mesh?
  - (4) Channel: chat, or a shared artifact store?
  - (5) Memory and learning across tasks.
  - (6) Failure attribution: can you tell *which* agent broke?
- The 2026 surveys' focus on failure attribution and communication protocols matches the practitioner experience in the earlier report: tracing and verification matter more than clever role design.
- The model-usage table in the code-generation review shows that most of the published evidence for multi-agent code generation still rests on GPT-3.5/GPT-4 runs judged on HumanEval-style function tasks. That is a weak base for decisions about repo-scale work with 2026 models.

### Gaps
- I did not verify Semantic Scholar citation counts for any paper. A Semantic Scholar fetch was not attempted, to stay within the tool budget.
- Guo et al.'s IJCAI 2024 venue is unconfirmed by a primary source.

---

## Q6. How have the early findings held up (2025–2026), and what should a practitioner take from them?

### Takeaway
The early papers' *mechanisms* have held up. Their *headline effect sizes* mostly have not. What survives:
- Structured artifacts over free chat (MetaGPT).
- Executable test feedback.
- A separate verifier or safeguard agent (AutoGen OptiGuide).
- Passing summaries or artifacts rather than transcripts (ChatDev, MacNet).
- Explicit termination and turn rules (CAMEL).
- Model heterogeneity (Du's ChatGPT+Bard result, Puppeteer).

What has weakened:
- "Debate improves reasoning" (voting matches it at equal compute).
- "More agents → better" (compact, learned or searched structures win; MacNet underperformed its base model in a later re-evaluation).
- Cross-framework software leaderboards (author-specific metrics on GPT-3.5/4).

### Cited Findings
- Majority voting matches or beats multi-agent debate on 7 benchmarks, and debate alone is a martingale that "does not improve expected correctness". — [Choi et al., NeurIPS 2025, arXiv 2508.17536](https://arxiv.org/abs/2508.17536)
- A single agent with strong prompts (demonstrations) is about as good as the best multi-agent discussion method. — [Wang et al., ACL 2024, arXiv 2402.18272](https://arxiv.org/abs/2402.18272)
- Debate can lower accuracy over time through conformity, even when stronger models are in the majority. — [Wynn et al. 2025, arXiv 2509.05396](https://arxiv.org/abs/2509.05396)
- Prompt quality matters more than topology. Most topologies don't help: with Gemini 1.5 Pro, reflection gave −15% and debate +10% on LiveCodeBench relative to the base agent. Parallel aggregation beat debate in the optimised system. — [Zhou et al., MASS, arXiv 2502.02533](https://arxiv.org/abs/2502.02533)
- A learned orchestrator converges on *compact, cyclic* structures. It beats static multi-agent designs at lower token cost, and heterogeneous models beat a single model. MacNet scored below its own base model in this re-evaluation (0.5187 against 0.5781 on Llama-3.1-405B). — [Dang et al., NeurIPS 2025, arXiv 2505.19591](https://arxiv.org/abs/2505.19591)
- MacNet's own data: the chain topology scored 0.3720 on HumanEval against 0.6098 for single-agent CoT. Equal-call majority voting gained only about 0.9%. — [Qian et al., ICLR 2025, arXiv 2406.07155](https://arxiv.org/abs/2406.07155)
- Weaker models are vulnerable to wrong peer feedback. This caused about 10% of GPT-3.5 MGSM errors in AgentVerse and was absent with GPT-4. — [Chen et al., ICLR 2024, arXiv 2308.10848](https://arxiv.org/abs/2308.10848)
- **Unrefereed 2026 preprint, treat as weak evidence:**
  - "At Equal Inference Cost, Multi-Agent Structure Does Not Beat a Single Frozen Agent" (arXiv 2609.04217, submitted 25 Jun 2026). The arXiv page shows no venue or journal-ref, although the PDF uses an IEEE TPAMI template.
  - Setup: a frozen 7B backbone, comparing a Planner→Executor→Critic team with a single agent at an equal number of LLM calls.
  - Results:
    - On ALFWorld, the team scored 0.769 and the single agent 0.754 (p=0.80, not significant), with the team using 1.8× the evaluation calls.
    - Under the equal-call budget, the planner and critic prompts "evolve to empty".
    - On WebShop, the team "trends worse".
  - Small model and single benchmark family; I could not verify the authors' affiliations.

  Source: [arXiv 2609.04217](https://arxiv.org/abs/2609.04217)
- Microsoft's path: AutoGen group chat (2023) → Magentic-One orchestrator with task and progress ledgers (2024) → Microsoft Agent Framework, with AutoGen in maintenance mode (Oct 2025; 1.0 in Apr 2026). — [arXiv 2411.04468](https://arxiv.org/abs/2411.04468); [Microsoft Foundry blog](https://devblogs.microsoft.com/foundry/introducing-microsoft-agent-framework-the-open-source-engine-for-agentic-ai-apps/); [Visual Studio Magazine](https://visualstudiomagazine.com/articles/2026/04/06/microsoft-ships-production-ready-agent-framework-1-0-for-net-and-python.aspx)

### Inferences: what a practitioner building a Claude + Gemini + OpenAI team should take from the papers
1. **Copy MetaGPT's channel, not ChatDev's org chart.** Agents should hand off *written artifacts* (SPEC/PRD, design, task list, test results) through a shared store, such as files and git. Don't run open-ended chat. Each agent reads only what it subscribes to. (MetaGPT shared pool and documents; ChatDev and MacNet pass artifacts, not transcripts.)
2. **Make execution and tests the arbiter.** The most consistent measured gains across early papers come from executable feedback and independent checkers: MetaGPT +4 to +5 points; ChatDev's review and testing phases lifted executability from 0.74 to 0.88, with 0.81→0.88 from testing alone; the AutoGen Safeguard raised unsafe-code F1 by +8 points with GPT-4 and +35 with GPT-3.5.
3. **For a "second opinion", use independent samples from different vendors plus a vote or mechanical check, not a debate.** Debate's gain is mostly a voting gain (Choi 2025). Peers sway each other toward wrong answers (AgentVerse, Wynn 2025). Judges favour their own backbone (Liang). Heterogeneity is the one lever that keeps helping (Du's ChatGPT+Bard; Puppeteer heterogeneous > Mono).
4. **Keep the team compact and the lead in control.** Learned orchestrators prune toward few agents (Puppeteer). Most topologies are neutral or harmful (MASS). Dense meshes blow up context (MacNet; AgentVerse context explosion beyond about 30 agents). Microsoft moved from group chat to an orchestrator with ledgers.
5. **Fix turn-taking, message formats and stopping rules up front.** CAMEL's role flipping, echoing and infinite loops, and Du's "confident convergence to wrong answers", are still the default failure modes when these are missing.
6. **Keep a curated memory file and reflect on it periodically.** This is a lightweight version of the Generative Agents memory stream and reflection, and of Experiential Co-Learning's reuse of past shortcuts (Quality 0.73 against 0.43 for ChatDev on GPT-3.5).
7. **Always benchmark against a compute-matched single agent.** Do this before believing any team helps: the same budget spent on one strong agent, self-consistency, or best-of-N. Several early "multi-agent wins" were against single-shot baselines (CAMEL) or used author-specific metrics (MetaGPT and ChatDev).
8. **Discount effect sizes from the GPT-3.5/GPT-4 era.** CAMEL, Generative Agents, AutoGen, AgentVerse, MetaGPT, ChatDev, Co-Learning, MacNet, Du and Liang all ran on those models. AgentVerse already showed that the benefit of discussion depends strongly on model strength.

### Gaps
- I found no independent 2025–26 replication of MetaGPT or ChatDev on frontier models, and no debate study on the newest frontier reasoning models.
- No paper I read measured a *cross-vendor* (Claude + Gemini + GPT) team on software tasks directly. Heterogeneity evidence comes from QA/math (Du), mixed open/closed pools (Puppeteer), or debate (the earlier notes' Zhang et al. 2025).
- The 2026 equal-cost preprint (arXiv 2609.04217) is unrefereed, uses a 7B model, and has authors I couldn't verify. It should not be weighted heavily.
