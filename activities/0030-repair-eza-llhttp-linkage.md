---
id: 0030-repair-eza-llhttp-linkage
kind: deterministic
platform: linux
run: if command -v brew >/dev/null 2>&1 && eza --version 2>&1 | grep -Fq 'libllhttp.so.9.4: cannot open shared object file'; then command brew upgrade libgit2 && eza --version; fi
---

# Repair eza after the llhttp upgrade

The shell aliases `ls` to `eza`. On Linux, Homebrew's `libgit2` 1.9.7_2
requires `libllhttp.so.9.4`, which is no longer on its library search path
after Homebrew switches to llhttp 9.5. Upgrading `libgit2` to 1.9.7_3
restores the linkage. Run the upgrade only when `eza` reports this error.
