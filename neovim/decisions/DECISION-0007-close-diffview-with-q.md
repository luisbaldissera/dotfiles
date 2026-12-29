# DECISION-0007: Close Diffview with q

- Status: Accepted
- Date: 2026-12-29

## Context

Diffview's default keymaps do not assign `q` in the main diff buffers, even
though its close action is available in auxiliary panels.

## Decision

Map normal-mode `q` in Diffview's main view to `diffview.actions.close`.

## Consequences

Pressing `q` closes the active Diffview tab from either side of the diff while
leaving unrelated Neovim buffers and views unchanged.
