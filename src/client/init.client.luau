-- Entry point for the client: starts every controller

local Controllers = script.Controllers

local LightingController = require(Controllers.LightingController)
local ViewModelController = require(Controllers.ViewModelController)
local HudController = require(Controllers.HudController)


LightingController.Start()
ViewModelController.Start()
HudController.Start()