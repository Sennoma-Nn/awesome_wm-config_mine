local awful = require("awful")
local beautiful = require("beautiful")

client.connect_signal("manage", function(c)
    if c.fullscreen or c.size_hints.user_position or c.size_hints.program_position then
        return
    end

    awful.placement.no_overlap(c)
    awful.placement.no_offscreen(c)
end)

local function update_border(c)
    if c == client.focus then
        c.border_color = beautiful.border_focus
    elseif c.marked then
        c.border_color = beautiful.border_marked
    else
        c.border_color = beautiful.border_normal
    end
end

client.connect_signal("focus", update_border)
client.connect_signal("unfocus", update_border)
client.connect_signal("manage", update_border)
client.connect_signal("property::marked", update_border)

client.connect_signal("mouse::enter", function(c)
    c:emit_signal("request::activate", "mouse_enter", { raise = false })
end)
