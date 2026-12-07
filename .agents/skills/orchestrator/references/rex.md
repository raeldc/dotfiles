# Rex

Rex's CLI calls a tab a `window` and a pane a `block`. `rex whoami --json`
verifies the server and caller. Use the installed CLI's command-specific
`--help` if syntax differs. For an explicitly selected server, use the same
`-S` on every command. Use `--autostart=false` during discovery to avoid
starting an unrelated server.

## Find or open the checkout

- List sessions with `rex ls --json`; inspect candidates with
  `rex session inspect "$session" --json`. Check the checkout of a root
  terminal with `rex block call -b "$block" process` (the child and foreground
  processes can have different working directories). Confirm the path when
  a label alone is ambiguous.
- For a new linked worktree, use Git with the chosen path, branch, and base
  (`git -C "$repo_root" worktree add -b "$branch" "$checkout" "$base"` for a
  new branch).
  For an existing eligible branch, omit `-b` and use that branch as the
  final argument. Rex does not manage the Git worktree.
- Open with `rex new "$label" -c "$checkout" --window Terminal --json`.
  Save `.session_id` and `.initial_windows[0].block_ids[0]`. Creating a
  session does not switch the operator's Rex app to it.
- If asked to show the session in an app, identify it with `rex client ls`.
  Use `rex -C "$client" do session.select session_id="$session"` if its
  remote control permits it. If the client is ambiguous, ask which one.

## Build the layout and launch

Use explicit IDs and `--focus=false` for background tabs and splits:

```sh
rex window new -s "$session" "$tab_label" -c "$cwd" --focus=false --json
rex split -b "$anchor" --split=right -c "$cwd" --label "$pane_label" --focus=false --json
rex block rename "$block" "$pane_label"
```

Read `.window_id` and `.block_ids[0]` from creation results. Use the new tab's
first pane for its first agent; split a pane in that tab only for additional
workers. For an orchestrator on a newly opened checkout, rename the initial
tab via `rex window rename -s "$session" "$window" "@$name"` (get the window
ID from `rex session inspect "$session" --json`) and use its root pane for
the agent. Split from returned block IDs for the three companions.
Use `--split=below` for a vertical stack; avoid narrow columns.

Keep agents in shell-backed panes so exiting the agent leaves the shell.
Inspect with `rex capture -b "$block" --trim --unwrap | tail -n 80`. At a clean
shell prompt, send the properly shell-quoted launch command with
`rex send -b "$block" "$command"`, then submit with
`rex send-key -b "$block" enter`. A command can also run directly after `--`
when making a new companion pane. Launch arguments go after `--` as separate
words; set the working directory with `-c`.

Rex has no Herdr-style agent readiness state to rely on. Capture again and
confirm the agent's prompt is ready. Send a one-paragraph brief using `rex
send` and `rex send-key`; newlines can submit partial input. Read back before
sending another message. A send receipt is not proof of readiness or receipt.

To close a confirmed session when requested, use `rex kill "$session"`; it
closes every tab and pane in that session. Do not restart the Rex server as
part of workspace management.
