--Server
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local shared = ReplicatedStorage:WaitForChild("shared")
local GameConfig = require(shared.config.GameConfig)

local Players = game:GetService("Players")


local HealthService = {}



local function onDeath(player)
    -- tagged print for now
    print(player.Name .. " Is Dead!")
    --later hook that services react to
    return
end


local function OnCharacterAdded(character)

    --set max health/hp from gameconfig
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.MaxHealth = GameConfig.PlayerMaxHealth
    humanoid.Health  = GameConfig.PlayerMaxHealth

    --connect died
    local player = Players:GetPlayerFromCharacter(character)

    humanoid.Died:Connect(function()
    onDeath(player)
    end)

    print("[HealthService] spawned ", player.Name)
    
    return
end


local function OnPlayerAdded(player)

    player.CharacterAdded:Connect(function()
    OnCharacterAdded(player.Character)
    return
    end)

    if player.Character then
        OnCharacterAdded(player.Character) --backup character spawning before connection made
    end
end



function HealthService.Damage(player, amount)
    -- only way to hurt someone
    player.Character.Humanoid:TakeDamage(amount)
    return
end

function HealthService.GetHealth(player)
    -- return current and max hp
    return player.Character.Humanoid.Health,player.Character.Humanoid.MaxHealth
end 

function HealthService.IsDead(player)
    -- return True/False
    local dead = player.Character.Humanoid.Health < 1

    return dead
end 


function HealthService.Start()
    --called by init
    --hooks player and character spawning
    Players.PlayerAdded:Connect(function(player)
            OnPlayerAdded(player)
        end)
   
    for _, player in Players:GetPlayers() do

        OnPlayerAdded(player)
    end

    


    
end


return HealthService