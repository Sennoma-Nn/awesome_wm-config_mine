local awful = require("awful")
local wibox = require("wibox")
local beautiful = require("beautiful")
local shape = require("widgets.shape")

local dpi = beautiful.xresources.apply_dpi

local M = {}

local function menu_entry(_, args)
    local label = wibox.widget.textbox()
    label.font = args.theme.font
    label.valign = "center"
    label.text = args.text

    local row = wibox.container.margin(label, dpi(4), dpi(8), 0, 0)

    local centered = wibox.container.place(row)
    centered.halign = "left"
    centered.valign = "center"
    centered.forced_height = args.theme.height

    return {
        widget = centered,
        cmd = args.cmd,
    }
end

function M.show()
    local items = {}

    for _, c in ipairs(client.get()) do
        if c.valid then
            items[#items + 1] = {
                text = c.name or "",
                cmd = function()
                    if c.valid then
                        c:jump_to()
                    end
                end,
                new = menu_entry,
            }
        end
    end

    if #items == 0 then
        return
    end

    local menu = awful.menu({
        items = items,
        theme = {
            width = dpi(250),
            height = dpi(32),
            font = beautiful.font,
            bg_normal = beautiful.menu_bg_normal,
            fg_normal = beautiful.menu_fg_normal,
            bg_focus = beautiful.menu_bg_focus,
            fg_focus = beautiful.menu_fg_focus,
            border_color = beautiful.menu_border_color,
            border_width = beautiful.menu_border_width,
        },
    })

    menu.wibox.shape = shape.rounded(beautiful.corner_radius)

    local coords = mouse.coords()
    local bar = awful.screen.focused().mywibox

    if bar then
        coords.y = bar.y + bar.height + dpi(8)
    else
        coords.y = coords.y + dpi(8)
    end

    menu:show({ coords = coords })
end

return M
