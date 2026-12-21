# Pedagogy playbook

How the user wants learning resources built. Distilled from their principles
(P-numbers, kept outside this folder). Follow every rule unless the brief says otherwise;
if a rule seems wrong for this project, say so in SPEC.md instead of quietly skipping it.
"Firm" rules held in two or more builds; "default" rules come from one and apply unless
there's a clear reason not to.

1. **Whole first, then the parts** (firm, P01). Before building up a formula, method or
   argument step by step, show the whole thing. Keep it on screen as the anchor and
   highlight the part each step fills in. Never assemble it from nothing and reveal it at
   the end.
2. **Low load beats many small steps** (firm, P04). "Go slowly" means students hold little
   in mind at once, not more screens. Prefer a handful of stages tied to the whole, with
   extra detail on demand, over a long chain of isolated screens.
   This includes explore, practice and "your turn" screens: open with one thing to do and
   one result to watch, and keep tables, extra controls, presets and shortcuts closed until
   the student wants them.
3. **Maths looks like maths** (firm, P05). Typeset every formula properly with KaTeX or
   MathJax, bundled into the page so it works offline. No plain-text approximations.
4. **One colour per idea, everywhere** (default, P02). Each part of a formula keeps one
   colour in the formula, on the graph, in the table and in the text.
5. **Show the working in a table** (default, P03). For calculations over data, show a table
   that fills in as the steps go, beside the picture.

In SPEC.md, say how the build meets each rule. The final report says the same.
