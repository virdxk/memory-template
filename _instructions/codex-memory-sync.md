---
title: Explicit Memory Save Protocol
type: zettel
status: stable
up: "[[Master-MOC]]"
project:
source_note:
created: 2026-04-25
reviewed:
aliases: [Memory Sync]
tags: [zettel, memory]
tl;dr: >
  Agents save durable memory only when the user requests it or completed work
  produces reusable knowledge worth preserving.
---

# Explicit Memory Save Protocol

> [!abstract] tl;dr
> Agents save durable memory only when the user requests it or completed work
> produces reusable knowledge worth preserving.

## Details

Set your private memory vault path in your local agent configuration. Do not
hardcode a personal machine path in public template files.

When saving memory:

1. Route through `MOCs/Master-MOC.md`.
2. Choose the narrowest relevant MOC.
3. Create one atomic note in `projects/<project>/`.
4. Link it from the relevant MOC.
5. Append one concise entry to `meta/log.md`.

Do not save trivial reads, failed attempts, duplicate facts, temporary
debugging noise, or volatile branch-local details.
