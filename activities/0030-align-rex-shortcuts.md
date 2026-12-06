---
id: 0030-align-rex-shortcuts
kind: deterministic
platform: global
run: case "$(uname -s)" in Darwin) rex_bin="/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";; Linux) rex_bin="$HOME/.local/bin/rex";; *) exit 0;; esac; unset REX_SERVER; "$rex_bin" config check && if "$rex_bin" --autostart=false server status >/dev/null 2>&1; then "$rex_bin" --autostart=false config reload; fi
---
# Load the updated Rex shortcuts

Reload the stowed Rex config on a running local server. The updated keymap
aligns copy mode and pane rearrangement with Herdr, gives session 5 its own
binding, and adds direct tab and session shortcuts. See the
[Rex keymap](../docs/setup/rex.md#keymap) for the bindings.
