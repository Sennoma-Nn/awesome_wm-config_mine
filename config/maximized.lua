local gears = require("gears")
local max = require("layout.max")

local function inset_maximized(c)
    if not c.maximized or c.fullscreen or not c.screen then
        return
    end
    c:geometry(max.client_geometry(c, c.screen.workarea))
end

client.connect_signal("property::maximized", function(c)
    gears.timer.delayed_call(function()
        inset_maximized(c)
    end)
end)

client.connect_signal("manage", function(c)
    if c.maximized then
        gears.timer.delayed_call(function()
            inset_maximized(c)
        end)
    end
end)

local function inset_screen(s)
    gears.timer.delayed_call(function()
        for _, c in ipairs(s.clients) do
            inset_maximized(c)
        end
    end)
end

screen.connect_signal("property::geometry", inset_screen)
screen.connect_signal("property::workarea", inset_screen)
