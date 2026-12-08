-- Migrated from ~/.tmux.conf, ~/.config/better-tmux/index.tsx and the tmux
-- defaults. Prefix is ctrl+d. tmux window = Rex tab, tmux pane = Rex pane.
local P = "ctrl+d>"

local function bind(key, action, args)
  rex.bind(P .. key, action, args)
end

-- Prefix and config
bind("ctrl+d", "pane.send_key", { key = "ctrl+d" }) -- send-prefix
bind("r", "client.config.reload")
bind("shift+r", "client.config.reload") -- tmux-sensible

-- Splits (better-tmux: \ and -, tmux defaults: % and ")
bind("\\", "pane.split", { direction = "right" })
bind("-", "pane.split", { direction = "down" })
bind("shift+5", "pane.split", { direction = "right" })
bind("shift+'", "pane.split", { direction = "down" })

-- Pane focus (better-tmux hjkl, tmux arrows and o)
bind("h", "pane.focus", { direction = "left" })
bind("j", "pane.focus", { direction = "down" })
bind("k", "pane.focus", { direction = "up" })
bind("l", "pane.focus", { direction = "right" })
bind("left", "pane.focus", { direction = "left" })
bind("down", "pane.focus", { direction = "down" })
bind("up", "pane.focus", { direction = "up" })
bind("right", "pane.focus", { direction = "right" })
bind("o", "pane.focus_next")

-- Pane resize (better-tmux H/L by 15, tmux ctrl+arrows by 1, alt+arrows by 5)
bind("shift+h", "pane.resize", { direction = "left", amount = 15 })
bind("shift+l", "pane.resize", { direction = "right", amount = 15 })
for _, dir in ipairs({ "left", "down", "up", "right" }) do
  bind("ctrl+" .. dir, "pane.resize", { direction = dir, amount = 1 })
  bind("alt+" .. dir, "pane.resize", { direction = dir, amount = 5 })
end
bind("shift+e", "pane.balance") -- select-layout -E

-- Panes
bind("z", "pane.zoom")
bind("x", "pane.close")
bind("shift+1", "pane.move_to_new_tab") -- ! break-pane

-- Tabs (tmux windows)
bind("c", "client.tab.new")
bind("n", "client.tab.next")
bind("ctrl+n", "client.tab.next")
bind("p", "client.tab.previous")
bind("ctrl+p", "client.tab.previous")
bind(",", "client.tab.rename")
bind("shift+7", "client.tab.close") -- & kill-window
for i = 1, 9 do -- base-index 1
  bind(tostring(i), "client.tab.goto", { index = i })
end

-- Sessions
bind("s", "session.switch")
bind("w", "session.switch")
bind("shift+4", "session.rename") -- $
bind("shift+9", "session.previous") -- (
bind("shift+0", "session.next") -- )

-- Copy mode, paste, scrollback
bind("[", "pane.copy_mode.enter")
bind("]", "pane.paste")
bind("pageup", "client.scroll.page_up")

-- Prompt and help
bind("shift+;", "client.palette.toggle") -- : command-prompt
bind("shift+/", "client.key_hints.show") -- ? list-keys
