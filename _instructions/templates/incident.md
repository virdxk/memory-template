---
type: incident
status: active
up: <% await tp.system.prompt("Parent MOC") %>
project: <% await tp.system.prompt("Project key") %>
source_note:
created: <% tp.date.now("YYYY-MM-DD") %>
reviewed:
aliases: []
tags: [incident]
ticket: <% await tp.system.prompt("Issue or ticket id") %>
tl;dr: >
  Incident summary, impact, and current resolution state.
---

# <% tp.file.title %>

> [!abstract] tl;dr
> <% tp.file.cursor(1) %>

## Current Behavior

## Expected Behavior

## Technical Evidence

## Failure Modes

## Fix / Decision

## Acceptance Criteria

## Validation
