# DECISION-0013: Close and label Diffview file history

- Status: Accepted
- Date: 2026-12-29

## Context

The Diffview file-history panel did not close its owning tab with `q`, and its
tab label was the generic panel name.

## Decision

Map `q` in the file-history panel to close the owning Diffview tab. Name the
panel buffer `History: <filename>` for file history and `History: Repository`
for unscoped repository history.

## Consequences

File-history tabs have consistent close behavior and descriptive tab labels.
