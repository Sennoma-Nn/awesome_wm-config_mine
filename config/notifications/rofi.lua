local awful = require("awful")
local gears = require("gears")
local history = require("config.notifications.history")
local desktop = require("config.notifications.desktop")

local M = {}

function M.open()
    local function one_line(value)
        return value:gsub("[\r\n\t]+", " ")
    end

    local entries = {}
    local lines = {}

    for i, entry in ipairs(history.list()) do
        entries[i] = entry

        local time = os.time() - entry.time < 86400 and os.date("%H:%M", entry.time) or os.date("%m/%d %H:%M", entry.time)

        lines[#lines + 1] = string.format("[%d] %s  %s  %s — %s", i, one_line(entry.app_name), time, one_line(entry.title), one_line(entry.text))
    end

    if #lines == 0 then
        lines[1] = "No notifications"
    end

    local path = gears.filesystem.get_cache_dir() .. "awesome-mine-notifications.txt"
    local file = io.open(path, "w")

    if not file then
        return
    end

    file:write(table.concat(lines, "\n"), "\n")
    file:close()

    awful.spawn.easy_async({
        gears.filesystem.get_configuration_dir() .. "configuration/rofi-notifications.csh",
        path,
    }, function(stdout)
        local index = tonumber(stdout:match("^%s*%[(%d+)%]"))
        if index and entries[index] then
            desktop.focus(entries[index])
        end
    end)
end

return M
