local wibox = require("wibox")
local beautiful = require("beautiful")
local animation = require("widgets.animation")

local M = {}

function M.wrap(content, opts)
    opts = opts or {}

    local hover_color = beautiful.overlay_hover
    local active_color = beautiful.overlay_active
    local rgb = hover_color:sub(1, 7)
    local hover_alpha = tonumber(hover_color:sub(8, 9), 16)
    local active_alpha = tonumber(active_color:sub(8, 9), 16)

    local bg = wibox.container.background()
    bg:set_widget(content)

    if opts.shape then
        bg.shape = opts.shape
    end

    if opts.width then
        bg.forced_width = opts.width
    end

    if opts.height then
        bg.forced_height = opts.height
    end

    local alpha = 0
    local timer

    local function set_alpha(value)
        alpha = value
        bg.bg = string.format("%s%02x", rgb, math.floor(value + 0.5))
    end

    local function animate_to(target)
        if timer then
            timer:stop()
        end

        timer = animation.tween(alpha, target, beautiful.animation_duration, set_alpha)
    end

    set_alpha(0)

    local targets = opts.targets or { content }

    for _, target in ipairs({ bg, table.unpack(targets) }) do
        target:connect_signal("mouse::enter", function()
            animate_to(hover_alpha)
        end)
        target:connect_signal("mouse::leave", function()
            animate_to(0)
        end)
        target:connect_signal("button::press", function()
            animate_to(active_alpha)
        end)
        target:connect_signal("button::release", function()
            animate_to(hover_alpha)
        end)
    end

    return bg
end

return M
