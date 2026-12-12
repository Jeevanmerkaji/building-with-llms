# Exercise — Intermediate 02 — A real permission rule

Goal: write an actual allow/deny rule and watch it change Claude's behavior,
not just read about the syntax.

## Task

1. Ask Claude Code (me) to create `.claude/settings.json` at the repo root
   (if it doesn't exist yet) with:
   - an **allow** rule for a harmless read-only command you use a lot (e.g.
     `Bash(git status)`)
   - a **deny** rule for something you never want run automatically in this
     repo (e.g. `Bash(rm -rf *)`, or `Read` on some file you pick)
2. Ask me to run the allowed command and notice whether you still get
   prompted (you shouldn't, for the new allow rule).
3. Ask me to attempt the denied action and see it get refused outright
   (not just "asked" — denied) before anything runs.
4. Discuss: what's the difference between putting a rule in `allow` vs. just
   approving the prompt every time by hand?

## Done when

- [ ] `.claude/settings.json` exists with at least one allow and one deny rule
- [ ] You watched the allow rule skip a prompt that used to appear
- [ ] You watched the deny rule block an action before it ran
- [ ] You can say, in one sentence, why deny rules exist even though you
      could just say "no" manually every time

Say "let's do the settings exercise" when ready.
