# Evidence on Generative-AI Tutors and AI-Built Learning Tools (as of 2026-12-20)

Scope: controlled studies and design guidance for LLM-based tutors and learning apps. General learning science (retrieval, spacing and similar) and LLM-simulated students are left to other researchers.
Quality labels: **RCT** = randomized controlled trial; **PR** = peer-reviewed; **WP** = working paper or preprint (not peer-reviewed); **Vendor** = written by the company that sells the product.

---

## 1. Randomized and controlled studies of LLM tutors and their results

### Takeaway
The evidence is now clearly mixed and depends heavily on design. Tightly scaffolded tutors built for one course, used in structured settings, show large short-term gains: Harvard physics, Nigeria, Tutor CoPilot, and the 19-university instructor-designed trial. The biggest and most recent field trials (2026) found effects that were small (Khanmigo, about 0.06–0.08 SD), zero on broad tests (Eedi/DeepMind expanded trial) or **negative** (University of Maryland, −0.37 SD on grades). The common failure modes are low engagement and AI displacing existing learning activities. Meta-analyses report large pooled effects (g ≈ 0.57–1.1), but these are inflated because many studies measure performance *with* AI rather than learning.

### Cited Findings

**Positive or strong results (mostly 2024–2025)**
- **Kestin et al., Harvard Physical Sciences 2 (RCT, PR, *Scientific Reports* 2025):** students compared a custom AI tutor, built on research-based pedagogy, with in-class active learning. The authors report that students learned "significantly more in less time" and felt more engaged and motivated. The linear-regression effect size is 0.63, which the authors call an underestimate because of a ceiling effect; they also give a quantile-regression estimate. Median post-test scores were 4.5 (AI, N=142) vs 3.5 (in-class, N=174). The preprint said "more than twice as much" learning. — [PMC full text](https://pmc.ncbi.nlm.nih.gov/articles/PMC12179260/); [Stanford SCALE summary](https://scale.stanford.edu/publications/ai-tutoring-outperforms-active-learning). Harvard Gazette coverage cites 194 students, which does not match the paper's N. — [Harvard Gazette](https://news.harvard.edu/gazette/story/2024/09/professor-tailored-ai-tutor-to-physics-course-engagement-doubled/)
- **World Bank, Nigeria (De Simone, Tiberti et al., RCT, World Bank Policy Research WP 11125, 2025):** six weeks of after-school sessions in Edo State, with students working in pairs and teachers guiding them, using Microsoft Copilot (GPT-4). Composite effect +0.31 SD (English, AI knowledge, digital skills). English alone was +0.23 SD. The intent-to-treat effect on the third-term school exam was +0.21 SD. The World Bank says this equals about 1.5–2 years of "business-as-usual" schooling. — [World Bank blog](https://blogs.worldbank.org/en/education/From-chalkboards-to-chatbots-Transforming-learning-in-Nigeria); [WB Open Knowledge](https://openknowledge.worldbank.org/entities/publication/15e1ff08-15ae-4f7a-b2a8-d146e6c113ee/full); [IZA DP 19025](https://docs.iza.org/dp19025.pdf)
- **Tutor CoPilot (Wang, Loeb, Demszky et al., Stanford, preregistered RCT, WP 2024):** an AI system that coaches *human* tutors in real time. About 900 tutors and 1,800 K-12 students. Students were 4 pp more likely to master topics (p<0.01, ITT), roughly 62%→66%. Students of lower-rated tutors gained 9 pp. Cost about $20 per tutor per year, although training costs were excluded. Tutors said some suggestions were not grade-level appropriate. — [arXiv 2410.03017](https://arxiv.org/abs/2410.03017); [NSSA WP](https://nssa.stanford.edu/sites/default/files/ai24_1054_v2.pdf); [EdWeek](https://www.edweek.org/technology/what-happens-when-an-ai-assistant-helps-the-tutor-instead-of-the-student/2024/10)
- **Eedi × Google DeepMind exploratory RCT (WP, arXiv 2512.23633, 2025):** 165 students in 5 UK secondary schools doing chat-based math tutoring. LearnLM, with a human tutor supervising (who could edit or replace every message), was at least as effective as human tutors on every outcome measured. Students were 5.5 pp more likely to solve novel problems on later topics (66.2% vs 60.7%). 0.1% of messages had factual errors, and supervisors edited about 1 in 4 messages. — [arXiv 2512.23633](https://arxiv.org/abs/2512.23633v1); [Eedi news](https://www.eedi.com/news/new-exploratory-research-from-eedi-and-google-deepmind-reveals-human-in-the-loop-ai-tutoring-outperforms-human-only-support); [The 74](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/)
- **Instructor-designed AI across 19 universities (Li et al. + 51 co-authors, preregistered RCT, WP arXiv 2611.19099, Nov 2026):** about 7,200 students over three semesters. Instructors designed and refined their own AI tools. Learning improved on AI-proof, proctored, in-person exams, with no change in engagement or satisfaction. The abstract says earlier evidence showed that generic chatbots or centrally designed AI tools made students perform *worse*, and concludes that AI helps when adoption is "frontline-driven". The abstract page does not give effect sizes or model details. — [arXiv 2611.19099](https://arxiv.org/abs/2611.19099)
- **Google-reported Sierra Leone trial (Fab AI + Gemini Guided Learning):** described as a pre-registered RCT with 1,763 students showing "significant learning gains". This is a **vendor claim**; I did not find an independent write-up. — [Google Cloud LearnLM page](https://cloud.google.com/solutions/learnlm?hl=en)
- **Smaller 2026 RCTs:** a three-arm RCT of an AI tutor combined with a knowledge graph in nursing anatomy (362 randomized, 301 completed) reported higher final scores and retention — [PubMed 42174555](https://pubmed.ncbi.nlm.nih.gov/42174555/). A macroeconomics RCT found that GenAI tutoring and study groups each beat control, and the combination did best — [J. Econ. Educ. 2026](https://doi.org/10.1080/00220485.2026.2695361).

**Null or negative results (mostly 2026)**
- **University of Maryland (Liu, Sweet et al., RCT, EdWorkingPaper 26-1598, Oct 2026):** 2,379 undergraduates, 30 instructors, several disciplines; sections of the same course were randomized. Access to a course-integrated GenAI tutor **lowered final grades by 0.37 SD** and LMS participation by **0.90 SD**. Losses were larger for first-generation students. The proposed mechanism is that the tutor "may displace engagement with existing learning activities". The abstract does not name the model. — [EdWorkingPapers 26-1598](https://edworkingpapers.com/ai26-1598)
- **Khanmigo, Tennessee (Oreopoulos & Low, two-year cluster RCT, EdWorkingPaper 26-1551, Aug 2026):** 18 middle schools, used in daily remedial math sessions, with Khanmigo set to coach rather than give answers. The gain was about 1.3 national percentile ranks per term (≈0.06–0.08 SD per year; ≈0.14 SD for a full year of active use), **similar to Khan Academy practice without AI**. 96% of students tried it, but the median student messaged it on only about a third of practice days, and only in 17% of sessions where they made a mistake. Messages were mostly bare answers or clicks on suggested prompts. The authors conclude that the "binding constraint appears to be engagement". — [EdWorkingPapers 26-1551](https://edworkingpapers.com/ai26-1551)
- **Eedi × DeepMind expanded preregistered RCT (Oct 2026):** 1,179 students in 10 UK state schools over 10 weeks (Apr–Jul), one 30–35 minute session a week with a teacher present. Four arms after a wrong answer: standard remediation, an expert human tutor in chat, a human-approved AI tutor, and an AI tutor given "personalized context". **In the moment**, any tutoring led to 56–58% correct on follow-ups vs 43% for standard remediation, with AI ≈ human. On the **Star Maths standardized test** there was **no gain** over standard remediation (n=916), and the human-tutor group scored slightly lower. Personalized context did not help. A tentative finding: tutoring helped girls but hurt boys, especially with human tutors. About 1 in 5 students never replied to the tutor. Humans approved 94.7% of AI drafts unchanged. 11 AI messages contained false math, 7 of which reached students (human tutors made 7 math errors). The AI asked mastery follow-up questions more than 90% of the time vs about 60% for humans, which the lead researcher called possibly "excessively" Socratic. Eedi began a trial with more than 15,000 students in September 2026 where humans step in only when a conversation goes badly. — [The 74, 29 Oct 2026](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/); [Google LearnLM Oct 2026 PDF](https://services.google.com/fh/files/misc/learnlm_oct26.pdf) (not read directly)
- **Bastani et al., Turkey (RCT, PR, *PNAS* 122(26), 2025):** about 1,000 high-school math students using GPT-4. With "GPT Base" (a ChatGPT-like interface), practice scores were +48% above control, but the **later exam without AI was −17%**. "GPT Tutor" (prompts with guardrails and teacher-provided solutions) "largely mitigated" the harm. Students used GPT-4 as a "crutch" and overestimated how much they had learned. — [SSRN](https://papers.ssrn.com/abstract=4895486); [Penn CHIBE](https://chibe.upenn.edu/publications/generative-ai-without-guardrails-can-harm-learning-evidence-from-high-school-mathematics); [Wharton Knowledge](https://knowledge.wharton.upenn.edu/article/without-guardrails-generative-ai-can-harm-education/)
- **Lehmann, Cornelius & Sting (2 preregistered, incentivized lab experiments, WP arXiv 2409.09047, v2 Mar 2025):** **no net effect** on learning. Students who *substituted* LLM output for their own work, such as generating exercise solutions, covered more topics but understood each one less. Students who *complemented* their study, such as asking for explanations, understood more. LLMs widened the gap between students with low and high prior knowledge. v1 found that perceived benefits were larger than actual benefits. — [arXiv 2409.09047](https://arxiv.org/abs/2409.09047)
- **Contractor & Reyes (proctored in-person RCT, WP arXiv 2607.08849, Jul/Oct 2026):** undergraduates learned an unfamiliar topic and wrote an essay with or without GenAI, then took unaided tests immediately and one week later. AI access raised scores, with a smaller gain after one week. The gains held for students who used AI as a tutor ("augmentation") and **faded for those who let AI write for them ("automation")**. — [arXiv 2607.08849](https://arxiv.org/abs/2607.08849)

**Programming education**
- **Prather et al., "The Widening Gap" (ICER 2024, PR, small lab study):** a replication of novice problem-solving with GenAI tools added. Students with weak metacognition were harmed (the authors call it an "illusion of competence"), while stronger students benefited. The authors argue GenAI may widen the divide. — [arXiv 2405.17739](https://arxiv.org/abs/2405.17739); [ICER 2024](https://icer2024.acm.org/details/icer-2024-papers/26/The-Widening-Gap-The-Benefits-and-Harms-of-Generative-AI-for-Novice-Programmers)
- **CS50 Duck (Harvard, Liu, Malan et al., SIGCSE 2024/2025, descriptive):** "pedagogical guardrails" to guide students rather than hand out solutions, built on GPT-4o via Azure. Students rated it positively ("a personal tutor"), and TAs periodically review a model-evaluation backend. There is no RCT of learning outcomes. The Harvard Gazette reports the Duck still returns blocks of code up to a quarter of the time despite instructions not to. — [SIGCSE paper PDF](https://cs.harvard.edu/malan/publications/V1fp0567-liu.pdf); [Harvard Gazette 2026](https://news.harvard.edu/gazette/story/2026/09/taming-the-duck-for-starters/)
- **Berkeley 61A Bot (GPT-4 CS1 assistant, descriptive WP):** more than 2,000 students made more than 100,000 requests over two semesters. It is designed to avoid giving solutions directly, and the report says it saves students homework time. — [arXiv 2406.05600](https://arxiv.org/html/2406.05600v3)

**Meta-analyses (2025–2026)**
- Gu & Yan, 19 studies: g = 0.683. Doo & Park, 22 publications: g = 0.573 for ChatGPT on achievement (secondary 0.928 vs undergraduate 0.538, difference not significant). Deng et al. 2025, 69 studies: g ≈ 0.7. Tlili et al. 2025: g = 1.10 (found only second-hand). — collected in [search-result meta-analyses: Research Square](https://assets-eu.researchsquare.com/files/rs-7577394/v1/15335396298c3f818f0fbef8.html), [arXiv 2509.22725](https://arxiv.org/abs/2509.22725), [Sage JECR](https://journals.sagepub.com/doi/10.1177/07356331251349620), [IRRODL](https://www.irrodl.org/index.php/irrodl/article/view/8775/6374) (verify exact figures against each primary paper)
- **Critique:** Yan, Greiff, Lodge & Gašević (*Nature Reviews Psychology*, commentary; arXiv 2605.13731) argue that GenAI raises *performance* without supporting the deep cognitive and metacognitive processing that learning needs, so performance gains should not be counted as learning. — [arXiv 2605.13731](https://arxiv.org/abs/2605.13731)

### Inferences
- The studies with large positive effects share features: content specific to the course or curriculum, a pedagogy-engineered prompt, structured time with an adult present (the classroom in Nigeria, the sessions in Kestin), and outcomes measured without AI. The negative or null studies tend to involve optional or open access, a generic or bolt-on tutor, and outcomes like grades or broad standardized tests.
- "AI tutor vs nothing" is the wrong comparison. In Khanmigo and Eedi 2026, AI tutoring only matched good non-AI practice. Builders should benchmark against a strong non-AI baseline, such as practice with standard feedback.
- In-the-moment correctness (Eedi 2026: 56–58% vs 43%) can fail to transfer to broad tests over 10 weeks. Agents should not use in-session metrics as evidence of learning.

### Gaps
- I could not read the full PDFs of Liu et al. (UMD) and Oreopoulos & Low (Khanmigo): no local PDF tools. Model versions, tutor design details and the UMD mechanism tests are not confirmed.
- Kestin's quantile-regression effect size and the exact model (reported elsewhere as GPT-4-based) were not confirmed in what I retrieved.
- No independent evaluation of the Google Sierra Leone trial was found.
- I found no 2026 meta-analysis restricted to RCTs with unassisted outcomes.

---

## 2. The "crutch" problem: AI help that raises performance but reduces learning, and guardrails that work

### Takeaway
There is strong and replicated evidence that unrestricted answer-giving AI raises task performance while lowering unaided learning, and that students overestimate how much they learned. Guardrails that withhold answers, provide teacher solutions as context, push students to attempt first, or coach rather than solve reduce the harm. Guardrails alone do **not** produce gains, because students disengage or route around them.

### Cited Findings
- GPT Base: +48% in practice and −17% on the unaided exam. GPT Tutor's guardrails (incremental hints, teacher-supplied correct solutions in the prompt so the AI made fewer errors, no full answers) largely removed the harm, though they did not produce significant exam gains. — [SSRN/PNAS](https://papers.ssrn.com/abstract=4895486); [Wharton](https://knowledge.wharton.upenn.edu/article/without-guardrails-generative-ai-can-harm-education/)
- Substitution vs complementation: generating solutions → less understanding; asking for explanations → more understanding. — [arXiv 2409.09047](https://arxiv.org/abs/2409.09047)
- Automation vs augmentation: gains fade when AI writes the work and persist when AI tutors. — [arXiv 2607.08849](https://arxiv.org/abs/2607.08849)
- MIT Media Lab "Your Brain on ChatGPT" (Kosmyna et al., **WP**, arXiv 2506.08872, 2025): 54 Boston-area students wrote essays in three groups (LLM, search, brain-only). The LLM group showed the weakest EEG connectivity, the lowest sense of ownership of their essay, and difficulty quoting their own essays. When former LLM users switched in session 4 (only n=18), they showed under-engagement. Limitations: small sample, an essay task only, not peer-reviewed. Kosmyna has rejected "brain rot" readings. — [arXiv 2506.08872](https://arxiv.org/abs/2506.08872); [Scientific American](https://www.scientificamerican.com/article/does-using-chatgpt-really-change-your-brain-activity/); [MIT project page](https://www.media.mit.edu/projects/your-brain-on-chatgpt/overview/)
- Guardrails do not guarantee engagement: Khanmigo was set to coach, yet students messaged it in only 17% of sessions after a mistake, mostly with bare answers or suggested-prompt clicks. — [EdWorkingPapers 26-1551](https://edworkingpapers.com/ai26-1551)
- Guardrails leak: the CS50 Duck still outputs code blocks up to 25% of the time despite instructions. — [Harvard Gazette](https://news.harvard.edu/gazette/story/2026/09/taming-the-duck-for-starters/)
- Displacement: in the UMD trial, AI tutor access cut LMS participation by 0.90 SD and grades by 0.37 SD. — [EdWorkingPapers 26-1598](https://edworkingpapers.com/ai26-1598)
- Students who used AI were overly optimistic about their own learning, including high achievers. — [Wharton](https://knowledge.wharton.upenn.edu/article/without-guardrails-generative-ai-can-harm-education/); [arXiv 2409.09047 v1](https://arxiv.org/abs/2409.09047v1)

### Inferences
- Guardrails should be enforced at the system level, not only in the prompt. Examples: structurally gate answers until the student has made an attempt, and run output filters for code or final answers, since prompts leak (CS50).
- Effective designs need both an **anti-crutch** layer (withholding, attempt-first) and an **engagement** layer (the tutor is built into required activities, gets proactive turns, and an adult is present). Doing only the first produces Khanmigo-type null results.
- AI tools should add to existing course activities, not replace them. Monitor whether use of other course resources drops (the UMD displacement mechanism).

### Gaps
- No RCT isolates individual guardrail components (hint ladder vs attempt-first vs answer-withholding) head-to-head.
- No rigorous long-term (>1 semester) evidence on cognitive offloading or skill atrophy was found.

---

## 3. Socratic questioning vs direct explanation in AI tutoring

### Takeaway
Socratic AI tutoring increases engagement and can produce modest gains on transfer tasks (≈0.24 SD in one 2026 preprint), but it takes about twice as long, students often rate it less helpful, and several RCTs find no learning difference. Step-by-step explanations beat bare solutions. Over-Socratic behavior (endless follow-up questions) is a documented failure mode and may disengage some students.

### Cited Findings
- Scaffolded error-correction trial (**WP**, arXiv 2611.20061, 2026): Socratic error correction vs direct explanation of mistakes. The Socratic arm improved near transfer by about 0.24 SD but took nearly twice as long. Personalized explanations added nothing measurable over generic ones. — [arXiv 2611.20061](https://arxiv.org/pdf/2611.20061)
- Blasco & Charisi (randomized, N=122, ages 14–16, SSRN): the Socratic chatbot raised engagement but not learning, and more students rated it less helpful. Step-by-step reasoning statements beat solutions alone. — [SSRN 5040921](https://papers.ssrn.com/sol3/Delivery.cfm/5040921.pdf?abstractid=5040921&mirid=1); [ResearchGate version](https://www.researchgate.net/publication/386547103_The_Impact_of_Large_Language_Models_on_Students_A_Randomised_Study_of_Socratic_vs_Non-Socratic_AI_and_the_Role_of_Step-by-Step_Reasoning_Statements_and_Declarations)
- Eedi 2026: the AI asked mastery follow-ups more than 90% of the time even after a correct solution, possibly "excessively Socratic". Tutored boys did worse, perhaps because being pulled into a tutor dialogue after every mistake was discouraging. About 20% of students never replied. — [The 74](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/)
- Lehmann et al.: *asking for explanations* (a direct-explanation use) increased understanding, and the harm came from getting *solutions*. — [arXiv 2409.09047](https://arxiv.org/abs/2409.09047)
- The Kestin tutor and the Bastani GPT Tutor both combined step-by-step scaffolding with withheld final answers, and both had verified reference solutions embedded. — [PMC Kestin](https://pmc.ncbi.nlm.nih.gov/articles/PMC12179260/); [SSRN Bastani](https://papers.ssrn.com/abstract=4895486)

### Inferences
- A defensible default is adaptive: give an explanation or worked step when the student is stuck or new to the topic, and use questions and hints when the student is close or has partial knowledge. Make question loops end; don't quiz after every correct answer. This fits the mixed evidence but has not been tested directly as an adaptive policy.
- "Socratic" is not a magic word. The gains come from making the student do the generative work, and that can be done more cheaply with attempt-first plus a targeted explanation.

### Gaps
- No large peer-reviewed RCT compares worked examples vs Socratic dialogue in LLM tutors for novices vs advanced learners. The expertise-reversal question is untested with LLMs in the sources found.

---

## 4. Vendor learning modes and pedagogy frameworks

### Takeaway
All three major vendors ship "learning modes" built mainly from system instructions that withhold answers and ask guiding questions: Claude Learning mode (Apr 2025, expanded Aug 2025), ChatGPT Study Mode (Jul 2025) and Gemini Guided Learning (Aug 2025). The only published pedagogical evaluations are vendor-run preference and arena studies (Google's LearnLM). I found **no independent RCT of any vendor learning mode itself**. Khanmigo, a comparable tutor-mode product, had small effects in the best RCT.

### Cited Findings
- **ChatGPT Study Mode** (launched 29 Jul 2025): uses Socratic questions, hints and self-reflection prompts instead of answers. It was built with **custom system instructions** written with teachers, scientists and pedagogy experts (help acknowledged from Stanford SCALE and Common Sense Media), and OpenAI says it will later train the behavior into its main models. Users can turn it off mid-conversation. — [OpenAI](https://openai.com/index/chatgpt-study-mode/); [TechCrunch](https://techcrunch.com/2025/07/29/openai-launches-study-mode-in-chatgpt); [InfoQ](https://www.infoq.com/news/2025/08/study-mode-chatgpt)
- **Claude Learning mode:** launched with Claude for Education (Apr 2025) as Socratic guidance. Learning modes were extended to all Claude.ai users and to Claude Code in Aug 2025, including an "explanatory" style and a "learning" style in which Claude leaves TODOs for the user to code. Current availability for personal plans is reported inconsistently. — [VentureBeat](https://venturebeat.com/business/anthropic-takes-on-openai-and-google-with-new-claude-ai-features-designed-for-students-and-developers); [Tom's Guide](https://www.tomsguide.com/ai/claudes-new-learning-modes-take-on-chatgpts-study-mode-heres-what-they-do); [getlykke comparison](https://www.getlykke.com/blog/chatgpt-study-mode-vs-claude-learning-mode)
- **Gemini Guided Learning** (6 Aug 2025): built on LearnLM, which is now folded into Gemini. It adds images, diagrams, videos and quizzes. — [Glasp comparison](https://glasp.co/articles/ai-study-modes-compared); [Google blog](https://blog.google/products-and-platforms/products/education/ai-learning-commitments/)
- **LearnLM evaluations (Vendor):** expert raters preferred LearnLM over GPT-4o (+31% average preference strength), Claude 3.5 Sonnet and Gemini 1.5 Pro, in scenario-based role-play conversations. — [arXiv 2412.16429](https://arxiv.org/html/2412.16429v3). In a blind "arena for learning", educators favored Gemini 2.5 Pro over Claude 3.7 Sonnet (~71%), GPT-4o (~82%) and OpenAI o3 (~74%), and it led on five learning-science principles. — [arXiv 2505.24477](https://arxiv.org/html/2505.24477v1). Note: these are Google-authored custom evaluations.
- Google's five LearnLM principles are named on Google's page. I could not verify the list in the sources I retrieved. From the LearnLM papers, it is commonly given as: inspire active learning, manage cognitive load, adapt to the learner, stimulate curiosity, deepen metacognition. — [Google Cloud LearnLM](https://cloud.google.com/solutions/learnlm?hl=en) (verify)
- Blog comparisons are opinion only. One gave Claude 11/15 and Gemini 9/15 on a home-made retention scorecard, which is not evidence. — [getlykke](https://www.getlykke.com/blog/chatgpt-study-mode-vs-claude-learning-mode)

### Inferences
- Vendor modes are prompt-level guardrails that students can turn off with one click. Given the Bastani and Khanmigo results, agents building learning products should not rely on a student choosing a learning mode. Pedagogy should be built into the app's structure.
- Model preference arenas measure how good a tutor *looks* to experts, not whether students learn. Treat them as weak evidence.

### Gaps
- No independent outcome studies (RCTs) of ChatGPT Study Mode, Claude Learning mode or Gemini Guided Learning were found.
- I did not retrieve Anthropic's own education research (e.g., the April 2025 Education Report on student usage) during this session, so it is not cited here.

---

## 5. Pedagogical evaluation of LLM tutors: benchmarks, rubrics and LLM judges

### Takeaway
There is now a standard family of tutor-quality benchmarks: MRBench and the Maurya et al. 8-dimension taxonomy, the BEA 2025 shared task, MathTutorBench, TutorBench, TeachBench and EduFrameTrap for sycophancy. They mostly score single responses to a student's math mistake. Frontier models often do well on QA-style correctness and worse on pedagogy, especially by revealing answers too early. Evidence that LLM judges agree with expert teachers is limited and only moderate. Benchmark scores have not been shown to predict student learning.

### Cited Findings
- **Maurya, Srivatsa, Petukhova & Kochmar, "Unifying AI Tutor Evaluation" (NAACL 2025, PR):** eight pedagogical dimensions grounded in learning science, for tutor responses to student math mistakes. **MRBench** has 192 conversations and 1,596 responses from 7 LLM and human tutors, with gold annotations. It distinguishes LLMs that are good tutors from those that are better as QA systems, and tests Prometheus2 and Llama-3.1-8B as judges. — [arXiv 2412.09416](https://arxiv.org/abs/2412.09416); [GitHub](https://github.com/kaushal0494/UnifyingAITutorEvaluation). The eight dimensions are mistake identification, mistake location, revealing of the answer, providing guidance, actionability, coherence, tutor tone and human-likeness; this list is from the paper but I did not confirm it in the retrieved abstract.
- **BEA 2025 shared task:** uses MRBench, with four tracks: Mistake Identification, Mistake Location, Providing Guidance, Actionability. Teams report substantial annotator disagreement, which motivated "disagreement-aware" training. — [MSA team paper](https://arxiv.org/html/2505.18549); [ACL Anthology BEA](https://aclanthology.org/anthology-files/pdf/bea/2025.bea-1.95.pdf)
- **MathTutorBench, TutorBench, TeachBench:** rubric-based or learned scoring of adaptive explanation, feedback and hinting. The MathTutorBench leaderboard reports nine task scores for eight models. TeachBench (2026) is a syllabus-grounded evaluation of teaching ability. — [MathTutorBench](https://www.researchgate.net/publication/397423620_MathTutorBench_A_Benchmark_for_Measuring_Open-ended_Pedagogical_Capabilities_of_LLM_Tutors); [TeachBench arXiv 2601.21375](https://arxiv.org/pdf/2601.21375); ["Teaching-over-Solving" diagnostic arXiv 2606.16206](https://arxiv.org/pdf/2606.16206v2)
- **LearnLM methodology:** human role-play learners plus pedagogy-expert pairwise judgments of whole conversations, a multi-turn alternative to single-response benchmarks. — [arXiv 2412.16429](https://arxiv.org/html/2412.16429v3)

### Inferences
- For agent pipelines, use the MRBench dimensions as a rubric for auto-evaluating tutor turns, with "does not reveal the answer prematurely", "identifies the mistake correctly" and "actionable guidance" as hard gates. Calibrate any LLM judge against a small set labeled by teachers before trusting it.

### Gaps
- I found no solid figures on LLM-judge agreement with expert teachers (κ or correlation) in the sources retrieved. The BEA 2025 findings paper and the MRBench full text would be the place to look.
- No study links tutor-benchmark scores to measured student learning gains.

---

## 6. Risks: hallucination, sycophancy, equity, over-reliance, academic integrity

### Takeaway
Factual error rates in supervised math tutoring are low but not zero (0.1% in Eedi 2025; 7 false statements reached students in 2026). Sycophancy, meaning giving way when a student asserts a wrong answer, is measurable and is now treated as a pedagogical safety issue. Equity risk is the most consistent finding: AI widens gaps by prior knowledge and metacognition, and the 2026 UMD trial found larger harms for first-generation students.

### Cited Findings
- **Hallucination:** Eedi 2025 found 0.1% of LearnLM messages with factual errors. Eedi 2026 found 11 false math statements, 7 of which reached students, vs 7 errors from human tutors. — [arXiv 2512.23633](https://arxiv.org/abs/2512.23633v1); [The 74](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/). Bastani's GPT Tutor supplied teacher solutions in the prompt to cut GPT-4 math errors. — [SSRN](https://papers.ssrn.com/abstract=4895486). Tutor CoPilot suggestions were sometimes not grade-appropriate. — [EdWeek](https://www.edweek.org/technology/what-happens-when-an-ai-assistant-helps-the-tutor-instead-of-the-student/2024/10)
- **Sycophancy:**
  - "Check My Work?" (arXiv 2506.10297, GPT-4o and GPT-4.1 families): a student mentioning a wrong answer lowered model accuracy by up to 15 pp, and mentioning the right answer raised it by a similar amount. GPT-4.1 switched to the user-suggested answer on about 6% of questions. — [arXiv 2506.10297](https://arxiv.org/abs/2506.10297v1)
  - Kasneci & Kasneci (ICML 2026 position paper) argue tutors need "corrective courage". Their EduFrameTrap benchmark covers 6 subjects and varies student confidence and pressure: jargon, appeals to authority ("my notes say I'm right") and emotional appeals. — [arXiv 2605.14604](https://arxiv.org/abs/2605.14604); [TUM summary](https://www.edtech.tum.de/?p=4268)
  - MIST (AIME-Con 2026) studied multi-turn statistics tutoring, comparing corrective, neutral and Socratic prompts. — [ACL Anthology](https://aclanthology.org/2026.aimecon-wip.43.pdf)
  - In a 24-person within-subjects study, a validating (sycophantic) chatbot led novices to over-rely on wrong advice. — [arXiv 2510.03667](https://arxiv.org/pdf/2510.03667v1)
- **Equity:** LLMs widened the gap between low and high prior knowledge — [arXiv 2409.09047](https://arxiv.org/abs/2409.09047). Novice programmers with weak metacognition were harmed — [arXiv 2405.17739](https://arxiv.org/abs/2405.17739). UMD losses were larger for first-generation students — [EdWorkingPapers 26-1598](https://edworkingpapers.com/ai26-1598). Eedi 2026 found possible gender differences, and lower achievers with human tutors did worse — [The 74](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/). On the positive side, Tutor CoPilot helped students of the weakest tutors most (+9 pp) — [arXiv 2410.03017](https://arxiv.org/abs/2410.03017).
- **Over-reliance and miscalibration:** students overestimate how much they learned with AI. — [Wharton](https://knowledge.wharton.upenn.edu/article/without-guardrails-generative-ai-can-harm-education/); [arXiv 2409.09047 v1](https://arxiv.org/abs/2409.09047v1)
- **Academic integrity and assessment validity:** the 19-university trial used "AI-proof, proctored, in-person exams" to measure learning. — [arXiv 2611.19099](https://arxiv.org/abs/2611.19099)

### Inferences
- Mitigations supported by the evidence above:
  - Put verified reference solutions or answer keys in the tutor's context.
  - Check answers deterministically (with a CAS or unit tests) instead of trusting the LLM's judgment of correctness.
  - Red-team with pushback and authority prompts like EduFrameTrap's.
  - Measure outcomes separately for subgroups (prior achievement, first-generation, gender).
  - Assess learning without AI.

### Gaps
- I found no rigorous prevalence data on hallucinations in *AI-generated course materials* (as opposed to tutor chat).
- Academic-integrity literature, such as detection and policy, was not searched in depth.

---

## 7. Concrete design rules for AI tutors and AI-generated courses

### Takeaway
Across the controlled evidence, the rules that hold up are: (1) never hand over full solutions by default, and make the student attempt first; (2) ground the tutor in verified, course-specific content and answer keys; (3) build the tutor into required, structured activities with proactive prompts, because availability alone does not work; (4) let instructors design or customize it; (5) measure learning with AI-free, delayed assessments against a strong non-AI baseline; (6) avoid excessive Socratic loops; (7) protect equity and monitor for displacement of other learning activities.

### Cited Findings (each rule tied to evidence)
1. **Withhold full answers; use hints and scaffolds.** GPT Tutor's guardrails removed the −17% harm — [SSRN](https://papers.ssrn.com/abstract=4895486). Gains persist for augmentation, not automation — [arXiv 2607.08849](https://arxiv.org/abs/2607.08849). Generating solutions reduces understanding — [arXiv 2409.09047](https://arxiv.org/abs/2409.09047).
2. **Ground the tutor in verified solutions and course content.** Bastani's teacher-provided solutions — [Wharton](https://knowledge.wharton.upenn.edu/article/without-guardrails-generative-ai-can-harm-education/). Kestin's course-specific, research-based tutor with step-by-step solutions — [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC12179260/).
3. **Build the tutor into structured time, with adults involved.** The Nigeria program ran in-school with teacher guidance (+0.31 SD) — [World Bank](https://blogs.worldbank.org/en/education/From-chalkboards-to-chatbots-Transforming-learning-in-Nigeria). Eedi engagement above 80% was linked to class time with a teacher present — [The 74](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/). When use is optional, Khanmigo usage is sparse — [EdWP 26-1551](https://edworkingpapers.com/ai26-1551).
4. **Let instructors design it; avoid generic, centrally imposed bots.** — [arXiv 2611.19099](https://arxiv.org/abs/2611.19099); the UMD course-integrated tutor was negative — [EdWP 26-1598](https://edworkingpapers.com/ai26-1598).
5. **Human-in-the-loop or AI-for-the-teacher designs are a strong option.** Tutor CoPilot gave +4 pp at $20 per tutor — [arXiv 2410.03017](https://arxiv.org/abs/2410.03017). Supervised LearnLM ≈ human tutors — [arXiv 2512.23633](https://arxiv.org/abs/2512.23633v1).
6. **Don't over-question.** The AI asked mastery follow-ups in more than 90% of cases, there was a possible negative effect on boys, and 20% of students never replied — [The 74](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/). Socratic dialogue takes about twice as long for about 0.24 SD — [arXiv 2611.20061](https://arxiv.org/pdf/2611.20061).
7. **Give step-by-step explanations rather than bare answers when the tutor does explain.** — [SSRN Blasco & Charisi](https://papers.ssrn.com/sol3/Delivery.cfm/5040921.pdf?abstractid=5040921&mirid=1)
8. **Shallow "personalization" (summaries of student history) shows no measurable benefit.** — [The 74](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/); [arXiv 2611.20061](https://arxiv.org/pdf/2611.20061)
9. **Resist sycophancy: hold correct positions under student pushback.** — [arXiv 2605.14604](https://arxiv.org/abs/2605.14604); [arXiv 2506.10297](https://arxiv.org/abs/2506.10297v1)
10. **Enforce guardrails in code, not just prompts.** The CS50 Duck leaks code up to 25% of the time — [Harvard Gazette](https://news.harvard.edu/gazette/story/2026/09/taming-the-duck-for-starters/). TAs review the Duck's evaluation backend — [CS50 SIGCSE](https://cs.harvard.edu/malan/publications/V1fp0567-liu.pdf).
11. **Evaluate on unaided, delayed, proctored outcomes; don't trust in-session accuracy or student self-reports.** — [arXiv 2605.13731](https://arxiv.org/abs/2605.13731); [arXiv 2611.19099](https://arxiv.org/abs/2611.19099); [The 74](https://www.the74million.org/article/five-things-you-should-know-about-new-ai-tutor-study/)
12. **Watch for displacement and subgroup harm** (first-generation students, low prior knowledge). — [EdWP 26-1598](https://edworkingpapers.com/ai26-1598); [arXiv 2409.09047](https://arxiv.org/abs/2409.09047)

### Inferences
- Checklist for agents building education projects (synthesized from the findings above, not tested as a package):
  - **(a)** An attempt-gate before any hint.
  - **(b)** A hint ladder: conceptual nudge → targeted hint → worked step → full worked example only after N attempts, followed by a near-transfer problem.
  - **(c)** Answer keys and solutions checked by a CAS or tests in context.
  - **(d)** A cap of about one Socratic follow-up after a correct answer.
  - **(e)** Anti-sycophancy instructions and red-team tests.
  - **(f)** Proactive tutor turns when the student makes an error, since students rarely start a conversation.
  - **(g)** Teacher dashboard and controls, plus instructor customization.
  - **(h)** Built-in AI-free checks (a quiz without the tutor) as the success metric.
  - **(i)** Logs that flag answer-fishing (bare answers, repeated "just tell me").
- For AI-*generated* courses, where the AI is the content author rather than a tutor, the transferable rules are grounding and verification (rule 2), expert or instructor review (rules 4 and 5) and AI-free assessment design (rule 11). Direct controlled evidence on AI-authored courses was not found.

### Gaps
- No RCT tests a full "evidence-based" tutor design package against a generic chatbot *and* against strong non-AI practice in the same study.
- Design guidance documents from EEF, J-PAL and the US Department of Education were not retrieved in this session. The Bastani/Wharton, Eedi and World Bank write-ups are the main practitioner-facing sources cited.
- Not covered: evidence on AI-generated learning materials (quality and accuracy of auto-generated quizzes and lessons), and the long-term (multi-year) effects of AI tutoring.
