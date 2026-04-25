---
type: issue
status: active
up: <% await tp.system.prompt("Parent project MOC or routing note") %>
project: <% await tp.system.prompt("Project key, blank if global") %>
source_note:
created: <% tp.date.now("YYYY-MM-DD") %>
reviewed:
aliases: []
tags: [issue, teamlead]
tl;dr: >
  Issue decomposition summary in one or two sentences.
---

# <% tp.file.title %>

## Metadata

- Original issue:
- Normalized issue:
- Issue size:
- Source:
- Project MOC:
- Memory route:
- Created:
- Last updated:

## Summary

## Problem

## Why this matters

## Evidence

## Assumptions

## Open questions

## Decomposition

### Subissue 1: Human title

- Conventional Commit title:
- Goal:
- Scope:
- Out of scope:
- Dependencies:
- Risks:
- Acceptance criteria:

## Recommended execution order

## Notes for future sessions
