# Heterogeneous / Cross-Vendor LLM Teams: Annotated Literature Review

Scope: papers on combining different LLMs (different vendors/families) in ensembles, debate, routing, review and judging, and what they imply for a team that mixes Claude, Gemini and OpenAI models. Abstracts were pulled from the arXiv API / abs pages (Dec 2026). Full text was read for four papers: Song 2610.01471, Lu et al. 2512.02304, Kim et al. 2506.07962 and Ann et al. 2608.23541. Venues are stated only where the arXiv comment/journal-ref confirms them. Otherwise they are marked "venue not verified". Many 2026 entries are recent preprints, several single-author, and have not been peer reviewed.

---

## Q1. Does cross-vendor review beat same-vendor fresh-context review? (the open question from the earlier report)

### Takeaway
There is now one direct controlled test (Song, Oct 2026). A top-tier cross-vendor reviewer (GPT-5.4 reviewing Claude Opus 4.6 output) was **not significantly better** in F1 than a fresh-session Claude self-review. The two found **different errors**, though (Jaccard 41%). Spending a second review call on a cross-model reviewer caught significantly more planted errors than a second fresh-context same-model review (56.7% vs 42.7%). So the evidence supports "**add a different model as the second reviewer**", not "a different model is a better single reviewer". A lightweight cross-model reviewer (Gemini 2.5 Flash) did not beat same-model review.

### Cited Findings
- **Song, T.-E. (2026). "When Does a Second Model Help? Cross-Model Review in LLM Verification." arXiv preprint (single author; v2).** https://arxiv.org/abs/2610.01471
  - *Method:* 30 artifacts (10 code modules, 10 technical tutorials, 10 presentation scripts, all in Korean) with 150 planted errors, 10 review conditions, 900 review sessions. Generator: **Claude Opus 4.6**. Reviewers: **GPT-5.4 via Codex CLI** (top tier), **Gemini 2.5 Pro**, **Gemini 2.5 Flash**. Conditions separate context independence (new session), model independence (other vendor) and information restriction (reviewer sees the artifact only, not the original request). — [arXiv HTML](https://arxiv.org/html/2610.01471v2)
  - *Results (F1 %):* XMR-GPT 32.3; XMR-GPT-R 32.1; XMR-GeminiPro-R 29.0; **CCR (same model, fresh session, artifact only) 28.6**; SR (self-review in same session) 27.1; XMR-GeminiFlash 24.0; SA (sub-agent, new session, with request) 23.8; **SR2 (second review in same session) 21.7**. Top-tier cross-model is "not significantly different in F1 from same-model review in a fresh session (CCR), which does not establish equivalence." — [arXiv](https://arxiv.org/abs/2610.01471)
  - *Complementarity:* CCR and XMR-GPT-R overlap at Jaccard **41.2%** (35 of 85 unique errors). With two review calls, **one CCR + one GPT-5.4 review matched 85/150 (56.7%) vs two CCR reviews 64/150 (42.7%)**, Holm-adjusted p=.006, bootstrap CI [6.7, 22.0] pp. Against **two GPT-5.4 reviews** the gain was only +4.1 pp (p=.184, n.s.). So "model difference and reviewer capability are not separated." — [arXiv HTML](https://arxiv.org/html/2610.01471v2)
  - *Limitations (author-stated):* single generator; reviewer capability confounded with vendor; every cross-model condition also had a fresh context; planted (not natural) errors; keyword matcher not hand-audited; Korean artifacts; GPT-5.4's working directory unverified (it could have read files); a snapshot of early-2026 models. — [arXiv HTML](https://arxiv.org/html/2610.01471v2)
  - *Related prior preprints by same author:* a cross-context review report (2603.12123) found fresh-context review ahead of same-context review only in run 1 (p=0.008). In the new data the CCR-vs-SR gap is 1.5 pp and n.s. A cited "Diachronic CCR" report found a **second review round lowered performance and raised false positives by 62%** without improving recall. A pilot found that later pipeline stages that could see earlier conclusions produced only "sycophantic confirmation". — [arXiv HTML](https://arxiv.org/html/2610.01471v2)
  - *Practical takeaway:* For high-stakes diffs, use **two independent reviews: one fresh-context same-vendor and one top-tier other-vendor**. Don't show the reviewer prior reviews. Don't repeat review in the same session. Don't use a cheap "Flash/mini" model as the cross-vendor reviewer.
- **Lu, Teehan, Jin, Ren (2025). "When Does Verification Pay Off? A Closer Look at LLMs as Solution Verifiers." ICLR 2026 workshop (AI with Recursive Self-Improvement).** https://arxiv.org/abs/2512.02304
  - *Method:* 37 models across 7 families (Llama3 base/instruct, Qwen2.5 base/instruct, Qwen3 base/post-trained, DeepSeek-R1-Distill). **No GPT/Claude/Gemini.** 9 benchmarks. Introduces "verifier gain" = precision of verifier-filtered answers minus solver accuracy. — [arXiv HTML](https://arxiv.org/html/2512.02304v2)
  - *Results:* "verification across model families is more effective than either self-verification or verification within the same family"; "benefits of verification decrease as the solver and verifier become more similar". False-positive rate rises in self/intra-family verification and falls slightly in cross-family verification. Reasoning post-training (Qwen3, R1-distill) **weakens self-verification but strengthens cross-family verification**. Gains are largest on math/logic (AIME, GSM8K, 3SAT, Sudoku) and small on knowledge tasks (MMLU, GPQA, CSQA). — [arXiv](https://arxiv.org/abs/2512.02304)
  - *Limitations:* open models only, single-turn verification, inconsistent model counts in the text (12 vs 16 base models). — [arXiv HTML](https://arxiv.org/html/2512.02304v2)
  - *Takeaway:* This is the strongest mechanism-level evidence that **verifier dissimilarity matters**, especially for reasoning-trained models. It has not been validated on frontier closed models.
- **Liu, N. (2026). "LLMs as a Jury: Cross-Model Consensus Can Outperform Process Reward Models for LLM Reasoning." arXiv preprint (single author).** https://arxiv.org/abs/2607.10139
  - *Method/results:* Several independently trained models each answer once, and their agreement is used as the selector. It beats self-consistency, and is "far better than a model scoring its own candidates": on competition math it closes the entire gap to an oracle selector, while self-scoring closes almost none. A closed-form law predicts consensus accuracy (MAE 0.03). There is a **"shared-error floor" that is near zero on math but non-trivial on science**. It matches the strongest of four trained reward models in-domain and is the top selector out of domain. — [arXiv](https://arxiv.org/abs/2607.10139)
  - *Takeaway:* For tasks with a checkable final answer, **cross-vendor agreement is a free verifier**. Agreement among Claude, GPT and Gemini is a stronger signal than any one model's self-rating.
- **Ahtisham et al. (2025). "AI Annotation Orchestration: Evaluating LLM verifiers…" arXiv.** https://arxiv.org/abs/2511.09785
  - *Method:* GPT, Claude and Gemini annotate 30 math-tutoring transcripts under no verification, self-verification and cross-verification, scored against blinded human adjudication.
  - *Results:* orchestration improves kappa by 58% overall. **Self-verification nearly doubles agreement; cross-verification improves it 37% on average**, with pair-dependent effects: "some verifier-annotator pairs exceed self-verification, while others reduce alignment, reflecting differences in verifier strictness." — [arXiv](https://arxiv.org/abs/2511.09785)
  - *Takeaway:* This is a counterexample. On subjective labeling, cross-vendor checking was **worse on average than self-checking**. Pairing direction matters, e.g. Gemini(GPT) ≠ GPT(Gemini).
- **Rajan, S. (2025/2026). "Do Specialist Agents Help Code Verifiers? An Execution-Grounded Re-Evaluation…" AAAI-27 Workshop on Agentic SE.** https://arxiv.org/abs/2511.16708
  - *Results:* A four-agent specialist verifier (correctness/security/performance/style) is at chance (AUC 0.50–0.54). A **single LLM judge separates passing/failing SWE-bench Verified patches (AUC 0.89 Claude Sonnet 5.5; 0.83 Haiku 5.5)**. Splitting the same judge into four role-prompted specialists does not help under any aggregation, and **averaging 3 runs of the single judge beats the 4-agent mean at lower cost**. Specialists add 0.030 bits beyond the correctness agent (vs 0.268 expected if independent). The judge's reasons often cite the upstream fix, so there is a contamination caveat. — [arXiv](https://arxiv.org/abs/2511.16708)
  - *Takeaway:* **Role-prompt diversity within one model is not real diversity.** If you want independent errors, you need different models or different information, not different personas.

### Inferences
- The evidence now separates two claims. (a) "A cross-vendor reviewer is better than a fresh same-vendor reviewer" is **not established**: n.s. in the only direct test, and contradicted on annotation. (b) "Cross-vendor reviewers catch partly different errors, so adding one to a review portfolio increases coverage" is **supported**: Song's union result, Lu et al.'s similarity-gain relationship, Liu's error decorrelation.
- Reviewer **capability** probably matters at least as much as vendor identity. Gemini 2.5 Flash as cross-reviewer was worst-in-class in Song, and the GPT-5.4 advantage could not be separated from capability.
- Information restriction (reviewer sees artifact plus spec, not the author's reasoning or earlier reviews) and fresh context are cheap and are supported by Song's prior work. Combine them with vendor diversity.

### Gaps
- No study yet crosses vendor × capability × context in a full factorial with natural (not planted) bugs in real repositories. Song's design cannot identify the context × model interaction.
- No study found testing Claude-as-reviewer of GPT/Gemini code (the reverse direction) under controlled conditions. Ahtisham et al. suggest direction matters.
- Lu et al. cover only open-weight families. Whether "cross-family > intra-family" holds for Claude/GPT/Gemini frontier tiers is unverified.

---

## Q2. Mixture-of-Agents and its critiques (is mixing different LLMs beneficial?)

### Takeaway
MoA showed that layered aggregation of many models' outputs beat GPT-4o on preference benchmarks. Self-MoA (2025) then showed that **aggregating multiple samples of the single best model usually beats mixing models**, because mixing lowers average proposal quality. Mixing pays off when the models are **comparably strong and complementary**, and when aggregation is **selection** (judge picks one) rather than **synthesis** (rewrite from all).

### Cited Findings
- **Wang, Wang, Athiwaratkun, Zhang, Zou (2024). "Mixture-of-Agents Enhances Large Language Model Capabilities." (venue not verified; widely cited as ICLR 2025).** https://arxiv.org/abs/2406.04692
  - *Method:* Layered architecture in which each agent in layer *n* sees all outputs from layer *n−1*. A final aggregator synthesizes.
  - *Results:* SOTA on AlpacaEval 2.0, MT-Bench and FLASK. **Open-source-only MoA scored 65.1% on AlpacaEval 2.0 vs 57.5% for GPT-4o.** — [arXiv](https://arxiv.org/abs/2406.04692)
  - *Limitations:* Preference/LLM-judged benchmarks (themselves subject to judge bias, see Q5). High latency and token cost from multiple layers.
  - *Takeaway:* Aggregating a Claude, GPT and Gemini draft can beat any single draft on open-ended writing quality, but see Self-MoA.
- **Li, Lin, Xia, Jin (2025). "Rethinking Mixture-of-Agents: Is Mixing Different Large Language Models Beneficial?" arXiv.** https://arxiv.org/abs/2502.00674
  - *Results:* **Self-MoA (aggregate outputs of only the top model) beats standard MoA by 6.6% on AlpacaEval 2.0 and 3.8% on average** across MMLU, CRUX and MATH. "MoA performance is rather sensitive to the quality, and mixing different LLMs often lowers the average quality." The paper also identifies scenarios where mixing helps and proposes a sequential Self-MoA. — [arXiv](https://arxiv.org/abs/2502.00674)
  - *Takeaway:* **Don't add a weaker vendor's model just for diversity.** Best-of-N or self-ensemble from your strongest model is the baseline to beat.
- **Maryanskyy, Budnikov, Kaliyev (2026). "When Agents Disagree: The Selection Bottleneck in Multi-Agent LLM Pipelines." Applied Sciences (MDPI) 2026.** https://arxiv.org/abs/2603.20324
  - *Results:* Reconciles MoA and Self-MoA through a "selection bottleneck" threshold. In 42 tasks (N=210), **a diverse team with judge-based selection had a 0.810 win rate vs single model, while a homogeneous team scored 0.512 (≈chance)**. **Judge selection beat MoA-style synthesis by +0.631 win rate**, and synthesis was preferred over baseline in 0/42 tasks. Exploratory: including a weaker model improved performance while cutting cost (not pre-registered). — [arXiv](https://arxiv.org/abs/2603.20324)
  - *Takeaway:* "Diversity helps if your selector is good." **Generate independently across vendors, then pick. Don't merge.**
- **Ann, Liu, Tan (2026). "The Interaction Tax: When Communication Erases Diversity in Multi-Agent Teams." ICML 2026.** https://arxiv.org/abs/2608.23541
  - *Method:* Claude Sonnet 4, GPT-4o and Gemini 2.5 Flash (via OpenRouter) on 11 verifier-scored optimization tasks (TSP, circle packing, knapsack, molecule QED, …). 10 configurations under a matched token/time budget. — [arXiv HTML](https://arxiv.org/html/2608.23541v1)
  - *Results:* **Every same-model team scored zero on at least one task. The diverse Claude+GPT+Gemini team never did** (aggregate Q 0.349 vs 0.215 GPT-4o×3, 0.250 Gemini×3). The best backbone varies by task: Claude 1.000 vs GPT-4o 0.519 on circle packing, while Gemini 0.610 vs Claude 0.209 on difference bases. Diversity coefficient +0.188 (p<0.001), **but it falls to +0.014 (n.s.) when one task (Erdős) is excluded**. Full-solution exchange collapses diversity "within a single round". Diverse Debate/Chain/critique show *negative* marginal interaction gain (e.g., Debate −0.078), while MoA's independent proposals (+0.016) avoid it. Synthesis copies the best proposer ≥80% of the time on 5/7 tasks. First-round critique regressed in 17/30 optimization runs. — [arXiv HTML](https://arxiv.org/html/2608.23541v1)
  - *Takeaway:* **Cross-vendor value lives in independent proposals. Letting agents read each other's full outputs erases it.** Exchange scores and failure causes, not full solutions.
- **Feng et al. (2025). "Heterogeneous Swarms: Jointly Optimizing Model Roles and Weights for Multi-LLM Systems." NeurIPS 2025.** https://arxiv.org/abs/2502.04510 — Learns DAG topologies over a pool of (open) LLMs and beats 15 baselines by 18.5% on average across 12 tasks. It "benefits from the diversity of language models". Requires weight access, so it is not applicable to closed APIs except for the role-step.
- **Zhang et al. (2025). "The Avengers: A Simple Recipe for Uniting Smaller Language Models…" arXiv.** https://arxiv.org/abs/2505.19797 — Embeds and clusters queries, scores each model per cluster, then routes and votes. **Ten ~7B open models surpass GPT-4o/4.1/4.5 on average across 15 datasets** (+18.21% vs GPT-4.1 on math, +7.46% on code). Takeaway: per-task-type model selection plus repeated sampling is a strong, cheap pattern.

### Inferences
- For a Claude+Gemini+OpenAI team the evidence-backed recipe is to have **each vendor produce an independent candidate (no cross-reading), then select with a judge or a deterministic check**. Merging them into one synthesized answer is weaker.
- Diversity gains in the strongest mixed-vendor study (Interaction Tax) were fragile and mostly driven by one task, so expect benefits mainly as "coverage insurance" against one model's blind spot, not as a uniform uplift.

### Gaps
- No MoA vs Self-MoA comparison found on 2026 frontier models (Opus 5.x / GPT-5.x / Gemini 3.x) for coding tasks.
- The model lists for MoA and Self-MoA experiments were not verified in this session (abstract only).

---

## Q3. Heterogeneous vs homogeneous multi-agent debate

### Takeaway
Debate in its common form often fails to beat budget-matched self-consistency or majority vote. Within debate, **model heterogeneity is the most consistently helpful ingredient**: ReConcile, Diversity of Thought, Zhang et al. 2025 and DEAR all report it. But the most rigorous 2026 budget-matched study (23 models, 5,500+ runs) found mixed-model teams **lose to majority votes over their own rosters**, with accuracy tracking member capability, not heterogeneity.

### Cited Findings
- **Du, Li, Torralba, Tenenbaum, Mordatch (2023). "Improving Factuality and Reasoning in Language Models through Multiagent Debate." (venue not verified; ICML 2024 per common citation).** https://arxiv.org/abs/2305.14325 — Several instances of the same model debate over rounds and improve math and strategic reasoning and factual validity. This is the canonical homogeneous baseline. — [arXiv](https://arxiv.org/abs/2305.14325)
- **Liang et al. (2023/2024). "Encouraging Divergent Thinking in Large Language Models through Multi-Agent Debate." EMNLP 2024.** https://arxiv.org/abs/2305.19118 — Identifies "Degeneration-of-Thought": once confident, a self-reflecting LLM cannot generate novel thoughts even if wrong. "Tit-for-tat" debate with a judge fixes this on counter-intuitive arithmetic and commonsense MT. **Notes "LLMs might not be a fair judge if different LLMs are used for agents"**, an early hint of judge self-preference in mixed teams. — [arXiv](https://arxiv.org/abs/2305.19118)
- **Chen, Saha, Bansal (2023/2024). "ReConcile: Round-Table Conference Improves Reasoning via Consensus among Diverse LLMs." ACL 2024.** https://arxiv.org/abs/2309.13007 — Multi-model round table with confidence-weighted voting. Up to **+11.4%** over prior single- and multi-agent baselines, beats GPT-4 on three datasets, and gives +8% on MATH with mixed API/open/domain models. Ablations show "the diversity originating from different models is critical to its superior performance." — [arXiv](https://arxiv.org/abs/2309.13007). (Exact model versions were not verified in this session. They were 2023-era API models.)
- **Hegazy (2024). "Diversity of Thought Elicits Stronger Reasoning Capabilities in Multi-Agent Debate Frameworks." J. Robotics & Automation Research 5(3).** https://arxiv.org/abs/2410.12853 — After 4 rounds, **Gemini-Pro + Mixtral 8x7B + PaLM 2-M reached 91% on GSM-8K (beating GPT-4), vs 82% for 3× Gemini-Pro.** 94% on ASDiv. Single author, low-tier venue, older models. — [arXiv](https://arxiv.org/abs/2410.12853)
- **Smit et al. (2023). "Should we be going MAD? A Look at Multi-Agent Debate Strategies for LLMs." (venue not verified).** https://arxiv.org/abs/2311.17371 — MAD "do[es] not reliably outperform" self-consistency or multi-path ensembling, and is hyperparameter-sensitive. Tuning agreement levels can make it win. — [arXiv](https://arxiv.org/abs/2311.17371)
- **Zhang, Cui, Chen, Wang et al. (2025). "Stop Overvaluing Multi-Agent Debate — We Must Rethink Evaluation and Embrace Model Heterogeneity." arXiv position paper (2502.08788).** https://arxiv.org/abs/2502.08788 — Evaluates 5 MAD methods × 9 benchmarks × 4 foundation models. **MAD "often fail[s] to outperform simple single-agent baselines such as Chain-of-Thought and Self-Consistency, even when consuming significantly more inference-time computation."** Model heterogeneity is "a universal antidote to consistently improve current MAD frameworks." — [arXiv](https://arxiv.org/abs/2502.08788). (The four model names were not verified in this session.)
- **Choi, Zhu, Li (2025). "Debate or Vote: Which Yields Better Decisions in Multi-Agent LLMs?" NeurIPS 2025 Spotlight.** https://arxiv.org/abs/2508.17536 — **Majority voting alone accounts for most of MAD's gains.** It proves that debate induces a martingale over beliefs, so "debate alone does not improve expected correctness". Only interventions biased toward correction help. — [arXiv](https://arxiv.org/abs/2508.17536)
- **Ferreira, Liu, Zheng (2026). "Beyond Symmetric Agents: Cognitive Diversity and Multi-Agent Debate in Small Language Models." Submitted to ICLR 2027.** https://arxiv.org/abs/2609.35875 — 23 small open models from 11 vendor families, 5,500+ runs, budget-matched majority-vote controls. The diversity hypothesis "is rejected on every axis". At matched budget, debate ties or loses to self-consistency at **1.6× wall-clock and 3.4× tokens**. **Mixed-model teams lose to majority votes over their own rosters, with accuracy tracking member capability rather than heterogeneity.** Persona prompting reduces accuracy. Nearly all benefit comes from the first exchange. Debate transcripts silently overflowing context windows moved results by 1.8 points. — [arXiv](https://arxiv.org/abs/2609.35875)
- **Nilayam et al. (2026). "Heterogeneous LLM Debate Under Adversarial Peers." arXiv.** https://arxiv.org/abs/2606.19826 — An honest heterogeneous peer cuts harmful revisions **from 89% to 35%** (Llama-3.1-70B defenders, MATH-hard), while an adversarial heterogeneous peer pushes them back to 90%. With a same-family adversary present, an honest other-family peer cuts flips of initially-correct answers from 31% to 6%. — [arXiv](https://arxiv.org/abs/2606.19826)
- **Wu et al. (2026). "Group Perspective Matters: Regulating Debate Relationships… (DEAR)." NeurIPS 2026.** https://arxiv.org/abs/2608.03648 — Tackles "blind conformity" in MAD with RL agents that choose which peers to reference. The search snippet reported that model-level differentiation is the primary driver and personas add marginal gains (from the PDF snippet, not verified in the abstract). — [arXiv](https://arxiv.org/abs/2608.03648)
- **Ye et al. (2025). "X-MAS: Towards Building Multi-Agent Systems with Heterogeneous LLMs." arXiv.** https://arxiv.org/abs/2505.16997 — 27 LLMs × 5 domains × 5 MAS functions (1.7M evaluations). **Swapping homogeneous for heterogeneous backbones, with no structural redesign, gives up to +8.4% on MATH (chatbot-only) and +47% on AIME (mixed chatbot + reasoner).** Takeaway: assign each role (planner, reviser, aggregator, evaluator) the model that is best *at that function*.

### Inferences
- The defensible reading: **heterogeneity helps debate mainly by breaking same-model conformity/sycophancy** (Liang's Degeneration-of-Thought; Nilayam's harmful-revision drop). But a budget-matched vote over the same heterogeneous roster usually captures the gains more cheaply (Choi; Ferreira).
- For a three-vendor setup, **independent answers + vote/select beats multi-round debate** on cost and usually on accuracy. Use at most one exchange round if you debate at all.
- Heterogeneity is also an attack surface. A compromised or prompt-injected agent from any vendor can drag honest ones (Nilayam).

### Gaps
- Most debate studies use older or small models. No budget-matched heterogeneous-debate study was found on Opus 5.x / GPT-5.x / Gemini 3.x for software tasks.
- Ferreira et al. (small models, rejected diversity) and Zhang et al. (heterogeneity a "universal antidote") conflict. Model scale and budget matching are the likely explanations, but no paper directly reconciles them.

---

## Q4. Model routing and cascades across providers (cost/quality)

### Takeaway
Cascades and routers reliably cut cost by roughly 40–98% at matched quality in their own papers. A 2026 unified re-evaluation, however, found **many routers, including commercial ones, fail to reliably beat simply using the best single model**, mainly because they don't recall which model was right. Careful curation of a small model pool beats bigger pools.

### Cited Findings
- **Chen, Zaharia, Zou (2023). "FrugalGPT…" (venue not verified; TMLR per common citation).** https://arxiv.org/abs/2305.05176 — LLM cascade with a learned scorer. **Matches GPT-4 with up to 98% cost reduction, or +4% accuracy at equal cost.** Provider prices differ by up to two orders of magnitude. 2023-era models (GPT-4, ChatGPT, J1-Jumbo…). — [arXiv](https://arxiv.org/abs/2305.05176)
- **Jiang, Ren, Lin (2023). "LLM-Blender: Ensembling LLMs with Pairwise Ranking and Generative Fusion." ACL 2023.** https://arxiv.org/abs/2306.02561 — PairRanker (a cross-attention pairwise comparator) plus GenFuser (fuses the top-k). The motivation is that "optimal LLMs for different examples can significantly vary". Open-source models only. Precursor to "select then fuse". — [arXiv](https://arxiv.org/abs/2306.02561)
- **Ong et al. (2024). "RouteLLM: Learning to Route LLMs with Preference Data." (venue not verified).** https://arxiv.org/abs/2406.18665 — Strong/weak binary routers trained on Chatbot Arena preferences. **Over 2× cost reduction without quality loss.** Routers transfer when the strong/weak pair is swapped at test time. — [arXiv](https://arxiv.org/abs/2406.18665)
- **Ding et al. (2024). "Hybrid LLM: Cost-Efficient and Quality-Aware Query Routing." ICLR 2024.** https://arxiv.org/abs/2404.14618 — A difficulty-predicting router gives **up to 40% fewer large-model calls with no quality drop**, with a tunable threshold. — [arXiv](https://arxiv.org/abs/2404.14618)
- **Yue et al. (2023). "LLM Cascades with Mixture of Thoughts Representations." ICLR 2024.** https://arxiv.org/abs/2310.03094 — Uses the weak model's **answer consistency** (CoT vs Program-of-Thought) as a difficulty signal for escalation. GPT-3.5→GPT-4 cascade matches GPT-4 at **40% of the cost**. — [arXiv](https://arxiv.org/abs/2310.03094)
- **Aggarwal, Madaan et al. (2023). "AutoMix: Automatically Mixing Language Models." NeurIPS 2024.** https://arxiv.org/abs/2310.12963 — The small model self-verifies (few-shot) and a POMDP router escalates. **>50% cost reduction at comparable performance.** — [arXiv](https://arxiv.org/abs/2310.12963)
- **Hu et al. (2024). "RouterBench."** https://arxiv.org/abs/2403.12031 — 405k inference outcomes and a theoretical routing framework (Martian). — [arXiv](https://arxiv.org/abs/2403.12031)
- **Feng, Shen, You (2024). "GraphRouter."** https://arxiv.org/abs/2410.03834 — An inductive graph router that generalizes to new LLMs without retraining, with ≥12.3% improvement over prior routers. — [arXiv](https://arxiv.org/abs/2410.03834)
- **Yue et al. (2025). "MasRouter: Learning to Route LLMs for Multi-Agent Systems."** https://arxiv.org/abs/2502.11133 — Routes collaboration mode, roles *and* per-role LLM. +1.8–8.2% on MBPP and up to 52% overhead reduction on HumanEval. — [arXiv](https://arxiv.org/abs/2502.11133)
- **Zhang, Feng, You (2025). "Router-R1." NeurIPS 2025.** https://arxiv.org/abs/2506.09033 — The router is itself an RL-trained LLM that interleaves think and route steps across multiple models with a cost reward. It conditions only on model descriptors (price, latency, sample performance), so it generalizes to unseen models. — [arXiv](https://arxiv.org/abs/2506.09033)
- **Tran et al. (2025). "Arch-Router." arXiv.** https://arxiv.org/abs/2506.16655 — A 1.5B router that maps queries to *user-defined* domain/action policies (preference-aligned rather than benchmark-aligned). New models can be added without retraining. — [arXiv](https://arxiv.org/abs/2506.16655)
- **Li, Zhang et al. (2026). "LLMRouterBench." arXiv.** https://arxiv.org/abs/2601.07206 — 400K instances, 21 datasets, 33 models, 10 baselines. **"Many routing methods exhibit similar performance under unified evaluation, and several recent approaches, including commercial routers, fail to reliably outperform a simple baseline."** The gap to Oracle is driven by "model-recall failures". **"Larger ensembles exhibit diminishing returns compared to careful model curation."** — [arXiv](https://arxiv.org/abs/2601.07206)
- **Gao et al. (2025). "Single-agent or Multi-agent Systems? Why Not Both?" arXiv.** https://arxiv.org/abs/2505.18286 — With o3 and Gemini-2.5-Pro-era models, **"benefits of MAS over SAS diminish as LLM capabilities improve."** Request cascading SAS→MAS gives +1.1–12% accuracy and up to 20% lower cost. — [arXiv](https://arxiv.org/abs/2505.18286)

### Inferences
- For a personal team on flat-rate subscriptions, learned routers are probably not worth it. A **hand-written routing policy by task type** (Arch-Router style) plus a **consistency-based escalation** (Yue et al.; AutoMix) is a realistic, evidence-backed approach. Example: if a cheap model's two attempts disagree, escalate to Opus or GPT-5.x.
- LLMRouterBench's finding that curation beats ensemble size supports keeping the pool to about 3 strong models, one per vendor, rather than many.

### Gaps
- Almost all routing results are on single-turn QA/benchmarks. No routing study was found on long-horizon agentic coding sessions across vendor CLIs.
- Subscription (flat-rate) economics are not modeled in any routing paper; all assume per-token pricing.

---

## Q5. LLM-as-a-judge, self-preference and family bias: implications for cross-model review

### Takeaway
LLM judges favor their own outputs (self-recognition causally linked to self-preference), outputs with low perplexity to them, and outputs from **similar models or the same family**, including via "preference leakage". Panels of diverse-family judges reduce this bias and are cheaper than one large judge. **Never let a model grade its own family's work when the grade decides anything.**

### Cited Findings
- **Zheng et al. (2023). "Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena." NeurIPS 2023 Datasets & Benchmarks.** https://arxiv.org/abs/2306.05685 — Documents **position, verbosity and self-enhancement biases**. GPT-4 judge reaches **>80% agreement with humans**, the same as human-human agreement. Proposes mitigations such as swapping positions. — [arXiv](https://arxiv.org/abs/2306.05685)
- **Panickssery, Bowman, Feng (2024). "LLM Evaluators Recognize and Favor Their Own Generations." (venue not verified; NeurIPS 2024 per common citation).** https://arxiv.org/abs/2404.13076 — GPT-4 and Llama 2 have "non-trivial accuracy" at recognizing their own outputs. Fine-tuning reveals a **linear correlation between self-recognition and self-preference strength**, and controlled experiments support causality. — [arXiv](https://arxiv.org/abs/2404.13076)
- **Wataoka, Takahashi, Ri (2024). "Self-Preference Bias in LLM-as-a-Judge." NeurIPS 2024 SafeGenAI Workshop.** https://arxiv.org/abs/2410.21819 — Proposes a metric showing that GPT-4 has significant self-preference. LLMs rate **lower-perplexity (more familiar) text higher than humans do, whether or not they generated it**, so the bias is fundamentally familiarity-driven. — [arXiv](https://arxiv.org/abs/2410.21819)
- **Ye et al. (2024). "Justice or Prejudice? Quantifying Biases in LLM-as-a-Judge" (CALM).** https://arxiv.org/abs/2410.02736 — 12 bias types. "Significant biases persist in certain specific tasks" even for advanced models. — [arXiv](https://arxiv.org/abs/2410.02736)
- **Verga et al. (2024). "Replacing Judges with Juries: Evaluating LLM Generations with a Panel of Diverse Models" (PoLL; Cohere).** https://arxiv.org/abs/2404.18796 — A panel of smaller models from **disjoint families** beats a single large judge across 3 settings and 6 datasets. It "exhibits less intra-model bias" and is **>7× cheaper**. — [arXiv](https://arxiv.org/abs/2404.18796)
- **Li et al. (2025). "Preference Leakage: A Contamination Problem in LLM-as-a-judge." ICLR 2026.** https://arxiv.org/abs/2502.01534 — Judges are biased toward student models that are related to them: same model, inheritance (distilled), or **same model family**. It is "harder to detect" than previously known biases. — [arXiv](https://arxiv.org/abs/2502.01534)
- **Goel et al. (2025). "Great Models Think Alike and this Undermines AI Oversight." (venue not verified).** https://arxiv.org/abs/2502.04313 — Introduces **CAPA**, a similarity measure based on overlapping mistakes. **LLM-as-judge scores favor models similar to the judge, generalizing self-preference.** "Model mistakes are becoming more similar with increasing capabilities, pointing to risks from correlated failures." — [arXiv](https://arxiv.org/abs/2502.04313)
- **Kim, Garg, Peng, Garg (2025). "Correlated Errors in Large Language Models." ICML 2025** (judge experiment). https://arxiv.org/abs/2506.07962 — A judge **inflates the accuracy of less-accurate models when it shares their wrong answers**, and same-provider models are often notably inflated. Magnitudes are shown in figures only. — [arXiv HTML](https://arxiv.org/html/2506.07962v1)

### Inferences
- In a Claude/Gemini/OpenAI team, an evaluator from the same vendor as the author is the worst choice. A **panel with one judge per vendor (excluding or down-weighting the author's vendor)** is the literature-backed default.
- The perplexity mechanism (Wataoka) means that even cross-vendor judges favor "house-style" text. Grading against explicit rubrics and tests reduces this more than vendor choice does.
- Practical mitigations from the literature: swap answer positions, strip model-identifying style where possible, require evidence (tests, citations) in judgments, and prefer pairwise comparisons with order randomization.

### Gaps
- No study found that quantifies self-preference specifically for Claude 4.x/5.x or Gemini 3.x judges on code review. Most evidence is GPT-4 / Llama-2 era.
- Whether self-preference persists when the judge must cite failing tests (i.e., grounded judging) was not found.

---

## Q6. Self-correction limits: why an external critic (tool or different model) is needed

### Takeaway
Without external feedback, LLMs generally **cannot** self-correct reasoning and can make answers worse. Self-correction works with **reliable external feedback** (tools, tests, search) or specific fine-tuning. Reasoning-trained models self-verify poorly but verify *other* families' work well. Tests and tools come first; a different-model critic comes second.

### Cited Findings
- **Huang, Chen, Mishra, Zheng et al. (2023). "Large Language Models Cannot Self-Correct Reasoning Yet." ICLR 2024.** https://arxiv.org/abs/2310.01798 — "LLMs struggle to self-correct their responses without external feedback, and at times, their performance even degrades after self-correction." — [arXiv](https://arxiv.org/abs/2310.01798). (Models were GPT-3.5/GPT-4-era; specifics not verified in this session.)
- **Gou et al. (2023). "CRITIC: LLMs Can Self-Correct with Tool-Interactive Critiquing." ICLR 2024.** https://arxiv.org/abs/2305.11738 — Critique-and-revise using search engines and code interpreters consistently improves QA, math program synthesis and toxicity reduction. Highlights "the crucial importance of external feedback". — [arXiv](https://arxiv.org/abs/2305.11738)
- **Kamoi et al. (2024). "When Can LLMs Actually Correct Their Own Mistakes? A Critical Survey." TACL 12:1417-1440.** https://arxiv.org/abs/2406.01297 — (1) "**no prior work demonstrates successful self-correction with feedback from prompted LLMs**, except for studies in tasks that are exceptionally suited for self-correction"; (2) self-correction works with reliable external feedback; (3) large-scale fine-tuning enables it. Many earlier positive results used unfair evaluations. — [arXiv](https://arxiv.org/abs/2406.01297)
- **Tang et al. (2025). "RealCritic." arXiv.** https://arxiv.org/abs/2501.14492 — A closed-loop critique benchmark covering self-, cross- and iterative critique. **Classical LLMs can underperform their own baseline under self-critique**, and the reasoning model o1-mini leads in all critique settings. — [arXiv](https://arxiv.org/abs/2501.14492)
- **McAleese et al. (OpenAI, 2024). "LLM Critics Help Catch LLM Bugs" (CriticGPT).** https://arxiv.org/abs/2407.00215 — RLHF-trained critic. Model critiques were preferred over human critiques in **63%** of cases on natural LLM code errors, and models catch more bugs than paid contractors. Critics also **hallucinate bugs**. Human+critic teams catch similar numbers of bugs while hallucinating less. — [arXiv](https://arxiv.org/abs/2407.00215)
- **Lu et al. (2025)**, see Q1. Reasoning post-training **reduces self-verification gain but increases cross-family verification gain**. Qwen3 spontaneously self-verifies 96% of the time, but this gives little benefit. — [arXiv HTML](https://arxiv.org/html/2512.02304v2)
- **Liang et al. (2023)**, see Q3. Degeneration-of-Thought: self-reflection cannot escape confident wrong answers. — [arXiv](https://arxiv.org/abs/2305.19118)

### Inferences
- The ordering of feedback quality suggested by this literature is: **executable checks (tests, type checks, linters, citation fetchers) > a different-family critic > a fresh-context same-model critic > same-session self-critique.** Song (Q1) adds that same-session second passes can be net-negative.
- Critic hallucination (CriticGPT; the 62% false-positive rise in Song's prior work) means review loops need a **gate**. Only act on findings the author model or tests can confirm, or the loop churns.

### Gaps
- No study found that directly compares "different-model critic" vs "same-model fresh critic" within a CRITIC-style tool-grounded loop. That would isolate whether vendor diversity still matters once tests exist.

---

## Q7. Weak-strong collaboration: small model + frontier model (advisor, consultant, cascade)

### Takeaway
Small or cheap models are useful as **advisors, drafters or first-pass filters** for frontier models. Trained advisor models improve closed frontier models notably and transfer from cheap to frontier targets. Cascades let cheap models handle easy cases. But as cross-*reviewers*, lightweight models add little (Song, Q1).

### Cited Findings
- **Asawa, Zhu, O'Neill, Zaharia et al. (2025). "How to Train Your Advisor: Steering Black-Box LLMs with Advisor Models." ICML 2026.** https://arxiv.org/abs/2510.02453 — Small open models are RL-trained to emit per-instance advice to black-box models. **+27.4% for GPT-5.2 on RuleArena (Taxes); −24.6% steps for Gemini 3 Pro on SWE agent tasks; 85–100% vs 40–60% (static prompt optimizers) for personalizing GPT-5.** An advisor trained against a cheap student transfers to a frontier model, with no degradation on other benchmarks. — [arXiv](https://arxiv.org/abs/2510.02453)
- **Jiao et al. (2025). "Synergistic Weak-Strong Collaboration by Aligning Preferences." arXiv.** https://arxiv.org/abs/2504.15188 — A specialized weak model drafts and supplies domain background, and a strong general model refines. The weak model is preference-tuned on collaborative feedback. The pair "significantly outperforms each model alone" across 3 domains. — [arXiv](https://arxiv.org/abs/2504.15188)
- **Fu et al. (2026). "Tandem: Riding Together with Large and Small Language Models for Efficient Reasoning." ACL 2026 Findings.** https://arxiv.org/abs/2604.23623 — The LLM emits compact "critical reasoning insights" and stops early, and the SLM does the full reasoning. **~40% compute reduction with superior or competitive performance** on math and code. — [arXiv](https://arxiv.org/abs/2604.23623)
- **Cascades/routers** (FrugalGPT, AutoMix, Hybrid LLM, Yue et al.) — see Q4. Cheap model first, escalate on low confidence or disagreement. 40–98% cost savings in-paper.
- **Maryanskyy et al. (2026)** — exploratory, not pre-registered: adding a weaker model to a diverse generate-then-select team *improved* performance while cutting cost (p<10⁻⁴). — [arXiv](https://arxiv.org/abs/2603.20324)
- **Goel et al. (2025)** — weak-to-strong gains depend on **complementary knowledge** between weak supervisor and strong student, measured by low CAPA similarity. — [arXiv](https://arxiv.org/abs/2502.04313)

### Inferences
- In a subscription setup, the "advisor" pattern maps to a cheap model (Haiku/Flash/mini) producing scouting notes, plans or file maps that the frontier model consumes. That is evidence-supported for efficiency. The "lightweight reviewer" pattern is not.
- Weak models help most when they are **different** (complementary knowledge) and their contribution is **selected or filtered** by a strong model, not merged blindly.

### Gaps
- No study found on weak-strong collaboration *across vendors* specifically (e.g., Gemini Flash advising Claude Opus) for software engineering. Advisor Models comes closest (GPT/Gemini targets).

---

## Q8. Correlated errors across LLMs: does vendor diversity reduce shared blind spots?

### Takeaway
Only partly. Errors are strongly correlated across almost all LLMs (on HELM MMLU, models pick the same wrong answer ~60% of the time when both err vs a 33% chance baseline). Same-provider and same-architecture pairs correlate more. **The more accurate the models, the more correlated their errors, even across providers.** Vendor diversity buys real but shrinking decorrelation at the frontier. It works best on math, where wrong answers scatter, and worst on knowledge or misconception-type questions.

### Cited Findings
- **Kim, Garg, Peng, Garg (2025). "Correlated Errors in Large Language Models." ICML 2025.** https://arxiv.org/abs/2506.07962
  - *Data:* HuggingFace Open LLM Leaderboard (349 open models, 12,032 MMLU Qs), HELM (71 models incl. **GPT-4o, GPT-4-0613, Claude 3.5 Sonnet, Claude 3 Opus, Gemini 1.5 Pro**), and a resume-screening task (20 LLMs). — [arXiv HTML](https://arxiv.org/html/2506.07962v1)
  - *Results:* On HELM, models agree **~60%** when both err (chance = 1/3). On HuggingFace the mean is 0.423 vs ~0.12 chance. **100% (HF) / 97.5% (HELM) of model pairs exceed chance.** Regression coefficients for agreement-when-both-wrong: same company +0.066 (HF) / +0.022 (HELM); same architecture +0.076 (HF). Accuracy coefficients are positive in every dataset, and the both-accurate interaction is +0.023/+0.026/+0.043. "**Larger and more accurate models have highly correlated errors, even with distinct architectures and providers.**" — [arXiv](https://arxiv.org/abs/2506.07962)
  - *Limitations:* multiple-choice MMLU plus resumes only, with no open-ended generation or code. Treats all wrong answers alike. Model features unavailable for proprietary models. — [arXiv HTML](https://arxiv.org/html/2506.07962v1)
- **Goel et al. (2025). "Great Models Think Alike…"** — "model mistakes are becoming more similar with increasing capabilities." — [arXiv](https://arxiv.org/abs/2502.04313)
- **Liu (2026). LLMs as a Jury** — the cross-model consensus ceiling is a **"shared-error floor where models share a misconception, near zero on math but non-trivial on science."** — [arXiv](https://arxiv.org/abs/2607.10139)
- **Lu et al. (2025)** — verification gains fall as solver/verifier similarity rises, and cross-family is best. — [arXiv](https://arxiv.org/abs/2512.02304)
- **Song (2026)** — GPT-5.4 and Claude-fresh-context reviewers overlapped only 41.2% (Jaccard) on found planted errors, which means substantial non-shared detection in practice. — [arXiv HTML](https://arxiv.org/html/2610.01471v2)
- **Rajan (2025)** — the cited claim in the search snippet that LLM agents' error correlations were 0.62–0.89 refers to role-prompted agents of the *same* model. Their added information was 0.030 bits vs 0.268 expected under independence. — [arXiv](https://arxiv.org/abs/2511.16708)
- **Yang et al. (2026). "Can Agentic Code Review Catch Vulnerabilities Before They Are Merged?" (SecPRBench).** https://arxiv.org/abs/2610.33509 — 265 real bug-introducing commits (Firefox, V8, OpenSSL…). Across 8 frontier models **recall ranges 32.5–78.1% (Grok 4.6, GPT-6 sol top)**. **In 68% of misses the agent flags the right file but argues for a different mechanism.** Vendor harnesses diverge: OpenAI's Codex Security −8.3 recall points (abstains), Anthropic's Defending Code harness +7.7 (at higher cost). — [arXiv](https://arxiv.org/abs/2610.33509)
- **Rajan (2026). "Recall Without Discrimination."** https://arxiv.org/abs/2602.17875 — A multi-agent vulnerability detector is at chance on paired vulnerable/fixed code (flags 85% of fixed functions). **Union voting "adds recall and false positives at the same rate."** Of 7 backbones as single agents, only Claude Opus 5.5 and Sonnet 5.5 were clearly above chance (often citing the CVE, a contamination caveat). An injected "already audited" comment shifted GPT-4.1 toward PASS (recall 74%→57%) and Claude Opus toward FAIL. — [arXiv](https://arxiv.org/abs/2602.17875)
- **Schoenegger, Tuminauskaite, Park, Tetlock (2024). "Wisdom of the Silicon Crowd."** https://arxiv.org/abs/2402.19379 — A 12-LLM ensemble forecast on 31 binary questions was **not statistically different from a 925-person human crowd** (preregistered). It shows a shared "acquiescence" bias (mean predictions >50%), i.e., a correlated error that aggregation did not cancel. — [arXiv](https://arxiv.org/abs/2402.19379)

### Inferences
- Vendor diversity is **necessary but not sufficient** for independent errors. Frontier models from Anthropic, Google and OpenAI share large blind spots (shared training data, shared benchmark targets), and the overlap grows with capability.
- Diversity across vendors helps most where wrong answers scatter (math, code with tests) and least on shared misconceptions (science and knowledge questions, "plausible but wrong mechanism" security bugs).
- Union-voting reviewers raise false positives as fast as recall. Combine cross-vendor reviewers by **requiring agreement or test confirmation**, not by taking the union of all flags.
- Diversity of *information* (withholding the request, giving different context, different tools) is a second, possibly cheaper, source of decorrelation (Song; Ann et al.).

### Gaps
- Kim et al. measure correlation only on multiple choice. No large-scale error-correlation study was found on **code generation or code review** across Claude/GPT/Gemini.
- No study quantifies how much decorrelation remains among the *current* (late-2026) frontier tier specifically.

---

## Cross-cutting: MAS reliability and when to use multiple models at all

### Takeaway
Multi-agent gains shrink as single models improve, and are task-dependent (strongly positive on decomposable work, strongly negative on sequential work). Failures cluster in system design, inter-agent misalignment and verification. Heterogeneity is one lever among several and does not fix a badly structured system.

### Cited Findings
- **Kim, Gu, Park et al. (Google, 2025). "Towards a Science of Scaling Agent Systems."** https://arxiv.org/abs/2512.08296 — 260 configurations, 5 architectures, 3 LLM families. Results range from **+80.8% (decomposable financial reasoning) to −70.0% (sequential planning)** vs single agent. Capability saturation: coordination has diminishing returns once the single-agent baseline is high. **Architectures without centralized verification propagate errors more.** — [arXiv](https://arxiv.org/abs/2512.08296)
- **Cemri et al. (2025). "Why Do Multi-Agent LLM Systems Fail?" (MAST).** https://arxiv.org/abs/2503.13657 — 1,600+ traces across 7 frameworks (GPT-4, Claude 3, Qwen2.5, CodeLlama). **14 failure modes in 3 categories: system design, inter-agent misalignment, task verification** (κ=0.88). — [arXiv](https://arxiv.org/abs/2503.13657)
- **Li et al. (2024). "More Agents Is All You Need." TMLR.** https://arxiv.org/abs/2402.05120 — Plain sampling-and-voting scales performance with agent count, and the effect is larger on harder tasks. This is the budget-matched baseline every heterogeneous method should beat. — [arXiv](https://arxiv.org/abs/2402.05120)
- **Gao et al. (2025)** — MAS advantage diminishes with o3/Gemini-2.5-era capability. — [arXiv](https://arxiv.org/abs/2505.18286)

### Inferences
- Synthesis for a Claude + Gemini + OpenAI team, consistent with all of the above:
  1. **One strong lead/author model** owns writes (avoids misalignment failures; supports centralized verification).
  2. **Independent proposals from different vendors** for hard design or debugging questions, with no cross-reading, then **select** with tests or a judge panel that excludes the author's vendor.
  3. **Review = fresh-context same-vendor review + one top-tier other-vendor review**, with the reviewer seeing artifact plus spec, not author reasoning or other reviews. Act only on findings confirmed by tests or by both reviewers.
  4. **Ground everything in executable checks** (tests, linters, citation fetchers). These beat any LLM critic.
  5. Use cheap models as **advisors, scouts or first-pass filters with escalation**, not as reviewers.
  6. Treat debate and multi-round discussion as a last resort. Vote or select over independent answers is usually as good and cheaper.

### Gaps
- Most of the 2026 cross-vendor evidence comes from single-author preprints (Song, Rajan, Liu) or small samples. Replication with natural bugs, multiple generators and late-2026 frontier models is still missing.
- Venues not verified this session: MoA, RouteLLM, Panickssery et al., FrugalGPT, Goel et al., Du et al. These are commonly cited as ICLR 2025, ICLR 2025, NeurIPS 2024, TMLR, ICML 2025 and ICML 2024 respectively, but this was not confirmed from primary pages.
