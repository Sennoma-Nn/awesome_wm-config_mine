local awful = require("awful")
local custom_max = require("layout.max")

return {
    layouts = {
        awful.layout.suit.tile,
        awful.layout.suit.floating,
        custom_max,
    },
    default_layout = awful.layout.suit.tile,
    max = custom_max,
}
