# Exercise — Intermediate 03 — Write and run your own command

Goal: create a real command file, then type the command yourself in your
actual Claude Code client and see what really happens — settling the
docs ambiguity from `NOTES.md` with a live test instead of a guess.

## Task

1. Ask Claude Code (me) to create `.claude/commands/standup.md` at the repo
   root with:
   - frontmatter: a `description`
   - a body that uses `` !`git log -5 --oneline` `` to pull in the last 5
     commits, and asks Claude to summarize them as a short standup update
2. **You** then type `/standup` yourself, directly in your terminal/client
   (not something I can do for you — slash commands are typed by you).
3. Report back what happened: did it run? Did it show up with the right
   description when you typed `/` to list commands? Did the `!` syntax
   actually substitute the git log output?
4. If you're on a Claude Code version where this doesn't work as described,
   that's a valid and useful finding too — tell me what you saw instead.

## Done when

- [ ] `.claude/commands/standup.md` exists
- [ ] You personally typed `/standup` and reported the real result
- [ ] We know, for your actual setup, whether this NOTES.md was accurate

Say "let's do the slash command exercise" when ready — I'll write the file,
then you take over for the actual invocation.
