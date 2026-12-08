local awful = require("awful")
local gears = require("gears")
local helpers = require("config.keys.helpers")

local meta_key = helpers.meta_key
local keys = gears.table.join()

for _, d in ipairs(helpers.directions) do
    keys = gears.table.join(
        keys,
        awful.key({ meta_key, "Shift" }, d[1], function(c)
            helpers.move_client(c, d[2])
        end, { description = "move " .. d[2], group = "client" })
    )
end

keys = gears.table.join(
    keys,
    awful.key({ meta_key }, "f", function(c)
        c.fullscreen = not c.fullscreen
        c:raise()
    end, { description = "toggle fullscreen", group = "client" }),
    awful.key({ meta_key }, "q", function(c)
        c:kill()
    end, { description = "close", group = "client" }),
    awful.key({ meta_key }, "w", function(c)
        c.minimized = true
    end, { description = "minimize", group = "client" }),
    awful.key({ meta_key }, "e", function(c)
        c.maximized = not c.maximized
        c:raise()
    end, { description = "(un)maximize", group = "client" }),
    awful.key({ meta_key, "Control" }, "m", function(c)
        c.marked = not c.marked
    end, { description = "mark/unmark window", group = "client" }),
    awful.key({ meta_key, "Control" }, "space", awful.client.floating.toggle, { description = "toggle floating", group = "client" })
)

return keys
