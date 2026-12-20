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

<!-- Your own entries go here, starting at P01. -->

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
