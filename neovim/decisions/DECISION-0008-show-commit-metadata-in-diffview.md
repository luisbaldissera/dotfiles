# DECISION-0008: Show commit metadata in Diffview

- Status: Accepted
- Date: 2026-12-29

## Context

Opening a commit through Diffview shows the changed files but hides the full
commit message, author, and timestamp that Neogit's commit view displays.

## Decision

Use Diffview's built-in commit-log panel hook for commit-specific views. Open
the panel automatically when the revision argument uses the `^!` commit form.

## Consequences

Commit Diffviews show the existing Diffview-rendered commit metadata without
custom parsing or an additional window implementation. Ordinary working-tree
and range Diffviews keep their current layout.
