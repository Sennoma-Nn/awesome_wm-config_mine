local naughty = require("naughty")

local M = {}
local enabled = false

function M.enabled()
    return enabled
end

function M.toggle()
    enabled = not enabled

    if enabled then
        naughty.destroy_all_notifications()
    end

    awesome.emit_signal("notifications::dnd", enabled)
    awesome.emit_signal("notifications::changed")
end

return M
