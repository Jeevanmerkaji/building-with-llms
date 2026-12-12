# Intermediate 02 — Settings & Permissions

`CLAUDE.md` tells Claude *what the project is*. `settings.json` controls
*what Claude is allowed to do*. Different job, different file.

## Where settings.json lives (four scopes)

| Scope | Path | Who it affects | Checked into git? |
|---|---|---|---|
| Managed | `managed-settings.json` (org MDM) | Everyone at your org | N/A — admin-controlled |
| User | `~/.claude/settings.json` | You, every project | No — it's in your home dir |
| Project (shared) | `.claude/settings.json` | Everyone on this repo | **Yes** — team defaults |
| Project (local) | `.claude/settings.local.json` | Just you, this repo | No — gitignore it |

Precedence runs top to bottom for most keys (managed wins). For list-type
keys like `permissions.allow`, the lists from different files are **merged**
rather than one replacing the other.

## The `permissions` key

```json
{
  "permissions": {
    "defaultMode": "default",
    "allow": ["Bash(git status)", "Bash(git diff *)", "Read(src/**)"],
    "deny": ["Read(.env)", "Read(.env.*)", "Bash(rm *)"],
    "ask": ["Bash(git push *)"]
  }
}
```

Rule syntax is `Tool` or `Tool(pattern)`:
- `Bash(npm run lint)` — that exact command only
- `Bash(git diff *)` — `git diff` with any arguments
- `Read(.env)` / `Edit(src/**)` — glob-style patterns scoped to a tool

Evaluation order when a rule could match more than one list: **deny first,
then ask, then allow** — a deny always wins over an allow.

## Permission modes

Set as `permissions.defaultMode` in settings, or pass `--permission-mode`
at launch:

- **`default`** — prompts before most actions (what we've been using)
- **`acceptEdits`** — auto-approves file edits specifically
- **`plan`** — Claude can investigate/plan but not act, until you approve
- **`bypassPermissions`** — nearly everything auto-approved; **only use this
  inside a disposable container/VM**, never on a machine with real data

Switch modes mid-session with **Shift+Tab** (terminal) — handy when you want
to let a known-safe stretch of work (e.g. a batch of file edits) run without
stopping to approve each one, then switch back.

## Other keys worth knowing at this level

- `"model"` — pin a default model for this scope
- `"env"` — environment variables injected into every session here
- `"hooks"` — references hook definitions (its own module, next up)

## The `/permissions` command

Opens an interactive view of your current allow/deny/ask rules and recent
denials — faster than hand-editing JSON for quick changes.

## Exercise

Go to [`exercise/`](exercise/) and follow `INSTRUCTIONS.md`. You'll write a
project-scoped `.claude/settings.json` with a real allow/deny rule and watch
it actually change what gets auto-approved vs. prompted.
