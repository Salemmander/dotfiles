-- Rex config migrated from tmux and kitty.

-- tmux (~/.config/tmux/tmux.keys.conf), prefix ctrl+a
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("alt+d", "pane.split", { direction = "right" })
rex.bind("alt+shift+d", "pane.split", { direction = "down" })
rex.bind("alt+h", "pane.focus", { direction = "left" })
rex.bind("alt+j", "pane.focus", { direction = "down" })
rex.bind("alt+k", "pane.focus", { direction = "up" })
rex.bind("alt+l", "pane.focus", { direction = "right" })
rex.bind("ctrl+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("alt+shift+h", "client.tab.previous")
rex.bind("alt+shift+l", "client.tab.next")
rex.bind("alt+n", "client.tab.new")
rex.bind("alt+w", "pane.close")
rex.bind("alt+f", "pane.zoom")

-- Move panes: ctrl+alt+hjkl (same layout as alt+hjkl focus and ctrl+hjkl resize)
rex.bind("ctrl+alt+h", "pane.move", { direction = "left" })
rex.bind("ctrl+alt+j", "pane.move", { direction = "down" })
rex.bind("ctrl+alt+k", "pane.move", { direction = "up" })
rex.bind("ctrl+alt+l", "pane.move", { direction = "right" })

-- cmd+s: tree of sessions, tabs and panes (same as cmd+p)
rex.bind("cmd+s", "pane.go_to")
