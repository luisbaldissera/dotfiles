# Decision 0001: Manage Hyprland configuration with a safe additive sync

## Status

Accepted — 2026-12-17

## Decision

Store managed Hyprland files under `config/` and copy them to `${XDG_CONFIG_HOME:-$HOME/.config}/hypr/`. The sync script must not delete destination files that are absent from the repository.

## Rationale

Hyprland installations commonly contain local plugin metadata, generated state, and user-specific includes. Preserving unmanaged destination files makes the initial deployment safe while keeping repository files authoritative for paths explicitly managed here.

Plugin binaries and runtime state remain outside the repository and are not installed implicitly by configuration sync.
