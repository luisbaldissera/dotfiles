# tmux context

Last baseline import: 2026-10-30 from `~/.tmux.conf` on Arch Linux.

## Managed paths

- Repository source: `config/tmux.conf`
- System destination: `~/.tmux.conf`
- Deployment: `sync.sh`
- tmux version observed at import: 3.8

## Current behavior

- Prefix is remapped from `C-b` to `C-a`; `C-a C-a` sends the prefix through.
- When the attached session is destroyed, tmux switches the client to the most recently active remaining session instead of detaching it. The client detaches only when no session remains.
- The prefix table explicitly unbinds `h`, `j`, `k`, `l`, and all four arrow keys, so `C-a` directional sequences never select panes.
- `C-w` followed by `h`, `j`, `k`, `l`, or an arrow key selects an adjacent tmux pane outside Neovim. In Neovim panes, tmux passes `C-w` through so Neovim retains its native window-command priority and can hand boundary navigation back to tmux through `vim-tmux-navigator`. No bare `C-h`, `C-j`, `C-k`, or `C-l` tmux mappings are installed.
- `v` creates a horizontal split and `s` creates a vertical split, both rooted in the active pane's current directory.
- Copy mode uses vi keys and starts with `C-u`.
- Visual selection, `y`, and mouse drag completion pipe copied text to Wayland through `wl-copy`.
- `C-a a` focuses the workmux agent sidebar in the current window, starting the sidebar first when needed.
- `C-a w` uses tmux's native session/window tree; there are no `C-a w`, `C-a W`, or `C-a L` workmux bindings. Pane navigation remains exclusively under `C-w`.
- `C-a S` opens tmux's built-in session picker with `choose-tree -Zs`.
- TPM declares `tmux-plugins/tpm`, `tmux-plugins/tmux-sensible`, `egel/tmux-gruvbox`, and `fabioluciano/tmux-powerkit`, then initializes TPM at the end of the file.
- `tmux-gruvbox` loads its `dark` palette before PowerKit to style the surrounding tmux interface, including pane borders, messages, alerts, and the clock. PowerKit then owns the status bar using its Gruvbox Dark theme and the `datetime`, `battery`, `cpu`, `memory`, `git`, and `hostname` modules. Workmux's native agent markers remain enabled for its per-window status integration.
- PowerKit's session segment shows `💬 N` for agents waiting for input and `🤖 N` for working agents in other sessions on the same tmux server. The counts use Workmux's default pane markers and appear only when nonzero.

## Operational notes

- Clipboard integration requires `wl-copy`, normally provided by Arch's `wl-clipboard` package.
- Plugin installation and updates are managed by TPM, not by `sync.sh`.
- PowerKit requires Bash 5+ and tmux 3.0+; its icons render best with a Nerd Font. After deployment, install it with `C-a I` and inspect its options with `C-a C-e`.
- The workmux bindings require `workmux` on tmux's `PATH`. Agent registration requires the Codex/Claude Code hooks installed separately through workmux setup; see `../workmux/` for the managed workflow.
- The workmux worktree dashboard remains available from the `workmux dashboard --tab worktrees` CLI command but has no tmux shortcut.
- The repository contains configuration only; runtime state, sockets, logs, and plugins stay outside it.
