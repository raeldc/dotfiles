---
id: 0031-fix-rex-tab-direction
kind: deterministic
platform: global
run: case "$(uname -s)" in Darwin) rex_bin="/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";; Linux) rex_bin="$HOME/.local/bin/rex";; *) exit 0;; esac; unset REX_SERVER; "$rex_bin" config check && if "$rex_bin" --autostart=false server status >/dev/null 2>&1; then "$rex_bin" --autostart=false config reload; fi
---
# Match Rex tab shortcuts to Vim directions

Reload the stowed keymap with Option+Shift+J for the next tab and
Option+Shift+K for the previous tab.
