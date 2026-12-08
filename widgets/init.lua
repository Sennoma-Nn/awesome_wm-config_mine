local awful = require("awful")

local M = {}

function M.taglist(screen, buttons)
    return awful.widget.taglist({
        screen = screen,
        filter = awful.widget.taglist.filter.all,
        buttons = buttons,
    })
end

function M.tasklist(screen, buttons)
    return require("widgets.tasklist")(screen, buttons)
end

return M
