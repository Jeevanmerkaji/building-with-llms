# Intermediate 03 — Custom Slash Commands

A heads-up before the content: two separate lookups for this module gave me
conflicting/uncertain answers about whether Claude Code's newer "Skills"
feature has fully replaced the older command-file mechanism described
below. Rather than guess, I taught the long-standing, well-documented
mechanism and had the exercise verify it live.

**Confirmed result:** after creating `.claude/commands/standup.md` and
running `/standup` for real, the system reported it back as an available
**Skill**, not as a separately-tracked slash command. That's a live,
tested confirmation (for this setup) that commands and Skills share the
same underlying mechanism now — supporting the "fully unified" answer over
the "legacy but separate" one. Good example of resolving a docs conflict
with one real test instead of more guessing.

## What a custom slash command is

A markdown file that becomes a reusable prompt template, invoked by typing
`/<its-name>`. Instead of retyping a long instruction every time, you save
it once and invoke it with a few keystrokes — optionally with arguments.

## Where the files live

| Scope | Path | Invoked as |
|---|---|---|
| Project | `.claude/commands/<name>.md` | `/<name>` |
| User (all projects) | `~/.claude/commands/<name>.md` | `/<name>` |

The filename (minus `.md`) becomes the command name. A command in a
subdirectory (e.g. `.claude/commands/git/sync.md`) is generally shown
namespaced in the command list — something worth confirming for yourself
rather than taking on faith.

## Frontmatter (optional, at the top of the file)

```markdown
---
description: Short description shown in the command list
argument-hint: <branch-name>
allowed-tools: Bash(git *)
---
Your prompt template body goes here.
```

- `description` — shown when you list available commands
- `argument-hint` — a hint shown while typing, not enforced
- `allowed-tools` — pre-approve specific tools for just this command

## Arguments inside the body

- `$ARGUMENTS` — everything typed after the command, as one string
- `$1`, `$2`, ... — positional arguments if you want them split up

## Special syntax inside the body

- `` !`shell command` `` — runs the shell command first and substitutes its
  output into the prompt before Claude ever sees the template
- `@path/to/file` — inlines a file's content into the prompt (same idea as
  CLAUDE.md's `@import`, applied inside a command instead)

## Exercise

Go to [`exercise/`](exercise/) and follow `INSTRUCTIONS.md`. You'll write
one real command file and then type the actual `/command` yourself to see
exactly what happens — which also settles the uncertainty above for your
specific Claude Code version.
