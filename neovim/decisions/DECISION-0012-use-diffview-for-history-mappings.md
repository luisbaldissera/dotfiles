# DECISION-0012: Use Diffview for Git history mappings

- Status: Accepted
- Date: 2026-12-29

## Context

Git history mappings used Snacks for repository history, while Diffview already
provides repository, file, and line-range history views.

## Decision

Map `<leader>gL` to the current file's Diffview history and `<leader>gl` to
repository history. In visual mode, `<leader>gl` passes the selected line range
to Diffview. Remove the conflicting Snacks repository-history mapping.

## Consequences

All requested history views use Diffview's commit and file-history UI. The
visual mapping preserves the selected lines as the history range.
