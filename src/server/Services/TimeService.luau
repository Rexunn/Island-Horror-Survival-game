-- (server only) owns the run clock.


local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared.Config.GameConfig)
local TimeUtil = require(Shared.Utils.TimeUtil)

local TimeService = {}

local startTime = 0 -- server-clock timestamp of when the run began

-- Called once by init.server
function TimeService.Start()
	startTime = Workspace:GetServerTimeNow()
	-- Attributes on Workspace replicate to every client, including late joiners.
	Workspace:SetAttribute(GameConfig.StartAttribute, startTime)
end

-- Current Day / Position / Phase / ClockTime, computed on demand (not stored)
function TimeService.GetState()
	return TimeUtil.Formula(Workspace:GetServerTimeNow() - startTime, GameConfig)
end

-- Convenience for pirate (M3) and anything else that only cares about night
function TimeService.IsNight()
	return TimeService.GetState().Phase == "night"
end

return TimeService