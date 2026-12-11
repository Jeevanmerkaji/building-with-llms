# Exercise 02 — Error-driven iteration on a multi-step task

Goal: watch the "run → fail → read error → fix → re-run" loop happen across
a task with more than one moving part, and see a checklist get tracked.

## Task

Ask Claude Code (me) to:

1. Build a small CLI script, `stats.py`, that takes a list of numbers as
   command-line arguments and prints their **count, sum, average, min, and
   max**.
2. Run it against a real set of numbers and confirm the output.
3. Then ask for it to handle an edge case you choose yourself — e.g. "what
   should it do if I pass zero numbers?" or "what if one of the arguments
   isn't a number?" — and have it update the script and prove the new
   behavior works by re-running it with that edge case.

## What to watch for this time

- Does it break the task into steps before writing code?
- When it runs the script, does it actually read the output (not just
  assume success)?
- When you hand it the edge case, does it reason about what *should* happen
  before changing the code, or does it just start editing?

## Done when

- [ ] `stats.py` exists and prints count/sum/average/min/max correctly
- [ ] You picked an edge case and watched it get handled + re-verified
- [ ] You can describe, in one sentence, a moment where the output of one
      step visibly changed what Claude did next

Say "let's do exercise 2" when ready.
