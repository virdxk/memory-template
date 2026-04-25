# Memory Template

A reusable Obsidian-based memory vault template for agents and humans.

This repository is intentionally a framework only. It contains routing rules,
note templates, role contracts, dashboards, and safety checks. It does not
contain real project notes, private logs, credentials, local paths, tickets, or
workspace state.

## What This Gives You

- MOC-first navigation for low-noise retrieval.
- Flat YAML frontmatter schema for predictable automation.
- Atomic project notes under `projects/`.
- Planning notes under `issues/`.
- Role contracts under `agents/`.
- Obsidian dashboards for vault hygiene.
- A public-safety check before publishing changes.

## Quick Start

1. Click **Use this template** on GitHub.
2. Clone your new repository.
3. Open the folder as an Obsidian vault.
4. Read `MOCs/Master-MOC.md`.
5. Create your first project MOC from `_instructions/templates/MOC.md`.
6. Add atomic notes under `projects/<project>/` using
   `_instructions/templates/zettel.md`.

## Directory Layout

```text
MOCs/                 Routing notes and the master entrypoint.
projects/             Durable project knowledge.
issues/               Planning and issue decomposition notes.
agents/               Role contracts for specialized agent behavior.
dashboards/           Obsidian Bases and dashboard notes.
_instructions/        Vault rules, workflows, and templates.
meta/                 Append-only vault maintenance log.
archive/              Historical material excluded from normal retrieval.
scripts/              Validation and safety checks.
```

## Safety Model

Treat public memory repos as public from the first commit. Do not publish a
private vault by deleting files and making the existing repository public,
because Git history can still expose old content.

Recommended workflow:

1. Keep your real memory vault private.
2. Copy only framework files into a clean public template.
3. Run `scripts/check-public-safety.sh`.
4. Review `git ls-files` before pushing.

## Obsidian Setup

Required core plugins:

- Bases
- Templates
- Properties
- Bookmarks
- Search
- Backlinks
- Outgoing Links

Optional community plugins:

- Templater
- QuickAdd
- Linter
- Dataview

See `dashboards/Vault plugin setup.md` for suggested settings.

## License

MIT. See `LICENSE`.
