local EditorToolsConfig = require 'scripts.config'

data:extend({
    {
        type = "item-group",
        name = EditorToolsConfig.name,
        icon = EditorToolsConfig.path .. "/graphics/icon-x56.png",
        icon_size = 56,
        order = "z",
    },
    {
        type = "item-subgroup",
        name = EditorToolsConfig.prefix .. "loaders",
        group = EditorToolsConfig.name,
        order = "a[loaders]",
    },
    {
        type = "item-subgroup",
        name = EditorToolsConfig.prefix .. "infinity",
        group = EditorToolsConfig.name,
        order = "b[infinity]",
    },
})
