# What makes a good educational resource

A living list, kept by you. Add to it whenever you notice something that works or fails. It feeds two things:

- **PEDAGOGY.md**, the short playbook the agents follow while building.
- **The judge's rubric**, which scores lessons and cites these principles by ID.

The agents don't load this whole file. The pedagogy playbook and the rubric are distilled from it.

## How to add an entry

Copy this block, give it the next ID, and fill in what you can. One line per field is plenty.

```
### P00: Short name
- Principle: what a good resource does
- Why: what you've seen, or the evidence
- Looks like: a concrete example
- Doesn't look like: the failure you're guarding against
- Applies to: all / maths / reading / Year 3–6 / tutors / …
- Source: mine / research (link) / a colleague
```

## My principles

Generalised from your feedback on finished builds (`feedback-log.md`, entries F1, F2…).
How they're kept:

- **General, but no further than the evidence.** Each is written for any topic, not just the
  one it came from, and says how often it has been seen. Seen once: a strong default. Seen in
  two or more projects: a firm rule.
- **Merge, don't pile up.** Feedback that is really the same idea strengthens an existing
  principle instead of adding a new one.
- **Clashes get asked about.** If new feedback goes against a principle, Claude asks whether
  the principle has changed or this case is different, and records the answer.

### P01: Whole first, then the parts
- Principle: before building something up step by step (a formula, a procedure, an argument), show the whole thing. Keep it on screen as the anchor, and at each step highlight the part being filled in.
- Why: both Pearson builds started from nothing and assembled the formula piece by piece; students lose sight of where they're going.
- Looks like: the full formula for r at the top from step 1, greyed out, with each piece lighting up as it's explained.
- Doesn't look like: 20+ screens that each introduce one piece, with the full formula only at the end.
- Applies to: any multi-step formula, method or process
- Seen in: Pearson r, runs 1 and 2 (F1, F3)
- Source: mine

### P02: One colour per idea, everywhere
- Principle: each part of a formula or process keeps one colour wherever it appears: in the formula, on the graph, in the table and in the text.
- Why: the colour does the linking, so students don't have to work out which symbol matches which picture.
- Looks like: x − x̄ is blue in the formula, the blue horizontal distance on the plot, and the blue column in the table.
- Doesn't look like: colour used only for decoration or only on the graph.
- Applies to: any resource that shows the same idea in more than one form
- Seen in: Pearson r, run 1 (F1)
- Source: mine

### P03: Show the working in a table
- Principle: alongside the picture, show the calculation as a table that fills in as the steps go, so students can see all the working at once.
- Why: an organised overview of every value reduces what students must hold in their heads.
- Looks like: columns x, y, x − x̄, y − ȳ, product, filled in step by step, with the totals row last.
- Doesn't look like: each value shown only on the screen where it's computed, then gone.
- Applies to: calculations over a dataset (tentative: "maybe even a table")
- Seen in: Pearson r, run 1 (F1)
- Source: mine

### P04: Low load beats many small steps
- Principle: "go slowly" means keeping what students must hold in mind small, not splitting the topic into ever more screens. Every step connects back to the overview (P01). This covers explore and practice screens too: finishing the lesson doesn't mean students can take everything in at once.
- Why: both builds followed "one idea at a time" with 23 and 30 steps, and the load still felt too high. In run 3 the walkthrough was much better, but its final "your turn" screen showed everything at once.
- Looks like: a handful of stages, each anchored to the whole, with detail available on demand. A "your turn" screen opens with the one thing to change and the one result to watch; the rest is opened when wanted.
- Doesn't look like: a long chain of isolated screens where students must remember earlier ones; or a free-play screen with the plot, formula, working table, presets, panels and shortcuts all showing.
- Applies to: all
- Seen in: Pearson r, runs 1, 2 and 3 (F1, F3, F5)
- Source: mine

### P05: Maths looks like maths
- Principle: formulas are properly typeset (fractions, sigma with limits, bars, subscripts), never approximated with plain text and symbols.
- Why: badly rendered maths looks unfinished and is harder to read.
- Looks like: KaTeX or MathJax bundled into the page so it works offline.
- Doesn't look like: "Σ(x − x̄)(y − ȳ) ÷ (n − 1)" on one line in plain text.
- Applies to: anything with formulas
- Seen in: Pearson r, runs 1 and 2 (F3: "similar to the claude one")
- Source: mine

## From the research (keep, edit or delete)

These came from the learning-science review in `reference/reports/Efficient agent loops and pedagogy.md`. They're starting points, not rules: cut any you disagree with and rewrite the rest in your own words.

### R01: Students retrieve, not just reread
- Principle: build in regular low-stakes quizzing that makes students recall, spaced across days.
- Why: retrieval practice (g ≈ 0.50) and spacing (g ≈ 0.74) have the strongest evidence of any techniques reviewed.
- Applies to: all

### R02: Show, then fade
- Principle: novices see a worked example before solving, with steps removed gradually as they improve.
- Why: worked examples g ≈ 0.48 in maths; the benefit shrinks or reverses for experts.
- Applies to: new content, novices

### R03: Explicit before discovery for beginners
- Principle: teach clearly first ("I do, we do, you do"); save open problem-solving for students with the basics.
- Why: unguided discovery lost to explicit instruction (d ≈ −0.38); AERO recommends explicit teaching.
- Applies to: all, especially younger learners

### R04: Feedback on each step, saying what to fix
- Principle: feedback appears at the step that went wrong and says what to do next, never just "Incorrect".
- Why: step-level tutoring systems came close to human tutors (0.76 vs 0.79); answer-only ones reached about 0.31.
- Applies to: practice, tutors

### R05: Try before help
- Principle: the student attempts first; hints come in steps, and the answer only at the end.
- Why: unrestricted AI help raised practice scores 48% but lowered exam scores 17% (Bastani et al., PNAS 2025).
- Applies to: tutors, practice

### R06: Learning is measured later, without help
- Principle: judge a resource by delayed tests taken without AI, not by scores during practice.
- Why: several AI-tutor trials found practice gains that disappeared on later tests.
- Applies to: evaluation

### R07: No unsupported ideas
- Principle: no learning styles, "learning pyramid" percentages or similar.
- Why: no credible evidence supports them.
- Applies to: all
