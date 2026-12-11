---
id: 0026-infra-host-hardening
kind: deterministic
platform: global
hosts: debby
run: [ "$(hostname -s)" = debby ] && { NVM_DIR="$HOME/.nvm"; [ -s /home/linuxbrew/.linuxbrew/opt/nvm/nvm.sh ] && . /home/linuxbrew/.linuxbrew/opt/nvm/nvm.sh; nvm use default >/dev/null 2>&1; for p in @playwright/mcp apidog-mcp-server nx-mcp @tessl/cli; do [ -d "$(npm root -g 2>/dev/null)/$p" ] && npm uninstall -g "$p"; done; }; mountpoint -q /media/psf/iCloud 2>/dev/null && sudo -n umount /media/psf/iCloud 2>/dev/null; if [ -f /etc/sudoers.d/rael-admin ]; then sudo -n rm -f /etc/sudoers.d/rael-admin; fi; true
---
# Infra-only hardening for the debby host

Scoped to **debby** via `hosts: debby` (the run command keeps the same
hostname guard so direct invocations stay safe elsewhere).

debby (Debian 13 arm64 Parallels guest) is infrastructure-only — no
development happens on it. Applied on 2026-11-11 at the operator's request:

1. **Dev-only npm globals removed** (`@playwright/mcp`, `apidog-mcp-server`,
   `nx-mcp`, `@tessl/cli`) — browser automation, API testing, monorepo
   tooling; zero infra value, and Nx's npm packages have a real 2025
   supply-chain breach in their history. `manifests/npm.json` is untouched
   on purpose: dev machines still get them. The hostname guard keeps this
   activity a no-op elsewhere, and on debby it re-removes them after each
   `bin/sync` (sync runs `bin/npm-install` before activities, so the
   manifest delta would otherwise reinstall them here).
2. **Parallels iCloud shared folder unmounted** — a compromised guest must
   not reach host iCloud data. The guest-side unmount only clears the
   current boot; the persistent fix is on the Mac host: VM configuration →
   Sharing → uncheck iCloud. The `Herdr` shared folder stays.
3. **Passwordless sudo dropped** — the `/etc/sudoers.d/rael-admin` NOPASSWD
   drop-in (created for greenfield setup) is removed. It was the biggest
   standing risk: any process running as `rael-admin` (a compromised npm
   CLI or agent) would get instant root. sudo now requires a TTY password.

The run command is idempotent: the npm uninstall is guarded on each
package's global dir, the umount on the mountpoint, and the sudoers rm on
the file's existence — so on machines without these it is a no-op.

Related but intentionally NOT part of this activity: sshd is still
`PasswordAuthentication yes`; flipping it to key-only is a separate
operator decision.
