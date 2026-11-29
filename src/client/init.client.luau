-- Entry point for the client: starts every controller

local Controllers = script.Controllers

local LightingController = require(Controllers.LightingController)

LightingController.Start()