---
type: dashboard
status: active
up: "[[Master-MOC]]"
project:
source_note:
created: 2026-04-25
reviewed:
aliases: [Templates]
tags: [dashboard, templates]
---

# Templates

Obsidian Templates and Templater templates for the memory vault.

## Required Setup

1. Enable the Obsidian Templates core plugin.
2. Set the template folder to `_instructions/templates`.
3. Optionally enable the Templater community plugin.
4. Keep automatic template execution disabled unless you understand the
   workflow.

## Available Templates

- `zettel.md`: atomic data-layer note in `projects/`.
- `MOC.md`: routing note in `MOCs/`.
- `incident.md`: support issue, bug, or operational incident.
- `decision.md`: durable project or vault decision.
- `teamlead-issue.md`: issue or task decomposition note.
- `role-note.md`: role contract.

## Schema

Use flat properties only:

- `type`
- `status`
- `up`
- `project`
- `source_note`
- `created`
- `reviewed`
- `aliases`
- `tags`

`up` must point to the parent MOC or routing note. `MOCs/Master-MOC.md` is the
only normal note allowed to omit `up`.
