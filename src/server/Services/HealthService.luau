--Server
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local shared = ReplicatedStorage:WaitForChild("shared")
local GameConfig = require(shared.config.GameConfig)

local Players = game:GetService("Players")


local HealthService = {}



local function onDeath(player)
    -- tagged print for now
    print(player.Name .. "Is Dead!")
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

    humanoid.died:Connect(function(player)
    onDeath(player)
    end)
    
    print("[HealthService] spawned ", player.Name)
    
    return
end

local function OnPlayerAdded(player)
    OnCharacterAdded(player.character)
    return
end



function HealthService.Damage(player, amount)
    -- only way to hurt someone
    
    player.Characater.Humanoid:TakeDamage(amount)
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
   
    for _, player in workspace.Players:GetChildren() do
        Players.PlayerAdded:Connect(function(player)
            OnPlayerAdded(player)
        end)
    end
    
end


return HealthService