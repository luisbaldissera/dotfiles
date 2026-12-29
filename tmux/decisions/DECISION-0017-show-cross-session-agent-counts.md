# DECISION-0017: Show agent counts across tmux sessions

- Status: Accepted
- Date: 2026-12-09

## Context

Workmux's window markers report agent state in the current session. A client
also needs to see when an agent in another session is waiting or working.

## Decision

Show waiting and working counts next to the Arch icon in PowerKit's session
segment. PowerKit renders its session icon as a tmux format, which lets the
badge use the session and socket of the client viewing it. PowerKit's external
plugin command cache is shared, so the session segment provides the context
needed for clients attached to different sessions.

Count live Workmux pane markers on that socket, omitting panes available in the
current session and counting linked panes once. Read the default Workmux
`💬` and `🤖` markers directly from tmux so each refresh uses one tmux query.

## Consequences

The badge hides each state with a zero count. Custom Workmux status icons
would require updating the badge's matching rules.
