local wibox = require("wibox")
local beautiful = require("beautiful")

local dpi = beautiful.xresources.apply_dpi

local M = {}

function M.new(size)
    size = size or dpi(16)

    local glyph = wibox.widget.textbox()
    glyph.font = beautiful.icon_font
    glyph.align = "center"
    glyph.valign = "center"
    glyph.forced_width = size
    glyph.forced_height = size

    return glyph
end

return M
