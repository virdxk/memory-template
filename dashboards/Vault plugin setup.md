---
type: dashboard
status: active
up: "[[Master-MOC]]"
project:
source_note:
created: 2026-04-25
reviewed:
aliases: [Plugin Setup, Navigation Setup]
tags: [dashboard, setup]
---

# Vault Plugin Setup

## Core Plugins

- Bases: primary dashboard engine for property/file views.
- Templates: simple template insertion fallback.
- Properties: human editing for flat schema fields.
- Bookmarks: grouped navigation.
- Workspaces: saved local layouts.
- Search, Backlinks, Outgoing Links, Graph, Quick Switcher, Command Palette,
  File Recovery: navigation and audit support.

## Community Plugins

- Templater: dynamic dates, prompts, and new-file ergonomics.
- QuickAdd: fast inbox capture and creation macros.
- Linter: YAML/frontmatter consistency.
- Dataview: only for cross-folder anti-join dashboards that Bases cannot
  express cleanly.

## QuickAdd Choices

- `New project note`: create under `projects/<project>/` with
  `_instructions/templates/zettel.md`.
- `New incident`: create under `projects/<project>/` with
  `_instructions/templates/incident.md`.
- `New TEAM_LEAD issue`: create under `issues/` with
  `_instructions/templates/teamlead-issue.md`.
- `Review note`: update `reviewed` to today's date.

## Linter Rules

- Normalize YAML key order to the vault schema.
- Insert missing YAML attributes only; do not overwrite existing values.
- Move body tags to YAML only when safe.

## Bookmark Groups

- Entry: [[Master-MOC]], [[Vault Home]]
- Roles: [[DESIGNER]], [[TEAM_LEAD]], [[Role entry dashboard]]
- Dashboards: `dashboards/`
- Audits: [[Vault health checks]], [[Orphan notes.base]], [[Notes missing up.base]]

## Workspace Recommendations

- Capture: QuickAdd and editor.
- Route: Master MOC, file explorer, and backlinks.
- Review: dashboards, properties, and backlinks.
- Author: active note, outline, and backlinks.
