local gears = require("gears")

local animation = {}

function animation.tween(from, to, duration, on_frame, on_done)
    local interval = 1 / 60
    local steps = math.max(1, math.ceil(duration / interval))
    local i = 0

    return gears.timer.start_new(interval, function()
        i = i + 1
        local ratio = i / steps
        on_frame(from + (to - from) * ratio)

        if i >= steps then
            if on_done then
                on_done()
            end
            return false
        end

        return true
    end)
end

return animation
