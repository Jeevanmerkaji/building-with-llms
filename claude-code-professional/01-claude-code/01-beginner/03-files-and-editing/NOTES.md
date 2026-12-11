# 03 — Files & Editing

So far every exercise has been one file. Real work is rarely one file —
it's finding the *right* file(s) first, then editing precisely. This module
is about that search-then-edit motion.

## The tools involved

- **Read** — reads a file's contents (with line numbers). Required before
  any edit to that file — edits are diffs against real content, never
  guesses at what a file probably contains.
- **Glob** — finds files by name/path pattern (e.g. `**/*.py`, `src/**/*.md`).
  Use this when you know roughly where something lives or what kind of file
  you're after.
- **Grep** — searches file *contents* for a pattern across many files at
  once. Use this when you know what text/code you're looking for but not
  which file it's in.
- **Edit** — a precise, surgical string replacement in an existing file
  (old text → new text). This is why Read-before-Edit matters: Edit matches
  on exact existing text.
- **Write** — creates a new file, or fully overwrites an existing one. Used
  sparingly on existing files — Edit is preferred so only the relevant part
  changes and the diff stays small and reviewable.

## Why "search then edit" matters

In a small exercise folder you can eyeball every file. In a real codebase
you can't — so the actual skill is giving Claude enough of a description
("the function that validates email addresses," not "line 42 of utils.py")
and letting Grep/Glob locate it, before anything gets touched.

## What to watch for in this exercise

- Does Claude search before guessing a file's location/content?
- When multiple files match, does it narrow down sensibly rather than
  editing all of them blindly?
- Are edits small and targeted, or do unrelated parts of the file change
  along with the requested part? (They shouldn't.)

## Exercise

Go to [`exercise/`](exercise/) and follow `INSTRUCTIONS.md`. You'll build a
tiny multi-file notes project, then have Claude find and change one specific
thing across it using search rather than you pointing at the exact file.
