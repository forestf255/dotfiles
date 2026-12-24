-- Mirrors ~/.tmux.conf. A tmux window is a Rex tab, and a tmux pane is a Rex pane.
-- Run `rex config reload` after editing.

local function prefix(key, action, args)
  rex.bind("ctrl+a>" .. key, action, args)
end

-- Rex consumes the first ctrl+a, so press it twice to reach a tmux running inside Rex.
prefix("ctrl+a", "pane.send_key", { key = "ctrl+a" })
prefix("ctrl+space", "pane.send_key", { key = "ctrl+a" })

-- Tabs
prefix("t", "client.tab.new")
prefix("n", "client.tab.next")
prefix("p", "client.tab.previous")
prefix("ctrl+n", "client.tab.next")
prefix("ctrl+p", "client.tab.previous")
prefix("shift+n", "client.tab.move", { direction = "forward" })
prefix("shift+p", "client.tab.move", { direction = "backward" })
prefix(",", "client.tab.rename")
prefix("shift+7", "client.tab.close") -- &
for i = 1, 9 do
  prefix(tostring(i), "client.tab.goto", { index = i })
end

-- Sessions
prefix("c", "session.new")
prefix("shift+c", "session.new.on_host")
prefix("w", "session.switch")
prefix("shift+4", "session.rename") -- $
prefix("shift+9", "session.previous") -- (
prefix("shift+0", "session.next") -- )

-- Navigation
prefix("/", "client.sidebar.filter.focus")
prefix("a", "client.sidebar.activity.toggle")
prefix("b", "client.sidebar.toggle")
prefix("u", "client.tab.unread")
prefix("shift+;", "client.palette.toggle") -- :

-- Panes
prefix("v", "pane.split", { direction = "right" })
prefix("s", "pane.split", { direction = "down" })
prefix("shift+5", "pane.split", { direction = "right" }) -- %
prefix("shift+'", "pane.split", { direction = "down" }) -- "
prefix("f", "pane.zoom")
prefix("x", "pane.close")
prefix("o", "pane.focus_next")
prefix("shift+1", "pane.move_to_new_tab") -- !
prefix("shift+e", "pane.balance")
prefix("[", "pane.copy_mode.enter")
prefix("]", "pane.paste")

prefix("r", "client.config.reload")

local directions = { h = "left", j = "down", k = "up", l = "right" }

for key, direction in pairs(directions) do
  prefix(key, "pane.focus", { direction = direction })
  prefix("ctrl+" .. direction, "pane.resize", { direction = direction, amount = 1 })
  prefix("alt+" .. direction, "pane.resize", { direction = direction, amount = 5 })
end

-- Programs that do their own ctrl+h/j/k/l navigation, as in the is_vim check in ~/.tmux.conf.
local navigates_itself = {
  vi = true,
  vim = true,
  nvim = true,
  view = true,
  vimdiff = true,
  tmux = true,
}

for key, direction in pairs(directions) do
  rex.bind("ctrl+" .. key, function(ctx)
    local process = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
    local foreground = process and process.foreground
    if foreground and navigates_itself[foreground.name] then
      return false
    end
    rex.session.focus_direction{ direction = direction, wrap = true }
    return true
  end)
end
