local beautiful = require("beautiful")
local placement = require("awful.placement")
local vars = require("config.variables")
local ui = require("theme." .. vars.ui_scheme)

local original_scale = placement.scale

local function add_snap_margins(args)
    if not args or args.margins ~= nil then
        return
    end
    if not args.honor_workarea or args.to_percent ~= 0.5 then
        return
    end

    args.margins = beautiful.useless_gap * 2
end

local function add_preview_offset(args)
    if not args then
        return
    end

    local base = getmetatable(args)
    base = base and base.__index
    local target = base or args

    if not target.pretend or target.offset then
        return
    end

    local border = ui.border_width

    target.offset = {
        width = border * 2,
        height = border * 2,
    }
end

function placement.scale(d, args)
    add_snap_margins(args)
    add_preview_offset(args)
    return original_scale(d, args)
end
