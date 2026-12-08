local M = {}

local history = {}
local max_history = 100

local function copy_text(value)
    return type(value) == "string" and value or nil
end

function M.add(args)
    local hints = args.freedesktop_hints
    local desktop_entry = copy_text(args.desktop_entry)

    if not desktop_entry and type(hints) == "table" then
        desktop_entry = copy_text(hints["desktop-entry"]) or copy_text(hints.desktop_entry)
    end

    table.insert(history, 1, {
        app_name = copy_text(args.appname) or copy_text(args.app_name) or "System",
        title = copy_text(args.title) or "",
        text = copy_text(args.text) or "",
        desktop_entry = desktop_entry,
        time = os.time(),
    })

    if #history > max_history then
        table.remove(history)
    end

    awesome.emit_signal("notifications::changed")
end

function M.list()
    return history
end

return M
