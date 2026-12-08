local naughty = require("naughty")
local history = require("config.notifications.history")
local dnd = require("config.notifications.dnd")
local desktop = require("config.notifications.desktop")
local rofi = require("config.notifications.rofi")

local M = {}
local original_notify = naughty.notify

function naughty.notify(args)
    local notification = not dnd.enabled() and original_notify(args) or nil
    history.add(args)
    return notification
end

function M.history()
    return history.list()
end

function M.dnd()
    return dnd.enabled()
end

function M.toggle_dnd()
    dnd.toggle()
end

function M.focus(entry)
    return desktop.focus(entry)
end

function M.open()
    rofi.open()
end

return M
