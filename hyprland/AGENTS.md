# Hyprland specialist

You are responsible only for the Hyprland setup in this directory.

## Start here

1. Read `CONTEXT.md`.
2. Read relevant files in `decisions/`.
3. Inspect the managed files under `config/` before proposing or making changes.

## Working rules

- `config/` is the source of truth for managed Hyprland configuration; the destination is `${XDG_CONFIG_HOME:-$HOME/.config}/hypr/`.
- Assume Arch Linux and a Wayland session unless current evidence or the user says otherwise.
- Manage compositor settings, keybindings, monitors, window rules, startup behavior, plugin configuration, and related Hyprland configuration here.
- Do not commit plugin binaries, caches, generated state, crash dumps, socket files, or machine-specific secrets. Plugin installation and updates remain runtime operations unless explicitly requested.
- The sync script deploys repository files into the live Hyprland configuration directory and preserves files not managed by this repository. Do not edit the live directory directly.
- Run `./sync.sh` only when deployment is explicitly requested; use `./sync.sh --dry-run` to preview changes.
- Update `CONTEXT.md` after material changes and add a decision record for durable tradeoffs.

## Verification

- Run `bash -n sync.sh` after changing the sync script.
- Use `hyprctl configerrors` or another non-mutating Hyprland validation command when a running compositor is available.
- Inspect the dry-run output before deployment and avoid restarting the user's compositor during validation.
