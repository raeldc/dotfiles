---
id: 0029-netbird-cli-service
kind: inferential
platform: linux
optional: true
---

# NetBird CLI + system service

**Optional** — a per-machine decision made at sync time (`optional: true`).
NetBird is only wanted on machines that need the work VPN; `bin/sync` asks the
operator whether to apply it on the machine being synced. The brew CLI installs
everywhere (`manifests/homebrew.json`); the daemon service and registration
below apply only where the operator opts in.

The manifest installs the `netbirdio/tap/netbird` CLI on Linux (added in
`manifests/homebrew.json`). The CLI alone is not enough: `netbird up` talks to a
root daemon over `/var/run/netbird.sock`, and the daemon needs root because the
kernel WireGuard interface requires `CAP_NET_ADMIN`.

## Lessons learned (debby, 2026-12-06)

A rootless foreground attempt (`netbird up -F --config ~/.config/netbird/...`)
**did register the peer** (consuming a single-use setup key — the dashboard peer
appears immediately) and then looped forever because the tunnel can't come up
without root. The play is therefore: **service first, register second.**

1. Root service (needs root once; the operator can `su` on sudo-less boxes):
   `systemctl stop netbird 2>/dev/null; /home/linuxbrew/.linuxbrew/bin/netbird service install && systemctl enable --now netbird`
2. Register with a setup key through the root daemon — as the normal user, never
   with `-k/--setup-key` (shell history); use a key file:
   `netbird up --setup-key-file ~/.keys/netbird/<key-file> -m https://netbird.psmnd.org:443`
3. If a rootless attempt already registered the peer and spent the key, don't
   mint a new one: the rootless config holds the registered machine key.
   Copy it over and the root daemon resumes as the same peer:
   `cp ~/.config/netbird/config.json /var/lib/netbird/default.json` (as root,
   `chown root:root`, `chmod 600`), `systemctl restart netbird`. The peer is
   matched by WireGuard public key, no re-registration. Then remove the
   rootless leftovers (`~/.config/netbird`, `~/.local/state/netbird`).
4. Verify as the normal user (no sudo): `netbird status` should show
   `Management: Connected`, `Interface type: Kernel`, and the FQDN.

State lives in `/var/lib/netbird` (root-owned); `netbird.service` is enabled, so
the tunnel reconnects automatically at every boot.
