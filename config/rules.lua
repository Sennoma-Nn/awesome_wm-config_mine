local awful = require("awful")
local beautiful = require("beautiful")
local keys = require("config.keys")

return {
    {
        rule = {},
        properties = {
            border_width = beautiful.border_width,
            border_color = beautiful.border_normal,
            focus = awful.client.focus.filter,
            raise = true,
            keys = keys.client_keys,
            buttons = keys.client_buttons,
            screen = awful.screen.preferred,
        },
    },
    {
        rule_any = { type = { "dialog", "utility", "splash" } },
        properties = { floating = true },
    },
    {
        rule_any = {
            type = {
                "toolbar",
                "menu",
                "dropdown_menu",
                "popup_menu",
                "tooltip",
                "notification",
                "combo",
                "dnd",
            },
        },
        properties = { floating = true, border_width = 0 },
    },
    {
        rule_any = { name = { "rofi" } },
        properties = { floating = true, border_width = 0 },
    },
    {
        rule_any = { instance = { "pinentry" }, role = { "pop-up" } },
        properties = { floating = true },
    },
}
