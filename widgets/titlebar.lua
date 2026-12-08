local awful = require("awful")
local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")
local hover_background = require("widgets.hover_background")

local dpi = beautiful.xresources.apply_dpi

local function wants_frame(c)
    if c.requests_no_titlebar then
        return false
    end

    local ctype = c.type or "normal"
    return ctype == "normal" or ctype == "dialog"
end

local function circle_button(button)
    button.forced_width = dpi(22)
    button.forced_height = dpi(22)

    local place = wibox.container.place(button)
    place.halign = "center"
    place.valign = "center"

    return hover_background.wrap(place, {
        shape = gears.shape.circle,
        width = dpi(22),
        height = dpi(22),
        targets = { button },
    })
end

local function create_left_titlebar(c)
    local drag_widget = wibox.container.background()
    drag_widget:buttons(gears.table.join(
        awful.button({}, 1, function()
            c:emit_signal("request::activate", "titlebar", { raise = true })
            awful.mouse.client.move(c)
        end),
        awful.button({}, 3, function()
            c:emit_signal("request::activate", "titlebar", { raise = true })
            awful.mouse.client.resize(c)
        end)
    ))

    awful
        .titlebar(c, {
            size = dpi(32),
            position = "left",
        })
        :setup({
            {
                wibox.layout.margin(circle_button(awful.titlebar.widget.closebutton(c)), dpi(5), dpi(5), dpi(11), dpi(5)),
                wibox.layout.margin(circle_button(awful.titlebar.widget.minimizebutton(c)), dpi(5), dpi(5), dpi(4), dpi(5)),
                wibox.layout.margin(circle_button(awful.titlebar.widget.maximizedbutton(c)), dpi(5), dpi(5), dpi(4), dpi(5)),
                layout = wibox.layout.fixed.vertical,
            },
            drag_widget,
            nil,
            layout = wibox.layout.align.vertical,
        })
end

client.connect_signal("manage", function(c)
    if wants_frame(c) then
        create_left_titlebar(c)
    end
end)

client.connect_signal("property::motif_wm_hints", function(c)
    if c.requests_no_titlebar then
        awful.titlebar.hide(c, "left")
    end
end)
