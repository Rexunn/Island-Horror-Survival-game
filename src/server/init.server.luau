-- Entry point for the server, starts every service in order
-- anything that depends on time must start after TimeService

local Services = script.Services

local TimeService = require(Services.TimeService)

TimeService.Start()