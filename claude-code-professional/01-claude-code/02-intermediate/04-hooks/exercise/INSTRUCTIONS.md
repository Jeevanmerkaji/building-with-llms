# Exercise — Intermediate 04 — A real PostToolUse hook

Goal: watch a hook fire automatically, without anyone typing a command for
it — the whole point of hooks vs. slash commands.

## Task

1. Ask Claude Code (me) to:
   - create a tiny log script at `.claude/hooks/log-edit.sh` that appends a
     timestamped line to `edit-log.txt` in this exercise folder (something
     like `date + tool name >> edit-log.txt`)
   - make it executable
   - add a `PostToolUse` hook in `.claude/settings.json` matching `Edit|Write`
     that runs it
2. Ask me to create or edit some unrelated file anywhere in the repo.
3. Check `edit-log.txt` in this folder — a line should have appeared **even
   though you never asked for logging in that specific request.** That's
   the hook firing on its own.
4. Do it once more with a different file and confirm a second line appears.

## What to watch for

- Did the log line appear without you mentioning logging at all in step 2?
- Does the matcher correctly scope it to Edit/Write only (try a Bash-only
  action and confirm it does NOT add a log line, if you want to test the
  matcher's boundary)?

## Done when

- [ ] `.claude/hooks/log-edit.sh` and the `PostToolUse` hook config exist
- [ ] You triggered an edit without mentioning logging, and a log line
      appeared anyway
- [ ] You can say, in one sentence, a real use case where you'd want this
      kind of "runs no matter what, every time" behavior instead of a
      slash command you have to remember to invoke

Say "let's do the hooks exercise" when ready.
