local awful = require("awful")
local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")
local volume = require("config.volume")
local glyph_widget = require("widgets.glyph")
local shape = require("widgets.shape")
local command = require("config.command")

local dpi = beautiful.xresources.apply_dpi

local glyph = glyph_widget.new()

local label = wibox.widget.textbox()
label.font = beautiful.font
label.valign = "center"
label.forced_height = dpi(16)
label.text = "0%"

local content = wibox.layout.fixed.horizontal()
content.spacing = dpi(4)
content.forced_height = dpi(16)
content:add(glyph)
content:add(label)

local content_centered = wibox.container.place(content)
content_centered.halign = "center"
content_centered.valign = "center"

local button = wibox.container.background()
button.bg = beautiful.bg_transparent
button.shape = shape.rounded(beautiful.corner_radius)
button:set_widget(wibox.container.margin(content_centered, dpi(4), dpi(4), 0, 0))
button:buttons(gears.table.join(
    awful.button({}, 4, function()
        volume.adjust(5)
    end),
    awful.button({}, 5, function()
        volume.adjust(-5)
    end)
))

local function apply_volume(stdout)
    local level = tonumber(stdout:match("(%d+)%%")) or 0

    command.easy_async({ "pactl", "get-sink-mute", "@DEFAULT_SINK@" }, function(mute_stdout)
        local muted = mute_stdout:match("Mute:%s*yes") ~= nil

        local icon

        if muted then
            icon = " "
        elseif level == 0 then
            icon = " "
        elseif level < 50 then
            icon = " "
        elseif level < 100 then
            icon = " "
        else
            icon = " "
        end

        glyph.markup = string.format("<span color='%s'>%s</span>", beautiful.fg_normal, icon)
        label.text = level .. "%"
    end)
end

local function refresh()
    command.easy_async({ "pactl", "get-sink-volume", "@DEFAULT_SINK@" }, apply_volume)
end

awesome.connect_signal("volume_change", refresh)

command.watch({ "pactl", "get-sink-volume", "@DEFAULT_SINK@" }, 2, function(_, stdout)
    apply_volume(stdout)
end, button)

refresh()

return button
