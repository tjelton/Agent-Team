# LLM-Based Student Simulators (Simulated Learners) for Testing Educational Content, Tutors and Learning Apps

Scope note: researched 2026-12-20. Many of the most relevant papers are 2025–2026 arXiv preprints, and for several of them only the abstract was read (flagged below). Numbers are reported only where a source gave them. "Preprint" means no peer-reviewed venue was confirmed.

---

## 1. What approaches exist, and what are the key systems (2023–2026)?

### Takeaway
There are five main kinds of simulator: (a) prompted LLM personas, (b) LLMs conditioned on a knowledge state or a list of misconceptions, (c) LLMs fine-tuned or RL-trained on real student data, (d) LLMs whose answers are driven by a classic learner model (knowledge tracing), and (e) classic computational learners such as Apprentice Learner that actually learn inside tutor interfaces. The field is moving from (a) towards (b)–(d) because plain prompted personas have been shown to be unfaithful.

### Cited Findings
**Taxonomy / framing**
- A CMU/UMD/NEOLAF position paper (Yuan, Xiao, Li, Xuan, Tong, Diab, Mitchell; arXiv:2601.05473, Jan 2026, theoretical with no experiments of its own) proposes an "Epistemic State Specification" scale for simulators. E0 = unspecified (plain persona prompt), E1 = static bounded knowledge, E2 = curriculum-indexed, E3 = misconception-structured, E4 = calibrated on or learned from human data. It also proposes a "Goal × Environment" framework: the goal is to simulate performance, learning, or human aspects; the environment is domain × population/persona × modality. — [Towards Valid Student Simulation with LLMs](https://arxiv.org/html/2601.05473v1)
- A 2025 review covers simulated-student architectures and their uses in data generation, teacher training and content evaluation. — [Simulating Students with LLMs: A Review (arXiv:2511.06078)](https://arxiv.org/html/2511.06078v1)

**(a) Prompted personas / generative agents (teacher training, classroom simulation)**
- GPTeach (Markel et al., 2023) trains novice TAs by simulating two students in online office hours. Each has a predefined persona, including emotional traits such as "anxious" or "overconfident". — described in [Simulating Students review](https://arxiv.org/html/2511.06078v1) / search survey summaries
- SimClass places multiple LLM agents in classroom roles, with a class-level controller that manages turn-taking and topic flow. Trials with real students showed teacher–student and student–student exchanges. — [Simulating Students review](https://arxiv.org/html/2511.06078v1)
- MathVC is a multi-character LLM-simulated virtual classroom for maths. — [MathVC arXiv:2404.06711](https://arxiv.org/pdf/2404.06711)
- TeachTune (Jin, Yoo, Park, Lee, Xu Wang, Juho Kim; arXiv:2410.04078; surveys describe it as CHI 2025) lets teachers set a simulated student's prior knowledge, motivation and personality traits. Teachers then review their pedagogical agents by watching automated multi-turn chats with those students. Simulated behaviour "correlates strongly" with the input knowledge and motivation levels, with accuracy gaps within 5% and 10%. In a between-subjects study, 30 science teachers reported lower task load and covered more diverse student profiles than with a baseline. — [TeachTune](https://arxiv.org/abs/2410.04078)

**(b) Knowledge-state / misconception-conditioned LLMs**
- Generative Students (Xinyi Lu & Xu Wang, L@S 2024) builds GPT-4 student profiles on the KLI framework. Each profile lists the knowledge components the student has mastered, is confused about, or shows no evidence of knowing. 45 generative students answered 20 MCQs on heuristic evaluation. Their responses had a "high correlation" with real students' responses, and the two groups substantially overlapped on which questions were hard. The abstract gives no coefficient. — [Generative Students arXiv:2405.11591](https://arxiv.org/abs/2405.11591); [ACM DL](https://dl.acm.org/doi/10.1145/3657604.3662031)
- MathDial (Macina, Daheim, Pal Chowdhury, Sinha, Kapur, Gurevych, Sachan; EMNLP Findings 2023) is about 3k one-to-one tutoring dialogues. Human teachers were paired with an LLM prompted to show common student errors on multi-step maths problems. It is used both for tutor fine-tuning and for an interactive evaluation that measures the trade-off between "student solves it" and "tutor tells the answer". — [MathDial arXiv:2305.14536](https://arxiv.org/abs/2305.14536)
- AdaTutor (arXiv:2610.34659, preprint) builds a stateful misconception-bearing student simulator. A misconception is kept only if the simulated student follows the intended wrong belief and performs worse than a "mastered" control. — [AdaTutor](https://arxiv.org/pdf/2610.34659)
- MisconceptDialogue (arXiv:2610.31679, preprint) evaluates maths tutors with LLM-simulated students carrying misconceptions drawn from a Math Misconceptions Benchmark (55 misconceptions, 220 examples). — [MisconceptDialogue](https://arxiv.org/abs/2610.31679)
- In the NAEP difficulty study, LLMs role-play grade 4/8/12 students assigned to NAEP achievement levels (Below Basic / Basic / Proficient / Advanced, in a 25/35/25/15% mix). — [Take Out Your Calculators, arXiv:2601.09953 / ACL Findings 2026](https://arxiv.org/html/2601.09953v2)

**(c) Simulators trained on real student data**
- StudentSim (Ke Yang, Chenglong Wang, Michel Galley, Chandan Singh, Jeevana Priya Inala, ChengXiang Zhai, Jianfeng Gao; Microsoft Research / UIUC; arXiv:2609.01591, Sept 2026, preprint) pools training across students and then specialises per student on sparse data. It is evaluated on public learner datasets in chess, L2 English writing and maths, with 60 students in the StudentSimEval protocol. — [StudentSim](https://arxiv.org/abs/2609.01591); [code](https://github.com/microsoft/StudentSim)
- Classroom Simulacra (Songlin Xu et al., UCSD, CHI 2025) collected 6 weeks of fine-grained interaction logs from 60 workshop students. Its "Transferable Iterative Reflection" module, which works with both prompted and fine-tuned LLMs, simulated student learning more accurately than classical deep-learning (knowledge-tracing-style) models, even with limited demonstration data. The abstract gives no numbers. — [Classroom Simulacra arXiv:2502.02780](https://arxiv.org/abs/2502.02780)
- Optimizing Tutor LLMs for Pedagogy While Maintaining Student Engagement (Li, Macina, Geiping, Sachan; arXiv:2612.14193, Dec 2026, preprint) swaps the "assistant LLM as student" for a user model: an LLM trained to imitate human users that can lose interest and quit. — [arXiv:2612.14193](https://arxiv.org/abs/2612.14193v1)
- MISTAKE (Alexis Ross & Jacob Andreas, MIT; arXiv:2510.11502, preprint) uses cycle consistency between incorrect answers and latent misconceptions to build synthetic error data, then trains on it. Reported gains: simulating misconception-specific wrong answers, inferring misconceptions from wrong answers, and generating distractors closer to expert-written ones. Only the abstract was read, so no numbers. — [MISTAKE](https://arxiv.org/abs/2510.11502)

**(d) Knowledge-tracing-driven LLM simulators**
- In EduClaw-Bench (Unggi Lee et al.; arXiv:2608.03206, Aug 2026, preprint), each simulated learner's concept mastery comes from a knowledge tracing model trained on real-student data, and that mastery drives its answers. A tutor agent works with the learner over a continuous 30-day relationship across 55 scenarios. — [EduClaw-Bench](https://arxiv.org/abs/2608.03206v1)

**(e) Classic computational learners**
- TutorGym (Weitekamp, Siddiqui, MacLellan; Georgia Tech; AIED 2025) connects LLMs, computational models of learning such as Apprentice Learner, and RL agents directly to existing ITSs (CTAT, Apprentice Tutors, OATutors; one source counts 223 tutor domains). Agents can act as tutors or as students, and their mistakes and learning curves can be compared with real student data. — [TutorGym arXiv:2505.01563](https://arxiv.org/abs/2505.01563); [GT page](https://tail.cc.gatech.edu/publications/weitekamp-aied-2025)

### Inferences
- In the Yuan et al. scheme, the "LLM persona" approach most developers reach for first is E0–E1, the least valid tier. A test harness should aim for E3 at minimum: explicit misconception plus knowledge-component masking, with behavioural checks.
- Trained simulators (StudentSim, user models) and knowledge-tracing-driven simulators (EduClaw-Bench) are the 2026 frontier. Few are yet packaged for drop-in use; StudentSim has a public repo.

### Gaps
- I did not retrieve primary sources for EduAgent, SimStudent (Matsuda et al.) or Agent4Edu, or for the details of GPTeach and SimClass beyond secondary descriptions. Their architectures and validation numbers are unverified here.
- No primary DeepMind/LearnLM paper was found that uses a simulated learner as its main evaluation instrument. LearnLM's simulated-student use is limited to automated red-teaming (see section 4).

---

## 2. How valid are simulated students? Known failure modes

### Takeaway
Validity depends on the use. Aggregate item difficulty from simulated classrooms can correlate reasonably with real data (r ≈ 0.6–0.8 in the best studies). Individual-level behaviour does much worse: realistic wrong answers, stable misconceptions, selective responses to feedback, disengagement, and realistic learning curves are all weak spots. The single most robust finding is the competence paradox: stronger models are worse at being weak students.

### Cited Findings
**Item difficulty / response distributions (the best-supported use)**
- NAEP study (Acquaye, Huang, Carpuat, Rudinger, UMD; ACL Findings 2026). 631 NAEP maths MCQs and 10 open-source models (Gemma-2 9B/27B, Gemma-3 4B/12B/27B, Llama-3 8B/70B, Qwen2.5 14B/32B, Qwen3-4B). Simulated responses fit to a Rasch model correlated with real difficulty at up to r ≈ 0.75 / 0.76 / 0.82 for grades 4 / 8 / 12, using a weighted top-3 ensemble. The best single model was Gemma-2-27B (r = 0.78, grade 12). Direct "predict percent correct" prompting gave near-zero correlations (about −0.14 to 0.14). Rasch AUCs were 0.77–0.90. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2); [ACL Anthology](https://aclanthology.org/2026.findings-acl.1807/)
- In the same study, simulated students matched the most popular wrong answer in only about 31–47% of items, "only modestly above chance". The method predicts correctness much better than error patterns. Algebra and Geometry were simulated worse than Measurement. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- Class size: for Gemma-2-9B at grade 4, r rose from 0.62 with 50 simulated students to 0.69 with 300, with diminishing returns beyond about 100. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- A large-scale study of over 20 models (Ming Li, ..., Tianyi Zhou; arXiv:2512.18880, ACL 2026) found that models "converge toward a shared machine consensus" rather than human difficulty. Scale did not reliably help, strong problem-solving ability hindered difficulty prediction, and models "struggle to simulate student capability limitations even when explicitly prompted" to a proficiency level. — [Can LLMs Estimate Student Struggles?](https://arxiv.org/abs/2512.18880)
- Medical item difficulty: one zero-shot synthetic-examinee approach reported Pearson r = .348 with IRT difficulty from real students. The search summary said the same work found proficiency simulation sensitive to model and prompt. — [LLMs as Judges and Examinees for Medical Item Difficulty (arXiv:2610.38402)](https://arxiv.org/pdf/2610.38402) (abstract/snippet only)
- A neural model predicting student responses, with 1PL IRT difficulties fitted to them, reached Pearson about 0.78 (Spearman about 0.76) on unseen questions. — [arXiv:2602.00034](https://arxiv.org/html/2602.00034) (snippet only)
- SMART aligns simulated LLM students with IRT ability for open-ended responses and reports outperforming prior difficulty-prediction methods. — [SMART arXiv:2507.05129](https://arxiv.org/pdf/2507.05129) (snippet only)

**Misconception faithfulness and sycophancy**
- Do, Sonkar & Sachan (ETH; arXiv:2605.12748, May 2026, preprint) define a Selective Flip Score. It asks whether a simulator corrects its answer more often when feedback targets its actual misconception than when feedback targets a different misconception or just says "wrong". Across 7 LLMs from 4B to 120B, SFS was near zero: simulators correct at similarly high rates whatever the feedback. They behave like "problem-solvers that abandon the simulated belief whenever they receive any corrective signal". — [arXiv:2605.12748](https://arxiv.org/abs/2605.12748)

**Competence leakage**
- Xu, Beigman Klebanov & Mikeska (ETS; arXiv:2611.34042, Nov 2026, preprint) analysed 3,339 simulated-learner utterances from 130 teacher–learner transcripts in 3 scenarios. Over-competence was the main misalignment. Violations recurred more in multi-turn than in isolated-question protocols. More capable models generally showed lower recurrence, but more reasoning effort did not consistently help and was slightly worse in multi-turn. — [Too Smart for Its Own Good?](https://arxiv.org/abs/2611.34042)
- The NAEP study points the other way on model strength. Weaker-at-maths models often simulated struggling students better: Llama-3.3-70B, at 92% accuracy, correlated poorly, and Gemma-2-9B matched Gemma-2-27B at grade 4. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- The contrast is real. The ETS paper says more capable models leak less in dialogue, while the NAEP and Li et al. papers say stronger solvers are worse at item-level weakness simulation. These measure different things (persona adherence in dialogue vs. response distributions), so neither should be over-generalised.
- Yuan et al. name the mechanisms: the "competence paradox" and "prior-knowledge entanglement". LLMs cannot unlearn expert schemas, so their errors may look like novice mistakes without reflecting stable misconceptions. Other failure modes they list: sudden novice-to-expert jumps, a "pedagogical placebo" risk of negative transfer for novice teachers, compressed heterogeneity and stereotypes, and judges rewarding polished but ungrounded responses. — [arXiv:2601.05473](https://arxiv.org/html/2601.05473v1)

**Engagement, affect and "too-cooperative" students**
- Li, Macina, Geiping & Sachan describe standard simulated students as "always enthusiastic and respond at every turn". Tutors trained against them give away solutions too often and struggle with less cooperative learners. — [arXiv:2612.14193](https://arxiv.org/abs/2612.14193v1)
- TutorCaseBench (923 case-grounded dialogues, preprint) notes in its related work that simulated students rarely show frustration or disengagement. — [arXiv:2610.30828](https://arxiv.org/pdf/2610.30828) (snippet only)

**Learning over time**
- TutorGym: LLMs trained as students with in-context learning produced "remarkably human-like learning curves". LLMs were poor tutors, though: none beat chance at labelling incorrect actions, and next-step correctness was about 52–70%. The authors note that LLM learners have not yet been directly compared with computational learning models on learning-curve reproduction. — [TutorGym](https://arxiv.org/abs/2505.01563) (abstract/excerpts)
- Classroom Simulacra: grounding in real learning histories with iterative reflection captures granular performance changes better than deep-learning baselines. Abstract only, no numbers. — [arXiv:2502.02780](https://arxiv.org/abs/2502.02780)

**Individual-level fidelity of prompted vs trained simulators**
- StudentSim on chess: behavioural fidelity F = 0.51 and guidance responsiveness R = 0.91, vs GPT-5.4 prompted at F = 0.23, R = 0.72, and Maia2 (a chess-specific human-move model) at F = 0.45, R = 0.27. StudentSim beat GPT-5.4 on both metrics in all three domains. — [StudentSim](https://arxiv.org/abs/2609.01591)

### Inferences
- Simulators work best for ranking items and content in aggregate, where response noise averages out. They are least trustworthy for judging how a specific tutor move affects a specific misconception. That is exactly what a tutor test harness most wants to measure, so an SFS-style control should be built into any harness. Otherwise "the student got it after the tutor's hint" means nothing, because the simulator would have flipped after any hint.
- Because of the competence paradox, a frontier model (e.g. Opus or GPT-class) should usually not play the student unless it is constrained. Smaller or weaker open models, or trained simulators, are often more realistic students. The dialogue persona-drift result (ETS) suggests checking each configuration empirically rather than assuming either direction.
- Expect simulated students to be over-cooperative and emotionally flat. Disengagement and answer-seeking behaviour must be scripted or trained in explicitly.

### Gaps
- A search snippet attributed this finding to Martynova et al. (2025): teachers found simulated students too attentive, emotionally flat, too linguistically sophisticated and inconsistent across turns. I could not open or verify the primary source.
- No independent replication of the NAEP or StudentSim results was found.
- Few studies validate pre/post learning gains of simulated students against real students' learning gains. EduClaw-Bench cites a live-classroom field study, but the abstract gives no numbers.

---

## 3. Techniques that improve fidelity

### Takeaway
What works best is grounding: real response data (fine-tuning or RL, knowledge-tracing state, IRT calibration), explicit misconception structures that are verified behaviourally, ensembles of weaker models, and large simulated cohorts. Prompting alone, or adding reasoning effort, is not enough.

### Cited Findings
- **Fine-tuning and RL on faithfulness:** SFT raised the Selective Flip Score by up to +0.56. RL with an SFS-aligned reward gave more consistent gains than preference optimisation. The authors call misconception faithfulness "challenging yet trainable". — [arXiv:2605.12748](https://arxiv.org/abs/2605.12748)
- **Training on per-student data** (pooled, then specialised) roughly doubled chess behavioural fidelity vs prompted GPT-5.4 (0.51 vs 0.23). — [StudentSim](https://arxiv.org/abs/2609.01591)
- **Synthetic error data via cycle consistency** between misconceptions and wrong answers improves misconception-specific answer simulation. — [MISTAKE](https://arxiv.org/abs/2510.11502)
- **Knowledge tracing as the state engine:** a KT model trained on real data supplies mastery, and the LLM verbalises it. EduClaw-Bench reports a calibration ECE of 0.049. — [EduClaw-Bench](https://arxiv.org/abs/2608.03206v1)
- **Behavioural verification of misconceptions:** keep a misconception only if the simulated student actually follows it and underperforms a mastered control. — [AdaTutor](https://arxiv.org/pdf/2610.34659)
- **Grounding in real learning histories plus reflection** beat classical DL models with limited demonstrations. — [Classroom Simulacra](https://arxiv.org/abs/2502.02780)
- **Simulate a cohort, then fit IRT**, rather than asking the LLM to rate difficulty (r up to 0.82 vs about 0). Use weaker models and a weighted ensemble of the best-calibrated models. About 100+ simulated students per item is enough before returns diminish. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- **Diverse identity cues:** varied first names raised r from 0.62 to 0.72 (Gemma-2-9B, grade 4). The authors warn the mechanism is unclear and may reflect stereotypes. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- **KLI-style knowledge-component masking** (mastered / confused / unknown per KC) in prompts. — [Generative Students](https://arxiv.org/abs/2405.11591)
- **User models instead of assistant models**, i.e. LLMs trained to imitate humans, which can quit, to counter over-cooperation. — [arXiv:2612.14193](https://arxiv.org/abs/2612.14193v1)
- **Reasoning effort is not a fix.** It did not consistently improve cognitive fidelity. — [arXiv:2611.34042](https://arxiv.org/abs/2611.34042)
- **Reporting and evaluation practice:** state the ESS level and how ignorance is enforced. Evaluate on error distributions, trajectories and paraphrase or isomorphic-item consistency rather than "humanness" ratings. Add explicit learner-state mechanisms (KT, misconception graphs). — [arXiv:2601.05473](https://arxiv.org/html/2601.05473v1)

### Inferences
- For a developer without real student data, the cheapest effective stack is: misconception library (e.g. Eedi) + KC masking in the prompt + a small or weaker open model as the student + behavioural verification (AdaTutor-style) + SFS-style control conditions.
- With even modest real data (past responses), use IRT or KT as the state engine and treat the LLM only as a verbaliser of that state.

### Gaps
- No head-to-head study was found comparing prompt-only, KT-driven and fine-tuned simulators on the same tutor-evaluation task.
- I found no evidence on whether calibration transfers across domains (e.g. a simulator calibrated on maths reused for reading or science).

---

## 4. Uses: which are well-supported and which are speculative?

### Takeaway
Best supported: aggregate item-difficulty and pre-test screening, and teacher/TA practice tools (useful, but realism is critiqued). Moderately supported: red-teaming tutors for answer leakage and policy violations, and RL training or reward models for tutors. Weakly supported: estimating learning gains or A/B-testing lessons with simulated students as a stand-in for real ones, and diagnosing distractor-level misconceptions.

### Cited Findings
- **Item difficulty / pre-testing** (supported, with caveats): NAEP r up to 0.82 ([arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)); Generative Students' "high correlation" with real students ([arXiv:2405.11591](https://arxiv.org/abs/2405.11591)). Against this: models converge on a machine consensus and should not be drop-in replacements ([arXiv:2512.18880](https://arxiv.org/abs/2512.18880)), and medical r = .348 ([arXiv:2610.38402](https://arxiv.org/pdf/2610.38402)).
- **Distractor / error-pattern prediction** (weak): popular wrong answer matched in only 31–47% of items. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- **Evaluating tutor responses / tutor benchmarks** (in active use, results sensitive to judging): on the same MisconceptDialogue dialogues, remediation success was 42.1% under exact-match scoring vs 81.3% under a human-calibrated LLM judge. Tutors showed little use of the diagnostic information they were given. The authors state the simulated protocol "does not establish real-student learning". — [MisconceptDialogue](https://arxiv.org/abs/2610.31679)
- **Long-horizon agent tutor evaluation:** in EduClaw-Bench (10 agent adapters, 3 model tiers, 30-day horizon), quality depended on base model × harness, and almost no combination sustained good tutoring over the full horizon. — [EduClaw-Bench](https://arxiv.org/abs/2608.03206v1)
- **Training tutors with simulators as environment or reward** (promising, mostly preprints):
  - A chess tutor RL-trained with StudentSim as reward was rated by experts above both a no-RL baseline and a GPT-5.4-simulator-reward tutor. — [StudentSim](https://arxiv.org/abs/2609.01591)
  - Tutors RL-trained against a quitting user model, with engagement and learning rewards, gave higher judged learning and less solution leakage. — [arXiv:2612.14193](https://arxiv.org/abs/2612.14193v1)
  - Fine-tuning on MathDial improved tutoring. — [MathDial](https://arxiv.org/abs/2305.14536)
  - The PEARL paper defines a leakage metric covering premature final answers, key calculations, or replacing the student's reasoning. — [PEARL arXiv:2605.29582](https://arxiv.org/pdf/2605.29582) (snippet only)
- **Red-teaming tutors** (used in production R&D): Google's LearnLM-Tutor work ran automatic red-teaming that iteratively rephrased tutor responses as learner questions and kept the most policy-violating ones. Human red-teaming and "bug bashes" were run alongside. Their pedagogy evaluations still showed weakness at not giving away answers too quickly. — [Towards Responsible Development of GenAI for Education (arXiv:2407.12687)](https://arxiv.org/html/2407.12687v3)
- **Teacher training / reviewing pedagogical agents** (supported by user studies): TeachTune (30 teachers, lower task load, more profile coverage) ([arXiv:2410.04078](https://arxiv.org/abs/2410.04078)); GPTeach, SimClass and MathVC ([review](https://arxiv.org/html/2511.06078v1)). Yuan et al. warn that unrealistic learning dynamics risk "negative training transfer" for novice teachers ([arXiv:2601.05473](https://arxiv.org/html/2601.05473v1)).
- **Learning-by-teaching agents:** HypoCompass, where students teach an LLM agent, reported about a 12% improvement in debugging post-tests. This is cited as a case study in [arXiv:2601.05473](https://arxiv.org/html/2601.05473v1).

### Inferences
- In a coding-agent development loop, simulated students fit best as a regression and red-team gate. Typical checks: does the tutor leak answers, handle misconceptions, stay consistent, and keep disengaged personas talking? They can also screen item difficulty before a real pilot. They should not be the final word on whether a lesson produces learning.
- How tutor performance is scored can swing results by 2× (42% vs 81%). Judges in a harness need human calibration on a sample before their scores are trusted.

### Gaps
- No study was found that A/B-tested two lessons on simulated students and then confirmed the ranking with real students. Claims that simulators can pre-select lessons therefore remain unverified.

---

## 5. Practical recipe: a simulated-student test suite for an AI tutor or course, and its limits

### Takeaway
Build a matrix: personas × knowledge states/misconceptions × behaviours (cooperative, answer-seeking, disengaged, confused). Use KC-masked, misconception-verified students on smaller models. Add control conditions so student "learning" means something. Grade tutor turns with a human-calibrated rubric judge, and measure pre/post on held-out isomorphic items. Treat results as screening only, and pilot with real students before claiming learning gains.

### Cited Findings (components each backed by a source)
1. **Specify epistemic state explicitly** (target ESS E3+): list the KCs mastered / confused / unknown per persona ([Generative Students](https://arxiv.org/abs/2405.11591)), plus a named misconception per persona ([arXiv:2601.05473](https://arxiv.org/html/2601.05473v1)).
2. **Source misconceptions from real data:**
   - Eedi's "Mining Misconceptions in Mathematics" Kaggle data maps MCQ distractors to misconceptions (about 1,857–1,869 K–12 questions; sources differ). — [Eedi blog](https://eedi.com/blog/from-wrong-answers-to-real-insights-how-we-used-a-kaggle-challenge-to-map-student-misconceptions); [AIMECON paper](https://aclanthology.org/2025.aimecon-wip.3.pdf)
   - The MIME dataset has 52,463 annotated student explanations for grades 4–8 maths. — [EDM dataset awards](https://educationaldatamining.org/data-set-awards/); [AIMECON 2026](https://aclanthology.org/2026.aimecon-main.33.pdf)
   - The Math Misconceptions Benchmark has 55 misconceptions and 220 examples. — [MisconceptDialogue](https://arxiv.org/abs/2610.31679)
3. **Verify each simulated misconception behaviourally:** the student must apply it and score below a mastered control. — [AdaTutor](https://arxiv.org/pdf/2610.34659)
4. **Add faithfulness controls:** for each test, also run misaligned-feedback and generic-"wrong" feedback conditions. Only count the tutor as effective if the student flips more under targeted feedback (Selective Flip Score). — [arXiv:2605.12748](https://arxiv.org/abs/2605.12748)
5. **Prefer smaller or weaker student models, or ensembles,** and check for competence leakage over multi-turn runs, not just single questions. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2); [arXiv:2611.34042](https://arxiv.org/abs/2611.34042)
6. **Include non-cooperative personas** that can disengage or quit, and answer-seekers that rephrase requests to extract answers (LearnLM-style automated red-teaming). — [arXiv:2612.14193](https://arxiv.org/abs/2612.14193v1); [arXiv:2407.12687](https://arxiv.org/html/2407.12687v3)
7. **Grade tutor behaviour with a rubric judge calibrated against humans.** Examples:
   - The LearnLM 29-item pedagogy rubric (used by EduClaw-Bench for helpfulness). — [EduClaw-Bench](https://arxiv.org/abs/2608.03206v1)
   - A cross-family panel of 3 LLM judges. — [EduClaw-Bench](https://arxiv.org/abs/2608.03206v1)
   - A leakage metric. — [PEARL](https://arxiv.org/pdf/2605.29582)
   - Beware scoring sensitivity (42.1% vs 81.3%). — [MisconceptDialogue](https://arxiv.org/abs/2610.31679)
8. **Measure learning gain** on held-out, isomorphic or paraphrased post-test items to catch surface memorisation. Track trajectories, not just end state. — [arXiv:2601.05473](https://arxiv.org/html/2601.05473v1)
9. **For item and test calibration,** simulate about 100+ students per item across proficiency bands, fit Rasch/IRT, and compare against any real data available. — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
10. **For multi-session products,** drive student state with a knowledge tracing model rather than LLM memory. — [EduClaw-Bench](https://arxiv.org/abs/2608.03206v1)
11. **Ready-made harnesses:** TutorGym for ITS-style step tutors ([arXiv:2505.01563](https://arxiv.org/abs/2505.01563)); TeachTune-style profile sweeps for conversational agents ([arXiv:2410.04078](https://arxiv.org/abs/2410.04078)).

**When real students remain essential**
- Measuring actual learning: MisconceptDialogue explicitly says simulated protocols do not establish real-student learning. — [arXiv:2610.31679](https://arxiv.org/abs/2610.31679)
- Predicting which wrong answers students choose (31–47% match). — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- Affect, motivation and disengagement, which simulators under-represent. — [arXiv:2612.14193](https://arxiv.org/abs/2612.14193v1); [TutorCaseBench](https://arxiv.org/pdf/2610.30828)
- Diverse or under-represented populations, where simulators compress heterogeneity and may stereotype. — [arXiv:2601.05473](https://arxiv.org/html/2601.05473v1); [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- High-stakes difficulty calibration, given the machine-consensus misalignment. — [arXiv:2512.18880](https://arxiv.org/abs/2512.18880)

### Inferences
- A sensible agent-loop pattern: coding agents build lesson or tutor → simulated-student suite runs as CI (leakage, misconception handling, persona coverage, difficulty screen) → failures go back to the agents → a periodic small real-student pilot recalibrates the simulators and judges. This matches the "E4: calibrated against human data" ideal.
- Using the same model family for tutor, student and judge risks shared blind spots, given the "machine consensus" finding. Mix model families across the three roles.

### Gaps
- No published, maintained open-source test-suite product dedicated to AI-tutor CI with simulated students was found. The recipe above is assembled from research components.
- No cost or benchmark data was found on how many simulated dialogues are needed for stable tutor-quality estimates (only the item-difficulty class-size result).

---

## 6. Open-source tools, datasets and code

### Takeaway
There are usable building blocks: Eedi and MIME misconception data, the MathDial dialogues, the StudentSim and TutorGym code, and NAEP released items. Turnkey simulator packages are still rare.

### Cited Findings
- **StudentSim code** — [github.com/microsoft/StudentSim](https://github.com/microsoft/StudentSim) ([paper](https://arxiv.org/abs/2609.01591))
- **TutorGym** (interfaces to CTAT, Apprentice Tutors, OATutors; Apprentice Learner as a simulated learner) — [arXiv:2505.01563](https://arxiv.org/abs/2505.01563); [GT TAIL lab](https://tail.cc.gatech.edu/publications/weitekamp-aied-2025)
- **MathDial** (about 3k tutoring dialogues with LLM-simulated erring students; publicly released) — [arXiv:2305.14536](https://arxiv.org/abs/2305.14536)
- **Eedi Mining Misconceptions in Mathematics** (Kaggle 2024, with Vanderbilt and The Learning Agency Lab; distractor→misconception mapping; MAP@25 metric) — [Eedi](https://www.eedi.com/news/from-wrong-answers-to-real-insights-how-we-used-a-kaggle-challenge-to-map-student-misconceptions); example community repo: [GitHub](https://github.com/jimzijun/Eedi---Mining-Misconceptions-in-Mathematics). A Hugging Face mirror ([VaggP/Eedi-competition-kaggle-llama-fine-tune](https://huggingface.co/datasets/VaggP/Eedi-competition-kaggle-llama-fine-tune)) is third-party, not official.
- **MIME / MAP "Charting Student Math Misunderstandings"** (Kaggle 2025; 52,463 annotated explanations, grades 4–8) — [AIMECON 2026](https://aclanthology.org/2026.aimecon-main.33.pdf); [EDM data set prize](https://educationaldatamining.org/data-set-awards/)
- **Math Misconceptions Benchmark** (55 misconceptions / 220 examples), used in MisconceptDialogue — [arXiv:2610.31679](https://arxiv.org/abs/2610.31679)
- **NAEP released items** with real correctness rates (631 MCQs used), plus the Eedi dataset for generalisation — [arXiv:2601.09953](https://arxiv.org/html/2601.09953v2)
- **Two tutors trained against an engagement-aware user model,** released as open source (easier / harder maths) — [arXiv:2612.14193](https://arxiv.org/abs/2612.14193v1)
- **Step-level feedback benchmark** in propositional logic (10,836 solution–feedback pairs) — [arXiv:2605.16207](https://arxiv.org/html/2605.16207) (snippet only)
- **TutorBench** (2025) tests tutoring skills including misconception identification — [arXiv:2510.02663](https://arxiv.org/html/2510.02663v1)

### Inferences
- For maths content, Eedi + MIME + MathDial cover misconceptions, explanations and dialogues respectively, which is enough to bootstrap an E3-level simulator suite without collecting new data.
- For non-maths domains (reading, science, humanities), misconception libraries are much thinner. Expect to need real pilot data or teacher-authored misconception lists.

### Gaps
- I did not verify whether EduClaw-Bench, AdaTutor, MisconceptDialogue or the SFS paper release code.
- No canonical Hugging Face hub of student-simulation datasets was found. Repos are scattered.
- I found no non-English or non-maths student simulator validation of the scale of the NAEP study.
