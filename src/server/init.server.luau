-- Entry point for the server, starts every service in order
-- anything that depends on time must start after TimeService

local Services = script.Services

local HealthService = require(script.Services.HealthService)
local TimeService = require(script.Services.TimeService)

TimeService.Start()
HealthService.Start()