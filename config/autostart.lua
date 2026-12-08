local awful = require("awful")
local vars = require("config.variables")

local function spawn_once(cmd)
    local program = cmd:match("^[^%s]+")
    program = program:match("[^/]+$")

    awful.spawn({
        "/bin/sh",
        "-c",
        string.format("pgrep -x %q >/dev/null 2>&1 || exec %s", program, cmd),
    }, false)
end

for _, cmd in ipairs(vars.autostart) do
    spawn_once(cmd)
end
