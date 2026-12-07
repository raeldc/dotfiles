-- Herdr uses Ctrl+B before multiplexer commands. Forward Neovim's modified
-- keys explicitly so client defaults (including macOS Option behavior) can't
-- turn them into Rex commands or composed characters.
for _, key in ipairs({
	"ctrl+s", "alt+z",
	"alt+b", "alt+shift+b", "alt+p", "alt+shift+p", "shift+space",
}) do
	rex.bind(key, "pane.send_key", { key = key })
end

rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Tabs
rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>shift+t", "client.tab.rename")
rex.bind("ctrl+b>,", "client.tab.rename")
rex.bind("ctrl+b>p", "client.tab.previous")
rex.bind("ctrl+b>n", "client.tab.next")
rex.bind("alt+[", "client.tab.previous")
rex.bind("alt+]", "client.tab.next")
rex.bind("alt+shift+j", "client.tab.next")
rex.bind("alt+shift+k", "client.tab.previous")
rex.bind("ctrl+b>shift+x", "client.tab.close")

-- Panes
local directions = { h = "left", j = "down", k = "up", l = "right" }
rex.mode("resize", { exclusive = true })
rex.bind("ctrl+b>r", "client.mode.enter", { name = "resize" })
rex.bind("resize/enter", "client.mode.exit")
for key, direction in pairs(directions) do
	rex.bind("ctrl+b>" .. key, "pane.focus", { direction = direction, wrap = false })
	rex.bind("ctrl+b>" .. direction, "pane.focus", { direction = direction, wrap = false })
	rex.bind("alt+" .. key, "pane.focus", { direction = direction, wrap = false })
	rex.bind("ctrl+b>shift+" .. key, "pane.move", { direction = direction })
	rex.bind("resize/" .. key, "pane.resize", { direction = direction })
	rex.bind("resize/" .. direction, "pane.resize", { direction = direction })
end
rex.bind("ctrl+b>tab", "pane.focus_next")
rex.bind("ctrl+b>o", "pane.focus_next")
rex.bind("ctrl+b>shift+tab", "pane.focus_previous")
rex.bind("ctrl+b>v", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>shift+'", "pane.split", { direction = "down" }) -- "
rex.bind("ctrl+b>x", "pane.close")
rex.bind("ctrl+b>shift+p", "pane.rename")
rex.bind("ctrl+b>z", "pane.zoom")
rex.bind("ctrl+b>[", "pane.copy_mode.enter")

-- Herdr workspaces are Rex sessions. Numbering follows the active server's
-- session order. Shift+5 is session 5 (also % on a US keyboard).
rex.bind("ctrl+b>w", "session.switch")
rex.bind("ctrl+b>shift+n", "session.new")
rex.bind("ctrl+b>shift+w", "session.rename")
rex.bind("ctrl+b>shift+d", "session.close")
rex.bind("ctrl+b>alt+k", "session.previous")
rex.bind("ctrl+b>alt+j", "session.next")
rex.bind("alt+shift+h", "session.previous")
rex.bind("alt+shift+l", "session.next")
rex.action {
	name = "select_session_by_index",
	title = "Go to Session by Number",
	args = { index = "integer" },
	run = function(_, args)
		local result, err = rex.call("session.list")
		if not result then error(err, 0) end
		local session = (result.sessions or {})[args.index]
		if session then
			rex.client.queue("session.select", { session_id = session.session_id })
		end
	end,
}
for index = 1, 9 do
	rex.bind("ctrl+b>" .. index, "client.tab.goto", { index = index })
	rex.bind("ctrl+b>shift+" .. index, "select_session_by_index", { index = index })
end

-- Hosts
rex.bind("cmd+shift+[", "client.host.switch")
rex.bind("cmd+shift+]", "client.host.switch")

rex.bind("ctrl+b>g", "pane.go_to")
rex.bind("cmd+s", "client.sidebar.toggle")
rex.bind("ctrl+b>b", "client.sidebar.toggle")
rex.bind("ctrl+b>a", "client.sidebar.activity.toggle")
rex.bind("ctrl+b>shift+/", "client.palette.toggle")
rex.bind("ctrl+b>s", "client.settings")
rex.bind("ctrl+b>shift+r", "client.config.reload")
