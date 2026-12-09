local beautiful = require("beautiful")
local gears = require("gears")
local gfs = require("gears.filesystem")
local naughty = require("naughty")
local theme_assets = require("beautiful.theme_assets")

local vars = require("config.variables")
local colors = require("theme.colors." .. vars.color_scheme)
local ui = require("theme." .. vars.ui_scheme)

local themes_path = gfs.get_themes_dir()
local config_path = gfs.get_configuration_dir()

beautiful.init(themes_path .. "default/theme.lua")

beautiful.bg_dark = colors.bg_dark
beautiful.bg_normal = colors.bg_normal
beautiful.bg_focus = colors.bg_focus
beautiful.bg_urgent = colors.bg_urgent
beautiful.bg_minimize = colors.bg_minimize
beautiful.fg_normal = colors.fg_normal
beautiful.fg_focus = colors.fg_focus
beautiful.fg_urgent = colors.fg_urgent
beautiful.fg_minimize = colors.fg_minimize
beautiful.border_normal = colors.border_normal
beautiful.border_focus = colors.border_focus
beautiful.border_marked = colors.border_marked
beautiful.snap_bg = colors.snap_border
beautiful.snap_border_width = ui.border_width < 2 and 2 or ui.border_width
beautiful.snap_shape = function(cr, width, height)
    local line_width = beautiful.xresources.apply_dpi(beautiful.snap_border_width)
    cr:translate(line_width / 2, line_width / 2)
    gears.shape.rounded_rect(cr, width - line_width, height - line_width, ui.corner_radius)
end
beautiful.bg_systray = colors.bg_dark
beautiful.exit_screen_bg = colors.exit_screen_bg

beautiful.notification_bg = colors.notification_bg
beautiful.notification_fg = colors.notification_fg
beautiful.notification_border_color = colors.notification_border
beautiful.notification_border_width = ui.notification_border_width
naughty.config.defaults.border_width = ui.notification_border_width
beautiful.notification_shape = function(cr, width, height)
    gears.shape.rounded_rect(cr, width, height, ui.corner_radius)
end

beautiful.menu_bg_normal = colors.menu_bg
beautiful.menu_fg_normal = colors.menu_fg
beautiful.menu_bg_focus = colors.menu_bg_focus
beautiful.menu_fg_focus = colors.menu_fg_focus
beautiful.menu_border_color = colors.menu_border
beautiful.menu_border_width = ui.border_width
beautiful.overlay_hover = colors.overlay_hover
beautiful.overlay_active = colors.overlay_active
beautiful.wibar_bg = colors.bg_transparent
beautiful.wibar_fg = colors.fg_normal

beautiful.taglist_bg_empty = colors.bg_dark
beautiful.taglist_bg_occupied = colors.bg_dark
beautiful.taglist_bg_focus = colors.bg_dark
beautiful.taglist_bg_urgent = colors.bg_urgent_soft
beautiful.taglist_fg_normal = colors.fg_normal
beautiful.taglist_fg_focus = colors.fg_focus
beautiful.taglist_fg_urgent = colors.fg_urgent

beautiful.tasklist_bg_normal = colors.bg_normal
beautiful.tasklist_fg_normal = colors.fg_normal
beautiful.tasklist_bg_focus = colors.focus_bg
beautiful.tasklist_fg_focus = colors.focus_fg
beautiful.tasklist_bg_urgent = colors.bg_urgent
beautiful.tasklist_fg_urgent = colors.fg_urgent
beautiful.tasklist_bg_minimize = colors.bg_normal
beautiful.tasklist_fg_minimize = colors.fg_minimize

beautiful.font = ui.font
beautiful.narrow_font = ui.narrow_font
beautiful.title_font = ui.font
beautiful.tasklist_font = ui.narrow_font
beautiful.icon_font = ui.icon_font
beautiful.wibar_height = ui.bar_height
beautiful.useless_gap = ui.gaps
beautiful.border_width = ui.border_width
beautiful.corner_radius = ui.corner_radius
beautiful.systray_icon_size = ui.systray_icon_size
beautiful.systray_icon_spacing = ui.systray_icon_spacing
beautiful.animation_duration = ui.animation_duration

beautiful.taglist_squares_sel = theme_assets.taglist_squares_sel(ui.taglist_square_size, colors.fg_normal)
beautiful.taglist_squares_unsel = theme_assets.taglist_squares_unsel(ui.taglist_square_size, colors.fg_normal)

beautiful.layout_tile = config_path .. "icons/layouts/tiled.svg"
beautiful.layout_floating = config_path .. "icons/layouts/floating.svg"
beautiful.layout_max = config_path .. "icons/layouts/maximized.svg"

beautiful.titlebar_bg_normal = colors.bg_titlebar
beautiful.titlebar_bg_focus = colors.bg_normal
beautiful.titlebar_fg_normal = colors.fg_focus
beautiful.titlebar_fg_focus = colors.fg_normal

local titlebar_icon = config_path .. "icons/titlebar/"

beautiful.titlebar_close_button_normal = titlebar_icon .. "close_focus_normal.svg"
beautiful.titlebar_close_button_focus = titlebar_icon .. "close_focus.svg"
beautiful.titlebar_close_button_normal_hover = titlebar_icon .. "close_focus.svg"
beautiful.titlebar_close_button_focus_hover = titlebar_icon .. "close_focus.svg"

beautiful.titlebar_minimize_button_normal = titlebar_icon .. "minimize_focus_normal.svg"
beautiful.titlebar_minimize_button_focus = titlebar_icon .. "minimize_focus.svg"
beautiful.titlebar_minimize_button_normal_hover = titlebar_icon .. "minimize_focus.svg"
beautiful.titlebar_minimize_button_focus_hover = titlebar_icon .. "minimize_focus.svg"

beautiful.titlebar_maximized_button_normal_active = titlebar_icon .. "unmaximized_focus_normal.svg"
beautiful.titlebar_maximized_button_focus_active = titlebar_icon .. "unmaximized_focus.svg"
beautiful.titlebar_maximized_button_normal_active_hover = titlebar_icon .. "unmaximized_focus.svg"
beautiful.titlebar_maximized_button_focus_active_hover = titlebar_icon .. "unmaximized_focus.svg"

beautiful.titlebar_maximized_button_normal_inactive = titlebar_icon .. "maximized_focus_normal.svg"
beautiful.titlebar_maximized_button_focus_inactive = titlebar_icon .. "maximized_focus.svg"
beautiful.titlebar_maximized_button_normal_inactive_hover = titlebar_icon .. "maximized_focus.svg"
beautiful.titlebar_maximized_button_focus_inactive_hover = titlebar_icon .. "maximized_focus.svg"

beautiful.wallpaper = config_path .. "theme/wallpaper"

return beautiful
