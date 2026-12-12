# Intermediate 04 — Hooks

Slash commands are something *you* trigger by typing. Hooks are the
opposite: shell commands Claude Code triggers **automatically** at specific
points in the agent loop, whether you ask or not. This is how you enforce
something every single time, with no chance of forgetting to ask for it.

## Where they live

Inside `settings.json` (any scope — user, project, or project-local) under
a `"hooks"` key, structured as: **event name → list of matchers → list of
hook commands to run.**

## The core events (well-established, stable)

- **`PreToolUse`** — fires before a tool call runs; can block it
- **`PostToolUse`** — fires right after a tool call completes
- **`UserPromptSubmit`** — fires when you submit a message, before Claude
  processes it
- **`Stop`** — fires when Claude finishes responding
- **`SessionStart`** / **`SessionEnd`** — fire at the start/end of a session
- **`Notification`** — fires when Claude Code shows you a notification
- **`PreCompact`** — fires before context gets compacted

A lookup for this module also surfaced a much longer list (per-subagent
events, file-change events, worktree events, model-switch events, etc.).
I'm not confident that full list is accurate for every version rather than
partly speculative — treat it as "worth checking in your own setup," not
as something to memorize here.

## Matcher syntax

Scope a hook to specific tools:
- `"*"` or omitted — matches everything
- `"Bash"` — exact tool name
- `"Edit|Write"` — pipe-separated list
- Anything else is treated as a regex (e.g. `"mcp__.*"` for all MCP tools)

## What a hook receives and how it responds

- **Input**: JSON on stdin — includes `session_id`, `cwd`, `hook_event_name`,
  and for tool events, `tool_name` + `tool_input`.
- **Output**: plain exit code 0 = allow / continue; **exit code 2 blocks the
  action** and its stderr is shown back to Claude as the reason. A hook can
  also print structured JSON (e.g. `{"decision": "deny", "reason": "..."}`)
  for finer control than a bare exit code.

## Minimal example — block a dangerous command at the hook level

This is the same idea as the `deny` rule in settings.json from Module 2,
but enforced via a script instead of a static pattern — useful when the
check needs actual logic, not just a glob match.

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          { "type": "command", "command": ".claude/hooks/block-dangerous.sh" }
        ]
      }
    ]
  }
}
```

## Env vars available to hook scripts

`CLAUDE_PROJECT_DIR` is the one worth knowing now — lets a hook script
reference the project root reliably regardless of current working
directory.

## Confirmed finding (tested in this environment)

We wired up a real `PostToolUse` hook (`.claude/hooks/log-edit.sh` +
settings.json config) and edited a file without mentioning logging. No log
line appeared. Running the script manually with a fake payload worked
fine, proving the script itself was correct — so the gap is specifically
**this chat host not invoking project-level hooks from `.claude/settings.json`
at all**, the same root cause as the `deny`-rule miss back in Module 2.
Takeaway: hooks and permission rules defined this way are real,
documented Claude Code features — but whether a given *host application*
actually enforces them is a separate question you have to test, not
assume. Verify in an actual terminal `claude` session if you need this to
be load-bearing.

## Exercise

Go to [`exercise/`](exercise/) and follow `INSTRUCTIONS.md`. You'll write a
real `PostToolUse` hook and watch it fire automatically — no slash command,
no asking, just triggered by the event itself.
