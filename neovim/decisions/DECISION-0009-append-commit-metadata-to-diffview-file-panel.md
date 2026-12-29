# DECISION-0009: Append commit metadata to the Diffview file panel

- Status: Accepted
- Date: 2026-12-29

## Context

The commit-log panel displayed commit metadata in a floating window, which was
less convenient than the existing Diffview file list.

## Decision

For commit-specific Diffviews, extend the file-panel renderer to append the
author, date, and full commit message directly to `DiffviewFilePanel`. Keep the
commit-log panel available for manual use but do not open it automatically.

## Consequences

Commit metadata stays visible alongside the changed-file list without creating
an additional floating panel. The metadata is refreshed whenever Diffview
re-renders the file panel.
