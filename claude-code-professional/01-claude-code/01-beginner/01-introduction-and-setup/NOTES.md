# 01 — Introduction & Setup

## What Claude Code actually is

Claude Code is an agentic CLI: you talk to it in a terminal (or an IDE/desktop
wrapper around that terminal), and it reads your files, edits them, runs shell
commands, and iterates — all inside tool calls it makes itself, not just
by printing suggestions for you to copy-paste.

The core loop is: **you give an instruction → Claude decides which tools to
call (Read, Edit, Bash, etc.) → it acts → it reports back → you react.**
That's different from a chat-only assistant, which can only talk.

## Key pieces you'll meet immediately

- **Working directory** — Claude Code operates relative to wherever you
  launched it. It's workspace-aware: it can read/edit any file under that
  directory tree (and ones you explicitly point it to).
- **Permission modes** — every tool call that changes something (editing a
  file, running a command) can require your approval. You'll configure this
  properly in the Intermediate module (`settings.json`), but for now just
  know: it asks before doing anything destructive, by default.
- **Session** — a single conversation. Context from earlier in the session
  carries forward until it's summarized or cleared.
- **CLAUDE.md** — a special file Claude automatically reads for project
  context (coding conventions, architecture notes, "don't do X"). Covered in
  Intermediate — but worth knowing it exists from day one.

## Installing it (if you haven't)

```bash
npm install -g @anthropic-ai/claude-code
```

Then from any project directory:

```bash
claude
```

That drops you into the interactive REPL. Typing a message and pressing enter
is the whole interface — there's no separate "run" button; Claude decides
when to call tools based on what you ask.

## The three things to internalize before anything else

1. **You are directing an agent, not a chatbot.** Ask for outcomes
   ("add a test for this function and run it"), not just information.
2. **Everything is reversible until you approve it.** Edits are shown as
   diffs; commands are shown before running (depending on permission mode).
   Read the diff before approving — that's the whole safety model.
3. **Small, concrete asks early.** You'll get a feel for what it does well
   (multi-step file work, running + reading command output, iterating on
   errors) by giving it small real tasks, not abstract questions.

## Exercise

Go to [`exercise/`](exercise/) and follow `INSTRUCTIONS.md`.
