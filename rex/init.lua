-- Rex config (read by the Rex server). After editing: rex config reload

-- cmd+k clears the screen, like in Ghostty
rex.bind("cmd+k", "pane.send_key", { key = "ctrl+l" })

-- Change Session moves from cmd+k to shift+cmd+k
rex.bind("shift+cmd+k", "session.switch")
