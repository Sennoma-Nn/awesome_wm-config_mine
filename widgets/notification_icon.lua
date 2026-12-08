local awful = require("awful")
local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")
local notifications = require("config.notifications")
local glyph_widget = require("widgets.glyph")
local shape = require("widgets.shape")

local dpi = beautiful.xresources.apply_dpi

return function()
    local glyph = glyph_widget.new()

    local glyph_centered = wibox.container.place(glyph)
    glyph_centered.halign = "center"
    glyph_centered.valign = "center"

    local button = wibox.container.background()
    button.bg = beautiful.bg_transparent
    button.shape = shape.rounded(beautiful.corner_radius)
    button:set_widget(wibox.container.margin(glyph_centered, dpi(4), dpi(4), 0, 0))
    button:buttons(gears.table.join(
        awful.button({}, 1, function()
            notifications.open()
        end),
        awful.button({}, 3, function()
            notifications.toggle_dnd()
        end)
    ))

    local function update()
        local icon

        if notifications.dnd() then
            icon = "󱏧"
        else
            icon = #notifications.history() > 0 and "󱅫" or "󰂚"
        end

        glyph.markup = string.format("<span color='%s'>%s</span>", beautiful.fg_normal, icon)
    end

    awesome.connect_signal("notifications::changed", update)
    awesome.connect_signal("notifications::dnd", update)
    update()

    return button
end
