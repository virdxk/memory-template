---
type: decision
status: active
up: "[[Master-MOC]]"
project:
source_note:
created: 2026-04-25
reviewed:
aliases: [Vault Schema]
tags: [decision, vault]
---

# Memory Vault Architecture

This directory is a compact, MOC-routed knowledge base for agents and humans.
It keeps durable project knowledge, issue plans, role contracts, dashboards,
and vault instructions in separate top-level areas.

## Directory Structure

1. `projects/` - Durable project knowledge. Use `projects/<project>/`.
2. `MOCs/` - Maps of Content. This is the routing table.
3. `dashboards/` - Obsidian dashboards, Bases views, and health checks.
4. `archive/` - Historical material excluded from normal retrieval.
5. `meta/` - Metadata, including append-only `log.md`.
6. `issues/` - Issue decomposition notes and implementation-ready plans.
7. `agents/` - Role contracts.
8. `_instructions/` - Vault-local instructions and templates.

## Retrieval Workflow

Use MOC-first routing:

1. Read `MOCs/Master-MOC.md`.
2. Pick the target MOC from the Master MOC.
3. Read only the notes linked from that target MOC that match the task.
4. Use `dashboards/` for audit and maintenance, not as a replacement for
   routing.

## Atomicity Rule

Normal notes in `projects/` should stay short and focused. If one note becomes
too large, split it into multiple notes and update the relevant MOC.

## Frontmatter Schema

Use flat properties only. Avoid nested YAML objects.

Required normal-note properties:

- `type`: one of `moc`, `zettel`, `incident`, `decision`, `role`,
  `dashboard`, `issue`
- `status`: one of `seed`, `active`, `stable`, `deprecated`
- `up`: parent MOC or routing note; only `MOCs/Master-MOC.md` may omit this
- `project`: short project key, blank if global
- `source_note`: upstream note or reference, blank if none
- `created`: `YYYY-MM-DD`
- `reviewed`: `YYYY-MM-DD` or blank
- `aliases`: flat list
- `tags`: flat list

Project notes and issue notes should also include `tl;dr` so agents can decide
whether to read the full note.

## Project Note Format

Create notes in `projects/<project>/` using
`_instructions/templates/zettel.md`.

Use descriptive filenames:

```text
projects/example-project/example-topic.md
```

## Log Entries

When you create, move, or refactor vault notes, append one concise entry to
`meta/log.md`:

```markdown
## [YYYY-MM-DD HH:MM] <op>: <short title>
- touched: wiki links to changed notes
- note: one-line rationale
```

Use one of these operation names: `ingest`, `query`, `lint`, `refactor`.
