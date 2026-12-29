# DECISION-0011: Wrap commit metadata in the Diffview panel

- Status: Accepted
- Date: 2026-12-29

## Context

Long commit-message lines extended beyond the width of the Diffview file panel.

## Decision

Enable wrapping, line breaks, and break indentation for the file panel in
commit-specific Diffviews.

## Consequences

Commit metadata remains readable within the panel width. Other Diffview panels
retain their existing window behavior.
