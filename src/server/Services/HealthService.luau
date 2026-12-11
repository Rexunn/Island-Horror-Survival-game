--Server
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local shared = ReplicatedStorage:WaitForChild("shared")
local GameConfig = require(shared.config.GameConfig)

local Players = game:GetService("Players")


local HealthService = {}



local function onDeath(player)
    -- tagged print for now
    print("[HealthService] ", player.Name .. " Is Dead!")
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
    if HealthService.IsDead(player) then
        onDeath(player)
    end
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


local function getHumanoid(player)
	local character = player.Character          -- the player's current character (may be nil)
	if not character then                      -- nothing to search inside?
		return nil
	end
	return character:WaitForChild("Humanoid") 

end


function HealthService.Damage(player, amount)
    -- only way to hurt someone
    local humanoid =  getHumanoid(player)

    humanoid:TakeDamage(amount)
    return
end


function HealthService.GetHealth(player)
    -- return current and max hp
    local humanoid =  getHumanoid(player)

    return humanoid.Health,humanoid.MaxHealth
end 

function HealthService.IsDead(player)
    -- return True/False
    local humanoid =  getHumanoid(player)

    local dead = player.Character.Humanoid.Health < 1

    return dead --no character means "not in play"or cannot be hit atm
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