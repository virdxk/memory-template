---
type: dashboard
status: active
up: "[[Master-MOC]]"
project:
source_note:
created: 2026-04-25
reviewed:
aliases: [Vault Audit, Health Checks]
tags: [dashboard, audit]
---

# Vault Health Checks

Do not read `meta/log.md` during normal retrieval. It is append-only.

## Obsidian Checks

1. Open [[Orphan notes.base]].
2. Open [[Notes missing up.base]].
3. Open [[Deprecated stale notes.base]].
4. Open [[Incidents support issues.base]].
5. Use Obsidian's built-in unresolved links view from the Outgoing Links or
   Backlinks panes.

## Manual Search Checks

Use Obsidian Search:

```text
path:projects -up:
path:issues -up:
path:MOCs -type:
status:deprecated
```

## CLI Checks

Run from the vault root:

```bash
python3 - <<'PY'
from pathlib import Path
required = {"type", "status", "up", "created", "aliases", "tags"}
skip_dirs = {"_instructions/templates", "archive"}
for p in sorted(Path(".").glob("**/*.md")):
    if p.as_posix() == "meta/log.md":
        continue
    if any(part.startswith(".") for part in p.parts):
        continue
    if any(part in skip_dirs for part in p.parts):
        continue
    text = p.read_text(errors="replace")
    if not text.startswith("---\n"):
        print("missing frontmatter:", p)
        continue
    end = text.find("\n---", 4)
    keys = {
        line.split(":", 1)[0].strip()
        for line in text[4:end].splitlines()
        if ":" in line and not line.startswith((" ", "-"))
    }
    missing = required - keys
    if p.as_posix() == "MOCs/Master-MOC.md":
        missing.discard("up")
    if missing:
        print("missing", ",".join(sorted(missing)), ":", p)
PY
```
