# 02 — Core Workflow

Module 1 showed you the loop once, on a trivial script. This module is about
what that loop looks like on anything with more than one step — which is
most real work.

## The loop, more precisely

```
instruction → Claude plans steps → calls tools (Read/Edit/Bash/...) in sequence
            → reads each result → adjusts the next step based on what it saw
            → reports back to you
```

The important part: **each tool call's output feeds the next decision.**
If a command errors, Claude reads that error and reacts — it doesn't just
blindly run a fixed script of actions. This is what separates "agentic" from
"a macro."

## Things that show up once tasks have multiple steps

- **Todo/task tracking** — for anything non-trivial, Claude will often break
  the work into an explicit checklist and work through it one item at a time,
  marking items done as it goes. You'll see this surface for multi-file or
  multi-stage tasks.
- **Error-driven iteration** — run code → it fails → read the traceback →
  fix → re-run. This is the single most common sub-loop you'll see, and it's
  worth deliberately practicing because it's exactly how real debugging
  sessions with Claude Code go.
- **Verification before claiming done** — a well-run task ends with evidence
  (test output, a successful run, a diff reviewed) not just a claim of
  "done." If you ever see a task marked complete without that, push back and
  ask for the actual command output.
- **Reading, not just writing** — before editing a file, Claude reads it
  first (the tools even require this). That's not bureaucracy — it's what
  lets edits be precise diffs against real content, not guesses.

## What you should be doing as the human in this loop

- Give outcomes, not procedures: "make this script handle a missing
  argument gracefully" rather than listing every line to change yourself.
- Watch the intermediate output (command results, diffs) — that's where you
  catch a wrong turn early, before it compounds across several steps.
- Interrupt and redirect when the direction is wrong. You don't have to let
  a multi-step task run to the end if step 2 already looks off.

## Exercise

Go to [`exercise/`](exercise/) and follow `INSTRUCTIONS.md`. This one has a
deliberate bug — you'll watch the error-driven iteration loop happen for
real, not just read about it.
