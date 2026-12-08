local awful = require("awful")
local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")
local hover_background = require("widgets.hover_background")

local dpi = beautiful.xresources.apply_dpi
local icon_size = dpi(90)

local ui = {}

local function clickable(widget)
    return hover_background.wrap(widget)
end

function ui.build_button(icon, action)
    local image = wibox.widget.imagebox(icon)
    local padding = wibox.container.margin(image)
    padding.top = dpi(16)
    padding.bottom = dpi(16)
    padding.left = dpi(16)
    padding.right = dpi(16)

    local button = clickable(padding)
    button.shape = gears.shape.circle
    button.forced_width = icon_size
    button.forced_height = icon_size
    button:buttons(gears.table.join(awful.button({}, 1, action)))

    local wrapper = wibox.container.margin(button)
    wrapper.left = dpi(24)
    wrapper.right = dpi(24)
    return wrapper
end

return ui
