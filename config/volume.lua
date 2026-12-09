local command = require("config.command")

local M = {}
local busy = false
local pending = 0

local function flush()
    if busy or pending == 0 then
        return
    end

    busy = true
    local delta = pending
    pending = 0

    command.easy_async({ "pactl", "get-sink-volume", "@DEFAULT_SINK@" }, function(stdout)
        local level = tonumber(stdout:match("(%d+)%%")) or 0
        local target = math.max(0, math.min(100, level + delta))
        local raw = math.ceil(target * 65536 / 100)

        command.easy_async({ "pactl", "set-sink-volume", "@DEFAULT_SINK@", tostring(raw) }, function()
            busy = false
            awesome.emit_signal("volume_change")
            flush()
        end)
    end)
end

function M.adjust(delta)
    pending = pending + delta
    flush()
end

return M
