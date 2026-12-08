local beautiful = require("beautiful")

local max = {}

max.name = "max"

local function gap()
    return beautiful.useless_gap * 2
end

function max.skip_gap()
    return true
end

function max.client_geometry(c, wa)
    local g = gap()
    local bw = c.border_width

    return {
        x = wa.x + g,
        y = wa.y + g,
        width = wa.width - g * 2 - bw * 2,
        height = wa.height - g * 2 - bw * 2,
    }
end

function max.arrange(p)
    local g = gap()
    local wa = p.workarea

    local area = {
        x = wa.x + g,
        y = wa.y + g,
        width = wa.width - g * 2,
        height = wa.height - g * 2,
    }

    for _, c in pairs(p.clients) do
        p.geometries[c] = {
            x = area.x,
            y = area.y,
            width = area.width,
            height = area.height,
        }
    end
end

return max
