-- Group is parented last, so the client never sees it half-filled.

local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Data = require(ReplicatedStorage.Modules.WeatherSounds)

local group = Instance.new("SoundGroup")
group.Name = "WeatherSounds"
group.Volume = Data.groupVolume

for _, entry in ipairs(Data.sounds) do
	local sound = Instance.new("Sound")
	sound.Name = entry[1]
	sound.SoundId = entry[2]
	sound.Looped = entry[3]
	for key, value in pairs(Data.defaults) do
		sound[key] = value
	end
	for key, value in pairs(entry[4] or {}) do
		sound[key] = value
	end
	sound.Parent = group
end

group.Parent = SoundService
