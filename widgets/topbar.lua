local awful = require("awful")
local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")
local widgets = require("widgets.init")
local volume = require("widgets.volume")
local notification_icon = require("widgets.notification_icon")
local segment = require("widgets.topbar.segment")

local dpi = beautiful.xresources.apply_dpi

local M = {}

local bar_margin = dpi(10)
local bar_height = beautiful.wibar_height
local segment_gap = segment.gap
local segment_border = dpi(2)

local function place_bar(s)
    local wb = s.mywibox
    if not wb then
        return
    end

    wb.x = s.geometry.x + bar_margin - segment_border
    wb.y = s.geometry.y + bar_margin - segment_border
    wb.width = s.geometry.width - bar_margin * 2 + segment_border * 2
end

local function update_visibility(s)
    local hide = false
    for _, c in ipairs(s.clients) do
        if c.fullscreen then
            hide = true
            break
        end
    end

    if s.mywibox then
        s.mywibox.visible = not hide
    end
end

function M.create(s, opts)
    s.mytaglist = widgets.taglist(s, opts.taglist_buttons)
    s.mytasklist = widgets.tasklist(s, opts.tasklist_buttons)

    s.mylayoutbox = awful.widget.layoutbox(s)
    s.mylayoutbox:buttons(gears.table.join(
        awful.button({}, 1, function()
            awful.layout.inc(1)
        end),
        awful.button({}, 3, function()
            awful.layout.inc(-1)
        end),
        awful.button({}, 4, function()
            awful.layout.inc(1)
        end),
        awful.button({}, 5, function()
            awful.layout.inc(-1)
        end)
    ))

    local layoutbox_box = wibox.container.constraint()
    layoutbox_box.strategy = "exact"
    layoutbox_box.width = dpi(16)
    layoutbox_box.height = dpi(16)
    layoutbox_box:set_widget(s.mylayoutbox)

    local layoutbox_centered = wibox.container.place(layoutbox_box)
    layoutbox_centered.halign = "center"
    layoutbox_centered.valign = "center"

    local left_content = wibox.layout.fixed.horizontal()
    left_content.spacing = segment_gap
    left_content:add(segment.make(layoutbox_centered))
    left_content:add(segment.make(s.mytaglist))

    local systray = wibox.widget.systray()
    systray:set_base_size(beautiful.systray_icon_size)

    local systray_box = wibox.container.constraint()
    systray_box.strategy = "exact"
    systray_box.height = beautiful.systray_icon_size
    systray_box:set_widget(systray)

    local systray_centered = wibox.container.place(systray_box)
    systray_centered.halign = "center"
    systray_centered.valign = "center"

    local right_content = wibox.layout.fixed.horizontal()
    right_content.spacing = segment_gap
    right_content:add(segment.make(notification_icon()))
    right_content:add(segment.make(volume))
    right_content:add(segment.make(systray_centered))
    right_content:add(segment.make(wibox.widget.textclock("<span font='" .. beautiful.title_font .. "'>%d  <sup><b>%b</b></sup>  %I : %M : %S  <sub><b>%p</b></sub></span>", 1)))

    s.mywibox = wibox({
        screen = s,
        height = bar_height,
        bg = beautiful.wibar_bg,
        fg = beautiful.wibar_fg,
        ontop = true,
        visible = false,
        type = "dock",
    })
    place_bar(s)
    s.mywibox:struts({ top = bar_margin + bar_height - segment_border })
    s.mywibox.visible = true

    s.mywibox:setup({
        layout = wibox.layout.align.horizontal,
        left_content,
        wibox.container.margin(s.mytasklist, segment_gap, segment_gap, 0, 0),
        right_content,
    })
end

screen.connect_signal("property::geometry", function(s)
    place_bar(s)
end)

client.connect_signal("manage", function(c)
    if c.fullscreen then
        for s in screen do
            update_visibility(s)
        end
    end
end)

client.connect_signal("property::fullscreen", function(c)
    if c.screen then
        update_visibility(c.screen)
    end
end)

client.connect_signal("unmanage", function()
    for s in screen do
        update_visibility(s)
    end
end)

return M
