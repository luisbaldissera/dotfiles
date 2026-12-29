# Decision 0002: Start with a small portable Hyprland session

## Status

Accepted — 2026-12-17

## Decision

Provide core compositor settings, Kitty, Hyprlauncher, and Waybar startup, session controls, Vim-style navigation, workspace bindings, and mouse controls in the native Lua configuration format. Do not select a keyboard layout or notification daemon until their local packages and preferences are known.

## Rationale

This makes the compositor usable immediately on the current system without embedding hardware-specific monitor names, keyboard assumptions, or dependencies that are not installed. Additional desktop services can be added as separate, explicit configuration changes.
