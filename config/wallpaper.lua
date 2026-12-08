local gears = require("gears")
local beautiful = require("beautiful")

local wallpaper = {}

function wallpaper.set(s)
    local image = beautiful.wallpaper
    if not image then
        return
    end

    if type(image) == "function" then
        image = image(s)
    end

    gears.wallpaper.maximized(image, s, true)
end

screen.connect_signal("property::geometry", wallpaper.set)

return wallpaper
