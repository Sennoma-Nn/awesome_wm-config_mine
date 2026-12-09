local awful = require("awful")
local gears = require("gears")
local hotkeys_popup = require("awful.hotkeys_popup")
require("awful.hotkeys_popup.keys")

local vars = require("config.variables")
local helpers = require("config.keys.helpers")
local volume = require("config.volume")
local command = require("config.command")

local meta_key = helpers.meta_key
local alt_key = helpers.alt_key

local keys = gears.table.join()

keys = gears.table.join(
    keys,
    awful.key({ meta_key }, "Return", function()
        awful.spawn(vars.terminal)
    end, { description = "open terminal", group = "launcher" }),
    awful.key({ meta_key }, "space", function()
        awful.spawn(vars.apps.launcher)
    end, { description = "application launcher", group = "launcher" }),
    awful.key({ meta_key, alt_key }, "space", function()
        awful.spawn(vars.apps.window)
    end, { description = "window switcher", group = "launcher" }),
    awful.key({ meta_key }, "r", function()
        awful.spawn(vars.apps.run)
    end, { description = "run command", group = "launcher" }),
    awful.key({ meta_key }, "m", function()
        require("config.notifications").open()
    end, { description = "notification list", group = "launcher" }),
    awful.key({ meta_key, "Shift" }, "d", function()
        require("config.notifications").toggle_dnd()
    end, { description = "toggle do not disturb", group = "media" }),
    awful.key({}, "Print", function()
        awful.spawn(vars.apps.screenshot)
    end, { description = "screenshot", group = "launcher" }),

    awful.key({ meta_key, "Shift" }, "r", awesome.restart, { description = "reload awesome", group = "awesome" }),
    awful.key({ meta_key, "Shift" }, "q", function()
        awesome.quit()
    end, { description = "quit awesome", group = "awesome" }),
    awful.key({ meta_key }, "Escape", function()
        awesome.emit_signal("show_exit_screen")
    end, { description = "exit screen", group = "awesome" }),
    awful.key({}, "XF86PowerOff", function()
        awesome.emit_signal("show_exit_screen")
    end, { description = "exit screen", group = "awesome" }),
    awful.key({ meta_key, "Shift" }, "s", function()
        hotkeys_popup.show_help(nil, awful.screen.focused())
    end, { description = "show help", group = "awesome" }),

    awful.key({ meta_key }, "s", function()
        awful.screen.focus_relative(1)
    end, { description = "focus next screen", group = "screen" }),

    awful.key({ meta_key }, "Tab", function()
        awful.client.focus.byidx(1)
    end, { description = "focus next by index", group = "client" }),
    awful.key({ meta_key, "Shift" }, "Tab", function()
        awful.client.focus.byidx(-1)
    end, { description = "focus previous by index", group = "client" }),

    awful.key({ meta_key, "Shift" }, "n", function()
        local c = awful.client.restore()
        if c then
            c:emit_signal("request::activate", "key.unminimize", { raise = true })
        end
    end, { description = "restore minimized", group = "client" }),

    awful.key({ meta_key }, "grave", function()
        awful.layout.inc(1)
    end, { description = "select next layout", group = "layout" }),
    awful.key({ meta_key, "Shift" }, "grave", function()
        awful.layout.inc(-1)
    end, { description = "select previous layout", group = "layout" }),

    awful.key({ meta_key }, "minus", function()
        awful.tag.incgap(-5, nil)
    end, { description = "decrease gaps", group = "layout" }),
    awful.key({ meta_key, "Shift" }, "minus", function()
        awful.tag.incgap(5, nil)
    end, { description = "increase gaps", group = "layout" }),

    awful.key({}, "XF86AudioRaiseVolume", function()
        volume.adjust(10)
    end, { description = "volume up", group = "media" }),
    awful.key({}, "XF86AudioLowerVolume", function()
        volume.adjust(-10)
    end, { description = "volume down", group = "media" }),
    awful.key({}, "XF86AudioMute", function()
        command.spawn({ "pactl", "set-sink-mute", "@DEFAULT_SINK@", "toggle" })
        awesome.emit_signal("volume_change")
    end, { description = "toggle mute", group = "media" }),
    awful.key({ meta_key }, "Prior", function()
        volume.adjust(10)
    end, { description = "volume up", group = "media" }),
    awful.key({ meta_key }, "Next", function()
        volume.adjust(-10)
    end, { description = "volume down", group = "media" }),
    awful.key({ meta_key, "Shift" }, "m", function()
        command.spawn({ "pactl", "set-sink-mute", "@DEFAULT_SINK@", "toggle" })
        awesome.emit_signal("volume_change")
    end, { description = "toggle mute", group = "media" }),

    awful.key({}, "XF86MonBrightnessUp", function()
        command.spawn({ "xbacklight", "-inc", "10" })
    end, { description = "brightness up", group = "media" }),
    awful.key({}, "XF86MonBrightnessDown", function()
        command.spawn({ "xbacklight", "-dec", "10" })
    end, { description = "brightness down", group = "media" })
)
for _, d in ipairs(helpers.directions) do
    keys = gears.table.join(
        keys,
        awful.key({ meta_key }, d[1], function()
            awful.client.focus.bydirection(d[2])
            helpers.raise_focused()
        end, { description = "focus " .. d[2], group = "client" }),

        awful.key({ meta_key, "Control" }, d[1], function()
            helpers.resize_client(client.focus, d[2])
        end, { description = "resize " .. d[2], group = "layout" })
    )
end

keys = gears.table.join(
    keys,
    awful.key({ meta_key, alt_key }, "h", function()
        awful.tag.incnmaster(1, nil, true)
    end, { description = "increase master clients", group = "layout" }),
    awful.key({ meta_key, alt_key }, "l", function()
        awful.tag.incnmaster(-1, nil, true)
    end, { description = "decrease master clients", group = "layout" }),
    awful.key({ meta_key, alt_key }, "Left", function()
        awful.tag.incnmaster(1, nil, true)
    end, { description = "increase master clients", group = "layout" }),
    awful.key({ meta_key, alt_key }, "Right", function()
        awful.tag.incnmaster(-1, nil, true)
    end, { description = "decrease master clients", group = "layout" }),
    awful.key({ meta_key, alt_key }, "k", function()
        awful.tag.incncol(1, nil, true)
    end, { description = "increase columns", group = "layout" }),
    awful.key({ meta_key, alt_key }, "j", function()
        awful.tag.incncol(-1, nil, true)
    end, { description = "decrease columns", group = "layout" }),
    awful.key({ meta_key, alt_key }, "Up", function()
        awful.tag.incncol(1, nil, true)
    end, { description = "increase columns", group = "layout" }),
    awful.key({ meta_key, alt_key }, "Down", function()
        awful.tag.incncol(-1, nil, true)
    end, { description = "decrease columns", group = "layout" })
)

for i = 1, #vars.tags do
    keys = gears.table.join(
        keys,
        awful.key({ meta_key }, "#" .. i + 9, function()
            local screen = awful.screen.focused()
            local t = screen.tags[i]
            t:view_only()
        end, { description = "view tag #" .. i, group = "tag" }),

        awful.key({ meta_key, "Shift" }, "#" .. i + 9, function()
            if client.focus then
                local t = client.focus.screen.tags[i]
                client.focus:move_to_tag(t)
            end
        end, { description = "move client to tag #" .. i, group = "tag" })
    )
end

return keys
