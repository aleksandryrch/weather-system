-- Demo harness for the empty place, not part of the weather system.
-- Delete before porting back.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Modules = ReplicatedStorage:WaitForChild("Modules")
local Types = require(Modules:WaitForChild("WeatherTypes"))
local control = ReplicatedStorage:WaitForChild("_DemoWeatherControl")

local AUTO_INTERVAL = 10
local START_DELAY = 5

-- _AllSchedulable is filled from pairs(), so its order changes between runs
local function buildOrder()
	local byFamily, families = {}, {}

	for _, id in ipairs(Types._AllSchedulable) do
		local family = Types._ById[id].family
		if not byFamily[family] then
			byFamily[family] = {}
			table.insert(families, family)
		end
		table.insert(byFamily[family], id)
	end

	table.sort(families)

	local order = {}
	for _, family in ipairs(families) do
		table.sort(byFamily[family])
		for _, id in ipairs(byFamily[family]) do
			table.insert(order, id)
		end
	end

	return order
end

local order = buildOrder()
local index = 1
local autoMode = true

local function broadcast()
	control:FireAllClients({
		requestedId = order[index],
		index = index,
		total = #order,
		auto = autoMode,
		scheduled = workspace:GetAttribute("DebugWeatherOverride") == nil,
	})
end

local function apply()
	workspace:SetAttribute("DebugWeatherOverride", order[index])
	broadcast()
end

local function step(delta)
	index = ((index - 1 + delta) % #order) + 1
	apply()
end

local lastAction = {}

control.OnServerEvent:Connect(function(player, action)
	if typeof(action) ~= "string" then return end

	local now = os.clock()
	if lastAction[player] and now - lastAction[player] < 0.5 then return end
	lastAction[player] = now

	if action == "next" then
		autoMode = false
		step(1)
	elseif action == "prev" then
		autoMode = false
		step(-1)
	elseif action == "auto" then
		autoMode = not autoMode
		broadcast()
	elseif action == "schedule" then
		autoMode = false
		workspace:SetAttribute("DebugWeatherOverride", nil)
		broadcast()
	end
end)

Players.PlayerRemoving:Connect(function(player)
	lastAction[player] = nil
end)

task.spawn(function()
	task.wait(START_DELAY)
	apply()

	while true do
		task.wait(AUTO_INTERVAL)
		if autoMode then
			step(1)
		end
	end
end)

print(("[Demo] %d presets, auto every %ds"):format(#order, AUTO_INTERVAL))
