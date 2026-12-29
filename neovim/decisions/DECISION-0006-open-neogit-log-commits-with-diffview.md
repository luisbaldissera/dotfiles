# DECISION-0006: Open Neogit log commits with Diffview

- Status: Accepted
- Date: 2026-12-29

## Context

Neogit can integrate with Diffview for its diff popup, but selecting a commit
from `NeogitLogView` with Enter normally opens Neogit's inline commit view.

## Decision

Keep Neogit's commit view for file-level navigation, and override Enter only in
`NeogitLogView` to open the selected commit through Neogit's Diffview
integration.

## Consequences

Commit history opens in Diffview without changing other Neogit views or adding a
second Diffview invocation path. File navigation inside `NeogitCommitView`
continues to use Neogit's existing behavior.
