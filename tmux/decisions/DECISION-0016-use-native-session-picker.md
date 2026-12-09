# DECISION-0016: Use tmux's built-in session picker

- Status: Accepted
- Date: 2026-12-09

## Context

Laio is being removed. Uppercase `S` is the established session picker shortcut
in this configuration. Lowercase `s` is used for vertical splits.

## Decision

Bind `C-a S` to tmux's built-in `choose-tree -Zs` session picker command.
Clear the old `C-a M-l` picker alias when the configuration loads.

This supersedes the session picker choices in DECISION-0010, DECISION-0011,
and DECISION-0012.

## Consequences

`C-a S` opens the picker for running tmux sessions. `C-a w` opens tmux's
session and window tree.
