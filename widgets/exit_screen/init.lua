local awful = require("awful")
local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")

local commands = require("widgets.exit_screen.commands")
local ui = require("widgets.exit_screen.ui")

local icon_dir = gears.filesystem.get_configuration_dir() .. "icons/exit-screen/"

local exit_screen = { widgets = {} }
local grabber

local buttons = wibox.layout.fixed.horizontal()
buttons:add(ui.build_button(icon_dir .. "logout.svg", commands.exit))
buttons:add(ui.build_button(icon_dir .. "power.svg", commands.poweroff))
buttons:add(ui.build_button(icon_dir .. "restart.svg", commands.reboot))
buttons:add(ui.build_button(icon_dir .. "sleep.svg", commands.suspend))
buttons:add(ui.build_button(icon_dir .. "lock.svg", commands.lock))

for s in screen do
    local wb = wibox({
        screen = s,
        x = s.geometry.x,
        y = s.geometry.y,
        width = s.geometry.width,
        height = s.geometry.height,
        visible = false,
        ontop = true,
        type = "splash",
        bg = beautiful.exit_screen_bg,
    })

    wb:buttons(gears.table.join(
        awful.button({}, 2, function()
            exit_screen.hide()
        end),
        awful.button({}, 3, function()
            exit_screen.hide()
        end)
    ))

    wb:setup({
        nil,
        {
            nil,
            buttons,
            nil,
            expand = "none",
            layout = wibox.layout.align.horizontal,
        },
        nil,
        expand = "none",
        layout = wibox.layout.align.vertical,
    })

    exit_screen.widgets[s] = wb
end

function exit_screen.hide()
    if grabber then
        grabber:stop()
        grabber = nil
    end

    for _, wb in pairs(exit_screen.widgets) do
        wb.visible = false
    end
end

local function show()
    if not grabber then
        grabber = awful.keygrabber({
            keybindings = {
                { {}, "s", commands.suspend },
                { {}, "e", commands.exit },
                { {}, "l", commands.lock },
                { {}, "p", commands.poweroff },
                { {}, "r", commands.reboot },
                {
                    {},
                    "Escape",
                    function()
                        exit_screen.hide()
                    end,
                },
                {
                    {},
                    "q",
                    function()
                        exit_screen.hide()
                    end,
                },
                {
                    {},
                    "x",
                    function()
                        exit_screen.hide()
                    end,
                },
            },
        })
    end

    grabber:start()

    for _, wb in pairs(exit_screen.widgets) do
        wb.visible = true
    end
end

awesome.connect_signal("exit_screen_hide", exit_screen.hide)
awesome.connect_signal("show_exit_screen", show)

return exit_screen
