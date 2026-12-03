-- Client only: spawns first person arms and keep them in frame
-- purely cosmetic and locale
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local shared = ReplicatedStorage:WaitForChild("shared")
local GameConfig = require(shared.config.GameConfig)
local rigTemplate = shared:WaitForChild("assets"):WaitForChild("ViewModelRig")

local ViewModelController = {}

local viewModel = nil -- our clone of the rig; nil until Start runs

-- Make every part purely visual: no collisions, no physics, ignored by raycasts.
local function prepareParts(rig)
	for _, part in rig:GetDescendants() do
		if part:IsA("BasePart") then
			part.CanCollide = false -- can't push the player or walls
			part.CanQuery = false   -- raycasts (e.g. flashlight in M3) pass through
			part.CanTouch = false   -- doesn't fire Touched events
			part.Massless = true    -- adds no weight to anything
			part.CastShadow = false -- no floating arm shadows on the ground
		end
	end

	-- Only the root is anchored. The arms hang off it through Motor6Ds and
	-- must stay unanchored so animations can move them later (step 7).
	rig.PrimaryPart.Anchored = true
	rig.PrimaryPart.Transparency = 1 -- the root is just a handle, never seen
end

-- Runs every frame, straight after the camera has moved.
local function update()
	local camera = Workspace.CurrentCamera
	-- Camera CFrame * offset = "the offset, measured from where the camera is looking".
	viewModel:PivotTo(camera.CFrame * GameConfig.ViewModelOffset)
end

-- Called once by init.client.luau.
function ViewModelController.Start()
	viewModel = rigTemplate:Clone()
	prepareParts(viewModel)
	-- Children of the camera exist only on this client and survive respawns.
	viewModel.Parent = Workspace.CurrentCamera

	-- Camera priority + 1 = run right after the default camera updates,
	-- so the arms use THIS frame's camera position, not last frame's.
	RunService:BindToRenderStep("ViewModel", Enum.RenderPriority.Camera.Value + 1, update)
    print("ViewModel started")
end

return ViewModelController