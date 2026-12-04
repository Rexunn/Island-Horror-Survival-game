--Server
local GameConfig = require(shared.config.GameConfig)

local HealthService = {}

function HealthService.Start()
    --called by init
    --hooks player and character spawning
end

local function onCharacterAdded(character)

    --set max health/hp from gameconfig
    --connect died

end

local function onDeath(player)
    -- tagged print for now
    --later hook that services react to
end

function HealthService.Damage(player, amount)
    -- only way to hurt someone
end 

function HealthService.GetHealth(player)
    -- return current and max hp
end 

function HealthService.isDead(player)
    -- return True/False
end 