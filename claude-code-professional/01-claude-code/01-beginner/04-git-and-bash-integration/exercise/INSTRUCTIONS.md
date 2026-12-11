# Exercise 04 — Status, diff, then an explicit commit

Goal: feel the difference between "read-only git commands run freely" and
"a commit happens only when you explicitly ask for it."

This repo (`claude-code-professional`) is a real git repo on branch
`mybranch` — we'll use it directly rather than a throwaway sandbox.

## Task

1. Ask Claude Code (me) to run `git status` and tell you, in plain
   English, what it's showing (untracked files, modified files, etc.) —
   right now that's everything from Modules 1–4.
2. Ask for `git diff` (or `git diff --stat`) on one specific file you're
   curious about, and have it explain the diff back to you.
3. Only when you're ready, explicitly say "commit this" (or similar). Watch
   which files get staged — it should be specific files, not a blanket
   `git add -A`.
4. Ask for `git log -1` afterward to confirm the commit landed, and read
   the commit message together.

## What to watch for

- Did a commit happen *before* you asked for one? (It shouldn't have.)
- Were specific files staged, or everything indiscriminately?
- Does the commit message explain *why*, or just restate the diff?

## Done when

- [ ] You've read `git status` / `git diff` output together
- [ ] A commit was made only after you explicitly asked
- [ ] You can say, in one sentence, why "ask before destructive git
      actions" matters more here than it did for editing a file

Say "let's do exercise 4" when ready.
