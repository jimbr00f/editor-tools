local EditorToolsConfig = require 'scripts.config'

-- Recipes for hidden/infinity items, only unlocked in Lab
function createLockedRecipeForHiddenItem(itemName)
    if data.raw.item[itemName] then
        -- Allows it to show with the ghost cursor
        data.raw.item[itemName].hidden = false

        -- Allows it to show in the god controller (and ghost cursor)
        data:extend({
            {
                type = "recipe",
                name = EditorToolsConfig.prefix .. itemName,
                localised_name = {"entity-name." .. itemName},
                hidden_in_factoriopedia = true,
                energy_required = 1,
                enabled = false,
                ingredients = {{ type = "item", name = itemName, amount = 1 }},
                results = {{ type = "item", name = itemName, amount = 1 }},
                hide_from_signal_gui = true,
            }
        })
    end
end

local items = {
    'loader',
    'fast-loader',
    'express-loader',
    'turbo-loader',
    'heat-interface',
    'electric-energy-interface', 
    'infinity-chest',
    'infinity-pipe',
    'infinity-cargo-wagon'
}

for _, itemName in ipairs(items) do
    createLockedRecipeForHiddenItem(itemName)
end