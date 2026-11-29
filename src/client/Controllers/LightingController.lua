-- client only: makes the sky match the run clock
-- never decides what time it is.  reads the server's start time
-- asks TimeUtil where we are, applies to Lighting every frame

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared.Config.GameConfig)
local TimeUtil = require(Shared.Utils.TimeUtil)

local LightingController = {}

local startTime = nil -- nil until the server's attribute has replicated

-- Re-reads the attribute, runs once now and again whenever it changes
local function refreshStartTime()
	startTime = Workspace:GetAttribute(GameConfig.StartAttribute)
end

function LightingController.Start()
	-- Handle both cases: attribute already here or arriving soon
	Workspace:GetAttributeChangedSignal(GameConfig.StartAttribute):Connect(refreshStartTime)
	refreshStartTime()

	-- Runs every frame just before render so sun moves smoothly
	RunService.PreRender:Connect(function()
		if startTime == nil then
			return -- start time hasn't arrived yet; do nothing this frame
		end
		local state = TimeUtil.Formula(Workspace:GetServerTimeNow() - startTime, GameConfig)
		Lighting.ClockTime = state.ClockTime
	end)
end

return LightingController