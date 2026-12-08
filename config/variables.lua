local gfs = require("gears.filesystem")

local M = {}

M.meta_key = "Mod4"
M.alt_key = "Mod1"

M.color_scheme = "color1"
M.ui_scheme = "ui_vars"

M.terminal = "kitty"
M.lock_cmd = "i3lock --color '#000000'"

local rofi_launcher = gfs.get_configuration_dir() .. "configuration/rofi-launch.csh"

local function rofi(mode)
    return string.format("%q %s", rofi_launcher, mode)
end

M.apps = {
    launcher = rofi("drun"),
    window = rofi("window"),
    run = rofi("run"),
    screenshot = "flameshot gui",
}

M.autostart = {
    string.format("picom --config %q", gfs.get_configuration_dir() .. "configuration/picom.conf"),
    "fcitx5",
    "flameshot",
}

M.tags = { "1", "2", "3", "4", "5", "6", "7", "8", "9" }

return M
