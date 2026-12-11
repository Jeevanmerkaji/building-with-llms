# CLAUDE.md

This file is read automatically by Claude Code at the start of every session
in this repo. It's project memory — context that shouldn't have to be
re-explained each time.

## What this repo is

A self-paced, hands-on curriculum for learning Claude Code (beginner →
expert), then CI/CD, Docker, and Kubernetes. See [README.md](README.md) for
the full roadmap and progress tracker.

## How to work in this repo

- Each module lives at `<topic>/<level>/<NN-module-name>/` and contains
  `NOTES.md` (explainer) and `exercise/` (a task to actually build).
- When asked to "do exercise N" or start a module, work inside that module's
  `exercise/` folder — don't scatter files at the repo root.
- Keep exercises minimal and runnable. The point is to see the full
  instruct → act → verify loop, not to build production software.
- Don't pre-write content for modules that haven't been reached yet — fill
  in `NOTES.md`/`exercise/` just-in-time, when the user actually gets there.
- After finishing a module's exercise, check its box off in the root
  `README.md` progress tracker.

## Conventions

- Exercises are small scripts/configs, language chosen per-exercise (Python
  is the default for quick scripts unless a module specifically calls for
  something else, e.g. YAML for CI/CD, Dockerfiles for Docker).
- No unnecessary abstraction in exercise code — these are learning artifacts,
  not libraries.
