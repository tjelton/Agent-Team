# Learning Science Evidence Base for AI-Built Education Projects

Scope: Learning-science evidence that holds whether a human or an AI delivers the instruction. It does not cover AI-tutor or LLM student-simulator studies. Compiled 2026-12-20. Effect sizes are standardised mean differences (Cohen's d / Hedges' g) unless stated. Most figures come from abstracts and secondary summaries confirmed by search, not full-text reading. Figures marked "verify" could not be confirmed against the primary paper.

---

## 1. Strongest-evidence techniques and their effect sizes (retrieval, spacing, interleaving, worked examples, self-explanation, elaborative interrogation, dual coding, concrete examples, feedback, formative assessment, mastery learning, deliberate practice)

### Takeaway
Retrieval practice and spaced (distributed) practice have the strongest and most general evidence. They are the only two techniques rated "high utility" by Dunlosky et al. (2013), and recent classroom meta-analyses put both at g ≈ 0.5–0.7. Worked examples (for novices), self-explanation, feedback that carries task information, and mastery learning are solidly positive (g ≈ 0.4–0.6) but highly heterogeneous. Interleaving works mainly for discriminating between similar categories, such as maths problem types. Elaborative interrogation and imagery or keyword techniques are moderate to low, and rereading and highlighting are low utility.

### Cited Findings

**How to read the effect sizes (calibration before using any number below)**
- Kraft (2020) analysed ~750 randomised trials and argued that Cohen's benchmarks are wrong for education. He proposed roughly: under 0.05 SD = small, 0.05 to under 0.20 = medium, 0.20 or more = large, for field RCTs on standardised outcomes. Sources differ on whether 0.20 is the top of "medium" or the start of "large". — [Annenberg/Brown summary](https://annenberg.brown.edu/publications/interpreting-effect-sizes-education-interventions); [CGD summary](https://www.cgdev.org/node/3128013); [NEPC](https://www.nepc.colorado.edu/node/9704)
- Simpson criticises effect-size benchmarks, including Kraft's, as derived from the distribution of effect sizes in a dataset, and doubts they can support policy decisions. — [Springer commentary](https://link.springer.com/doi/10.1007/s10649-019-09924-4)
- Lab studies with researcher-made tests and short delays produce much larger effects than school-scale RCTs on standardised tests. Example: ITS studies against "no instruction" give g = 1.23, against classroom instruction g = 0.41 ([Ma et al. 2014](https://www.cs.uky.edu/~sgware/reading/papers/ma2014intelligent.pdf)). Mastery learning effects fall from ~0.52 to 0.36–0.45 depending on test type ([Kulik et al. via secondary table](https://www.koji.so/visuals/mastery-learning-effect-sizes-by-source-table), verify).

**Dunlosky et al. (2013) utility ratings (PSPI 14(1), 4–58)**
- High utility: practice testing and distributed practice. They help learners across ages and a wide range of materials. — [Duke Scholars record](https://scholars.duke.edu/publication/954654); [AFT summary by Dunlosky](https://www.aft.org/ae/fall2013/dunlosky)
- Moderate utility: elaborative interrogation, self-explanation, interleaved practice. — [Kent State news](https://www.kent.edu/kent/news/success/all-study-strategies-not-created-equal-according-kent-state-researchers); [Reading Rockets](https://www.readingrockets.org/resources/resource-library/improving-students-learning-effective-learning-techniques-promising)
- Low utility: summarisation, highlighting, keyword mnemonic, imagery for text learning, rereading. These "do not consistently boost students' performance". — [AFT](https://www.aft.org/ae/fall2013/dunlosky); [UNB summary](https://www.unb.ca/fredericton/cetl/services/teaching-tips/instructional-methods/effective-learning-techniques.html)

**Retrieval practice / testing effect**
- Yang, Luo, Vadillo & Yu (2021, *Psychological Bulletin*): classroom quizzing meta-analysis, 222 classroom studies, more than 48,000 students. Quizzing raised achievement by about half an SD (g ≈ 0.50, "medium"). — [PDF copy](https://gwern.net/docs/spacedrepetition/2021-yang.pdf); [citing review, PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10950551)
- Agarwal, Nunes & Blunt (2021, *Educational Psychology Review*): systematic review of classroom retrieval practice, 49 effect sizes, n = 5,374. 57% showed medium or large benefits. — [Springer](https://link.springer.com/10.1007/s10648-021-09595-9)
- Pretesting / prequestions (retrieval *before* instruction, with feedback): Pan & Sana (2021) found that pretests and posttests both beat no-test controls, and pretesting gave higher overall scores ([PubMed](https://pubmed.ncbi.nlm.nih.gov/33793291/)). A preregistered 2024 meta-analysis of prequestions found g = 0.54 (k = 97) for prequestioned content ([Springer](https://link.springer.com/doi/10.1007/s10648-023-09814-5)). A 2023 *Ed Psych Review* review says benefits "may vary due to differences in procedure or how learning is assessed" ([Springer](https://link.springer.com/10.1007/s10648-023-09814-5)). A 2025 study found the pretesting effect persisted even when feedback and final tests were delayed ([PMC](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12292081/)).
- Counterpoint: Shanks et al. (UCL) argue frequent-testing effects in classrooms may be overstated by publication bias. — [UCL Discovery manuscript](https://discovery.ucl.ac.uk/id/eprint/10177686/1/Shanks_Frequent%20Tests%20&%20TA%20R2.PDF) (search snippet only; verify conclusions)

**Spaced practice**
- Latimier, Peyre & Ramus (2021, *Ed Psych Review*), 29 studies: spacing retrieval sessions beat massing them with g = 0.74. **Expanding schedules gave no benefit over uniform schedules (g = 0.034, ns).** — [Springer](https://link.springer.com/10.1007/s10648-020-09572-8); [x-mol abstract](https://www.x-mol.com/paper/1340395608147148800)
- Kim & Webb (2022, *Language Learning*), second-language learning, 98 effect sizes from 48 experiments (N = 3,411): spacing benefits were medium to large. Shorter gaps matched longer gaps on immediate tests but fell behind on delayed tests. Effects were most robust for vocabulary. — [BL record](https://eld.bl.uk/catalog/100152978253_0x000001); [follow-up review](https://dx.doi.org/10.14746/ssllt.2022.12.3.2)
- IES practice guide *Organizing Instruction and Study to Improve Student Learning* (Pashler et al. 2007) recommends spacing, quizzing to promote learning, deep explanatory questions, and teaching students to judge their own learning and allocate study time. The panel says its evidence ratings rest more on expert judgement than a formal meta-analysis would. — [IES PDF](https://ies.ed.gov/ncee/WWC/Docs/PracticeGuide/20072004.pdf)

**Interleaving**
- Brunmair & Richter (2019, *Psychological Bulletin*), 59 studies, 238 effect sizes: overall g = 0.42, maths g = 0.34. Effects for expository text and word lists were ambiguous or non-significant. Effects were larger when categories are similar to each other and items within a category are dissimilar, and when material is complex. — [PubMed](https://pubmed.ncbi.nlm.nih.gov/31556629/); [author manuscript](https://www.psychologie.uni-wuerzburg.de/fileadmin/06020400/2019/Brunmair_Richter_in_press__2019_META-ANALYSIS_OF_INTERLEAVED_LEARNING.pdf)
- Heterogeneity is high (I² ≈ 77% reported in a secondary summary; verify). A preprint value of g = −0.39 for word-based material could not be confirmed. — [secondary summary](https://www.koji.so/edu/docs/interleaved-practice-research-brunmair-richter-meta-analysis-course-evaluation)
- Systematic review of interleaving in school settings: Firth et al. (2021, *Review of Education*). — [Strathprints PDF](https://strathprints.strath.ac.uk/75711/7/Firth_etal_RE_2021_A_systematic_review_of_interleaving.pdf) (not read in full)

**Worked examples and fading**
- Barbieri, Miller-Cotto, Clerjuste & Chawla (2023, *Ed Psych Review* 35:11), 43 studies, mostly middle- and high-school algebra and geometry: g = 0.48. Correct-only examples beat incorrect-only or mixed examples. **Adding self-explanation prompts to worked examples had a negative effect relative to examples alone.** Effects were similar whether examples were used for initial acquisition or for practice. — [Springer PDF](https://link.springer.com/content/pdf/10.1007/s10648-023-09745-1.pdf); [Kent State](https://oaks.kent.edu/hcri/meta-analysis-worked-examples-effect-mathematics-performance); [Learning & the Brain blog](https://learningandthebrain.com/blog/?p=7218)
- An earlier conference poster version reported g = 0.43 with I² ≈ 94% and no significant moderators. Do not cite it as final. — [UDel poster](https://www.cehd.udel.edu/wp-content/uploads/2022/02/Worked-Examples-Meta-Poster_022722_SC.pdf)
- The benefit reverses as expertise grows (see Section 2, expertise reversal). Low-prior-knowledge learners learn most from worked examples, high-prior-knowledge learners from problem solving or generating arguments. — [Kalyuga 2007](https://www.uky.edu/~gmswan3/EDC608/Kalyuga2007_Article_ExpertiseReversalEffectAndItsI.pdf)

**Self-explanation**
- Bisra et al. (2018, *Ed Psych Review*), 64 reports, 69 effect sizes, ~6,000 participants: g = 0.55. Secondary moderator table: interrogative prompts 0.56, imperative prompts 0.40 (verify). **Most studies used undergraduates.** — [Gwern PDF](https://www.Gwern.net/doc/psychology/spaced-repetition/2018-bisra.pdf); [TUM Clearing House review](https://www.clearinghouse.edu.tum.de/wp-content/uploads/2023/09/CHU-KR-25_ENG_Bisra_2018_Selbsterklaerungen.pdf); [BPS Research Digest](https://www.bps.org.uk/research-digest/self-explanation-powerful-learning-technique-according-meta-analysis-64-studies)
- An independent meta-analysis of Mayer's multimedia research lists self-explanation among the largest significant effects. — [PMC7940870](https://pmc.ncbi.nlm.nih.gov/articles/PMC7940870)

**Dual coding / multimedia design**
- Mayer's own reported medians: coherence (remove extraneous material) d ≈ 0.86. Signalling is reported as 0.41 in one version and 0.70 in another. Redundancy (don't add on-screen captions to narrated graphics) is 0.10 in one version, with 8 of 12 tests supporting it. Versions disagree; verify against the source chapter. — [Mayer, UNH PDF](https://www.unh.edu/teaching-learning-resource-hub/sites/default/files/media/2023-06/itow-research-based-principles-for-designing-multimedia-instruction-mayer.pdf); [Cambridge Handbook chapter](https://cambridge.org/core/books/cambridge-handbook-of-multimedia-learning/principles-for-reducing-extraneous-processing-in-multimedia-learning/F29A19FCD34C542806F736E0661C05F5)
- An independent meta-analysis of Mayer's experiments found an overall g = 0.37. The largest effects were for removing seductive details, modality, personalisation, the multimedia principle, sentence-level coherence and self-explanation. **Effect sizes declined slightly with publication year.** — [PMC7940870](https://pmc.ncbi.nlm.nih.gov/articles/PMC7940870)
- Modality: Wang, Xie & Li (2016) found narration beat on-screen text, but with much smaller effects than Ginns (2005): retention d = 0.24, transfer d = 0.25. — [Chinese J. Psych. Sci. abstract](https://journal.psych.ac.cn/xlkxjz/EN/Y2016/V24/I3/335)
- Split attention: Ginns (2006) on spatial and temporal contiguity, and Schroeder & Cenkci (2018), confirm the effect is robust across topics. Effect sizes were not retrieved. — [Zhang et al. 2024, Appl. Cogn. Psych.](https://pure.tudelft.nl/ws/portalfiles/portal/213485394/Applied_Cognitive_Psychology_-_2024_-_Zhang_-_Does_presentation_size_of_instructional_materials_influence_the.pdf); [Schroeder & Cenkci 2018](https://www.doi.org/10.1007/S10648-018-9456-4)

**Concrete examples / concreteness fading**
- Fyfe, McNeil, Son & Goldstone (2014, *Ed Psych Review* 26, 9–25): systematic review in maths and science. Start with concrete materials, then explicitly and gradually fade to abstract. This beats concrete-only or abstract-only. — [Indiana PCL](https://pc.cogs.indiana.edu/?p=885); [DOI](https://www.doi.org/10.1007/S10648-014-9249-3)
- Later critiques: Fyfe & Nathan (2018) tried to define "concrete", "abstract" and "fading" more precisely. A 2020 theoretical paper argues concreteness fading may be less generalisable than claimed. — [Springer 2020](https://link.springer.com/article/10.1007/s10648-020-09581-7); [IU ScholarWorks](https://scholarworks.iu.edu/dspace/items/f1ea5994-0d9f-4215-abec-152a03149277)

**Feedback**
- Kluger & DeNisi (1996, *Psych Bull* 119(2)), 607 effect sizes, 23,663 observations: mean d = 0.41, but **over one-third of feedback interventions *decreased* performance.** Feedback Intervention Theory says effects fall as attention moves from the task toward the self. — [Kluger abstract](https://pluto.huji.ac.il/%7Emskluger/files/Download/Kluger%20&%20%20DeNisi%20abstract.doc); [HUJI record](https://cris.huji.ac.il/en/publications/the-effects-of-feedback-interventions-on-performance-a-historical/). Wisniewski et al. cite the same review as 0.38 over 131 studies, a discrepancy in how it is reported. — [Frontiers](https://www.frontiersin.org/articles/10.3389/fpsyg.2019.03087/full)
- Wisniewski, Zierer & Hattie (2020, *Frontiers in Psychology*), 435 studies, k = 994, N > 61,000: d = 0.48 with significant heterogeneity. "Feedback cannot be understood as a single consistent form of treatment." Feedback carrying more information has more impact. Effects are larger on cognitive and motor outcomes than on motivational and behavioural ones. — [PMC6987456](https://pmc.ncbi.nlm.nih.gov/articles/PMC6987456); [Frontiers full text](https://www.frontiersin.org/articles/10.3389/fpsyg.2019.03087/full)
- Hattie & Timperley (2007, *RER* 77(1)) model: feedback should answer "Where am I going? How am I going? Where to next?" (feed up, feed back, feed forward). It operates at four levels: task, process, self-regulation, and self. Self-level praise is least effective. — [RER DOI 10.3102/003465430298487](https://journals.sagepub.com/doi/10.3102/003465430298487) (from training knowledge; Wisniewski et al. replicate and extend it, see the Frontiers link above)
- Timing: evidence is mixed. Kulik & Kulik (1988) favoured delayed feedback in lab multiple-choice studies with a delayed test. Smith's review of 39 studies found 16 favouring delayed, 12 immediate, 11 no difference. **ManyClasses 1 (38 college classes) estimated the timing effect at 0.002, essentially zero**, with hints that delay may help modestly in some classes. — [Smith & Kimball 2010](https://www.ou.edu/memorylab/pdfs/SmithKimball_2010_LearningFromFeedback_ms.pdf); [ManyClasses 1, PSU](https://pure.psu.edu/en/publications/manyclasses-1-assessing-the-generalizable-effect-of-immediate-fee/); [Brandeis record](https://scholarworks.brandeis.edu/esploro/outputs/journalArticle/Immediate-Versus-Delayed-Feedback-on-Learning/9924143224801921)
- In one study that held the feedback-to-posttest interval constant, immediate feedback beat delayed for conceptual knowledge, with no difference for situational knowledge. — [Springer 2024](https://link.springer.com/article/10.1007/s10984-024-09501-4)
- EEF Toolkit: feedback is +6 months with high evidence security in recent material, down from +8 in the 2013 Toolkit. — [ASE/EEF document](https://www.ase.org.uk/sites/default/files/Closing%20the%20Disadvantage%20Gap%20%28EEF%20Toolkit%29%20ASE%20IIS.pdf); [Mark Allen 2013 pull-out](https://assets.markallengroup.com//article-images/216984/PullOut-July-Toolkit.pdf)

**Mastery learning and Bloom's 2 sigma**
- Kulik, Kulik & Bangert-Drowns (1990, *RER* 60(2)): 108 controlled evaluations, positive effects on exam performance in college, high school and upper elementary. The widely cited ES of 0.52 appears only in secondary sources and may come from their 1986 analysis. Effects with locally prepared tests were 0.36–0.45. — [Academia.edu](https://www.academia.edu/81783373/Effectiveness_of_Mastery_Learning_Programs_A_Meta_Analysis); [Slavin 1987](https://Www.Gwern.net/doc/psychology/1987-slavin.pdf); [secondary table](https://www.koji.so/visuals/mastery-learning-effect-sizes-by-source-table)
- Von Hippel (2024, *Education Next*), "Two-Sigma Tutoring: Separating Science Fiction from Science Fact". Of 65 tutoring studies in a 1982 meta-analysis (Cohen, Kulik & Kulik; average ≈ 0.33 SD), none reached 2 SD. Only one small 1972 dissertation with 32 tutored students reported 2 sigma. Bloom's tutored groups were tested and given corrective feedback far more often, which von Hippel estimates explains about half the effect. Bloom's famous figure was hand-drawn and illustrative, not fit to data. — [Education Next](https://www.educationnext.org/two-sigma-tutoring-separating-science-fiction-from-science-fact/); [PDF](https://www.educationnext.org/wp-content/uploads/2024/03/ednext_XIV_2_von_hippel.pdf)
- EEF lists mastery learning at about +5 months (undated secondary document; verify on the live Toolkit). — [ASE/EEF document](https://www.ase.org.uk/sites/default/files/Closing%20the%20Disadvantage%20Gap%20%28EEF%20Toolkit%29%20ASE%20IIS.pdf)

**Deliberate practice**
- Macnamara, Hambrick & Oswald (2014, *Psychological Science*): deliberate practice explained ~26% of performance variance in games, 21% in music, 18% in sports, **4% in education (r ≈ .21)** and under 1% in professions. — [PubMed](https://pubmed.ncbi.nlm.nih.gov/24986855/); [Macnamara et al. 2016](https://hhs.purdue.edu/skill-learning-and-performance-lab/wp-content/uploads/sites/43/2024/08/macnamara-et-al-2016-the-relationship-between-deliberate-practice-and-performance-in-sports-a-meta-analysis.pdf); [Princeton news](https://www.princeton.edu/news/2014/07/03/becoming-expert-takes-more-practice)
- Disputed: critics (Ericsson camp) say the 2014 definition of "deliberate practice" was too broad. A stricter definition excludes many effect sizes. — [Frontiers 2019](https://frontiersin.org/article/10.3389/fpsyg.2019.02396/full); [PMC6824411](https://pmc.ncbi.nlm.nih.gov/articles/PMC6824411)

### Inferences
- Design rule candidates (strongest first):
  1. Make retrieval the default activity, not rereading. Every lesson should open and close with low-stakes recall (quiz, free recall, explain-from-memory), with corrective feedback.
  2. Schedule spaced review automatically. The evidence does not justify complex expanding schedules over uniform spacing (Latimier). Gaps should grow with the desired retention interval (Kim & Webb).
  3. Use worked examples, correct ones first, for novices, then fade to independent problems as competence grows.
  4. Interleave only once learners have the basics, and mainly for confusable problem types (e.g. which formula, which grammar form).
  5. Feedback must carry task or process information ("what is wrong and what to do next"), not grades or person praise. Timing matters less than content.
- Prompting self-explanation is beneficial on its own (Bisra), but adding self-explanation prompts *on top of* worked examples in maths may hurt (Barbieri). Agents should not stack every technique on a single item. Combining "good" techniques can overload novices.
- Use Kraft-style calibration in product claims: a well-run digital intervention moving standardised outcomes by 0.1–0.2 SD is a real success. Lab-style effects of 0.5–0.8 should not be promised.
- Bloom's 2-sigma is not a credible target. Realistic tutoring and mastery effects are ~0.3–0.5 SD, and part of Bloom's effect was frequent testing plus correctives, which software can deliver cheaply.

### Gaps
- Exact confidence intervals for Yang et al. (2021) and the primary 0.52 figure for mastery learning were not verified.
- Ginns (2005, 2006) effect sizes for modality and split attention were not retrieved.
- Gamification motivational and behavioural effect sizes are in Section 4. Chan et al. (2018) pretesting meta-analysis figures were not retrieved.
- No 2023–2026 updated meta-analysis of spacing in classrooms (as opposed to the lab) was found in this pass.

---

## 2. Cognitive load theory and explicit instruction vs inquiry / discovery / productive failure

### Takeaway
For novices learning new, complex (high element-interactivity) material, fully guided explicit instruction with worked examples and modelling beats minimally guided discovery. The main explicit-versus-discovery meta-analyses give unassisted discovery about −0.38 and guided or enhanced discovery about +0.30. The guidance advantage shrinks or reverses as expertise grows (expertise reversal). A specific, well-structured "problem-solving first, then explicit instruction" sequence (productive failure) shows a moderate advantage (g ≈ 0.36) on conceptual understanding and transfer for older students, but not for grades 2–5.

### Cited Findings
- Kirschner, Sweller & Clark (2006, *Educational Psychologist* 41(2)), "Why Minimal Guidance During Instruction Does Not Work". They argue minimally guided approaches ignore working-memory limits and that novices need direct guidance. — [DOI 10.1207/s15326985ep4102_1](https://www.tandfonline.com/doi/abs/10.1207/s15326985ep4102_1) (from training knowledge; core claim echoed in AERO below)
- Alfieri et al. (2011, *J. Educ. Psych.* 103(1)), two meta-analyses, 164 studies:
  - **Unassisted discovery vs explicit instruction: d = −0.38 in favour of explicit instruction** (580 comparisons; reported in some sources as +0.30 with the opposite sign convention, verify).
  - **Enhanced or guided discovery (feedback, worked examples, scaffolding, elicited explanations) vs other instruction: d = 0.30**, 95% CI [.23, .36]. — [UU PDF](https://www.fisme.science.uu.nl/publicaties/literatuur/2011_alfieri_discovery_learning.pdf); [Texas LD Center](https://texasldcenter.org/?p=364)
  - A secondary analysis reports maths has the smallest negative effect for unassisted discovery (−0.16) and a guided-discovery effect of 0.29 (treat with caution). — [Substack analysis](https://mathematicalmusings.substack.com/p/yes-actually)
- Sinha & Kapur (2021, *RER*), 53 studies, 166 comparisons of problem-solving-then-instruction (PS-I) vs instruction-then-problem-solving (I-PS):
  - Overall **g = 0.36** [0.20, 0.51] for PS-I.
  - g = 0.37–0.58 when designs follow productive-failure principles closely.
  - Bias-adjusted estimate g = 0.87. The adjustment goes upward, which is unusual; report it alongside the raw figure, not alone.
  - **Effects reversed (favouring I-PS) for younger learners (grades 2–5) and for domain-general skills.** — [x-mol abstract](https://www.x-mol.com/paper/1406031499744456704); [OUCI record](https://ouci.dntb.gov.ua/works/4KnMgZq7)
- Kapur group comparative meta-analysis: PS-I vs designs without preparatory problem solving was a non-significant g = 0.22, with bias-corrected values of 0.55–0.64 against some comparisons. — [ETH Research Collection](https://www.research-collection.ethz.ch/entities/publication/087241d3-ca0e-469e-a7f3-df9c122e2585)
- Expertise reversal:
  - Instructional assistance raises learning gains for novices but lowers them for experts. Kalyuga, Ayres, Chandler & Sweller (2003) named the effect, and Kalyuga (2007) reviewed it. — [Kalyuga 2007 PDF](https://www.uky.edu/~gmswan3/EDC608/Kalyuga2007_Article_ExpertiseReversalEffectAndItsI.pdf); [Kalyuga, Rikers & Paas 2012](https://link.springer.com/doi/10.1007/s10648-012-9195-x)
  - A recent meta-analysis (Tetzlaff, Simonsmeier, Peters & Brod; ~5,924 participants) finds the effect is **asymmetric**: giving novices assistance helps more than withholding it from experts. — [d-nb.info PDF](https://d-nb.info/1398457086/34)
  - Replications often show only a partial reversal (a significant interaction without significant simple effects). — [d-nb.info PDF](https://d-nb.info/1398457086/34)
- Redundancy and split attention: see Section 1 (Mayer medians; Ginns 2006 and Schroeder & Cenkci 2018 confirm split-attention robustness).
- AERO (Australia):
  - Explicit instruction is defined as "a structured teaching approach where skills and concepts are clearly explained, modelled and practised", often "I do, we do, you do". It is described as "active and responsive", not rigid, with questioning, discussion and frequent checks for understanding.
  - AERO's *How students learn best* says explicit teaching is the most effective way to build independent learners, grounded in working-memory limits. — [AERO explicit instruction topic](https://www.edresearch.edu.au/topics/explicit-instruction); [How students learn best PDF](https://www.edresearch.edu.au/sites/default/files/2023-11/how-students-learn-best-aa_0.pdf); [Teach explicitly practice guide](https://www.edresearch.edu.au/guides-resources/practice-guides/teach-explicitly)
  - AERO's "Teaching for How Students Learn" model places explicit instruction in the instruction phase to manage cognitive load. Listed techniques: clear explanation, linking to learning objectives and success criteria, thinking aloud, modelling with worked examples, and moving between guided and independent practice. — [AERO video resource](https://www.edresearch.edu.au/guides-resources/videos/teaching-how-students-learn-teach-explicitly); [AERO explicit instruction PDF (2026)](https://www.edresearch.edu.au/sites/default/files/2026-06/explicit-instruction-aag-aa.pdf)

### Inferences
- Default lesson architecture for novices: explicit explanation → worked example(s) / modelling → guided practice with feedback → independent practice → spaced retrieval.
- Permit a short, bounded "try first" problem *before* explicit instruction only for older learners (secondary, tertiary, adult) and conceptual or transfer goals. It must always be followed by explicit consolidation that compares student attempts with the canonical solution. Avoid this for early primary learners.
- Adaptive fading is the practical reconciliation of CLT and expertise reversal. Measure prior knowledge (pretest or diagnostic), give full guidance to novices, and withdraw scaffolds as performance stabilises. Under-supporting novices costs more than over-supporting experts (asymmetric reversal).
- Screen design: integrate labels into diagrams (no split attention), cut decorative or seductive content (coherence), and don't duplicate narration with identical on-screen text (redundancy).

### Gaps
- No pooled effect size for the recent expertise-reversal meta-analysis was retrieved.
- Few comparisons of explicit instruction vs productive failure on delayed standardised outcomes at school scale were found.

---

## 3. Tutoring: what effective tutoring does; ITS evidence; step-level vs answer-level feedback; hints

### Takeaway
Human tutoring produces about 0.3–0.4 SD in rigorous RCTs, not 2 SD. Effects are larger when tutoring happens at least 3 times a week, during school, delivered by teachers or paraprofessionals. VanLehn's review found step-based tutoring systems (feedback and hints on each solution step) nearly match human tutoring (0.76 vs 0.79). Answer-only systems are far weaker (~0.31), which suggests an "interaction plateau" beyond step-level granularity. Hints help, but learners frequently abuse bottom-out hints ("gaming"), and gaming is associated with poorer learning.

### Cited Findings
- VanLehn (2011, *Educational Psychologist*): human tutoring d ≈ 0.79, step-based ITS ≈ 0.76, answer-based systems ≈ 0.31 vs no tutoring. Human, substep-based and step-based tutoring were statistically equivalent, so finer granularity did not reliably add benefit (the interaction plateau). — [ERIC EJ946764](https://eric.ed.gov/?id=EJ946764); [Penn ITS course summary](https://learninganalytics.upenn.edu/ryanbaker/ITS2020/topical-wk-1/its-8.html); [VanLehn slides](https://quality.mit.edu/files/2012/01/Quality-Symposium-Kurt-VanLehn.pdf)
- Nickow, Oreopoulos & Quan (tutoring meta-analysis of PreK–12 RCTs):
  - The 2020 NBER working paper gave pooled ES = 0.37 SD. — [NBER w27476](https://www.nber.org/papers/w27476)
  - The **2024 peer-reviewed AERJ version (89 RCTs) gives 0.288 SD**: literacy 0.290, maths 0.268. Effects were larger for teacher and paraprofessional tutors than for volunteers or parents, for programmes running at least 3 days a week, and for in-school tutoring. — [AERJ 2024](https://journals.sagepub.com/doi/10.3102/00028312231208687); [Stanford NSSA](https://nssa.stanford.edu/studies/promise-tutoring-prek-12-learning-systematic-review-and-metaanalysis-experimental-evidence); [J-PAL case study](https://www.povertyactionlab.org/case-study/tutoring-accelerate-learning)
- Cohen, Kulik & Kulik (1982): average tutoring effect about 0.33 SD; none of 96 studies reached 2 SD. — [von Hippel, Education Next](https://www.educationnext.org/two-sigma-tutoring-separating-science-fiction-from-science-fact/)
- ITS meta-analyses:
  - Kulik & Fletcher (2016, *RER*), 50 controlled evaluations: **median effect 0.66 SD** over conventional classes. Effects were smaller in studies that failed inclusion criteria, and results depend on the control condition and implementation quality. — [SAGE abstract](https://journals.sagepub.com/doi/abs/10.3102/0034654315581420); [IDA report](https://www.ida.org/research-and-publications/publications/all/e/ef/effectiveness-of-intelligent-tutoring-systems-a-meta-analytic-review)
  - Ma, Adesope, Nesbit & Liu (2014): **mean g = 0.41** vs groups receiving other instruction, g = 1.23 vs no instruction. — [Ma et al. PDF](https://www.cs.uky.edu/~sgware/reading/papers/ma2014intelligent.pdf)
  - These figures differ in metric (median vs mean) and inclusion rules, so they are not directly comparable. — [arXiv 2511.04997 (2025 K-12 ITS meta-analysis)](https://arxiv.org/pdf/2511.04997)
- Hints, help abuse and gaming:
  - In a Geometry Cognitive Tutor unit, Aleven et al. (2006) found hint abuse on 36% of actions, or 14% if rapid repeated requests are counted as one. — [LearnLab wiki](https://learnlab.org/research/wiki/index.php/Help_abuse)
  - "Gaming the system" (rapidly clicking through hints to the bottom-out answer, or systematic guessing) is repeatedly associated with poorer learning. — [Baker retrospective](https://learninganalytics.upenn.edu/ryanbaker/PSCS-gaming-v6.pdf); [Baker et al. 2004](https://www.cs.cmu.edu/~rsbaker/BCK2004MLFinal.pdf)
  - Not every bottom-out hint use is harmful: when students study the answer, bottom-out hints can act as worked examples. — [Shih, Koedinger & Scheines 2008](https://www.cmu.edu/dietrich/philosophy/docs/scheines/Shih_Koedinger_Scheines_2008_EDM.pdf)
  - A small algebra study (N = 50) found no effect of high-level vs bottom-out hint type on learning. — [CogSci paper](https://journalpub.escholarship.org/cognitivesciencesociety/article/28865/galley/18736/download)
  - LAK 2026 (An, Mehrvarz, Stamper & McLaren), "Revisiting the hint button": unproductive hint use is consistently negatively associated with learning outcomes (abstract only). — [CMU PDF](https://www.cs.cmu.edu/afs/cs.cmu.edu/Web/People/bmclaren/pubs/AnEtAl-RevisitingTheHintButton-LAK2026.pdf)

### Inferences
- Practice systems should give feedback at step level (check each intermediate step or sub-answer), not only on the final answer. This is the single biggest design lever in the ITS literature (0.76 vs 0.31).
- Hint ladders should go from a general pointer (goal or principle) to a specific pointer (which step or concept) to a bottom-out worked step. Add friction against gaming: a minimum time or attempt before the next hint, and a requirement to try the next similar step independently after a bottom-out hint. Track hint-abuse patterns as a learning-risk signal.
- Tutoring-like delivery should mimic what the tutoring meta-analyses reward: frequent (≥3×/week), short, scheduled sessions aligned to curriculum, not optional ad-hoc help.
- Bloom's two key ingredients that survive scrutiny, frequent formative testing and corrective feedback with re-teaching to mastery, are cheap to implement in software.

### Gaps
- Primary-source effect sizes for specific hint-ladder designs (number of levels, timing) were not found in this pass.
- No pooled "high-dosage" tutoring effect was verified separately from the overall 0.288.

---

## 4. Motivation and metacognition: growth mindset, self-regulated learning, desirable difficulties, gamification

### Takeaway
Growth-mindset interventions have, at best, very small average effects on achievement. Sisk et al. (2018) found weak overall effects, and Macnamara & Burgoyne (2023) found effects disappear after bias correction (PET d = 0.01). Effects may be concentrated in at-risk students and supportive school contexts (Yeager 2019: ~0.1 GPA point). Teaching self-regulation and metacognitive strategies has much stronger evidence (EEF +7 to +8 months; meta-analytic effects ~0.5–0.7, larger when researcher-delivered). Desirable difficulties explain why effective practice *feels* worse to learners. Gamification shows small-to-moderate cognitive effects (g = 0.49) with no publication-bias check and less stable motivational and behavioural effects.

### Cited Findings
- **Growth mindset**
  - Sisk et al. (2018, *Psych Science*): two meta-analyses. The intervention meta-analysis (43 studies, N = 57,155) found weak overall effects on achievement. The commonly quoted d ≈ 0.08 was not verified in this pass. — [PubMed 29505339](https://pubmed.ncbi.nlm.nih.gov/29505339/); [author PDF](https://englelab.gatech.edu/articles/2018/Sisk,%20Burgoyne%20et%20al.%20(2018)%20-%20Mindset%20and%20Academic%20Achievement.pdf)
  - Macnamara & Burgoyne (2023, *Psych Bull* 149): apparent benefits "may be due to inadequate study designs, flawed reporting, and bias". **After publication-bias correction, PET gave a non-significant d = 0.01.** — [PMC10495100](https://pmc.ncbi.nlm.nih.gov/articles/PMC10495100/); [APA supplement](https://supp.apa.org/psycarticles/supplemental/bul0000352/BUL-2020-0328_Supplemental_Materials.pdf); [Georgia Tech news](https://news.gatech.edu/news/2022/11/07/researchers-find-education-intervention-doesnt-live-promise)
  - Burnette et al. (2023, same journal issue) used heterogeneity-focused methods and reached a more positive conclusion. A commentary reanalysing the Macnamara & Burgoyne data with those methods found significant heterogeneity and larger effects for at-risk students. **The two teams disagree; there is no consensus.** — [PMC10495100](https://pmc.ncbi.nlm.nih.gov/articles/PMC10495100/)
  - Yeager et al. (2019, *Nature* 573): national US RCT of a short online intervention. Grades improved among lower-achieving students and enrolment in advanced maths rose. EdWeek reports ~0.10 GPA points. Effects were stronger in schools whose peer norms support growth mindsets. Macnamara called moving GPA 2.0 to 2.1 "not really changing a whole lot". — [PubMed 31391586](https://pubmed.ncbi.nlm.nih.gov/31391586/); [PMC6786290](https://pmc.ncbi.nlm.nih.gov/articles/PMC6786290); [EdWeek](https://www.edweek.org/leadership/national-study-bolsters-case-for-teaching-growth-mindset/2019/08)
- **Self-regulated learning (SRL) and metacognition**
  - Dignath & Büttner (2008, *Metacognition and Learning*), 49 primary and 35 secondary studies, 357 effect sizes: SRL training works at both levels. Effects were larger when researchers rather than regular teachers delivered it, and larger in maths than in reading or writing. An average ES ≈ 0.69 appears in an abstract listing (verify). — [DOI 10.1007/s11409-008-9029-x](https://doi.org/10.1007/s11409-008-9029-x); [scite author listing](https://scite.ai/authors/charlotte-dignath-ejO590)
  - Donker et al. (2014, *Educational Research Review*), 58 studies, 180 ESs: strategy instruction effects of writing g = 1.25, science 0.73, maths 0.66, reading comprehension 0.36 (via secondary source). — [Springer 2023 review citing it](https://link.springer.com/article/10.1007/s10648-023-09718-4)
  - EEF Toolkit, metacognition and self-regulation: the live strand page says +8 months. A May 2025 press release reported a rise from +7 to +8, while an undated blog says it fell from +8 to +7. **Check the live page before citing.** — [EEF strand page](https://educationendowmentfoundation.org.uk/education-evidence/teaching-learning-toolkit/metacognition-and-self-regulation); [EEF update news](https://educationendowmentfoundation.org.uk/news/updates-ten-strands-toolkit); [EEF blog](https://educationendowmentfoundation.org.uk/news/latest-updates-to-the-toolkit/)
  - The IES 2007 guide recommends teaching students to judge their own learning and allocate study time accordingly. — [IES PDF](https://ies.ed.gov/ncee/WWC/Docs/PracticeGuide/20072004.pdf)
- **Desirable difficulties**
  - Bjork distinguishes performance during training (an unreliable indicator) from durable learning (retention and transfer). Desirable difficulties such as spacing, interleaving and testing slow apparent progress but improve long-term retention. "Desirable" is a qualifier: many difficulties are simply harmful. — [R. Bjork, in press](https://bjorklab.psych.ucla.edu/wp-content/uploads/sites/13/2016/07/RBjork_inpress.pdf); [Bjork & Bjork, UNH PDF](https://www.unh.edu/teaching-learning-resource-hub/sites/default/files/media/2023-06/itow-introducing-desirable-difficulties-into-practice-and-instruction-bjork-and-bjork.pdf)
  - Learners mistake fluency for mastery and may prefer poorer learning conditions. Judgements of learning don't reliably track the benefit of difficulty. — [Bjork & Bjork 2011](https://bjorklab.psych.ucla.edu/wp-content/uploads/sites/13/2016/04/EBjork_RBjork_2011.pdf); [Bjork 1999](https://bjorklab.psych.ucla.edu/wp-content/uploads/sites/13/2016/07/Bjork_1999.pdf); [Sungkhasettee et al. 2011](https://link.springer.com/content/pdf/10.3758/s13423-011-0114-9.pdf)
- **Gamification**
  - Sailer & Homner (2020, *Ed Psych Review* 32): cognitive outcomes g = 0.49 [0.30, 0.69], stable in high-rigour studies. Motivational and behavioural effects were less stable. For behavioural outcomes, game fiction and social interaction (combining competition with collaboration) were significant moderators. **No publication-bias evaluation was done.** Exact motivational and behavioural g values were not verified in this pass; recalled values are ~0.36 and ~0.25. — [Springer](https://link.springer.com/article/10.1007/s10648-019-09498-w); [Augsburg OA PDF](https://opus.bibliothek.uni-augsburg.de/opus4/files/109056/109056.pdf)

### Inferences
- Don't build standalone "growth mindset" lessons as a key feature. They are cheap but expected achievement gains are near zero to very small. Instead, embed process-focused feedback ("this strategy worked or didn't; try X") and normalise errors as part of practice. This aligns with Hattie & Timperley's task/process levels and avoids self-level praise.
- Make metacognition explicit and practical. Have learners predict their score before a quiz and compare it afterwards (calibration), plan study, choose strategies, and reflect. Teach *why* retrieval and spacing work, because learners' intuitions favour rereading and massing.
- Agents must evaluate learning with delayed, unaided tests, not in-session accuracy. In-session accuracy rewards massed, easy practice and misleads both learners and the product team (Bjork).
- Gamification: use it for engagement scaffolding, but tie points and badges to *learning behaviours* (retrieval attempts, spaced returns, mastery), not raw time or clicks. Expect publication-inflated effects, and prefer collaboration plus light narrative over leaderboard-only competition.

### Gaps
- Verified motivational and behavioural effect sizes for Sailer & Homner were not retrieved; nor were newer (2023–2026) gamification meta-analyses with bias correction.
- EEF metacognition figure conflict (+7 vs +8) is unresolved without the live page.
- Burnette et al. (2023) exact pooled estimates were not retrieved.

---

## 5. Popular ideas that lack support (learning styles, learning pyramid, etc.)

### Takeaway
Matching instruction to "learning styles" (meshing) has no adequate evidence. The "learning pyramid" retention percentages trace to no credible study. Bloom's 2-sigma is a real paper with a heavily overstated result. Highlighting and rereading are low-utility study methods. Standalone growth-mindset lessons and "experts just need deliberate practice" are weaker than popularly claimed.

### Cited Findings
- **Learning styles:** Pashler, McDaniel, Rohrer & Bjork (2008, *PSPI* 9(3)) state the test the meshing hypothesis requires: random assignment by style with a crossover interaction. They found virtually no evidence of that interaction and "no adequate evidence base" for using learning-styles assessments in practice. Many style models were never properly tested. — [PubMed 26162104](https://pubmed.ncbi.nlm.nih.gov/26162104/); [USF repository](https://digitalcommons.usf.edu/psy_facpub/1765/); [WashU profile](https://profiles.wustl.edu/en/publications/learning-styles-concepts-and-evidence/)
- Willingham (2018, *American Educator*): later research largely confirmed the 2008 conclusion. — [AFT PDF](https://www.aft.org/sites/default/files/ae_summer2018_willingham.pdf)
- **Learning pyramid / "Dale's cone" percentages:** NTL holds no research data for the pyramid. Dale never attached retention percentages to his Cone of Experience. Lalley & Miller (2007) and Letrud (2012) found no credible source. Masters (2013) says it should not be referenced, yet citations in medical education were rising as of 2019. — [Wikipedia: Learning pyramid](https://en.wikipedia.org/wiki/Learning_pyramid); [Masters 2013, PubMed](https://pubmed.ncbi.nlm.nih.gov/23758180/); [Med Educ 2020, PubMed](https://pubmed.ncbi.nlm.nih.gov/31576610/); [Letrud & Hernes 2018](https://core.ac.uk/download/479081282.pdf)
- **Bloom's 2 sigma:** see Section 1 (von Hippel 2024).
- **Low-utility techniques (rereading, highlighting, summarisation, keyword mnemonic, imagery for text):** see Section 1 (Dunlosky 2013).
- **Unassisted discovery learning** underperforms explicit instruction (d = −0.38, Alfieri 2011; Section 2).
- **Systematic phonics debate (a caution, not a myth):** NRP (2000) systematic phonics d = 0.44. Camilli's reanalysis gave d = 0.24 with studies weighted equally. Bowers (2020) argues the evidence doesn't show systematic phonics beating common alternatives. Mainstream syntheses still back it (see Section 6). — [Bowers 2020, Ed Psych Review](https://link.springer.com/article/10.1007/s10648-019-09515-y); [Oxford ORA](https://ora.ox.ac.uk/objects/uuid:5687bc9c-59b5-428d-84a4-cf57ae8aa764/files/r6t053j12w)

### Inferences
- Agents should never generate "learning-style" quizzes, VAK-tailored content paths, or pyramid-style retention claims. Instead, choose modality by *content* (diagrams for spatial relations, narration with visuals for animations) and by learner *prior knowledge*.
- Learner preference is not a valid personalisation signal for instructional method. Adapt on measured performance and knowledge state.

### Gaps
- Neuromyths beyond these two (e.g. "left/right brain", "10% of the brain") were not separately researched in this pass.

---

## 6. Variation by learner age/level (K-12, university, adult) and subject (maths, programming, languages, reading)

### Takeaway
Retrieval and spacing generalise across ages and subjects, including classroom K-12 and second-language vocabulary. Much of the self-explanation, multimedia and lab-based evidence comes from undergraduates. Productive failure reverses for young children (grades 2–5). SRL training effects are larger in maths and writing than in reading. Interleaving has its clearest support in maths. Novices of any age need more guidance (expertise reversal). Programming benefits from subgoal-labelled worked examples. Reading should use systematic explicit phonics early, though effect sizes are contested.

### Cited Findings
- **Age/level**
  - Dunlosky et al. rate practice testing and distributed practice as helping learners regardless of age. — [AFT](https://www.aft.org/ae/fall2013/dunlosky)
  - Classroom retrieval practice evidence spans K-12 and higher education (Yang 2021: 222 classroom studies; Agarwal 2021: 57% medium or large). — [Yang PDF](https://gwern.net/docs/spacedrepetition/2021-yang.pdf); [Agarwal et al.](https://link.springer.com/10.1007/s10648-021-09595-9)
  - Self-explanation evidence is mostly from undergraduates (Bisra 2018). — [TUM Clearing House](https://www.clearinghouse.edu.tum.de/wp-content/uploads/2023/09/CHU-KR-25_ENG_Bisra_2018_Selbsterklaerungen.pdf)
  - Productive failure effects reverse for grades 2–5 (Sinha & Kapur 2021). — [x-mol](https://www.x-mol.com/paper/1406031499744456704)
  - SRL training works in both primary and secondary school, and is stronger when researcher-delivered (Dignath & Büttner 2008). — [DOI](https://doi.org/10.1007/s11409-008-9029-x)
  - Tutoring meta-analysis (PreK–12): about 0.29 SD overall, similar for literacy (0.290) and maths (0.268). A secondary source says early-elementary high-dosage tutoring yields 3–4 months of extra learning. — [AERJ 2024](https://journals.sagepub.com/doi/10.3102/00028312231208687); [ASCD](https://www.ascd.org/el/articles/a-closer-look-at-high-dosage-tutoring)
  - Mastery learning was positive in college, high school and upper elementary. — [Kulik et al. 1990](https://www.academia.edu/81783373/Effectiveness_of_Mastery_Learning_Programs_A_Meta_Analysis)
  - Expertise reversal applies to adults and complex skills alike (Kalyuga, Rikers & Paas 2012). — [Springer](https://link.springer.com/doi/10.1007/s10648-012-9195-x)
- **Maths**
  - Worked examples g = 0.48, mostly middle- and high-school algebra and geometry (Barbieri 2023). — [Springer PDF](https://link.springer.com/content/pdf/10.1007/s10648-023-09745-1.pdf)
  - Interleaving in maths g = 0.34 (Brunmair & Richter 2019). — [PubMed](https://pubmed.ncbi.nlm.nih.gov/31556629/)
  - Concreteness fading in maths and science (Fyfe et al. 2014). — [Indiana PCL](https://pc.cogs.indiana.edu/?p=885)
  - The IES practice guide *Assisting Students Struggling with Mathematics: Intervention in the Elementary Grades* (WWC 2021-006) makes six recommendations: (1) systematic instruction, (2) mathematical language, (3) representations and manipulatives, (4) number lines, (5) word-problem instruction, (6) timed activities for fluency. Per-recommendation evidence ratings are in the PDF but were not extracted. — [IES PDF](https://ies.ed.gov/ncee/WWC/Docs/PracticeGuide/WWC2021006-Math-PG.pdf); [IES guide page](https://ies.ed.gov/ncee/WWC/PracticeGuide/26)
  - Strategy instruction in maths g = 0.66 (Donker 2014, via secondary source). — [Springer](https://link.springer.com/article/10.1007/s10648-023-09718-4)
- **Programming**
  - Subgoal-labelled worked examples (Margulieux and colleagues) improved early assessment performance in intro programming. Results were mixed in CS1 when comparing provided vs learner-generated labels. The approach has been tested in Code.org's CS Principles unit. Effect sizes were not retrieved. — [IJ STEM Ed 2020](https://link.springer.com/content/pdf/10.1186/s40594-020-00222-7.pdf); [Morrison, Margulieux & Guzdial 2015 (NSF PAR)](https://par.nsf.gov/servlets/purl/10171487)
- **Languages**
  - Spacing in L2 learning gives medium-to-large benefits, most robust for vocabulary. Longer gaps win on delayed tests (Kim & Webb 2022). — [BL record](https://eld.bl.uk/catalog/100152978253_0x000001)
- **Reading**
  - NRP (2000): systematic phonics mean ES 0.44 (36 studies). Camilli's reanalysis gave 0.24. Later phonics meta-analyses average ~0.55 in Hattie's database. Suggate found effects shrink from d = 0.37 at posttest to 0.22 at follow-up for reading interventions generally. Bowers disputes the superiority of systematic phonics. — [Bowers 2020](https://link.springer.com/article/10.1007/s10648-019-09515-y); [Oxford ORA](https://ora.ox.ac.uk/objects/uuid:5687bc9c-59b5-428d-84a4-cf57ae8aa764/files/r6t053j12w)
  - SRL / strategy instruction for reading comprehension g = 0.36, lower than for writing (1.25) (Donker 2014). — [Springer](https://link.springer.com/article/10.1007/s10648-023-09718-4)

### Inferences
- Age rules for agents:
  - Young learners (roughly K–4): explicit, highly structured, short steps, concrete-to-abstract (fading), frequent retrieval with immediate corrective feedback. No problem-solving-first designs. Metacognitive prompts should be simple and modelled.
  - Secondary and tertiary: add self-explanation, interleaving across problem types, and optional productive-failure openers for conceptual units.
  - Adults: assess prior knowledge first and skip or fade guidance aggressively (expertise reversal). Retrieval and spacing still apply.
- Subject rules:
  - Maths: worked examples → faded examples → interleaved mixed practice. Use number lines and visual representations.
  - Programming: subgoal-labelled worked examples, then partially completed code (e.g. Parsons-style or completion problems; the Parsons evidence was not verified here), then step-level feedback on code.
  - Languages: spaced retrieval flashcards with uniform-to-longer gaps.
  - Early reading: systematic phonics plus comprehension strategy instruction.

### Gaps
- Australian-specific effect sizes by year level were not found.
- Parsons-problem efficacy, and evidence on retrieval practice for very young children (pre-school/K-2), were not verified in this pass.
- Programming-specific meta-analytic effect sizes were not retrieved.

---

## 7. Practical frameworks that synthesise the evidence (Rosenshine, Dunlosky, EEF, IES, Deans for Impact, Learning Scientists, AERO)

### Takeaway
The main practitioner frameworks converge on the same core: explicit instruction in small steps with modelling and worked examples, frequent checks for understanding and high success rates, guided then independent practice, daily, weekly and monthly spaced review via retrieval, information-rich feedback, and explicit teaching of metacognitive strategies. AERO is the Australian reference and aligns strongly with explicit instruction and cognitive load theory.

### Cited Findings
- **Rosenshine (2012), "Principles of Instruction", *American Educator* 36(1)**, ten principles drawn from cognitive science, classroom research on effective teachers, and cognitive supports:
  - daily review
  - new material in small steps with practice after each step
  - ask many questions and check all students' responses
  - provide models
  - guide student practice
  - check for understanding
  - obtain a high success rate
  - scaffold difficult tasks
  - independent practice (monitored)
  - weekly and monthly review
  — [Wikipedia: Barak Rosenshine](https://en.wikipedia.org/wiki/Barak_Rosenshine); [Gates County PDF](https://coserver.gates.k12.nc.us/cms/lib04/NC01000863/Centricity/Domain/7/Ten%20Principles%20of%20Effective%20Instruction.pdf); [Chartered College](https://my.chartered.college/early-career-hub/applying-rosenshine-to-the-secondary-classroom/)
- Critique: Rosenshine called these "some" principles, not a complete system, and his context and evidence base are often poorly understood. — [TES](https://www.tes.com/magazine/article/should-rosenshine-really-be-teachers-definitive-guide)
- **Dunlosky et al. (2013)** utility ratings: see Section 1. — [Duke](https://scholars.duke.edu/publication/954654)
- **EEF Teaching & Learning Toolkit (UK)** expresses impact as months of additional progress over a year:
  - metacognition and self-regulation +7/+8 (conflicting sources)
  - feedback +6 (high security)
  - mastery learning ~+5 (verify)
  - Strands are periodically updated, so always cite the live page. — [EEF metacognition strand](https://educationendowmentfoundation.org.uk/education-evidence/teaching-learning-toolkit/metacognition-and-self-regulation); [EEF update news](https://educationendowmentfoundation.org.uk/news/updates-ten-strands-toolkit)
- **IES/WWC practice guides:** *Organizing Instruction and Study* (2007): spacing, interleaving worked examples with problems, combining graphics with verbal descriptions, concrete-abstract connections, quizzing, deep questions, and metacognitive study allocation. *Struggling with Mathematics* (2021): see Section 6. — [IES 2007 PDF](https://ies.ed.gov/ncee/WWC/Docs/PracticeGuide/20072004.pdf); [IES 2021 PDF](https://ies.ed.gov/ncee/WWC/Docs/PracticeGuide/WWC2021006-Math-PG.pdf)
- **AERO (Australia):** *How students learn best* (cognitive-science basis: working memory, long-term memory, explicit teaching). The *Teach explicitly* practice guide and the "Teaching for How Students Learn" model cover explicit instruction, managing cognitive load, I do / we do / you do, checks for understanding, worked examples and thinking aloud. — [AERO How students learn best](https://edresearch.edu.au/resources/how-students-learn-best); [AERO explicit instruction](https://www.edresearch.edu.au/topics/explicit-instruction); [Teach explicitly](https://www.edresearch.edu.au/guides-resources/practice-guides/teach-explicitly)
- **Deans for Impact, *The Science of Learning* (2015)**, and **The Learning Scientists' six strategies** (spaced practice, retrieval practice, elaboration, interleaving, concrete examples, dual coding) are widely used summaries. — [Deans for Impact](https://deansforimpact.org/resources/the-science-of-learning/); [Learning Scientists downloadable materials](https://www.learningscientists.org/downloadable-materials) (from training knowledge; not fetched in this pass)

### Inferences
- A synthesised "lesson template" that satisfies Rosenshine, AERO, IES and the Dunlosky/Learning Scientists material at once:
  1. Retrieval warm-up on prior content, spaced.
  2. State the goal and success criteria.
  3. Explicit explanation in small chunks with integrated visuals.
  4. Worked example(s), with think-aloud or subgoal labels.
  5. Guided practice with step-level feedback and hints, aiming for roughly 80%+ success before moving on (Rosenshine's "high success rate"; the 80% threshold is commonly cited but not verified here).
  6. Faded or independent practice, interleaved once basic skills are secure.
  7. Exit retrieval check and self-assessment (calibration).
  8. Schedule spaced reviews at increasing delays.
  9. Mastery gating with corrective re-teaching for items below threshold.
- For Australian deployments, cite AERO as the primary local authority, with EEF and IES as corroborating international syntheses.

### Gaps
- Deans for Impact and Learning Scientists content was not fetched in this pass, so their specific claims rely on training knowledge.
- AERO-specific effect-size estimates were not found; AERO publishes practice guidance rather than its own meta-analyses.
- Per-recommendation evidence ratings for the IES guides were not extracted.
- The precise optimal success rate (e.g. 80%) needs a primary source.
