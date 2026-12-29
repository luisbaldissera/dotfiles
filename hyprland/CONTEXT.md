# Hyprland context

This component was initialized on 2026-12-17 after Hyprland was installed on the Arch Linux system. The repository has not imported the live Hyprland configuration.

## Managed paths

- Repository source: `config/hyprland.lua`
- System destination: `${XDG_CONFIG_HOME:-$HOME/.config}/hypr/`
- Deployment: `sync.sh`

## Current behavior

- `config/hyprland.lua` provides a basic usable session: Waybar startup, Kitty and Hyprlauncher launch, session controls, Vim-style focus and movement, floating/fullscreen controls, nine workspaces, and mouse-based floating-window movement and resizing.
- The sync script copies managed files and directories without deleting destination files that are not present in the repository.
- Plugin binaries, caches, and runtime state are not managed by this component.

## Operational notes

- Add plugin configuration and includes under `config/`; keep plugin installation and generated metadata outside Git.
- Importing or reconciling an existing live Hyprland configuration requires an explicit refresh request.
- The baseline intentionally does not set a keyboard layout or notification daemon because those are machine- and package-specific.
- Hyprland 0.57.2 uses Lua configuration; the managed entry point is `hyprland.lua` rather than the removed legacy `hyprland.conf` format.
