-- formula that turns seconds into "where are we in the run"
-- testable works on server and client.

local TimeUtil = {}


function TimeUtil.Formula(elapsedSeconds, config)
	-- Clamp negatives (clocks can disagree a tiny amount) + starting offset
	local total = math.max(elapsedSeconds, 0) + config.StartTime * config.DayLength

	-- first day is "Day 1", no upper limit 
	local day = math.floor(total / config.DayLength) + 1

	-- day position
	local position = (total % config.DayLength) / config.DayLength

	-- Find the last phase whose start is at or before the position
	local index = 1
	for i, phase in ipairs(config.Phases) do
		if position >= phase.start then
			index = i
		end
	end

	-- Blend sky hour between phase's clock and next phase's clock
	-- After last phase, wrap to the first phase's clock (+24 so hours keep rising)
	local current = config.Phases[index]
	local nextPhase = config.Phases[index + 1]
	local nextStart = nextPhase and nextPhase.start or 1
	local nextClock = nextPhase and nextPhase.clock or (config.Phases[1].clock + 24)

	local progress = (position - current.start) / (nextStart - current.start) -- 0-1 within this phase
	local clockTime = (current.clock + (nextClock - current.clock) * progress) % 24 -- wrap to 0-24

	return {
		Day = day,
		Position = position,
		Phase = current.name,
		ClockTime = clockTime,
	}
end

return TimeUtil