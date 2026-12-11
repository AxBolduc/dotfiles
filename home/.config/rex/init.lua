-- Rex config migrated from tmux, Ghostty and iTerm2.

-- tmux (~/.config/tmux/tmux.conf), prefix ctrl+a (prefix2 C-a, tmux.conf:26)
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" }) -- tmux.conf:29 (send-prefix: passes ctrl+a through)
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>x", "client.tab.close")
-- client.tab.next crosses into the next session; this one wraps within the current session.
rex.action({
	name = "session_tab_next",
	title = "Next Tab in Session",
	run = function(ctx)
		local view, err = rex.session.view({ session_id = ctx.session_id })
		if not view then
			rex.log("error", "session_tab_next: " .. tostring(err))
			return
		end
		local windows = view.windows or {}
		if #windows < 2 then
			return
		end
		-- The app tracks its own selected tab, so find the one holding the focused block.
		local current
		for i, w in ipairs(windows) do
			for _, layer in ipairs(w.layers or {}) do
				for _, b in ipairs(layer.blocks or {}) do
					if b.block_id == ctx.block_id then
						current = i
					end
				end
			end
		end
		if not current then
			for i, w in ipairs(windows) do
				if w.window_id == view.active_window_id then
					current = i
				end
			end
		end
		current = current or 1
		local target = windows[current % #windows + 1]
		rex.client.queue("session.select", { session_id = view.session_id, window_id = target.window_id })
	end,
})
rex.bind("ctrl+a>n", "session_tab_next")

rex.bind("ctrl+a>ctrl+c", "session.new") -- tmux.conf:67
rex.bind("ctrl+a>-", "pane.split", { direction = "down" }) -- tmux.conf:82
rex.bind("ctrl+a>shift+-", "pane.split", { direction = "right" }) -- tmux.conf:80
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" }) -- tmux.conf:81
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" }) -- tmux.conf:82
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" }) -- tmux.conf:83
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" }) -- tmux.conf:84
rex.bind("repeat/l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>shift+.", "pane.move", { direction = "down" }) -- tmux.conf:85
rex.bind("ctrl+a>shift+,", "pane.move", { direction = "up" }) -- tmux.conf:86
rex.bind("ctrl+a>shift+h", "pane.resize", { amount = 2, direction = "left" }) -- tmux.conf:92
rex.bind("repeat/shift+h", "pane.resize", { amount = 2, direction = "left" })
rex.bind("ctrl+a>shift+j", "pane.resize", { amount = 2, direction = "down" }) -- tmux.conf:93
rex.bind("repeat/shift+j", "pane.resize", { amount = 2, direction = "down" })
rex.bind("ctrl+a>shift+k", "pane.resize", { amount = 2, direction = "up" }) -- tmux.conf:94
rex.bind("repeat/shift+k", "pane.resize", { amount = 2, direction = "up" })
rex.bind("ctrl+a>shift+l", "pane.resize", { amount = 2, direction = "right" }) -- tmux.conf:95
rex.bind("repeat/shift+l", "pane.resize", { amount = 2, direction = "right" })
rex.bind("repeat/ctrl+h", "client.tab.previous")
rex.bind("repeat/ctrl+l", "client.tab.next")

rex.bind("ctrl+a>s", "session.switch")
rex.bind("ctrl+a>r", "session.rename")
