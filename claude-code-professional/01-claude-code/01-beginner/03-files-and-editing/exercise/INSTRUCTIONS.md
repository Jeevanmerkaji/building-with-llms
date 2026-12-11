# Exercise 03 — Search, then edit

Goal: watch Claude locate the right file via search before touching
anything, instead of being told exactly where to look.

## Setup (already done for you)

A `notes/` folder with a handful of small `.md` files sits next to this
file — a stand-in for "a project you don't have memorized."

## Task

Ask Claude Code (me) to:

1. Find whichever note in `notes/` mentions a specific topic you choose
   (don't tell me the filename — describe the topic instead, e.g. "the note
   about the project deadline" or pick your own).
2. Have it show you what it found and which file it came from.
3. Ask for a specific small change inside that note (e.g. "update the date"
   or "fix the typo in there") — one that requires it to have actually read
   the file first, not guessed.
4. Confirm the change by having it show you the updated file.

## What to watch for

- Did it use search (Grep/Glob) to find the right file, or did it open
  every file one by one? Either can happen — notice which.
- Was the edit precise (just the part you asked about), or did it rewrite
  more than necessary?

## Done when

- [ ] You picked a topic without naming the file, and the right note got found
- [ ] A small, precise edit was made and verified
- [ ] You can say, in one sentence, how the search step changed what the
      edit step could safely do

Say "let's do exercise 3" when ready.
