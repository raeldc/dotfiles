---
id: 0028-rex-option-navigation
kind: deterministic
platform: global
run: case "$(uname -s)" in Darwin) rex_bin="/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";; Linux) rex_bin="$HOME/.local/bin/rex";; *) exit 0;; esac; unset REX_SERVER; "$rex_bin" config check && if "$rex_bin" --autostart=false server status >/dev/null 2>&1; then "$rex_bin" --autostart=false config reload; fi
---
# Load Rex's direct Option navigation shortcuts

After Stow updates the config, reload the local Rex server so Option+H/J/K/L
focuses panes and Option+[ / Option+] switches Rex tabs. Neovim keeps Tab and
Shift+Tab for buffer navigation.
