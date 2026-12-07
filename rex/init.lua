-- Bind C-s send-prefix -> leader pressed twice sends a literal ctrl+s
rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })
rex.bind("ctrl+s>s", "session.switch")

-- Splits and panes (tmux: bind '"' / bind %)
rex.bind("ctrl+s>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+s>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+s>x", "client.close")
rex.bind("ctrl+s>c", "client.tab.new")

-- Vim-style pane selection with the leader
rex.bind("ctrl+s>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+s>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+s>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+s>l", "pane.focus", { direction = "right" })

-- Switch tabs
rex.bind("shift+left", "client.tab.previous")
rex.bind("shift+right", "client.tab.next")
rex.bind("alt+shift+h", "client.tab.previous")
rex.bind("alt+shift+l", "client.tab.next")

-- Jump to tab N with leader+N (replaces base-index 1)
for i = 1, 9 do
	rex.bind("ctrl+s>" .. i, "client.tab.goto", { index = i })
end
