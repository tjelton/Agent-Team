# How AI Agents Perform When Building Educational Software and Learning Content (as of 2026-12-20)

Scope: LLM agents and multi-agent systems that *author* educational material or software (courses, lesson plans, slides, scripts, exams, interactive simulations, teacher tools), and how that output was evaluated. AI *tutoring* evidence and student simulators are already covered in `Efficient agent loops and pedagogy/ai_tutor_evidence.md` and `student_simulators.md`. Section 7 of the tutor notes says controlled evidence on AI-authored materials was a gap, and this file fills it.

---

## 1. Which systems use LLM agents to build educational software or content end to end, and what do single- vs multi-agent ablations show?

### Takeaway
The best-documented end-to-end systems are role-based multi-agent pipelines: Instructional Agents (ADDIE-style roles), MAIC (Tsinghua) and EduPlanner (an evaluator–optimizer–analyst loop). Google's Learn Your Way is a non-agentic Gemini transformation pipeline but has the strongest learning-outcome evidence. Where ablations exist, a multi-role pipeline beats one LLM call. **Human checkpoints add more than extra agents do.** In Instructional Agents, one GPT-4o-mini call scored 2.33/5, the full autonomous multi-agent system 3.01, and the same system with a human co-pilot 3.74. No study compares a multi-agent pipeline with a single strong *tool-using coding agent* such as Claude Code.

### Source register (read status, models, study quality)
| Source | Read? | Models | Evidence type |
|---|---|---|---|
| Instructional Agents, arXiv 2508.19611 v3 (ASU, Jan 2026) | **Full text** (main body and results; last ~8k characters of appendix prompts not read) | gpt-4o, gpt-4o-mini (default), o1-preview; also tested Qwen2.5-72B, Llama-3.1-70B, MS Copilot | Expert ratings (5 instructors per course, 5 CS courses), ablations. No students. |
| From MOOC to MAIC, arXiv 2409.03512 (Tsinghua, Sep 2024) | **Full text** | GPT-4V (slide reading); MiniCPM, ChatGLM (agents) | Annotator ratings of scripts vs human scripts; 3-month deployment, 500+ students, correlational outcomes, no control group |
| Towards an AI-Augmented Textbook (Learn Your Way), arXiv 2509.13348 v4 (Google LearnLM, Sep 2025) | **Full text** | Gemini 2.5 Pro (unfine-tuned), fine-tuned unnamed image model | Expert pedagogical ratings (3 experts per component) plus RCT |
| Learn Your Way RCT, arXiv 2509.18664 v2 | **Full text** (main body and results; last ~34k characters of appendices not read) | Model not named in that paper | RCT, n=60, lab setting, funded by Google |
| EduPlanner, arXiv 2504.05370 (Apr 2025) | **Full text** | GPT-4 (optimizer, analyst), Llama-3-70B-Instruct (evaluator) | LLM-judge scores only; no humans or students |
| InteractScience, arXiv 2510.09724 (Oct 2025) | **Full text** | 30 LLMs including Claude Sonnet 4, Claude Opus 4, GPT-5, Gemini 2.5 Pro | Benchmark with automated functional and visual tests; judge validated against human experts |
| Assessing the Quality of AI-Generated Exams, arXiv 2508.08314 (Harvard/Stanford/MSR, Aug 2025) | **Full text** | o3-mini (generator and judge) | Field study, 91 classes, 1,686 students, IRT; not randomized |
| From Idea to Classroom in Days (Thonny Log Visualizer), arXiv 2607.24757 (Tartu, May 2026) | **Full text** | Lovable plus ChatGPT 5.2 | Case study; 1 course, 160 students, 5 teachers, informal feedback |
| An AI Factory for Technology Education, arXiv 2610.31875 (Oct 2026) | **Full text** | Main model not named; a later deployment mentions Sonnet 5.5 | Production case study; engagement metrics only, no learning data |
| Managing Uncertainty in Teacher Vibe Coding, arXiv 2611.29698 (Nov 2026) | **Abstract only** (HTML returned 404) | Not stated in abstract | Qualitative think-aloud study |
| ISD-Agent-Bench arXiv 2602.10620; LLM-vs-human MCQ psychometric studies; vibe-coding pilot studies | **Search snippets only** | various | various |

### Cited Findings
**Instructional Agents (multi-agent ADDIE pipeline)**
- Roles: Teaching Faculty, Instructional Designer, Teaching Assistant, Course Coordinator, Program Chair, plus a "Test Student" agent for simulated learner feedback. It covers only the Analyze, Design and Develop phases of ADDIE. The authors excluded Implement and Evaluate because a human must oversee materials before students use them. Outputs: learning objectives, syllabus, assessments, LaTeX slides, slide scripts and an instructional package — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)
- Four human-involvement modes: Autonomous (topic name only); Catalog-Guided (an "Educator Catalog" of student profile, constraints and prior feedback supplied up front); Feedback-Guided (a reviewer appends suggestions and the system reruns); Full Co-Pilot (pauses after every subtask for approval, plus the catalog) — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)
- Ablation (average human rating over six outputs, 1–5): single agent (gpt-4o-mini) **2.33**; without Teaching Faculty role 2.75; without Instructional Designer 2.80; without TA 2.91; full system, Auto **3.01**; full system, Co-Pilot **3.74**. Removing the Instructional Designer hurt learning objectives and syllabi most. Removing the Faculty role hurt syllabi and slides most — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)
- Mode results by course (human ratings): Auto 2.73–3.24, Catalog 3.36–3.63, Feedback 3.10–3.78, Co-Pilot 3.55–3.98. Co-Pilot was best in all five courses, 0.5–0.9 above Auto. Catalog (up-front context) helped structural items such as objectives and syllabus most. Feedback helped content-heavy items such as assessments and slides most — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)
- Backend model made little difference: the Friedman test was not significant (p=0.789). gpt-4o 3.54, gpt-4o-mini 3.54, o1-preview 3.52. Open models were lower (Qwen2.5-72B 2.74, Llama-3.1-70B 2.60) — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)
- Cost with gpt-4o-mini: about 1.5–2.4M tokens, 2.2–4.7 hours of inference and **$0.22–$0.36 compute per course**. Human time was 0 (Auto), 10–15 min (Catalog), 20–30 min (Feedback) and 30–45 min (Co-Pilot). The paper reports no manual-authoring baseline, so its time-saving claims are unmeasured — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)

**MAIC (Tsinghua)**
- Course preparation: GPT-4V reads the instructor's slides and builds a knowledge tree. A script generator produces lecture scripts as typed actions (ShowFile, ReadScript, AskQuestion). Instructors customize the teacher and TA agents and "must check and adjust" the generated results. In class, a hidden Manager Agent picks the next speaker among the teacher agent, TA agent and four classmate archetypes (Class Clown, Deep Thinker, Note Taker, Inquisitive Mind) — [arXiv 2409.03512](https://arxiv.org/html/2409.03512)
- Ablation on script generation: removing visual input dropped the overall rating from 4.00 to 3.61. Removing context dropped it to 3.84 — [arXiv 2409.03512](https://arxiv.org/html/2409.03512)
- The Manager Agent's speaker and action decisions, annotated by experts on 500 cases, were "below optimal levels." Removing role descriptions reduced accuracy — [arXiv 2409.03512](https://arxiv.org/html/2409.03512)

**EduPlanner (evaluator–optimizer–analyst loop for math lesson plans)**
- Evaluator (Llama-3-70B) scores plans and gives feedback. Optimizer (GPT-4) revises and keeps a queue of the best plans. Analyst (GPT-4) inserts common student error points. A "Skill-Tree" models student ability on five math sub-skills — [arXiv 2504.05370](https://arxiv.org/html/2504.05370)
- Overall LLM-judge "Score" (0–100): GPT-4 alone 49; evaluator+optimizer 74; plus analyst 79; plus Skill-Tree 84; full system 88. The Analyst agent raised "Pertinence" from 31.9 to 82.1. No repeated runs, variance or significance tests were reported. The judge that guides optimization is the same kind of judge that produces the reported scores, which makes the evaluation circular — [arXiv 2504.05370](https://arxiv.org/html/2504.05370)

**Learn Your Way (Google)**
- Two-stage pipeline: (1) personalize the textbook text by grade level and learner interest, rewriting only selected passages and highlighting them; (2) transform it into immersive text with embedded questions, timelines, mnemonics and illustrations, plus slides with narration, an audio lesson made by two Gemini personas (teacher and student), mind maps, and 5–10 question section quizzes. The paper describes no critic or verifier loop. Grounding in the source textbook and expert review are the quality controls — [arXiv 2509.13348](https://arxiv.org/html/2509.13348v4)

**Other systems seen only in snippets (not read)**
- ISD-Agent-Bench benchmarks instructional-design agents on ADDIE sub-steps, with a multi-judge LLM rubric. It reportedly finds that "React-ADDIE" (ISD theory combined with ReAct) performs best, ahead of Dick-Carey and Rapid Prototyping agents — [arXiv 2602.10620](https://ar5iv.labs.arxiv.org/html/2602.10620) *(snippet only)*
- "AI Factory for Technology Education" (read in full) is an orchestrator plus one executor agent with checklist QC, three human gates (topic, outline, final bundle) and a feedback loop that rewrites a strategy file from engagement data. Cost was about **$1.35 per multi-page guide** and about 10 operator-minutes. It measured no learning outcomes. The authors explicitly say "engagement is not learning" — [arXiv 2610.31875](https://arxiv.org/html/2610.31875)

### Inferences
- Across these papers, the ranking of levers is: **human checkpoints and up-front context > role decomposition > backend model choice** (Instructional Agents: +0.7 from Co-Pilot vs Auto, +0.7 from multi-role vs single call, about 0 from gpt-4o vs o1-preview). This suggests the user's setup gains more from structured human approval gates and an "Educator Catalog"-style brief than from adding departments.
- The "single agent" baselines in these ablations are one-shot prompts to weak or mid models (gpt-4o-mini, GPT-4). None tests a single strong agent with tools, memory and self-review, such as Claude Code with skills or subagents. The multi-agent advantage may therefore mostly reflect *staged decomposition plus review*, which one strong agent following a staged checklist can also do. This is an inference, not a tested result.
- Specialized roles that add value map to distinct *knowledge* rather than distinct *labor*: the Instructional Designer (objectives and alignment), the Analyst of student misconceptions (EduPlanner's +50 pertinence) and the Faculty or domain-expert reviewer. That suggests "pedagogy reviewer" and "misconception analyst" roles are worth more than separate front-end and back-end "departments".

### Gaps
- No head-to-head study of multi-agent vs single strong coding agent for building ed-tech software was found.
- Other candidate systems (CourseGen, Agent4Edu, slide or lecture generators) were not read in this pass. Agent4Edu generates simulated learner data and belongs with the student-simulator notes, not content authoring.
- ISD-Agent-Bench was not read in full, so its numbers are unverified.

---

## 2. How was quality evaluated, and how did agent-made materials compare with human-made ones?

### Takeaway
Most systems are evaluated by expert rubric ratings or LLM judges, not learning outcomes. There are four exceptions:
- **Learn Your Way RCT:** small, company-funded; AI-transformed textbook beat a PDF reader by about 1 point out of 12 immediately and 0.7 out of 6 after 3–7 days; r≈.25.
- **AI-generated exams field study:** about 1,700 students; AI items psychometrically sound but easier.
- **MAIC:** generated lecture scripts rated on par with human scripts.
- **Published MCQ studies:** LLM items are generally comparable to human items on difficulty and discrimination, but skew easier and toward lower-order skills.

LLM judges compress scores and miss differences unless they are given checklists and reference artifacts.

### Cited Findings
**Learning-outcome evidence**
- **Learn Your Way RCT setup:** 60 Chicago-area students aged 15–18 (30 per arm); 20–40 minutes of study on an adolescent brain-development chapter — [arXiv 2509.18664](https://arxiv.org/html/2509.18664v2)
  - Immediate recall: **9.2/12 vs 8.2/12** (p=.029, r=.24, one-sided Mann-Whitney).
  - Long-term recall 3–7 days later: **4.7/6 vs 4.0/6** (p=.03, r=.25).
  - Retention from immediate to delayed: 77%→78% vs 68%→67%.
- **Learn Your Way RCT caveats** — [arXiv 2509.18664](https://arxiv.org/html/2509.18664v2)
  - The control lacked quizzes and feedback, so the authors say gains may come from interactivity rather than the content transformation itself.
  - Google funded the study and was involved in its design, analysis and the decision to publish.
  - Using more modalities did not significantly predict scores (r=.24, p=.206).
- **Learn Your Way expert review:** 10 OpenStax books across subjects, 3 grade-by-interest combinations each, 3 experts per component — [arXiv 2509.13348](https://arxiv.org/html/2509.13348v4)
  - Rubric: Accuracy, Coverage, Emphasis, Engagement, Cognitive load, Active learning, Metacognition, Motivation, Personalization, Clarity of intentions.
  - The overall experience scored >0.90 (0–1 scale) on all axes.
  - Weakest components: visual illustrations, and plain slides without narration.
  - No hallucination or accuracy *rate* was reported.
- **AI exams field study (o3-mini generator plus judge loop, seeded with instructor materials):** 71 classes and 1,208 students got AI exams; 20 statistics classes and 478 students got AP Statistics items. Results by 2PL IRT — [arXiv 2508.08314](https://arxiv.org/html/2508.08314v1)
  - AI items were easier: about 60% vs 39% correct (difficulty difference −0.79, 95% CI −0.94 to −0.65).
  - AI items were slightly more discriminating: 1.3 vs 1.2, CI includes 0.
  - 36% of AI items were high or very-high discrimination vs 21% of the standardized items.
  - Reliability was 0.79 vs 0.72.
  - Exam type was not randomized, and no factual-error audit was reported.
- **MAIC deployment:** 500+ Tsinghua students over 3 months, 100k+ behavioral records — [arXiv 2409.03512](https://arxiv.org/html/2409.03512)
  - Generated lecture scripts (MAIC-FuncGen) were rated overall 4.00 vs **3.86 for human-written scripts** (5-point scale, 3 annotators per slide). Generated scripts scored slightly higher on clarity, supportiveness and matching; the human scripts scored slightly higher on tone.
  - Learning outcomes are correlational only (message count vs final exam r=0.174, not significant after controls) with no control group.
  - Students rated "understands me / feedback on strengths and weaknesses" lowest (3.51/5).

**Expert-rating and LLM-judge evidence**
- **Instructional Agents raters:** five expert instructors per course, using an adapted Quality Matters rubric where scores mean "revision effort before classroom use." All outputs averaged above 3/5 — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)
  - LLM reviewers clustered at 2.9–3.1 while humans spread wider. The authors therefore treat human ratings as primary: LLM judges were "less sensitive to quality differences than humans."
  - There was no human-authored baseline.
- **InteractScience judge validation** — [arXiv 2510.09724](https://arxiv.org/html/2510.09724v1)
  - A VLM judge (Gemini 2.5 Pro) shown the generated screenshot, a reference screenshot and an explicit checklist reached Spearman **0.88** with human experts.
  - Without the checklist it fell to **0.38**. Judging from code alone gave **0.14**.
- **EduPlanner** claims the evaluator is "comparable to human experts" but reports no agreement metric — [arXiv 2504.05370](https://arxiv.org/html/2504.05370)

**LLM vs human-authored question items (snippets only, not read in full)**
- A test made entirely of GPT-4o items did not differ significantly from expert tests on IRT difficulty, discrimination or student-rated quality — [arXiv 2505.06591](https://arxiv.org/html/2505.06591v1)
- In a high-stakes medical exam, AI MCQs were easier (difficulty index 0.78 vs 0.69, p<0.01), with similar discrimination. Experts found AI items mainly tested lower-order skills — [PubMed 39923067](https://pubmed.ncbi.nlm.nih.gov/39923067/)
- One classroom study found students scored about 9% *lower* on LLM-authored questions (p<.01) — [arXiv 2503.18995](https://arxiv.org/pdf/2503.18995)
- Experts found GPT-4o and Gemma-2 MCQs show the same *types* of flaws as human items, in different proportions — [arXiv 2506.15598](https://arxiv.org/pdf/2506.15598)

### Inferences
- AI-generated *assessment items* now have reasonably good evidence of psychometric adequacy. AI-generated *lessons and courses* rest mostly on expert ratings plus one small, vendor-funded RCT. AI-generated *interactive software* rests on benchmarks and case studies.
- For the user's pipeline, an LLM "reviewer" agent should be given an explicit rubric or checklist and a reference artifact (an exemplar screenshot, a model lesson). Open-ended "is this good?" judging is close to useless (0.14–0.38 correlation with experts).
- AI exams skew easy, so a generator should be calibrated against real exemplar items, with difficulty checked, ideally from real student response data later.

### Gaps
- No RCT compares an AI-generated course or lesson with a *human-made course of equal interactivity*.
- No study reports a measured hallucination or factual-error *rate* for a full generated course.
- No independent (non-vendor) replication of Learn Your Way was found.

---

## 3. Common failure modes in agent-built educational material, and what fixed them

### Takeaway
The recurring failures are:
- plausible-looking but scientifically wrong interactives;
- items that are too easy or test only lower-order skills;
- uniform, "mechanical" output with weak personalization;
- poor educational images and diagrams;
- build or format errors;
- LLM judges that cannot tell good from mediocre.

What worked: human approval gates, up-front context, misconception analysis, deterministic tests plus checklist-and-reference visual judges, grounding in an authoritative source, and calibration against exemplars.

### Cited Findings
- **Science wrong, UI fine.** In InteractScience, the best models pass only about 40% of functional tests: Claude Sonnet 4 41.5%, Claude Opus 4 40.3%, GPT-5 39.5%, Gemini 2.5 Pro 35.3%. Perfect pass rates are 11–16%, even though about 89% of UI actions "succeed." The authors' conclusion: models "produce plausible interfaces but often get the underlying science wrong." Physics and Earth-science demos (animation, 3D) scored worst on visual fidelity. In one example, a spring-mass-damper demo scored high on CLIP visual similarity (82.7) but low on the semantic judge (32) — [arXiv 2510.09724](https://arxiv.org/html/2510.09724v1)
- **Fix for interactives.** Deterministic, event-driven Playwright tests of interactions, plus a VLM judge given reference snapshots and a checklist. Adding reference images to generation gave GPT-5 +3 points, but gains were model-dependent — [arXiv 2510.09724](https://arxiv.org/html/2510.09724v1)
- **Weak visuals and uniform templates.** Instructional Agents' slides "often lack visual or interactive elements," and reviewers found templates too uniform — [arXiv 2508.19611](https://arxiv.org/html/2508.19611). Learn Your Way's illustrations were the lowest-rated component. Off-the-shelf image models "struggled with simple educational diagrams," so Google fine-tuned its own — [arXiv 2509.13348](https://arxiv.org/html/2509.13348v4)
- **Build errors.** 5–11% of Instructional Agents' slide decks failed LaTeX compilation (missing `[fragile]`, unescaped `&`/`%`, Unicode in math mode). Other output types had 100% success — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)
- **Mechanical, one-size-fits-all teaching.**
  - MAIC students described the course as mechanical, with little deep discussion. The same script served every student, and "understands me" was the lowest-rated item. Students often switched to passive "continuous mode" — [arXiv 2409.03512](https://arxiv.org/html/2409.03512)
  - Fix evidence: Instructional Agents' Catalog mode (student profile and constraints up front) raised ratings by about 0.4–0.7 over Auto — [arXiv 2508.19611](https://arxiv.org/html/2508.19611)
  - EduPlanner's misconception Analyst raised plan pertinence by about 50 points, on an LLM judge — [arXiv 2504.05370](https://arxiv.org/html/2504.05370)
- **Items too easy.** The AI-generated exam items were easier than the benchmark even after the pipeline kept the "10 hardest" of 20 judge-approved items. Off-topic or logistics questions were filtered by the judge — [arXiv 2508.08314](https://arxiv.org/html/2508.08314v1). AI medical MCQs skewed toward lower-order skills — [PubMed 39923067](https://pubmed.ncbi.nlm.nih.gov/39923067/) *(snippet)*
- **Orchestration errors.** MAIC's manager agent mis-chose speakers or actions at "below optimal" rates — [arXiv 2409.03512](https://arxiv.org/html/2409.03512)
- **Silent fallbacks and fabricated references.** In the production guide pipeline, a silent fallback missed a relevant topic. The fixes were hard stops on missing configuration or empty scans, explicit placeholders instead of unverifiable URLs, and a structural split so that social or demand sources never count as factual authority — [arXiv 2610.31875](https://arxiv.org/html/2610.31875)
- **LLM self-evaluation is unreliable.** Instructional Agents' LLM judges compressed all outputs to 2.9–3.1 — [arXiv 2508.19611](https://arxiv.org/html/2508.19611). EduPlanner optimizes against and reports the same type of LLM judge — [arXiv 2504.05370](https://arxiv.org/html/2504.05370)
- **Human-in-the-loop is the strongest measured fix.** Co-Pilot mode was best in 5 of 5 courses, for 30–45 minutes of faculty time per course — [arXiv 2508.19611](https://arxiv.org/html/2508.19611). MAIC requires instructor checking of generated scripts and an error-flagging channel — [arXiv 2409.03512](https://arxiv.org/html/2409.03512)

### Inferences
- A "QA department" in the user's setup should run **executable tests** (Playwright interaction tests, unit tests of the physics or math model, answer-key checks) and **checklist-plus-reference visual review**, not free-form critique. This is the most evidence-backed way to catch the dominant failure: correct-looking UI on wrong science.
- Diagrams and educational images are a known weak spot. Prefer code-rendered diagrams (SVG, p5.js, Three.js) that can be tested over image-model output.
- Each human gate should be placed where the paper data shows the largest lift: the up-front brief (context) and after content drafts (assessments and slides).

### Gaps
- No systematic taxonomy of accessibility failures (WCAG, screen readers) in agent-built ed-tech was found. Instructional Agents lists accessibility as unaddressed.
- No study measured curriculum-standard alignment errors quantitatively.

---

## 4. Evidence and case studies of AI coding agents building ed-tech apps (vibe-coding)

### Takeaway
The evidence is case studies and small pilots. Educators can get a working classroom tool in days, but **testing and verification take more effort than generation**. Expert developers succeed by constraining requirements, decomposing into testable modules and automating tests, while teachers contribute pedagogical and contextual grounding. No study links vibe-coded ed-tech to student learning outcomes.

### Cited Findings
- **Thonny Log Visualizer (Tartu, 2026):** one educator built a teacher-facing programming-process dashboard with Lovable, using ChatGPT 5.2 to draft the prompts — [arXiv 2607.24757](https://arxiv.org/html/2607.24757)
  - Effort: **207 prompts and 403 credits**; the replay feature alone took 31 prompts.
  - Prompt template sections: Problem, Required behavior, Implementation details, Acceptance criteria.
  - Built incrementally, testing each feature before the next.
  - Testing on more than 20 real log archives (5–87 students each) took more time than generation. Log-format differences across versions and operating systems needed extra work.
  - Piloted with 160 students and 5 teachers. Teacher feedback was informal and positive, and fixes followed within days.
  - Security, privacy of student logs and maintainability were not discussed.
- **Teacher vs expert vibe-coding workflows** — [arXiv 2611.29698](https://arxiv.org/abs/2611.29698) *(abstract only)*
  - Vibe-coding works as a loop of problem framing → development → verification, governed by managing uncertainty.
  - Pre-service teachers grounded designs in pedagogical principles. In-service teachers grounded them in everyday classroom problems.
  - Experts reduced ambiguity by "constraining requirements, decomposing artifacts into testable modules, and automating tests."
- **Model capability for interactive science demos:** across 30 models, closed models led. At the time (2025), Claude Sonnet 4 and Opus 4 led the functional pass rate and GPT-5 led the perfect-pass and visual-judge scores. Models of 14B parameters or below struggled badly — [arXiv 2510.09724](https://arxiv.org/html/2510.09724v1)
- **Other vibe-coding pilots, from snippets only and not read** — [search summary of MDPI/PMC sources](https://pmc.ncbi.nlm.nih.gov/articles/PMC13655020); [ECG app](https://doi.org/10.3390/ai7060223)
  - A preservice-teacher pilot (n=159, Google AI Studio) measured only self-efficacy and intentions.
  - A medical educator built a curriculum-aligned ECG interpretation app.
  - Outcomes in these reports are mostly self-report.
- **Production content pipeline:** an orchestrator plus one executor agent, with checklists and three human gates, produced 26 multi-page technical guides at about $1.35 each and roughly 1.5 operator-hours per week for three guides. It reported only engagement metrics — [arXiv 2610.31875](https://arxiv.org/html/2610.31875)

### Inferences
- The case studies support a workflow where the human owner supplies pedagogy and context, a planner turns each feature into a spec with acceptance criteria (as in Thonny's template), and a coding agent implements it. A separate verification step then runs automated tests against real or realistic data.
- Budget effort toward *testing and validation*, not generation. Every source that reports effort says verification dominates.
- The Thonny and AI-Factory pipelines are both "one orchestrator plus executor plus human gates." Neither uses a department-style multi-agent organization, yet both shipped usable products. Simple orchestration with strong gates appears sufficient for small ed-tech builds. This is an inference from two case studies.

### Gaps
- No controlled study compares Claude Code, Codex and Gemini (or any agent combination) on building ed-tech apps.
- No study of vibe-coded ed-tech reports learning outcomes, accessibility audits or security reviews.
- The 26-teacher secondary-math applet study the search engine described could not be retrieved (HTTP 405), so it is unverified.
- Anthropic, OpenAI and Google education reports on teachers building artifacts or Canvas apps were not retrieved in this pass.
