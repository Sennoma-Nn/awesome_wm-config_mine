pcall(require, "luarocks.loader")

local awful = require("awful")
require("awful.autofocus")
local beautiful = require("beautiful")

require("config.notifications")
require("config.errors")
require("theme.init")
require("config.snap_gap")

local vars = require("config.variables")
local layout = require("layout.init")
local keys = require("config.keys")
local topbar = require("widgets.topbar")
local wallpaper = require("config.wallpaper")

require("widgets.titlebar")
require("widgets.exit_screen")
require("config.clients")
require("config.maximized")

awful.layout.layouts = layout.layouts

root.keys(keys.global_keys)
root.buttons(keys.desktop_buttons)

awful.rules.rules = require("config.rules")

tag.connect_signal("property::layout", function(t)
    t.gap = (t.layout == layout.max) and 0 or beautiful.useless_gap
end)

awful.screen.connect_for_each_screen(function(s)
    wallpaper.set(s)
    awful.tag(vars.tags, s, layout.default_layout)

    topbar.create(s, {
        taglist_buttons = keys.taglist_buttons,
        tasklist_buttons = keys.tasklist_buttons,
    })
end)

require("config.autostart")
