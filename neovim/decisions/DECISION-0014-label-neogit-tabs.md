# DECISION-0014: Label Neogit tabs

- Status: Accepted
- Date: 2026-12-29

## Context

Neogit status and log tabs used the implementation-oriented names
`NeogitStatus` and `NeogitLogView`.

## Decision

Rename those buffers to `git-status` and `git-log` when their filetypes are
created.

## Consequences

Neogit tabs have concise, user-facing labels while their filetypes and existing
keymap behavior remain unchanged.
