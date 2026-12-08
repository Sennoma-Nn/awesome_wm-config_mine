local awful = require("awful")
local beautiful = require("beautiful")
local layout = require("layout.init")
local vars = require("config.variables")

local helpers = {}

helpers.meta_key = vars.meta_key
helpers.alt_key = vars.alt_key

helpers.directions = {
    { "h", "left" },
    { "j", "down" },
    { "k", "up" },
    { "l", "right" },
    { "Left", "left" },
    { "Down", "down" },
    { "Up", "up" },
    { "Right", "right" },
}

function helpers.raise_focused()
    if client.focus then
        client.focus:raise()
    end
end

local function is_floating(c)
    local s = (c and c.screen) or awful.screen.focused()
    return (c and c.floating) or awful.layout.get(s) == awful.layout.suit.floating
end

function helpers.move_client(c, direction)
    if not c then
        return
    end

    if is_floating(c) then
        local s = c.screen or awful.screen.focused()
        local wa = s.workarea
        local g = c:geometry()
        local gap = beautiful.useless_gap * 2
        local bw = beautiful.border_width * 2

        if direction == "up" then
            c:geometry({ y = wa.y + gap })
        elseif direction == "down" then
            c:geometry({ y = wa.y + wa.height - g.height - gap - bw })
        elseif direction == "left" then
            c:geometry({ x = wa.x + gap })
        elseif direction == "right" then
            c:geometry({ x = wa.x + wa.width - g.width - gap - bw })
        end
    elseif awful.layout.get(c.screen) == layout.max then
        local delta = (direction == "up" or direction == "left") and -1 or 1
        awful.client.swap.byidx(delta, c)
    else
        awful.client.swap.bydirection(direction, c, nil)
    end
end

function helpers.resize_client(c, direction)
    if not c then
        return
    end

    if is_floating(c) then
        local step = 20

        if direction == "up" then
            c:relative_move(0, 0, 0, -step)
        elseif direction == "down" then
            c:relative_move(0, 0, 0, step)
        elseif direction == "left" then
            c:relative_move(0, 0, -step, 0)
        elseif direction == "right" then
            c:relative_move(0, 0, step, 0)
        end
    else
        local factor = 0.05

        if direction == "up" then
            awful.client.incwfact(-factor)
        elseif direction == "down" then
            awful.client.incwfact(factor)
        elseif direction == "left" then
            awful.tag.incmwfact(-factor)
        elseif direction == "right" then
            awful.tag.incmwfact(factor)
        end
    end
end

return helpers
