local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.shared.config.GameConfig)
local HealthService = require(script.Parent.HealthService)
-- server: dmg must be authoritative


--To make a brick a hazard, give it the hazard tag and apply a damage value in the properties




local HazardService = {}
local lastHit = {} -- name -> Time


local function onTouched(part, hit) -- hit = player bodypart
--cd check, read part's damage, call healthservice.damage
--how to check if real player
    local player = Players:GetPlayerFromCharacter( hit:FindFirstAncestorOfClass("Model")) --method has to be called on something, arg is class name "character model"
    
    if not player then
    return
    end
    

    
    local now = os.clock() --comparison point
    local Damage = part:GetAttribute("Damage")
    if lastHit[player] and now - lastHit[player] < GameConfig.HazardCD then
        return -- dmged too recently
    end 
    if Damage == nil then
        return
    end
    print("[HazardService]", player.Name, Damage)
    HealthService.Damage(player, Damage)
    lastHit[player] = now
        
 end


    


local function setupHazard(part)
-- connect this part to onTouched
    if not part:IsA("BasePart") then
        return
    end

    part.Touched:Connect(function(hit)
    onTouched(part, hit)
    end)
end



function HazardService.Start()
-- get every hazard tagged part (maintainable)

    CollectionService:GetInstanceAddedSignal(GameConfig.HazardTag):Connect(function(part)--finds new tags
        setupHazard(part)
    end)

    for _,part in CollectionService:GetTagged(GameConfig.HazardTag) do
        setupHazard(part)
    end

    Players.PlayerRemoving:Connect(function(player)
        lastHit[player] = nil
    end)
    
    

end

return HazardService


