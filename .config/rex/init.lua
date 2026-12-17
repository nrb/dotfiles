-- tmux prefix: ctrl+a
-- Send ctrl+a itself to programs that need it
rex.bind("ctrl+a>ctrl+b", "pane.send_key", { key = "ctrl+a" })

-- Splits
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>h", "pane.split", { direction = "down" })

-- Reload config
rex.bind("ctrl+a>shift+r", "client.config.reload")

-- Pane focus
rex.bind("ctrl+a>ctrl+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>ctrl+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>ctrl+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>ctrl+l", "pane.focus", { direction = "right" })

-- New session
rex.bind("ctrl+a>ctrl+shift+n", "session.new")

-- Pane resize
rex.bind("ctrl+a>shift+k", "pane.resize", { amount = 15, direction = "up" })
rex.bind("ctrl+a>shift+j", "pane.resize", { amount = 15, direction = "down" })
rex.bind("ctrl+a>shift+l", "pane.resize", { amount = 15, direction = "right" })
rex.bind("ctrl+a>shift+h", "pane.resize", { amount = 15, direction = "left" })
