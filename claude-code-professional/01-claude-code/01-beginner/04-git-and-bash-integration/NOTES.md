# 04 — Git & Bash Integration

Everything so far used Read/Edit/Write. This module is about the **Bash**
tool — running arbitrary shell commands — and specifically how that applies
to git, since version control is where "running a command" has the highest
stakes (shared history, other people's work).

## Bash, generally

Claude can run any shell command: install packages, run scripts, check
processes, inspect output. You've already seen this (`python3 greet.py ...`,
`pwd`, `grep`). The only thing that changes with git is the *blast radius* —
most Bash commands are harmless to re-run; some git commands are not.

## Git commands, by risk level

**Safe / read-only — run freely:**
- `git status`, `git diff`, `git log`, `git show`, `git branch`

**Normal / reversible — the everyday loop:**
- `git add <files>` (never `git add -A`/`git add .` blindly — specific files,
  so a stray secret or build artifact doesn't get staged)
- `git commit -m "..."` — only when you explicitly ask for a commit, not
  proactively after every edit
- `git log` after, to confirm it landed

**Destructive / hard-to-reverse — require your explicit instruction first:**
- `git reset --hard`, `git checkout -- <file>` / `git restore`, `git clean -f`
- `git push --force`, `git branch -D`
- Amending a commit that's already been pushed

The rule Claude follows: **never run the destructive list without you
asking for it by name.** If something unexpected is in the way (uncommitted
changes, an unfamiliar branch), the move is to stop and show you, not to
clear it out of the way.

## Commit messages

A good commit message explains *why*, not *what* — the diff already shows
what changed. "Fix typo" is fine for a typo; "Add retry logic because the
upstream API flakes under load" is what you want for anything non-obvious.

## Exercise

Go to [`exercise/`](exercise/) and follow `INSTRUCTIONS.md`. You'll make a
real change in this repo, inspect it with git before anything is staged,
then explicitly ask for a commit.
