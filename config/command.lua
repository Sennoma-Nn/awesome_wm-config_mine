local awful = require("awful")

local M = {}

local function with_locale_c(argv)
    local result = { "env", "LC_ALL=C" }

    for _, arg in ipairs(argv) do
        result[#result + 1] = arg
    end

    return result
end

function M.argv(argv)
    return with_locale_c(argv)
end

function M.spawn(argv)
    return awful.spawn(with_locale_c(argv))
end

function M.easy_async(argv, callback)
    return awful.spawn.easy_async(with_locale_c(argv), callback)
end

function M.watch(argv, timeout, callback, widget)
    return awful.widget.watch(with_locale_c(argv), timeout, callback, widget)
end

return M
