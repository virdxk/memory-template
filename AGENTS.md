# Agent Instructions

## Purpose

This repository is a public memory-vault template. Keep it generic, reusable,
and safe to publish.

## Work Loop

1. Inspect relevant files before changing them.
2. Make the smallest correct change.
3. Keep private or project-specific data out of the repo.
4. Run `scripts/check-public-safety.sh` after edits.
5. Report changed files, validation, and remaining risk.

## Scope Rules

- Do not add real project notes under `projects/`.
- Do not add real issue plans under `issues/`.
- Do not add private archives, screenshots, transcripts, or workspace state.
- Do not commit `.obsidian/workspace.json`, `.obsidian/graph.json`,
  `.obsidian/plugins/`, `.claude/`, or `.claudian/`.
- Use placeholder names in examples.

## Public Safety

Before any publish or PR, run:

```bash
scripts/check-public-safety.sh
```
