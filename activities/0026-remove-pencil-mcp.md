---
id: 0026-remove-pencil-mcp
kind: inferential
platform: mac
---
# Remove Pencil MCP registrations

Remove the `pencil` server from user-level MCP configuration wherever present:

- OpenCode: `mcp.pencil` (older config) or `mcp.servers.pencil` in
  `~/.config/opencode/opencode.json`.
- Claude Code: `claude mcp remove --scope user pencil`. For BFFS accounts,
  run the underlying Claude CLI with `CLAUDE_CONFIG_DIR` pointing at each
  account directory under `~/Library/Application Support/bffs/sessions`.
- Codex: `codex mcp remove pencil`.
- VS Code: `servers.pencil` in `~/Library/Application Support/Code/User/mcp.json`.
- Kiro: `mcpServers.pencil` in `~/.kiro/settings/mcp.json`.

The tracked VS Code settings turn off the Pencil extension's configurable MCP
integrations. Pencil 0.6.28 can still recreate the VS Code server on startup
while the extension is enabled; its own VS Code registration has no setting.

Verify that `opencode mcp list` and `codex mcp list` no longer list Pencil, and
that the other files no longer contain a Pencil server entry.
