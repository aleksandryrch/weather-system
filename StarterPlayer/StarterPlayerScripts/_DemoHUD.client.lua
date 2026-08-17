-- On-screen readout for the demo, not part of the weather system.
-- Delete before porting back.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local Modules = ReplicatedStorage:WaitForChild("Modules")
local Types = require(Modules:WaitForChild("WeatherTypes"))

-- MenuController fires this on PLAY in the real place, WeatherClient waits for it
require(Modules:WaitForChild("GameReady")).Fire()

local control = ReplicatedStorage:WaitForChild("_DemoWeatherControl")
local weatherEvent = ReplicatedStorage:WaitForChild("WeatherChanged")

local gui = Instance.new("ScreenGui")
gui.Name = "_DemoHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local box = Instance.new("TextLabel")
box.BackgroundTransparency = 1
box.Position = UDim2.fromOffset(16, 12)
box.Size = UDim2.fromOffset(460, 110)
box.Font = Enum.Font.Code
box.TextSize = 16
box.TextColor3 = Color3.new(1, 1, 1)
box.TextStrokeTransparency = 0.4
box.TextXAlignment = Enum.TextXAlignment.Left
box.TextYAlignment = Enum.TextYAlignment.Top
box.Text = ""
box.Parent = gui

local applied, appliedFamily, appliedTime
local requested, index, total
local auto, scheduled = true, true

local function render()
	box.Text = table.concat({
		applied and ("applied     %s   %s   %ds"):format(applied, appliedFamily, appliedTime)
			or "applied     -",
		scheduled and "requested   schedule"
			or ("requested   %s   %d/%d"):format(requested, index, total),
		"auto        " .. (auto and "on" or "off"),
		"",
		"[ ] prev/next    P auto    O schedule",
	}, "\n")
end

weatherEvent.OnClientEvent:Connect(function(weatherId, transitionTime)
	local preset = Types._ById[weatherId]
	applied = weatherId
	appliedFamily = preset and preset.family or "?"
	appliedTime = transitionTime or 0
	render()
end)

control.OnClientEvent:Connect(function(state)
	requested = state.requestedId
	index = state.index
	total = state.total
	auto = state.auto
	scheduled = state.scheduled
	render()
end)

local keys = {
	[Enum.KeyCode.RightBracket] = "next",
	[Enum.KeyCode.LeftBracket] = "prev",
	[Enum.KeyCode.P] = "auto",
	[Enum.KeyCode.O] = "schedule",
}

UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and keys[input.KeyCode] then
		control:FireServer(keys[input.KeyCode])
	end
end)

render()
