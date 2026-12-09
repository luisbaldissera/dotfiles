# DECISION-0015: Keep the client after session destruction

- Status: Accepted
- Date: 2026-11-17

## Context

Tmux detaches a client by default when its attached session is destroyed, even
when another session is available. This makes the terminal appear to leave
tmux during session cleanup.

## Decision

Set the global `detach-on-destroy` option to `off`. When the attached session is
destroyed, tmux switches the client to the most recently active remaining
session instead of detaching it.

## Consequences

Destroying a session no longer exits the tmux client while another session
exists. If no other session remains, the client still detaches normally.
