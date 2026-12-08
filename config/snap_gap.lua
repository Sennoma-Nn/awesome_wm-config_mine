local beautiful = require("beautiful")
local placement = require("awful.placement")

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

function placement.scale(d, args)
    add_snap_margins(args)
    return original_scale(d, args)
end
