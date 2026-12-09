# DECISION-0013: PowerKit status bar

- Status: Accepted
- Date: 2026-11-17

## Context

The user requested the PowerKit status-bar framework from
`fabioluciano/tmux-powerkit`. The existing setup already manages plugins with
TPM and currently has no tmux-managed theme. PowerKit requires tmux 3.0+ and
Bash 5.0+ and recommends a Nerd Font for its icons.

## Decision

Declare PowerKit through TPM and use its Gruvbox Dark theme with the `datetime`,
`battery`, `cpu`, `memory`, `git`, and `hostname` modules. Keep all PowerKit
options before TPM's final initialization.

PowerKit owns the global status-bar presentation. Keep workmux's native status
formatting enabled so its agent state can continue to augment window status.
Do not install a terminal font as part of this tmux-only change.

This supersedes DECISION-0009's choice to leave tmux unthemed, while retaining
its removal of the separate Gruvbox plugin.

## Consequences

After repository configuration is deployed, TPM must install PowerKit with
`C-a I`. The status bar shows session and window information plus the selected
system and development indicators. Icon rendering depends on a Nerd Font being
available to the terminal; font setup remains a separate Kitty concern.
