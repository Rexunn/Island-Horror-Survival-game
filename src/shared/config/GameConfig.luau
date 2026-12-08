
-- every tunable number is in here


local GameConfig = {
	-- placeholder: 5 minutes
	DayLength = 300,

	-- start of day
	StartTime = 0.15,

	-- Phases in ascending order of `start`
	Phases = {
		{ name = "dawn",  start = 0,    clock = 5.5 },
		{ name = "day",   start = 0.15, clock = 8 },
		{ name = "dusk",  start = 0.65, clock = 17.5 },
		{ name = "night", start = 0.8,  clock = 19.5 },
	},

	-- attribute server uses to publish the run's start time
	StartAttribute = "RunStartTime",

	-- Player defaults 
	PlayerMaxHealth = 100,
	PlayerWalkSpeed = 12,


	--Viewmodel sits relvative to camera 
	--forward is negative z
	ViewModelOffset = CFrame.new(0, -1.5, -2),

	--Hazard tag
	HazardTag = "Hazard",
	HazardCD = 3,

	
}

return GameConfig