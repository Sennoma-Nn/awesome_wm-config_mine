local awful = require("awful")
local wibox = require("wibox")
local beautiful = require("beautiful")
local shape = require("widgets.shape")

local dpi = beautiful.xresources.apply_dpi

local pill_shape = shape.rounded(beautiful.corner_radius)

return function(screen, buttons)
    local layout = wibox.layout.fixed.horizontal()
    layout.spacing = dpi(8)

    return awful.widget.tasklist({
        screen = screen,
        filter = awful.widget.tasklist.filter.currenttags,
        buttons = buttons,
        layout = layout,
        style = {
            shape = pill_shape,
            shape_focus = pill_shape,
            shape_urgent = pill_shape,
            shape_minimized = pill_shape,
            spacing = dpi(8),
        },
        widget_template = {
            {
                {
                    id = "text_role",
                    align = "center",
                    widget = wibox.widget.textbox,
                },
                left = dpi(10),
                right = dpi(10),
                top = dpi(4),
                bottom = dpi(4),
                widget = wibox.container.margin,
            },
            id = "background_role",
            widget = wibox.container.background,
        },
    })
end
