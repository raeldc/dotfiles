# Rex

[Rex](https://www.superlogical.com/rex/docs/what-is-rex) runs terminals on a
per-user server. Its sessions, tabs, and panes correspond to Herdr workspaces,
tabs, and panes. The Mac app can connect to a Linux server over SSH.

## Install and connect

- **macOS:** `bin/bootstrap` and `bin/sync` install the `rex-app` cask on a fresh
  machine. An existing `/Applications/Rex.app` with a bundled Rex binary can
  keep using the app's own updater. The app runs its personal server;
  `.mac_profile` puts the bundled `rex` on the login shell's `PATH`.
- **Linux:** `bin/rex-install` runs from bootstrap and sync. It uses
  Superlogical's stable user installer, which verifies its download and puts
  the server and CLI in `~/.local/bin`. On systemd it enables the personal
  socket; elsewhere SSH or another Rex client starts the server on demand.
  An existing user install can be upgraded by re-running the vendor installer.
- **Remote:** Choose **Add Remote Host…** in Rex for Mac and enter `ssh://HOST`,
  or use `rex -S ssh://HOST ls` from the command line. Use an SSH alias or host
  you already have access to. `brew install rex` installs an unrelated tool.

## Keymap

Stow manages `~/.config/rex/init.lua` on **each server**. If a machine already
has a local file there, `bin/sync` backs it up before linking the repo version.
Configure shared bindings here rather than in the Mac app's shortcut editor:
app overrides take precedence over Lua.

These Herdr shortcuts work without a prefix: **Option+H/J/K/L** focuses the
pane left/down/up/right; **Option+[** and **Option+]** switch to the previous
and next Rex tab. In Neovim, use **Tab** and **Shift+Tab** for the next and
previous buffer.

Press **Ctrl+B**, then the listed key:

| Keys after prefix | Rex action |
| --- | --- |
| `h/j/k/l` or arrows; `Tab` / `Shift+Tab` | Focus a pane; cycle forward / backward |
| `v` or `%`; `-` or `"` | Split right; split down |
| `r`; then `h/j/k/l` or arrows | Resize until Enter or Escape |
| `z`, `x`, `Shift+P`, `e` | Zoom, close, or rename pane; enter scrollback copy mode |
| `c`, `p/n`, `1–9`, `Shift+T` or `,`, `Shift+X` | New, previous/next, select, rename, or close tab |
| `w`, `Shift+N`, `Shift+W`, `Shift+D` | Pick, create, rename, or close a session |
| `Shift+K/J`, `Shift+1–9` | Previous/next session; select by active server order |
| `g`, `b`, `a`, `?` | Go to Anything, toggle sidebar, toggle activity, or open command palette |
| `Ctrl+B` | Send one Ctrl+B to the terminal |

Keep bare `Tab` / `Shift+Tab`, `Ctrl+S`, `Alt+Shift+H/J/K/L`, and `Alt+P`
available to Neovim. If the Mac composes characters for Option instead of sending Alt,
set **Terminal → Keyboard → Option** to **Sends Alt**. Herdr-specific worktree,
agent shortcuts, and Hunk review have no direct bindings in this keymap.

## Verify changes

1. Read the [Rex keyboard documentation](https://www.superlogical.com/rex/docs/customize/keyboard-shortcuts.md)
   and `rex __internal skill`. Review `.config/herdr/config.template.toml` and
   `.config/nvim/lua/mappings.lua` before adding shortcuts.
2. Run `rex config check .config/rex/init.lua` from this repo. With the Mac app
   connected, `rex -C CLIENT actions --json` lists supported action names and
   arguments; `rex client ls` shows the client label.
3. Run `rex config reload` **on the server** and `rex keymap` to confirm it
   loaded. The server does not watch the file for changes. If a key still
   behaves differently, check client shortcut overrides.
