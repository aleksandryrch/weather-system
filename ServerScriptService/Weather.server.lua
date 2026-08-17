-- WeatherServer
-- Deterministic schedule: the same day and slot gives the same weather every week.
-- Owns CurrentWeather / CurrentWeatherId on workspace and fires WeatherChanged.

local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Modules   = ReplicatedStorage:WaitForChild("Modules")
local Schedule  = require(Modules:WaitForChild("WeatherSchedule"))
local Types     = require(Modules:WaitForChild("WeatherTypes"))

local weatherEvent = ReplicatedStorage:FindFirstChild("WeatherChanged")
if not weatherEvent then
	weatherEvent        = Instance.new("RemoteEvent")
	weatherEvent.Name   = "WeatherChanged"
	weatherEvent.Parent = ReplicatedStorage
end

local currentWeatherId = nil
local JOIN_TRANSITION  = 6   -- seconds for late-joiners

local function applyWeather(weatherId, transitionTime)
	if weatherId == currentWeatherId then return end
	currentWeatherId = weatherId

	local preset = Types._ById[weatherId]
	transitionTime = transitionTime or (preset and preset.transition) or 120

	-- Server-side reads use these attributes.
	local family = preset and preset.family or "Clear"
	workspace:SetAttribute("CurrentWeather", family)
	workspace:SetAttribute("CurrentWeatherId", weatherId)

	for _, player in ipairs(Players:GetPlayers()) do
		pcall(function()
			weatherEvent:FireClient(player, weatherId, transitionTime)
		end)
	end

	local t = os.date("!*t")
	local h = (t.hour + Schedule.UTC_OFFSET) % 24
	print(("[WeatherServer] %s | transition: %ds | %02d:%02d"):format(
		weatherId, transitionTime, h, t.min))
end

local function checkDebugOverride()
	local override = workspace:GetAttribute("DebugWeatherOverride")
	if override and typeof(override) == "string" and override ~= "" then
		if Types._ById[override] then
			return override
		end
	end
	return nil
end

-- Main loop

task.spawn(function()
	task.wait(3)

	-- Initial weather, fast transition
	local initial = checkDebugOverride() or Schedule.GetCurrentWeather()
	applyWeather(initial, 6)

	while true do
		-- Wait until the next 30-min slot
		local waitTime = math.min(Schedule.GetSecondsUntilNextChange(), 30)
		task.wait(math.max(waitTime, 5))

		local override = checkDebugOverride()
		if override then
			applyWeather(override, 4)
		else
			local scheduled = Schedule.GetCurrentWeather()
			if scheduled ~= currentWeatherId then
				local preset = Types._ById[scheduled]
				applyWeather(scheduled, preset and preset.transition or 120)
			end
		end
	end
end)

-- Loop above only reads the override on its next tick, up to 30s late
workspace:GetAttributeChangedSignal("DebugWeatherOverride"):Connect(function()
	local override = checkDebugOverride()
	if override then
		applyWeather(override, 4)
	else
		local scheduled = Schedule.GetCurrentWeather()
		local preset = Types._ById[scheduled]
		applyWeather(scheduled, preset and preset.transition or 120)
	end
end)

local function sendWeatherToPlayer(player)
	if not player or not player.Parent then return end
	task.wait(4)
	if not player.Parent then return end
	if currentWeatherId then
		pcall(function()
			weatherEvent:FireClient(player, currentWeatherId, JOIN_TRANSITION)
		end)
		print(("[WeatherServer] Weather sent to %s (%s)"):format(player.Name, currentWeatherId))
	end
end

Players.PlayerAdded:Connect(function(player)
	task.spawn(sendWeatherToPlayer, player)
end)

print("[WeatherServer] schedule active")
