--owns true inventory
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local shared = ReplicatedStorage:WaitForChild("shared")
local GameConfig = require(shared.config.GameConfig)

local Players = game:GetService("Players")



local InventoryService = {}


local function newInventory()
--returns empty {handslots} table
    local handslots = {
        slot1 = {},
        slot2 = {},
        slot3 = {},
        slot4 = {},
        slot5 = {},

    }
end

local function PickUp(player, part)
--check part still exists, put in players hand (swap if full), remove from world
end


local function setupPickup(part)
--give tagged world item a proximity prompt
--let's only check what the player is looking directly at and is in range to reach
end

function InventoryService.GetCount(player, ItemId)



end


function InventoryService.Start()
    Players.PlayerAdded:Connect(function(player)
            
        end)
   
    for _, player in Players:GetPlayers() do

        
    end
end

return InventoryService