# Exercise 01 — First real task

Goal: feel the difference between "asking a chatbot" and "directing an agent."

## Task

In this `exercise/` folder, ask Claude Code (me) to:

1. Create a tiny script, `greet.py`, that takes a name as a command-line
   argument and prints a greeting.
2. Run it with a test name and show you the output.
3. Then deliberately ask for a change (e.g. "make it shout in uppercase") and
   have it edit the file and re-run it to prove the change worked.

## Why this exercise

It forces you to see the full loop once: **instruction → file created →
command executed → output read back → instruction → file edited → re-run.**
That loop is the entire mental model for everything later in this course
(hooks, subagents, CI/CD pipelines) — they're all just this loop at a larger
scale.

## Done when

- [ ] `greet.py` exists in this folder and runs
- [ ] You watched Claude show you a diff before editing the file the second time
- [ ] You can explain, in one sentence, what made this different from pasting
      the same request into a plain chat window

Say "let's do exercise 1" (or just ask directly) when you're ready and we'll
do it together.
