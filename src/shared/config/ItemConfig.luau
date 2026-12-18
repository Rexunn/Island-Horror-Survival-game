--table to store vals, nested table for item info
local ItemConfig = {
    HotbarSize = 5,

    MaxStack = 3,

    -- world items: tag "PickUp" + a string attribute "ItemId" matching a key in Items (e.g. "wood")
    PickupTag = "PickUp",

    -- the key IS the item id ("wood", "stone"); fields hold info about that item
    Items = {
        wood = {
            displayName = "Wood", -- shown on the pickup prompt
        },
        stone = {
            displayName = "Stone",
        },
    },



}

return ItemConfig
