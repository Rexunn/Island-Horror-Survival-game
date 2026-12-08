-- Entry point for the server, starts every service in order
-- anything that depends on time must start after TimeService

local services = script.Services

local HealthService = require(services.HealthService)
local HazardService = require(services.HazardService)
local TimeService = require(services.TimeService)

TimeService.Start()
HealthService.Start()
HazardService.Start()