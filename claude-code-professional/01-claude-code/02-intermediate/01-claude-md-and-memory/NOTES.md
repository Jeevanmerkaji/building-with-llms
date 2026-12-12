# Intermediate 01 — CLAUDE.md & Memory

You already have a working `CLAUDE.md` at the repo root (Module 1 of
Beginner). This module is about what's actually happening under the hood,
and the extra tools around it.

## The full hierarchy (not just one file)

CLAUDE.md files load from multiple levels, and **all of them are
concatenated together** — none of them override each other:

| Level | Path | Scope |
|---|---|---|
| Managed policy | `/etc/claude-code/CLAUDE.md` (Linux) | Org-wide, set by an admin |
| User | `~/.claude/CLAUDE.md` | Every project you work on |
| Project | `./CLAUDE.md` or `./.claude/CLAUDE.md` | This repo only |
| Local | `./CLAUDE.local.md` | Just you, this repo — **gitignored** |

Parent directories load before child ones. Within the same directory,
`CLAUDE.local.md` is appended after `CLAUDE.md`.

## Nested CLAUDE.md files

You can drop a `CLAUDE.md` inside any subdirectory, not just the root.
Unlike the root file (loaded at startup), a **nested one only loads on
demand** — when Claude actually reads/writes/edits a file inside that
subdirectory. Useful for a monorepo where `backend/CLAUDE.md` and
`frontend/CLAUDE.md` carry different conventions and you don't want both
loaded into every session.

## `CLAUDE.local.md` — your personal layer

Same folder, different purpose: **uncommitted, personal preferences** that
shouldn't be forced on anyone else who clones the repo. Put it in
`.gitignore`. It's loaded only in the worktree where you created it.

## The `@import` syntax

Inside any CLAUDE.md, `@path/to/file` pulls another file's content in:

```
See @docs/api-conventions.md for the full style guide.
```

- Relative paths resolve relative to the file doing the importing, not your
  cwd.
- Imports can chain (a file you import can itself import another), up to
  **4 hops deep**.
- A path in backticks (`` `@README.md` ``) is treated as literal text, not
  an import — useful when you're *talking about* the syntax, like this doc
  just did.
- A path with spaces needs each space escaped: `@Design\ Docs/notes.md`.

## Size guidance

Keep each CLAUDE.md under ~200 lines — it's loaded into every session,
so bloat has a real cost. Files over 4 MiB are skipped entirely. Nested
"on-demand" files get more headroom (tens to hundreds of KB depending on
context window), since they're not loaded for every session.

## The two relevant slash commands

- **`/init`** — generates a starting `CLAUDE.md` for a project (or suggests
  improvements to an existing one) by actually looking at the codebase.
- **`/memory`** — opens an editor for CLAUDE.md / CLAUDE.local.md / your
  auto-memory files directly, without asking Claude to do it for you.
- (`/context all` shows exactly which memory files loaded this session —
  handy for debugging "why isn't it following that rule.")

## Exercise

Go to [`exercise/`](exercise/) and follow `INSTRUCTIONS.md`. You'll add a
nested CLAUDE.md to one module folder and watch it take effect only when
working inside that folder — proving the on-demand loading is real, not
just documentation.
