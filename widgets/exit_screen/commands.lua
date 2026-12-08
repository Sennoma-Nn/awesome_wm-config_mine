local awful = require("awful")
local vars = require("config.variables")

local commands = {}

function commands.suspend()
    awesome.emit_signal("exit_screen_hide")
    awful.spawn.with_shell(vars.lock_cmd .. " & sleep 1 && sudo -n /usr/sbin/zzz")
end

function commands.exit()
    awesome.quit()
end

function commands.lock()
    awesome.emit_signal("exit_screen_hide")
    awful.spawn.with_shell("sleep 1 && " .. vars.lock_cmd)
end

function commands.poweroff()
    awesome.emit_signal("exit_screen_hide")
    awful.spawn.with_shell("sudo -n /sbin/shutdown -p now")
end

function commands.reboot()
    awesome.emit_signal("exit_screen_hide")
    awful.spawn.with_shell("sudo -n /sbin/shutdown -r now")
end

return commands
