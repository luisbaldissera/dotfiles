# DECISION-0010: Close Diffview from all panes and label commit tabs

- Status: Accepted
- Date: 2026-12-29

## Context

Diffview's default close action can close only the focused file panel when
invoked there, and commit Diffviews otherwise use a generic panel name in the
tabline.

## Decision

Map `q` in both Diffview views and file panels to close the owning Diffview
tab. Rename the file-panel buffer for commit views to the commit's first seven
SHA characters so the tabline identifies the commit.

## Consequences

`q` has consistent whole-tab behavior regardless of focus. Commit tabs are
recognizable without opening the metadata panel, while non-commit Diffviews
retain their existing names.
