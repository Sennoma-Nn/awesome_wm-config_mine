local xresources = require("beautiful.xresources")
local dpi = xresources.apply_dpi

local font = "ZevHei, CaskaydiaCove Nerd Font Mono 10"

local M = {
    font = font,
    narrow_font = "PT Sans Narrow, " .. font .. " @wdth=75",
    icon_font = "CaskaydiaCove Nerd Font 10",

    bar_height = dpi(30),
    corner_radius = dpi(8),
    gaps = dpi(4),
    border_width = dpi(2),
    notification_border_width = dpi(2),
    taglist_square_size = dpi(4),
    systray_icon_size = dpi(16),
    systray_icon_spacing = dpi(8),
    animation_duration = 0.1,
}

return M
