---
type: decision
status: active
up: <% await tp.system.prompt("Parent MOC or routing note") %>
project: <% await tp.system.prompt("Project key, blank if global") %>
source_note:
created: <% tp.date.now("YYYY-MM-DD") %>
reviewed:
aliases: []
tags: [decision]
tl;dr: >
  Decision and rationale in one or two sentences.
---

# <% tp.file.title %>

> [!abstract] tl;dr
> <% tp.file.cursor(1) %>

## Decision

## Context

## Options Considered

## Consequences

## Review Trigger
