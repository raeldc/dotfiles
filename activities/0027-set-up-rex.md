---
id: 0027-set-up-rex
kind: deterministic
platform: global
run: case "$(uname -s)" in Darwin) rex_bin="/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";; Linux) rex_bin="$HOME/.local/bin/rex";; *) exit 0;; esac; unset REX_SERVER; "$rex_bin" config check && if "$rex_bin" --autostart=false server status >/dev/null 2>&1; then "$rex_bin" --autostart=false config reload; fi
---
# Load the stowed Rex keymap

After bootstrap or sync installs Rex and stows `~/.config/rex/init.lua`, check
it and reload any running local server. A server that is not running reads the
file on first start. See [Rex setup](../docs/setup/rex.md) for key choices and
client-side verification.
