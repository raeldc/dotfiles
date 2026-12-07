---
id: 0032-rex-host-switch-shortcuts
kind: deterministic
platform: global
run: case "$(uname -s)" in Darwin) rex_bin="/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";; Linux) rex_bin="$HOME/.local/bin/rex";; *) exit 0;; esac; unset REX_SERVER; "$rex_bin" config check && if "$rex_bin" --autostart=false server status >/dev/null 2>&1; then "$rex_bin" --autostart=false config reload; fi
---
# Load Rex host-switching shortcuts

Reload the stowed keymap. Both Cmd+Shift bracket shortcuts open Switch Host,
Option+Shift+H/L cycle sessions, and Cmd+S toggles the sidebar.
