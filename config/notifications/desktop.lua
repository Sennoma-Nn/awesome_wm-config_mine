local awful = require("awful")
local lgi = require("lgi")

local M = {}

local function normalize(value)
    if type(value) ~= "string" then
        return ""
    end
    value = value:lower():gsub("%.desktop$", "")
    return value:gsub("[^%w]", "")
end

local function matches(value, key)
    local normalized = normalize(value)
    return normalized ~= "" and (normalized:find(key, 1, true) ~= nil or key:find(normalized, 1, true) ~= nil)
end

local function read_desktop_exec(desktop_entry)
    if type(desktop_entry) ~= "string" or desktop_entry == "" or not desktop_entry:match("^[%w%._%-]+$") then
        return nil
    end

    local filenames = { desktop_entry, desktop_entry .. ".desktop" }

    local data_home = os.getenv("XDG_DATA_HOME")

    if not data_home or data_home == "" or data_home:sub(1, 1) ~= "/" then
        data_home = (os.getenv("HOME") or "") .. "/.local/share"
    end

    local data_dirs = os.getenv("XDG_DATA_DIRS")

    if not data_dirs or data_dirs == "" then
        data_dirs = "/usr/local/share:/usr/share"
    end

    local dirs = {}
    local seen = {}

    local function add_applications_dir(path)
        path = path:gsub("/+$", "")

        if path == "" or path:sub(1, 1) ~= "/" then
            return
        end

        local applications = path .. "/applications/"

        if not seen[applications] then
            seen[applications] = true
            dirs[#dirs + 1] = applications
        end
    end

    add_applications_dir(data_home)

    for dir in data_dirs:gmatch("[^:]+") do
        add_applications_dir(dir)
    end

    for _, filename in ipairs(filenames) do
        for _, dir in ipairs(dirs) do
            local file = io.open(dir .. filename, "r")

            if file then
                local exec

                for line in file:lines() do
                    if line:match("^Exec=") then
                        exec = line:sub(6)
                        break
                    end
                end

                file:close()

                if exec and exec ~= "" then
                    return (exec:gsub("%s+%%[a-zA-Z]", ""))
                end
            end
        end
    end

    return nil
end

function M.focus(entry)
    if type(entry) ~= "table" then
        return
    end

    local keys = {}

    local function add_key(value)
        local normalized = normalize(value)
        if #normalized >= 3 and normalized ~= "system" then
            keys[#keys + 1] = normalized
        end
    end

    add_key(entry.desktop_entry)
    add_key(entry.app_name)

    local target

    for _, c in ipairs(client.get()) do
        for _, key in ipairs(keys) do
            if matches(c.class, key) or matches(c.instance, key) then
                target = c
                break
            end
        end

        if not target then
            for _, key in ipairs(keys) do
                if matches(c.name, key) then
                    target = c
                    break
                end
            end
        end

        if target then
            break
        end
    end

    if target then
        target:jump_to()
        return true
    end

    local exec = read_desktop_exec(entry.desktop_entry)

    if exec then
        local argv = lgi.GLib.shell_parse_argv(exec)

        if argv then
            awful.spawn(argv)
            return true
        end
    end

    if entry.desktop_entry and entry.desktop_entry ~= "" then
        awful.spawn({ "gtk-launch", entry.desktop_entry .. ".desktop" })
    end

    return false
end

return M
