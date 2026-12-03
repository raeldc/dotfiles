# Install Log

- 2026-03-20: Installed `plannotator` v0.14.3 via `curl -fsSL https://plannotator.ai/install.sh | sh`
- 2026-03-28: Installed `hugo` v0.159.1 via `brew install hugo`
- 2026-08-15: Installed `@earendil-works/pi-coding-agent` v0.84.2 via `npm install -g @earendil-works/pi-coding-agent`
- 2026-08-16: Installed Parallels Tools v26.4.1.57516 from the tools ISO (`prlctl installtools` on the Mac host, then `sudo /mnt/cdrom/install` in the guest) — see activity `0011-install-parallels-tools`
- 2026-08-21: Installed herdr plugin `jhochenbaum.hunkdiff` v0.1.0 (hunk diff viewer integration) via `herdr plugin install jhochenbaum/herdr-hunk-diff --yes` — see activity `0016-install-herdr-hunkdiff-plugin`
- 2026-09-12: Installed `bffs` v0.3.0 from the official checksummed GitHub release; `bin/bffs-install` pins and reapplies it plus the Claude shim during bootstrap/sync.
- 2026-12-04: Installed Superlogical Rex server v1.0.1 on Linux from its stable, checksum-verified user installer (`sh install.sh --user --channel stable` from `https://pkgs.superlogical.com/rex/install.sh`). `bin/rex-install` provisions it during bootstrap/sync. On macOS, `rex-app` in the Homebrew manifest provides the app, server, and CLI.
