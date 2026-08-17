-- Deterministic weather schedule, 7 days by 24 hours with optional :30 overrides.
-- Days: 1=Sunday ... 7=Saturday, matching os.date("!*t").wday

local Schedule = {}

-- UTC_OFFSET applied on the server before lookup
Schedule.UTC_OFFSET = 3

-- Format: SCHEDULE[dayOfWeek][hour] = WeatherTypeId
-- Half-hours: SCHEDULE_HALF[dayOfWeek][hour] = WeatherTypeId (optional override for :30)
-- If no half-hour entry, the full-hour weather persists

Schedule.SCHEDULE = {
	-- Sunday
	[1] = {
		[0]  = "SnowNight",       [1]  = "SnowNight",       [2]  = "SnowNight",
		[3]  = "LightFog",        [4]  = "MorningMist",     [5]  = "MorningMist",
		[6]  = "Sunrise",         [7]  = "ClearHazy",       [8]  = "PartlyCloudy",
		[9]  = "ClearSunny",      [10] = "ClearSunny",      [11] = "ClearSunny",
		[12] = "ClearSunny",      [13] = "ClearSunny",      [14] = "ClearSunny",
		[15] = "ClearSunny",      [16] = "ClearSunny",      [17] = "GoldenHour",
		[18] = "GoldenHour",      [19] = "ClearNight",      [20] = "ClearNight",
		[21] = "ClearNight",      [22] = "BloodMoon",       [23] = "BloodMoon",
	},

	-- Monday
	[2] = {
		[0]  = "ClearNight",      [1]  = "ClearNight",      [2]  = "MoonlitNight",
		[3]  = "MoonlitNight",    [4]  = "MorningMist",     [5]  = "MorningMist",
		[6]  = "Sunrise",         [7]  = "ClearSunny",      [8]  = "ClearSunny",
		[9]  = "ClearSunny",      [10] = "ClearSunny",      [11] = "ClearSunny",
		[12] = "HeatHaze",        [13] = "HeatHaze",        [14] = "HeatHaze",
		[15] = "HeatHaze",        [16] = "HeatHaze",        [17] = "HeatStormApproaching",
		[18] = "HeatStormApproaching", [19] = "HeatStormApproaching", [20] = "CloudyNight",
		[21] = "ThunderstormNight",     [22] = "ThunderstormNight",     [23] = "CloudyNight",
	},

	-- Tuesday
	[3] = {
		[0]  = "CloudyNight",     [1]  = "CloudyNight",     [2]  = "CloudyNight",
		[3]  = "OvercastDark",    [4]  = "OvercastDark",    [5]  = "OvercastDark",
		[6]  = "OvercastDark",    [7]  = "Overcast",        [8]  = "Overcast",
		[9]  = "HeavyRain",       [10] = "HeavyRain",       [11] = "HeavyRain",
		[12] = "Thunderstorm",    [13] = "Thunderstorm",    [14] = "Thunderstorm",
		[15] = "Thunderstorm",    [16] = "Thunderstorm",    [17] = "HeavyRain",
		[18] = "ThunderstormNight", [19] = "ThunderstormNight", [20] = "ThunderstormNight",
		[21] = "RainNight",       [22] = "RainNight",       [23] = "RainNight",
	},

	-- Wednesday
	[4] = {
		[0]  = "RainNight",       [1]  = "RainNight",       [2]  = "NightFog",
		[3]  = "HeavyFog",        [4]  = "HeavyFog",        [5]  = "HeavyFog",
		[6]  = "LightFog",        [7]  = "LightFog",        [8]  = "Drizzle",
		[9]  = "Drizzle",         [10] = "Overcast",        [11] = "PartlyCloudy",
		[12] = "PartlyCloudy",    [13] = "MackerelSky",     [14] = "MackerelSky",
		[15] = "ClearHazy",       [16] = "ClearSunny",      [17] = "GoldenHour",
		[18] = "GoldenHour",      [19] = "GoldenHour",      [20] = "MoonlitNight",
		[21] = "MoonlitNight",    [22] = "MoonlitNight",    [23] = "MoonlitNight",
	},

	-- Thursday
	[5] = {
		[0]  = "MoonlitNight",    [1]  = "MoonlitNight",    [2]  = "MoonlitNight",
		[3]  = "ValleyInversion", [4]  = "ValleyInversion", [5]  = "ValleyInversion",
		[6]  = "Sunrise",         [7]  = "ClearSunny",      [8]  = "ClearSunny",
		[9]  = "ClearSunny",      [10] = "ClearSunny",      [11] = "ClearSunny",
		[12] = "ClearSunny",      [13] = "ClearSunny",      [14] = "ClearSunny",
		[15] = "ClearSunny",      [16] = "ClearSunny",      [17] = "GoldenHour",
		[18] = "GoldenHour",      [19] = "ClearNight",      [20] = "AuroraNight",
		[21] = "AuroraNight",     [22] = "AuroraNight",     [23] = "AuroraNight",
	},

	-- Friday
	[6] = {
		[0]  = "AuroraNight",     [1]  = "ClearNight",      [2]  = "ClearNight",
		[3]  = "NightFog",        [4]  = "NightFog",        [5]  = "LightFog",
		[6]  = "LightFog",        [7]  = "PartlyCloudy",    [8]  = "PartlyCloudy",
		[9]  = "Overcast",        [10] = "Overcast",        [11] = "OvercastDark",
		[12] = "OvercastDark",    [13] = "LightSnow",       [14] = "LightSnow",
		[15] = "MediumSnow",      [16] = "MediumSnow",      [17] = "HeavySnow",
		[18] = "HeavySnow",       [19] = "SnowNight",       [20] = "SnowNight",
		[21] = "SnowNight",       [22] = "SnowNight",       [23] = "SnowNight",
	},

	-- Saturday
	[7] = {
		[0]  = "SnowNight",       [1]  = "SnowNight",       [2]  = "SnowNight",
		[3]  = "IceFog",          [4]  = "IceFog",          [5]  = "IceFog",
		[6]  = "PartlyCloudy",    [7]  = "PartlyCloudy",    [8]  = "PartlyCloudy",
		[9]  = "LightSnow",       [10] = "MediumSnow",      [11] = "MediumSnow",
		[12] = "HeavySnow",       [13] = "HeavySnow",       [14] = "HeavySnow",
		[15] = "Blizzard",        [16] = "Blizzard",        [17] = "Blizzard",
		[18] = "Blizzard",        [19] = "Blizzard",        [20] = "HeavySnow",
		[21] = "SnowNight",       [22] = "SnowNight",       [23] = "SnowNight",
	},
}

-- Optional half-hour overrides (:30 mark)
Schedule.HALF_HOUR = {
	[3] = { -- Tuesday
		[16] = "ClearHazy",
	},
	[7] = { -- Saturday
		[22] = "MoonlitNight",
	},
}

function Schedule.GetWeather(dayOfWeek, hour, minute)
	minute = minute or 0

	if minute >= 30 then
		local halfDay = Schedule.HALF_HOUR[dayOfWeek]
		if halfDay and halfDay[hour] then
			return halfDay[hour]
		end
	end

	local daySchedule = Schedule.SCHEDULE[dayOfWeek]
	if not daySchedule then
		-- fallback to Monday
		daySchedule = Schedule.SCHEDULE[2]
	end

	return daySchedule[hour] or "ClearSunny"
end

function Schedule.GetCurrentWeather()
	local t = os.date("!*t")
	local h = (t.hour + Schedule.UTC_OFFSET) % 24

	-- Day might shift if UTC+offset crosses midnight
	local dayShift = 0
	if t.hour + Schedule.UTC_OFFSET >= 24 then dayShift = 1 end
	-- os.date wday: 1=Sunday
	local wday = ((t.wday - 1 + dayShift) % 7) + 1

	return Schedule.GetWeather(wday, h, t.min)
end

function Schedule.GetSecondsUntilNextChange()
	local t = os.date("!*t")
	local m = t.min
	local s = t.sec
	local minutesLeft
	if m < 30 then
		minutesLeft = 30 - m
	else
		minutesLeft = 60 - m
	end
	return (minutesLeft * 60) - s
end

function Schedule.GetUpcoming(count)
	count = count or 6
	local result = {}
	local t = os.date("!*t")
	local offset = Schedule.UTC_OFFSET
	local baseH = (t.hour + offset) % 24
	local baseM = t.min
	local baseWday = t.wday
	if t.hour + offset >= 24 then baseWday = (baseWday % 7) + 1 end

	local slotM = baseM >= 30 and 30 or 0
	local h, m, wday = baseH, slotM, baseWday

	for _ = 1, count do
		m += 30
		if m >= 60 then m = 0; h += 1 end
		if h >= 24 then h = 0; wday = (wday % 7) + 1 end

		local id = Schedule.GetWeather(wday, h, m)
		local dayNames = {"Sun","Mon","Tue","Wed","Thu","Fri","Sat"}
		table.insert(result, {
			weatherId = id,
			time = string.format("%s %02d:%02d", dayNames[wday], h, m),
		})
	end
	return result
end

return Schedule
