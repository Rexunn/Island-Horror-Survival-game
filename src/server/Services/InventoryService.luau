--owns true inventory (server only). Clients only ever see a copy.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

local shared = ReplicatedStorage:WaitForChild("shared")
local ItemConfig = require(shared.config.ItemConfig)



local InventoryService = {}

-- player -> their inventory table (made by newInventory). Filled on join, cleared on leave.
local inventories = {}


local function newInventory()
--returns an empty inventory: one hand + the hotbar slots
    return {
        hand = nil,  -- what's held right now (nil = empty hand)
        slots = {},  -- hotbar, index 1 to ItemConfig.HotbarSize; each filled slot = { itemId, count }
    }
end

local function PickUp(player, part)
--check part still exists, put in players hand (swap if full), remove from world
end


local function setupPickup(part)
--give tagged world item a proximity prompt
--range + line of sight are handled by the prompt itself (MaxActivationDistance, RequiresLineOfSight)
end

function InventoryService.GetCount(player, ItemId)
--return how many of ItemId this player has (hand + all slots)


end


function InventoryService.Start()
--called by init: give every player an inventory, set up every tagged pickup

    -- players: listen for new ones, then handle anyone already here
    Players.PlayerAdded:Connect(function(player)
        inventories[player] = newInventory()
    end)

    for _, player in Players:GetPlayers() do
        inventories[player] = newInventory()
    end

    Players.PlayerRemoving:Connect(function(player)
        inventories[player] = nil -- don't keep inventories of players who left
    end)

    -- pickups: same tag pattern as HazardService
    CollectionService:GetInstanceAddedSignal(ItemConfig.PickupTag):Connect(setupPickup)

    for _, part in CollectionService:GetTagged(ItemConfig.PickupTag) do
        setupPickup(part)
    end
end

return InventoryService
