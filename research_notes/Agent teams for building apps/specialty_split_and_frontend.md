# Specialty / Layer Decomposition for App-Building Agents, Integration Failures, Skills vs Separate Agents, and Frontend Model Choice (notes as of 2026-12-20)

Reading-status legend: **[FULL]** = arXiv HTML full text read via fetch (very long papers were read for the first ~100k characters, which covered setup, results, ablations and error analysis). **[ABS]** = abstract or landing page only. **[SNIPPET]** = search-result snippet or secondary write-up only; do not rely on these numbers without checking.

Deduplication: the earlier note `research_notes/Multi agent AI team papers/software_engineering_papers.md` already covers ChatDev, MetaGPT, MapCoder, MASAI, CodeR, HyperAgent, Gao et al. "Why not both?", Google/MIT scaling, Adversarial Review and others. Those are not repeated here. Everything below is new.

Note on the user-supplied paper: `Papers-Not-To-Commit/2605.28655v2.pdf` is **AutoScientists** (Gao, Fang, Zitnik, v2 Nov 2026). It is about self-organising agent teams for long-running *scientific/ML experimentation* (BioML-Bench, GPT-training optimisation, ProteinGym), not software engineering, and it has no frontend/backend roles. It is relevant only indirectly, in that decentralised teams that share a common experimental state beat a single agent under matched compute in that domain — [arXiv 2605.28655](https://arxiv.org/abs/2605.28655) **[ABS]**

---

## Q1. Do specialty-decomposed coding agents (frontend/backend/DB/test roles, per-module ownership) beat a single agent at matched budget?

### Takeaway
Only a few studies test this directly, and the controlled ones point the same way. Splitting into parallel or specialty agents gives small gains (about 1–5 points) on ordinary tasks, at about 3× the cost. At equal cost, one agent matches or beats the team. The larger gains come on hard or long tasks, and they shrink with each newer model generation. Where a frontend/backend split did help (FullStack-Dev), much of the gain came from **layer-specific testing tools** (a browser GUI tester and an HTTP backend tester) rather than from having separate personas. The one 2026 paper that tested Claude Opus 5.5 found the same pattern.

### Cited Findings

**"When Are Parallel Subagents Effective for Coding? An Empirical Study on Repository Construction"** (Lyu, Yin, Zhang, UIUC; arXiv Nov 25 2026) **[FULL]** — the most relevant and most recent controlled study. It compares matched time and matched list-price cost, using frontier 2026 models.
- Setup: *Single* = one agent. *Multi* = a main agent allowed to delegate to subagents, which run the same model or a cheaper one. Tasks are whole-repository construction from a spec (NL2Repo, ProgramBench). The main harness was Codex CLI with GPT-5.6 Sol, GPT-6 Sol and GPT-6.1 Sol. There was a smaller replication on **Claude Code with Opus 5.5** (plus Grok 4.6 and MiniMax-M3). Score = share of hidden tests passed — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- Random tasks (GPT-5.6 Sol, ProgramBench, 30 tasks): Single **76.2%** at **$5.69**; Multi (same model) **77.4%** at **$18.32**; Multi (weaker subagents) 74.0% at $6.08. Duration was about the same (39.3 vs 40.2 min) — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- Across model generations, Multi ends 1.2–4.7 points higher at **2.6–3.2× the cost** (3.8× on NL2Repo). "At equal cost, Single matches or beats Multi." Two reruns of the same setup differ by about 7 points on average, which is larger than the Single–Multi gap — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- Hard tasks (16 ProgramBench-Hard): Multi adds +8.8 points at +275% cost (GPT-5.6 Sol). A one-sentence "probe the reference program first" instruction to the *single* agent added +6.7 at +50% cost. The Multi gain shrinks with each generation: **+8.8 → +6.0 → +2.8** (GPT-5.6 → 6 → 6.1 Sol) — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- Claude Code + **Opus 5.5** replication: ProgramBench random tasks, Multi **95.5** vs Single **90.7** at **3.1× cost**. The gains came from tasks where the lead spawned 4–13 subagents. On NL2Repo, Multi did *not* beat Single. In extended runs (delta, solar), Multi led (81.3 vs 78.4; 91.5 vs 81.3) — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- Where Multi helped: hard tasks where the single agent's self-checking was the bottleneck, long runs where a single conversation stalls, and code that splits naturally into modules — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- Caveats from the authors: most comparisons rest on 1–3 runs, and the prompts change more than one factor at a time.

**FullStack-Agent / FullStack-Dev** (CUHK MMLab; arXiv Feb 2026) **[FULL]** — the only paper found with an explicit **planner → backend agent → frontend agent** split for web apps.
- Architecture: a Planning Agent writes JSON frontend and backend plans, with data types fixed "down to the most granular types (e.g., integer)" so data flow stays consistent across frontend, backend and DB. The **Backend agent runs first** and outputs "a summary of the APIs it constructed". The Frontend agent then builds against that summary, so the work is sequential, not parallel. Each agent has a layer-specific debugging tool. The frontend tool launches the site and drives a GUI agent while watching browser and terminal consoles. The backend tool is "Postman-like": it sends HTTP requests and returns the response plus server logs — [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1)
- Models: **Qwen3-Coder-480B-A35B and Qwen3-Coder-30B-A3B** only, with a Qwen3-VL-235B judge. No Claude or GPT models were tested. Limit of 400 tool calls — [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1)
- FullStack-Bench: 101 apps; 647 frontend, 604 backend and 389 DB test cases. Judge–human agreement was 90.5% / 94.0% / 97.5% — [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1)
- Results with the 480B model (accuracy with valid DB interaction):

  | System | FE | BE | DB |
  |---|---|---|---|
  | FullStack-Dev | **64.7** | **77.8** | **77.9** |
  | WebGen-Agent | 56.0 | 39.6 | 62.0 |
  | OpenHands | 40.4 | 35.8 | 72.5 |
  | Qwen-Code | 36.2 | 25.8 | 68.4 |

  Most baselines score far lower on the backend, which the authors attribute to **mock data instead of a real backend** — [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1)
- Ablation, the key evidence for "split vs single":

  | Variant | FE | BE | DB |
  |---|---|---|---|
  | Full system | 64.7 | 77.8 | 77.9 |
  | **Without the multi-agent mechanism**, layer tools kept | 62.1 (−2.6) | 61.4 (−16.4) | 63.5 (−14.4) |
  | Without both debugging tools | 51.0 | 61.9 | 74.8 |

  So removing the split hurt the backend and DB a lot and the frontend a little. Removing the testing tools hurt the frontend most — [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1)
- The paper does **not** report tokens, cost or budget matching for the ablation. It is unclear whether the single-agent variant got the same total tool-call budget. With two agents at 400 calls each, the split may have had about twice the budget — [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1) (this gap is noted from reading the paper)

**TDDev, "From Runnable to Shippable"** (Wan, Liang, Xu, Xiao, Huo, Lyu; **ASE 2026**) **[FULL]** — role separation by *function* (developer vs browser tester), not by layer.
- Backbones: MiniMax-M3, **Claude Sonnet 4.6** and Qwen3.5-397B. Agents: a minimal agent built on the Claude Agent SDK, and OpenCode. Tasks: 20 WebGen-Bench full-stack apps, with a Sonnet 4.6 oracle grader — [arXiv 2605.17242](https://arxiv.org/html/2605.17242v2)
- Adding a separate Playwright-driving tester agent plus generated acceptance tests: Sonnet 4.6 went from **67.8 → 91.5** (Agentic TDD, +23.7, p<.001) and MiniMax-M3 from 65.1 → 87.3 — [arXiv 2605.17242](https://arxiv.org/html/2605.17242v2)
- Tester quality is the bottleneck. Qwen3.5 testing its own work gained nothing or lost (−4.4 to +4.8). **Swapping in Sonnet as tester only** restored the gains (+6.8 to +9.4). With its own feedback Qwen showed 48.8% feature abandonment and a 47.6% regression rate; with Sonnet feedback these fell to 12.1% and 14.7% — [arXiv 2605.17242](https://arxiv.org/html/2605.17242v2)
- Whole-Project TDD (test once after the full build, then repair) was the most cost-efficient in 4 of 5 configurations: 10.33 pp per extra million tokens for Sonnet — [arXiv 2605.17242](https://arxiv.org/html/2605.17242v2)

**Agentic IDEs building full-stack apps** (Marceca, Rossi, Mariani; arXiv Aug 2026) **[ABS]**: Copilot, Cursor and Windsurf each generated 5 full-stack apps. CRUD and auth patterns were "highly mature". Less common distributed architectures (a task queue) produced significantly more errors. The IDEs differed only narrowly — [arXiv 2608.20903](https://arxiv.org/abs/2608.20903)

**Older / not read**: "Experimenting with Multi-Agent Software Development: Towards a Unified Platform" (2024; backend/frontend/test agents with GPT-3.5/GPT-4/Llama3) — [arXiv 2406.05381](https://arxiv.org/pdf/2406.05381) **[SNIPPET]**, old-generation models.

### Inferences
- Splitting by layer is not supported as a *general* performance multiplier for strong 2026 models at matched cost. Where it helps, the likely mechanisms are (a) more total compute and context, (b) dedicated verification per layer, and (c) natural module boundaries on hard or long tasks. Those are not the same as "specialist persona = better code".
- The FullStack-Dev ablation is the best direct evidence for a FE/BE split, but it uses mid-2025 open models, is not budget-matched, and was run by the system's own authors. For a lead using Opus 5.5 the expected gain is smaller, consistent with the "gain shrinks per generation" finding.
- The most transferable lesson for an ed-tech scaffold is to give *whoever* builds each layer a way to run and check it: a browser/GUI checker for the UI and HTTP probes for the API, using a strong model as tester. That is worth more than splitting the coding itself.

### Gaps
- I found no study that splits frontend and backend across **different vendors' models** (e.g., GPT Astra for UI, Claude for backend) and measures integrated-app quality. The proposed setup is untested in the literature.
- No budget-matched FE/BE split study using Claude 5.x or GPT-6.x models was found.

---

## Q2. What goes wrong when separately-built parts integrate, and what mitigates it?

### Takeaway
Worktrees and branches prevent *textual* clobbering but not *semantic* breakage. In a controlled benchmark, two agents' patches each passed their own tests, merged cleanly as text, and still broke tests in 97% of constructed cases where one agent changed an interface the other used. The worst failures are interfaces **no agent owns** and edits to shared code paths that agents' own tests never exercise. A complete message describing the other agent's change removed about 98% of the interference. That supports a "contract first, shared and kept current" approach plus integration-level testing after merge.

### Cited Findings

**"Passes Alone, Fails Together: Benchmarking Semantic Coordination in Parallel LLM-Agent Development"** (Xia, Wu, Park; EXPRESS '26 workshop, Sep 2026) **[FULL]**
- Conditions: solo, *blind* (parallel patches merged unseen), *informed* (the later agent sees the earlier edit) and *comm* (the blind agent gets an oracle message describing the other change). Models: a GPT-5-class model and **GPT-5.5**, run in mini-swe-agent and OpenHands, on Django — [arXiv 2609.25396](https://arxiv.org/html/2609.25396)
- Real-derived tier (renames, new required arguments and return-type changes on 12 real Django helpers): blind interference in **105/108 runs (97%)** "despite clean textual merges". With the oracle message, 89/108 runs (82%) recovered, and 93% of the cleanly merging cases recovered — [arXiv 2609.25396](https://arxiv.org/html/2609.25396)
- Synthetic tier: the oracle message cut mean interference from **2.50 to 0.04 (−98%)**. Sequential "informed" agents had zero failures on renames and argument changes. Return-type changes still leaked 0.13 failures per run, so subtle type and shape changes are the hardest — [arXiv 2609.25396](https://arxiv.org/html/2609.25396)
- Counterpoint: on 417 real *mined* Django PR pairs (834 runs), only **1 run** showed interference. The authors say constructed rates "do not estimate how often these problems occur in practice", and they found that earlier high counts came from grading errors: agents editing test files, and different test sets for solo and merged runs — [arXiv 2609.25396](https://arxiv.org/html/2609.25396)
- The paper did not test contracts-first, integration agents or a single-agent comparison — [arXiv 2609.25396](https://arxiv.org/html/2609.25396)

**Parallel subagents for repository construction** (Lyu et al., Nov 2026) **[FULL]**: integration evidence
- **"An interface between modules that no agent owned"**: on lua, the nine standard libraries were split among subagents. Multi lost 69 of the 76 tests that only Single passed, mostly because the debug and coroutine libraries needed a call stack no agent built — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- Coupling breaks: an edit to a path every input passes through (often a new error check) rejects valid inputs for other features. In **14 of 15** such breaks in Multi runs, the agent's own tests ran after the edit but never used the input the edit now rejects. These also happen in Single runs (15/27 vs 15/22 of attributable breaks), so coupling breaks are not specific to multi-agent setups — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- **Only multi-agent runs ended with a program that would not build** (2/30 extended Multi runs vs 0/38 Single) — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)
- Mitigations in the prompt: subagents own distinct files, "never let two subagents write the same file", and each tests its module against the reference. The authors recommend **re-checking after integration with fresh inputs**, not stored tests. This is a recommendation, not a tested intervention — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)

**FullStack-Agent** (Feb 2026) **[FULL]**: the full-stack failure taxonomy over 300 sampled failures across six systems.
- Frontend failures: Functionality Not Implemented 29.7%, Unresponsive Component 23.7%, Website Start Failed 14.3%, **Data Fetching Failure 9.7%**, Form Submission Errors 9.7%
- Backend failures: **No Database Interaction 34.3%** (plausible fake responses), API Not Implemented 33.3%, DB Setup Error 19.7%, Failed to Establish Connection 12.7%

  [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1)
- The mitigation used was a planner that fixes typed data contracts up front, with the backend built first and its API summary handed to the frontend. No separate API-mismatch rate was reported — [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1)

**TDDev** (ASE 2026) **[FULL]**: repairs to *shared* navigation, filtering, styling and data logic often broke previously passing features. With Qwen self-testing the regression rate was 47.6%, falling to 14.7% with a Sonnet tester — [arXiv 2605.17242](https://arxiv.org/html/2605.17242v2)

**Merge-conflict prevalence in agent PRs** (not read in full, so treat as unverified):
- AgenticFlict dataset of merge conflicts in agent PRs. A secondary write-up claims a **27.67%** conflict rate over 142k+ PRs — [arXiv 2604.03551](https://arxiv.org/pdf/2604.03551) **[SNIPPET]**
- "AI Agent Pull Requests on GitHub: Frequency, Structure, and Merge Conflict Rates". A blog summary claims cross-agent pairs conflict at about 41.7%, and 84.4% of conflicts involve source files — [arXiv 2607.04697](https://arxiv.org/html/2607.04697v2) **[SNIPPET]**; [Vaughan blog](https://codex.danielvaughan.com/2026/07/28/agent-pr-merge-conflicts-concurrent-coding-agents-codex-cli-worktree-isolation-coordination-defence/) **[SNIPPET]**
- NP-Bench / Nerveplane scheduling planner: in *simulation*, clean integrations rose from 1/9 to 9/9 and merge conflicts fell from 13 to 0 — [arXiv 2610.07261](https://arxiv.org/pdf/2610.07261) **[SNIPPET]**
- "Claim Plane" argues that worktrees isolate bytes but do not establish that two planned changes are compatible, and proposes enforceable change-scope claims — [arXiv 2607.21909](https://arxiv.org/pdf/2607.21909) **[SNIPPET]**
- A practitioner post makes the same point: "Git worktrees aren't enough for parallel AI agents" — [DEV Community](https://dev.to/rollnuts/git-worktrees-arent-enough-for-parallel-ai-agents-38b7) **[SNIPPET]**

### Inferences
- In a FE/BE team the main integration risk is the API contract: field names, types, nullability, response shapes, error formats and auth. Return-type and shape changes were the hardest case even when agents were "informed". A **machine-readable contract written first** (OpenAPI/JSON schema/typed client), owned by the lead and changed only by the lead, is the direct analogue of the "oracle message" that removed about 98% of interference. This is my inference; no paper tested OpenAPI-first specifically.
- **One owner per file/module**, plus an explicit owner for cross-cutting concerns (auth, routing, shared types, error handling), addresses the lua "unowned interface" failure.
- **End-to-end tests run after merge**, with a browser driving the real backend, catch what per-agent tests miss: mock-data backends, "data fetching failure" and coupling breaks. TDDev and FullStack-Dev both show large gains from exactly this kind of check.
- Running FE and BE *sequentially* (backend first, then frontend against the real API), as FullStack-Dev does, avoids most parallel-drift problems at the cost of wall-clock time.

### Gaps
- No study measured the frequency of FE/BE contract mismatches in real multi-agent app builds, or tested OpenAPI-first or contract tests (e.g., Pact) as an intervention for LLM agents.
- The AgenticFlict and 2607.04697 conflict rates were not verified from the primary text.

---

## Q3. Specialisation via instructions (skills/playbooks/AGENTS.md) vs separate agents

### Takeaway
Curated, human-written, focused skills help: +16 pp on average across domains, but only **+4.5 pp in software engineering**. Gains drop once 4 or more skills are loaded, and "comprehensive" (long) skills slightly *hurt*. Self-generated skills and LLM-generated AGENTS.md files give no benefit, and the AGENTS.md files raise cost about 20%. This supports the cheap option of one strong agent loading a few short, human-curated specialty playbooks only when relevant. Separate specialist agents are worth adding mainly when they bring their own verification tools or a fresh context.

### Cited Findings

**"Evaluating AGENTS.md: Are Repository-Level Context Files Helpful for Coding Agents?"** (Gloaguen, Mündler, Müller, Raychev, Vechev; arXiv Feb 2026; ICLR 2026 listing) **[FULL]**
- Agents and models: Claude Code + **Sonnet 4.5**; Codex + **GPT-5.2** and GPT-5.1 mini; Qwen Code + Qwen3-30B. Benchmarks: SWE-bench Lite (300) and **CTXbench**, 138 tasks from 12 repos that already have developer-written context files — [arXiv 2602.11988](https://arxiv.org/html/2602.11988)
- Success rates (None → LLM-written → Dev-written):

  | Model | CTXbench None | CTXbench LLM | CTXbench Dev | SWE-bench Lite None | SWE-bench Lite LLM |
  |---|---|---|---|---|---|
  | Sonnet 4.5 | **73.2** | 65.2 | 70.3 | 59.9 | 58.7 |
  | GPT-5.2 | 65.2 | 68.1 | 68.1 | — | — |
  | Qwen3-30B | 45.7 | 47.1 | 53.6 | — | — |

  Averages: LLM files −0.5 pp (SWE-bench) and −2 pp (CTXbench); Dev files +2.4 pp. Only LLM vs Dev was statistically significant (p=0.038) — [arXiv 2602.11988](https://arxiv.org/html/2602.11988)
- Cost: LLM files raised cost **~20–23%** and increased steps in every setting (p<0.001). Dev files also raised cost, by up to 19% — [arXiv 2602.11988](https://arxiv.org/html/2602.11988)
- Mechanism: agents *obey* the files. Tools mentioned in them get used (e.g., `uv` 1.6×/task vs <0.01 when not mentioned), producing more tests, more grep and more reads. Repo overviews (present in ~100% of Sonnet/GPT-5.2 files) did not speed up finding the relevant files. Removing the testing section cut cost without changing accuracy — [arXiv 2602.11988](https://arxiv.org/html/2602.11988)
- When all other docs were removed, LLM files helped (+2.7 pp), so they are mostly redundant with existing docs. Recommendation: omit LLM-generated context files, and keep human ones to minimal, non-obvious requirements such as conventions and non-functional constraints — [arXiv 2602.11988](https://arxiv.org/html/2602.11988)

**SkillsBench** (Li et al., 37 authors, BenchFlow; arXiv Feb 2026; not peer-reviewed) **[FULL]**
- Agents and models: Claude Code (Opus 4.5, **Opus 4.6**, Sonnet 4.5, Haiku 4.5), Codex CLI (GPT-5.2) and Gemini CLI (Gemini 3 Pro, 3 Flash). 84 tasks across 11 domains and 7,308 trajectories — [arXiv 2602.12670](https://arxiv.org/html/2602.12670v1)
- Curated skills: 24.3% → 40.6% (**+16.2 pp**). The **Software Engineering domain gained only +4.5 pp** (34.4 → 38.9), the smallest of the 11 domains; Healthcare gained +51.9. 16 of 84 tasks got *worse* — [arXiv 2602.12670](https://arxiv.org/html/2602.12670v1)
- **Self-generated skills: −1.3 pp**, "no benefit on average" — [arXiv 2602.12670](https://arxiv.org/html/2602.12670v1)
- Number of skills: 1 skill +17.8; 2–3 skills +18.6; **4+ skills +5.9** — [arXiv 2602.12670](https://arxiv.org/html/2602.12670v1)
- Length: "Detailed" +18.8 and "Compact" +17.1, but **"Comprehensive" −2.9** — [arXiv 2602.12670](https://arxiv.org/html/2602.12670v1)
- Haiku 4.5 + skills (27.7%) beat Opus 4.5 without skills (22.0%). This is a single benchmark with no significance test — [arXiv 2602.12670](https://arxiv.org/html/2602.12670v1)
- Internal inconsistency: one figure caption says +12.66 pp — [arXiv 2602.12670](https://arxiv.org/html/2602.12670v1)
- Follow-up: SkillLearnBench reports that the best skill-generation method closes only ~45% of the gap to human-written skills — [arXiv 2604.20087](https://arxiv.org/html/2604.20087v1) **[SNIPPET]**

**Parallel-subagents paper** (Nov 2026) **[FULL]**: on delta, giving a *single* agent the same ownership/self-test instructions as the subagent team accounted for at most a quarter of the team's lead at 4 h. On delta the remaining benefit came from real parallel contexts. Separately, a **fresh session** closed most of the gap with GPT-6.1 Sol, which points to context freshness as a large part of the benefit — [arXiv 2611.33893](https://arxiv.org/html/2611.33893)

**FullStack-Dev** (Feb 2026) **[FULL]**: layer-specific *tools* (GUI tester, HTTP tester) were worth as much as or more than the agent split on the frontend (FE 64.7 → 51.0 without tools vs → 62.1 without the split) — [arXiv 2602.03798](https://arxiv.org/html/2602.03798v1)

### Inferences
- A "frontend skill" (design-system rules, component conventions, accessibility checklist), a "backend skill" (API conventions, schema rules) and an "ed-tech pedagogy skill" can each be a short, human-written playbook that one lead agent loads when relevant. The evidence says keep each focused, load no more than about 3 at once, and do not auto-generate them.
- For software work in particular, skills give modest gains (+4.5 pp). The bigger levers are verification tooling and fresh context, so a specialist agent is justified mainly when it carries its own *checker*: a browser/visual QA agent, a test-writing agent, or a reviewer.
- Do not let the scaffold auto-write CLAUDE.md/AGENTS.md. Keep human-written project files minimal (non-obvious conventions only), because agents obey them and every extra instruction adds steps and cost.

### Gaps
- No study directly compares "one agent + frontend skill" against "separate frontend agent" on UI quality.
- SkillsBench SE tasks are not web-app builds, so the frontend-specific effect of skills is unknown.

---

## Q4. Which models are best at frontend/UI work (late 2026), and how reliable are the leaderboards?

### Takeaway
As of **Dec 18 2026**, GPT-6.3 Astra (Max) leads Arena's Code Arena WebDev board by about 123 Elo over Claude Opus 5.5 (Max). That margin is unusually large but rests on few votes, since Astra launched Dec 11. Claude Opus 5.5, Fable 5.2 and Sonnet 5.5 are clustered just behind, with Gemini 4 slightly lower. Arena measures human taste on one-shot web builds, not integration into an existing codebase. Peer-reviewed UI-generation benchmarks with these exact models were not found. The user's instinct (Astra for UI) is supported by the current preference data, but the evidence is thin and only a week old.

### Cited Findings
- **Arena Code Arena WebDev, Overall (Dec 18 2026; 1,141,933 total votes, 173 models)** — [Arena WebDev leaderboard](https://arena.ai/leaderboard/code/webdev) **[FULL page]**

  | Rank | Model | Elo | P50 cost/task |
  |---|---|---|---|
  | 1 | **GPT-6.3 Astra (Max)** | 1942 | $9.45 |
  | 2 | **Claude Opus 5.5 (Max)** | 1819 | $8.94 |
  | 3 | Claude Fable 5.2 (xHigh) | 1818 | $12.20 |
  | 4 | GPT-6.2 Astra (Max) | 1777 | $5.43 |
  | 5 | **Claude Sonnet 5.5 (xHigh)** | 1771 | **$3.09** |
  | 6 | GPT-6 Astra (Max) | 1766 | $9.59 |
  | 7 | Gemini 4 Neon (xHigh) | 1759 | $2.44 |
  | 8 | Gemini 4 Carbon (High) | 1757 | $3.13 |
  | 10 | GPT-6.2 Sol (Max) | 1755 | $1.49 |

  Per-model vote counts and numeric confidence intervals are not shown in the page text. Sub-boards exist for full-stack, HTML and design-to-site.
- A Dec 15 snapshot shows Astra at ~1951 on **only 1,576 votes**, and notes that new entries usually settle as votes accumulate. The Nov 22 leader was Claude Fable 5.2 (~1824). The Dec 6 board showed Fable 5.2 and Opus 5.5 tied at 1818 before Astra appeared — [WikiPrompt snapshot](https://www.wikiprompt.org/blog/llm-benchmark-snapshot-2026-12-15) (aggregator); [BenchLeader](https://www.benchleader.com/benchmarks/lmarena_webdev) **[SNIPPET]**
- OpenAI's own claims (vendor-reported): across **855 website prompts**, reviewers preferred GPT-6.3 Astra over GPT-6.2 Astra in "nearly four out of five" comparisons, and internal designers found its designs "more stylistically creative and responsive". **No head-to-head design comparison against Claude or Gemini was published.** Available in Codex and in the API as `gpt-6.3-astra` ($8 / $40 per M input/output tokens) — [OpenAI](https://openai.com/index/introducing-gpt-6-3-astra/) **[FULL page]**
- Vendor-reported coding results show the models are close outside UI: Terminal-Bench 4.1 Astra 67.3% vs Opus 5.5 65.8% vs Gemini 4 Neon 61.2%; FrontierCode-AA 2.0 Astra 48.4% vs Opus 5.5 46.9% vs Fable 5.2 48.8%. OpenAI's cost-per-task figures favour Astra ($4.40 vs $14.30 for Opus on Terminal-Bench) — [OpenAI](https://openai.com/index/introducing-gpt-6-3-astra/)
- Launch date: Dec 11 2026, per press coverage — [9to5Mac](https://9to5mac.com/2026/12/11/openai-gpt-6-3-astra-announcement/) **[SNIPPET]**
- Academic UI benchmarks from 2025–2026 exist: DesignBench (React/Vue/Angular, generate/edit/repair), FronTalk, 1D-Bench, UI2App, UI-Redline-bench, TaoD2C-Bench and UIBenchKit. A search found **no published results for Opus 5.x, GPT-6.x or Gemini 4** on them — [DesignBench](https://arxiv.org/abs/2506.06251); [FronTalk](https://arxiv.org/pdf/2601.04203); [1D-Bench](https://arxiv.org/pdf/2602.18548); [UI2App](https://arxiv.org/pdf/2607.06306); [UI-Redline-bench](https://arxiv.org/pdf/2612.03171) **[SNIPPET]**
- Relevant 1D-Bench finding: multi-round generation with visual feedback generally improves the final UI across commercial and open models — [1D-Bench](https://arxiv.org/pdf/2602.18548) **[SNIPPET]**. This agrees with FullStack-Dev and TDDev: give the UI builder a way to *see* its output.
- Leaderboard reliability (from the earlier note): a Dec 2026 audit found that public Terminal-Bench/SWE-bench records "cannot certify" harness- or model-specific advantages without many repeated runs — [arXiv 2612.00693](https://arxiv.org/abs/2612.00693) **[ABS]**

### Inferences
- If one model is assigned UI work, GPT-6.3 Astra via Codex has the best *current* human-preference signal for web UI. The roughly 123-point gap is large but provisional. Opus 5.5 is second and Sonnet 5.5 is close behind at about a third of the cost. Re-check in 2–4 weeks once votes accumulate.
- WebDev Arena rewards one-shot visual appeal on fresh prompts. Ed-tech work needs consistency with an existing design system, accessibility, and correct wiring to a real backend. No benchmark found measures cross-model UI quality *inside* an existing codebase, so a small in-house bake-off (same 3–5 ed-tech screens, same contract, scored by browser tests and the user's own judgement) is more decision-relevant than the leaderboard.
- Splitting FE and BE across vendors means the contract, shared types and E2E tests become the only common ground. That makes Q2's mitigations mandatory, not optional.

### Gaps
- No peer-reviewed or independent (non-vendor, non-arena) UI-generation results were found for GPT-6.3 Astra, Opus 5.5, Sonnet 5.5 or Gemini 4.
- Arena methodology for this board (style control, per-model vote counts, CIs) was not visible in the page text.
- The Design2Code, FrontendBench, Web-Bench and SWE-bench Multimodal leaderboards were not checked for late-2026 models because of tool-call limits.
