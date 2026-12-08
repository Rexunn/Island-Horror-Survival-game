local HealthService = require(script.Parent.HealthService)
-- server: dmg must be authoritative

local HazardService = {}


function HazardService.Start()
-- get every hazard tagged part (maintainable)
end

local function setupHazard(part)
-- connect this part to onTouched
end

local function onTouched(part, hit) -- hit = player(s)
--cd check, read part's damage, call healthservice.damage
end

function HazardService.lastHit(table)

end

return HazardService


