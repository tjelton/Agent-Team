# After a run: retro

Run this from the Agent-Team folder after each build, not inside the project (the project's
lead never sees this file). Any model can follow it.

1. **Log the feedback.** Copy the user's words from the project's `FEEDBACK.md`, and
   anything else they said about the result, into `principles/feedback-log.md` as a new
   entry (F-number, date, project and run, what they were looking at). Word for word.
2. **Generalise.** For each point, ask what it says about *any* resource, not just this one.
   - Matches an existing principle: add the entry to its "Seen in". It becomes firm
     once it has held on two or more topics (several runs on one topic count once).
   - New idea: add a P-entry to `principles/good-educational-resources.md` (seen once).
   - Too vague to act on yet: say so in the log entry and watch for it next run.
   - Goes against a principle: ask the user whether the principle changed or this case is
     different, and record the answer.
   - About how the agent worked (stops, reviews, tools): change `agent/AGENTS.md` or the
     scripts instead.
3. **Update the playbook.** Rewrite `agent/playbooks/pedagogy.md` from the principles:
   short, one rule each, marked firm or default.
4. **Score the owner's-eye helper.** Compare `qa/owners-eye-slice.md` and
   `qa/owners-eye-final.md` with what the user really said: what it caught, what it missed,
   and marks that matched nothing. Put the counts in the run's retro. If it keeps missing one
   kind of fault, change `agent/helpers/owners-eye.md`.
5. **Read the transcripts** for what the user didn't see: where the lead misread the brief,
   skipped a check, claimed "done" early or needed rescuing. Take the model, effort and
   agent version from `RUN-INFO.md`. Fix causes in `agent/`.
6. **Tell the user** what changed, in a few lines, so they can correct it.
