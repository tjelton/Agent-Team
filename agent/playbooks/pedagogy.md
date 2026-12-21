# Pedagogy playbook

How the user wants learning resources built. Distilled from their principles
(P-numbers, kept outside this folder). Follow every rule unless the brief says otherwise;
if a rule seems wrong for this project, say so in SPEC.md instead of quietly skipping it.
"Firm" rules have held on two or more topics; "default" rules come from one topic so far and
apply unless there's a clear reason not to. All of these come from one topic (Pearson's r), so
none is firm yet.

1. **Whole first, then the parts** (default, P01). Before building up a formula, method or
   argument step by step, show the whole thing. Keep it on screen as the anchor and
   highlight the part each step fills in. Never assemble it from nothing and reveal it at
   the end.
2. **Low load beats many small steps** (default, P04). "Go slowly" means students hold little
   in mind at once, not more screens. Prefer a handful of stages tied to the whole, with
   extra detail on demand, over a long chain of isolated screens.
   This includes explore, practice and "your turn" screens: open with one thing to do and
   one result to watch, and keep tables, extra controls, presets and shortcuts closed until
   the student wants them.
3. **Maths looks like maths** (default, P05). Typeset every formula properly with KaTeX or
   MathJax, bundled into the page so it works offline. No plain-text approximations.
4. **Show how things connect** (default, P02). When an idea appears in the formula, graph,
   table and text, make it obvious it's the same thing: one colour per idea everywhere, the
   same words, matching positions, highlighted together. In working, show what changed from
   one line to the next.
5. **Show the working in a table** (default, P03). For calculations over data, show a table
   that fills in as the steps go, beside the picture.
6. **Unpack shorthand straight away** (default, P06). Follow any symbol, notation or technical
   term at once with what it means, using the lesson's own numbers.
7. **Don't skip the "obvious" steps** (default, P07). Include every step in the logic, even
   ones students should remember. Rule 2 still holds: show only a little at a time, with
   refreshers closed until the student opens them.
8. **Explain why it works, not just how** (default, P08). Students should be able to say why
   the answer comes out as it does. Never state a key fact without explaining it.
9. **One clear example, then let them play** (default, P09). Carry one small example, chosen to
   make the point, through the whole lesson. Then let students change things and see what
   happens.

In SPEC.md, say how the build meets each rule. The final report says the same.
