# DECISION-0014: Layer tmux-gruvbox with PowerKit

- Status: Accepted
- Date: 2026-11-17

## Context

The user requested `egel/tmux-gruvbox` in addition to the existing PowerKit
status bar. Both plugins configure tmux's status formats and colors, while
`tmux-gruvbox` also styles pane borders, messages, alerts, and the clock.
Loading both without an explicit order would make the final status bar depend
on plugin initialization order.

## Decision

Declare `egel/tmux-gruvbox` through TPM with its `dark` theme and load it before
PowerKit, as recommended for compatibility with other status plugins. Treat it
as the base tmux interface theme. Load PowerKit afterward so PowerKit remains
the owner of the status bar and its modules remain visible, using PowerKit's
matching Gruvbox Dark palette.

This supersedes DECISION-0009's removal of the separate Gruvbox plugin and
clarifies DECISION-0013's status-bar ownership.

## Consequences

The surrounding tmux interface and PowerKit status bar share a Gruvbox Dark
appearance. TPM must install both plugins. If either plugin changes which tmux
options it writes during startup, their load-order compatibility should be
revalidated.
