local base = arg[1] or "."

local function read_file(path)
    local f = assert(io.open(base .. "/" .. path, "r"))
    local data = f:read("*a")
    f:close()
    return data
end

local vars_src = read_file("config/variables.lua")
local scheme = vars_src:match('color_scheme%s*=%s*"([%w_%-]+)"') or "color1"

local ui_src = read_file("theme/ui_vars.lua")
local font = ui_src:match('font%s*=%s*"([^"]+)"') or "sans 11"
local icon_font = ui_src:match('icon_font%s*=%s*"([^"]+)"') or font
local radius = ui_src:match("corner_radius%s*=%s*dpi%(%s*(%d+)%s*%)") or "8"

local colors = dofile(base .. "/theme/colors/" .. scheme .. ".lua")

local values = {
    bg = colors.bg_dark,
    bg_alt = colors.bg_normal,
    fg = colors.fg_normal,
    accent = colors.border_focus,
    urgent = colors.bg_urgent,
    font = font,
    icon_font = icon_font,
    radius = radius,
}

local template = [=[

configuration {
    show-icons: true;
    icon-theme: "Tela-circle-blue-dark";
    font: "${font}";
    display-drun: " ";
    drun-display-format: "{name}";
    disable-history: false;
}

* {
    bg:     ${bg};
    bg-alt: ${bg_alt};
    fg:     ${fg};
    accent: ${accent};
    urgent: ${urgent};
    radius: ${radius}px;

    background-color: transparent;
    text-color: @fg;
}

window {
    location: center;
    anchor: center;
    width: 45%;
    height: 60%;
    background-color: @bg;
    border: 2px;
    border-color: @accent;
    border-radius: @radius;
    padding: 12px;
}

mainbox {
    children: [ inputbar, listview ];
    spacing: 10px;
    padding: 4px;
}

inputbar {
    background-color: @bg-alt;
    border-radius: @radius;
    padding: 8px 12px;
    spacing: 8px;
}

prompt {
    enabled: true;
    font: "${icon_font}";
}

entry {
    placeholder: "Search applications...";
    placeholder-color: @fg;
    text-color: @fg;
}

listview {
    columns: 6;
    lines: 3;
    flow: horizontal;
    spacing: 8px;
    scrollbar: false;
    fixed-columns: true;
    dynamic: false;
}

element {
    orientation: vertical;
    padding: 6px 2px;
    spacing: 6px;
    border-radius: @radius;
    background-color: transparent;
}

element normal.normal {
    background-color: transparent;
}

element selected {
    background-color: @accent;
}

element selected.normal {
    background-color: @accent;
    text-color: @fg;
}

element-icon {
    size: 48px;
    horizontal-align: 0.5;
}

element-text {
    horizontal-align: 0.5;
    vertical-align: 0.5;
    text-color: @fg;
}
]=]

io.write((template:gsub("%${([%w_]+)}", function(name)
    return values[name]
end)))
