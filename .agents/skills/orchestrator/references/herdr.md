# Herdr

Load the installed `herdr` skill for caller context, agent lifecycle and
machine targeting. Its inside-Herdr requirement applies:
`test "${HERDR_ENV:-}" = 1`. Use `herdr --help` or a command group with no
subcommand for local syntax. Use explicit IDs from JSON.

## Find or open the checkout

- Use `herdr workspace list` and `herdr worktree list --cwd "$repo_root"`.
  Match the checkout path, confirm the pane CWD when needed, and read
  `open_workspace_id` for an existing linked workspace.
- For a linked checkout, prefer Herdr's Git-aware commands, so it appears
  beneath the correct repository's primary workspace:

  ```sh
  herdr worktree create --workspace "$primary" --branch "$branch" --base "$base" --path "$checkout" --label "$label" --no-focus
  herdr worktree open --workspace "$primary" --path "$checkout" --label "$label" --no-focus
  ```

  Use `create` only for a new branch and checkout; use `open` for an existing
  worktree. If the primary is missing, first resolve and open the repository
  root involved in the request. Honor the project policy on upstream tracking;
  Herdr may set the base as upstream when creating a branch.
- For the root of a separate Git clone, register the root with
  `herdr worktree open --cwd "$checkout" --path "$checkout" --label "$label" --no-focus`.
  For a plain directory, use `herdr workspace create --cwd "$checkout" --label "$label" --no-focus`.
- Creation returns `.result.workspace.workspace_id`, `.result.tab.tab_id`,
  and `.result.root_pane.pane_id`. Use `herdr workspace focus "$workspace"`
  only when asked to switch.

## Build the layout and launch

```sh
herdr tab create --workspace "$workspace" --cwd "$cwd" --label "$tab_label" --no-focus
herdr pane split --pane "$anchor" --direction right --cwd "$cwd" --no-focus
herdr pane rename "$pane" "$pane_label"
```

Use `herdr tab list --workspace "$workspace"` and
`herdr pane list --workspace "$workspace"` to inspect existing layout. The
first pane of a new tab is `.result.root_pane.pane_id`; a split returns
`.result.pane.pane_id`. Use the first pane for the first worker and split only
for additional workers. Rename the orchestrator's tab with `herdr tab rename`
if reusing the checkout's initial tab. Split from known anchors for the
companion panes and run `lazygit` and `nvim` with `herdr pane run` once their
shells are ready. Use `--direction down` for a vertical stack.

In an available shell pane, start the default harness with:

```sh
herdr agent start "$name" --kind claude --pane "$pane" -- --name "$name" --dangerously-skip-permissions
```

Use `herdr agent get "$name"` and `herdr agent read "$name" --source recent-unwrapped`
to confirm the intended target is ready; brief it with `herdr agent prompt`.
Stop at approval or startup blockers and inspect before retrying. For a
harness unsupported by `herdr agent start`, use `herdr pane run` with its
verified launch command and interact by explicit pane ID.

To close a confirmed workspace when requested, use `herdr workspace close`.
Closing a primary can be refused while linked workspaces are open. Don't
bypass that refusal with `--group`; resolve the linked targets individually.
