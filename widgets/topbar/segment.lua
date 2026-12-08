local wibox = require("wibox")
local beautiful = require("beautiful")
local shape = require("widgets.shape")

local dpi = beautiful.xresources.apply_dpi

local M = {
    gap = dpi(8),
}

function M.make(content)
    local margin = wibox.container.margin()
    margin.left = M.gap
    margin.right = M.gap
    margin:set_widget(content)

    local bg = wibox.container.background()
    bg.bg = beautiful.bg_dark
    bg.shape = shape.rounded(beautiful.corner_radius)
    bg:set_widget(margin)

    return bg
end

return M
