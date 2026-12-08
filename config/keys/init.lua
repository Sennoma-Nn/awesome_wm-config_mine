local buttons = require("config.keys.buttons")

return {
    global_keys = require("config.keys.global"),
    client_keys = require("config.keys.client"),
    desktop_buttons = buttons.desktop,
    client_buttons = buttons.client,
    taglist_buttons = buttons.taglist,
    tasklist_buttons = buttons.tasklist,
}
