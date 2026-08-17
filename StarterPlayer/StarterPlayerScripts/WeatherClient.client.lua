-- WeatherClient
-- Applies presets arriving on WeatherChanged: lighting, particles, sound layers, lightning.

local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting          = game:GetService("Lighting")
local TweenService      = game:GetService("TweenService")
local RunService        = game:GetService("RunService")
local SoundService      = game:GetService("SoundService")

local player = Players.LocalPlayer

local Modules   = ReplicatedStorage:WaitForChild("Modules", 10)
local Types     = Modules and require(Modules:WaitForChild("WeatherTypes"))
local GameReady = Modules and require(Modules:WaitForChild("GameReady"))
local soundsActive = false

-- Altitude config
local ALT = {
	FOREST_CUTOFF  = 450,
	WIND_START     = 200,
	WIND_MAX       = 1600,
	SNOW_START     = 800,
	SNOW_MEDIUM    = 1000,
	SNOW_HEAVY     = 1200,
	SNOW_MAX       = 1600,
	BREATHE_START  = 900,
	ECHO_START     = 1400,
	GUST_BASE_ALT  = 300,
}

local UTC_OFFSET = 3

-- Sounds

local soundGroup = SoundService:WaitForChild("WeatherSounds", 10)
if not soundGroup then
	warn("[WeatherClient] WeatherSounds SoundGroup not found")
end

local function getS(name)
	if not soundGroup then return nil end
	local s = soundGroup:FindFirstChild(name)
	if not s then
		warn("[WeatherClient] Sound missing in WeatherSounds: " .. tostring(name))
	end
	return s
end

local sRainLight   = getS("RainLight")
local sRainHeavy   = getS("RainHeavy")
local sWindLight   = getS("WindLight")
local sWindMedium  = getS("WindMedium")
local sWindStrong  = getS("WindStrong")
local sBirdsOpen   = getS("BirdsOpen")
local sBirdsMorn   = getS("BirdsMorning")
local sForestDay   = getS("ForestDay")
local sForestBirds = getS("ForestBirds")
local sCrickets    = getS("Crickets")
local sNightWind   = getS("NightWind")
local sFogAmbient  = getS("FogAmbient")
local sBlizzard    = getS("Blizzard")
local sWindEcho    = getS("WindEcho")
local sBreath      = getS("HeavyBreath")

local altWindSounds = {}
for i = 1, 10 do
	altWindSounds[i] = getS("AltWind" .. i)
end

local gustSounds    = { getS("Gust1"),    getS("Gust2"),    getS("Gust3") }
local thunderSounds = { getS("Thunder1"), getS("Thunder2"), getS("Thunder3") }
local ambientSounds = {
	getS("RustleLeaves"), getS("RustleGrass"), getS("TwigSnap"),
	getS("DryLeaf"),      getS("FootstepDirt"), getS("FootstepGrass"),
	getS("DistBird"),     getS("CreakTree"),    getS("BushRustle"),
	getS("UnknownStep"),
}

local bgSounds = {
	sRainLight, sRainHeavy, sWindLight, sWindMedium, sWindStrong,
	sBirdsOpen, sBirdsMorn, sForestDay, sForestBirds,
	sCrickets, sNightWind, sFogAmbient, sBreath, sWindEcho, sBlizzard,
}
for _, s in ipairs(altWindSounds) do table.insert(bgSounds, s) end

local soundTweens = {}
local function fadeSound(sound, targetVol, time)
	if not soundsActive then targetVol = 0 end
	if not sound or not sound.Parent then return end
	if soundTweens[sound] then soundTweens[sound]:Cancel() end
	local tw = TweenService:Create(sound,
		TweenInfo.new(time or 2.0, Enum.EasingStyle.Sine),
		{ Volume = math.clamp(targetVol, 0, 1) })
	soundTweens[sound] = tw
	tw:Play()
end

local function muteAll(time)
	for _, s in ipairs(bgSounds) do fadeSound(s, 0, time or 2) end
end

-- Rain particles
local function buildRainSystem()
	local folder = Instance.new("Folder", workspace)
	folder.Name = "LocalWeatherFX"

	local rainPart = Instance.new("Part", folder)
	rainPart.Name = "RainPart"; rainPart.Size = Vector3.new(55, 1, 55)
	rainPart.Anchored = true; rainPart.CanCollide = false
	rainPart.Transparency = 1; rainPart.CastShadow = false

	local re = Instance.new("ParticleEmitter", rainPart)
	re.Enabled = false; re.Rate = 0
	re.Lifetime = NumberRange.new(0.5, 0.72)
	re.Speed = NumberRange.new(52, 65); re.SpreadAngle = Vector2.new(3, 3)
	re.LightInfluence = 0.4; re.LightEmission = 0.04
	re.Rotation = NumberRange.new(-6, 6)
	re.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.042), NumberSequenceKeypoint.new(1, 0.042) })
	re.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.22), NumberSequenceKeypoint.new(0.82, 0.28), NumberSequenceKeypoint.new(1, 1) })
	re.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(148, 175, 210)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(125, 152, 190)) })

	local splashPart = Instance.new("Part", folder)
	splashPart.Name = "SplashPart"; splashPart.Size = Vector3.new(30, 0.2, 30)
	splashPart.Anchored = true; splashPart.CanCollide = false
	splashPart.Transparency = 1; splashPart.CastShadow = false

	local se = Instance.new("ParticleEmitter", splashPart)
	se.Enabled = false; se.Rate = 0
	se.Lifetime = NumberRange.new(0.12, 0.32)
	se.Speed = NumberRange.new(1.5, 6); se.SpreadAngle = Vector2.new(75, 75)
	se.LightInfluence = 0.28
	se.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.065), NumberSequenceKeypoint.new(0.5, 0.038), NumberSequenceKeypoint.new(1, 0) })
	se.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.38), NumberSequenceKeypoint.new(1, 1) })
	se.Color = ColorSequence.new(Color3.fromRGB(145, 170, 205))

	return { folder = folder, rainPart = rainPart, rainEmitter = re, splashPart = splashPart, splashEmitter = se }
end
local rainSystem = buildRainSystem()

-- Snow particles
local function buildSnowSystem()
	local folder = Instance.new("Folder", workspace)
	folder.Name = "SnowFX"

	local snowTop = Instance.new("Part", folder)
	snowTop.Name = "SnowTop"; snowTop.Size = Vector3.new(50, 1, 50)
	snowTop.Anchored = true; snowTop.CanCollide = false
	snowTop.Transparency = 1; snowTop.CastShadow = false

	local snowMain = Instance.new("ParticleEmitter", snowTop)
	snowMain.Enabled = false; snowMain.Rate = 0
	snowMain.Lifetime = NumberRange.new(3.0, 5.5)
	snowMain.Speed = NumberRange.new(5, 14); snowMain.SpreadAngle = Vector2.new(35, 35)
	snowMain.LightInfluence = 0.88; snowMain.LightEmission = 0.06
	snowMain.Rotation = NumberRange.new(-180, 180); snowMain.RotSpeed = NumberRange.new(-25, 25)
	snowMain.Acceleration = Vector3.new(0, -1.8, 0)
	snowMain.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.08, 0.13),
		NumberSequenceKeypoint.new(0.9, 0.10), NumberSequenceKeypoint.new(1, 0) })
	snowMain.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.08, 0.12),
		NumberSequenceKeypoint.new(0.88, 0.18), NumberSequenceKeypoint.new(1, 1) })
	snowMain.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(225, 238, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 222, 252)) })

	local blizzPart = Instance.new("Part", folder)
	blizzPart.Name = "BlizzardPart"; blizzPart.Size = Vector3.new(45, 45, 45)
	blizzPart.Anchored = true; blizzPart.CanCollide = false
	blizzPart.Transparency = 1; blizzPart.CastShadow = false

	local blizzEmit = Instance.new("ParticleEmitter", blizzPart)
	blizzEmit.Enabled = false; blizzEmit.Rate = 0
	blizzEmit.Lifetime = NumberRange.new(0.6, 1.4)
	blizzEmit.Speed = NumberRange.new(20, 55); blizzEmit.SpreadAngle = Vector2.new(180, 20)
	blizzEmit.LightInfluence = 0.75; blizzEmit.LightEmission = 0.04
	blizzEmit.Rotation = NumberRange.new(-45, 45); blizzEmit.RotSpeed = NumberRange.new(-60, 60)
	blizzEmit.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.1, 0.08),
		NumberSequenceKeypoint.new(0.8, 0.05), NumberSequenceKeypoint.new(1, 0) })
	blizzEmit.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.25),
		NumberSequenceKeypoint.new(0.8, 0.4), NumberSequenceKeypoint.new(1, 1) })
	blizzEmit.Color = ColorSequence.new(Color3.fromRGB(210, 228, 255))

	local swirlPart = Instance.new("Part", folder)
	swirlPart.Name = "SwirlPart"; swirlPart.Size = Vector3.new(20, 20, 20)
	swirlPart.Anchored = true; swirlPart.CanCollide = false
	swirlPart.Transparency = 1; swirlPart.CastShadow = false

	local swirlEmit = Instance.new("ParticleEmitter", swirlPart)
	swirlEmit.Enabled = false; swirlEmit.Rate = 0
	swirlEmit.Lifetime = NumberRange.new(1.2, 2.8)
	swirlEmit.Speed = NumberRange.new(8, 22); swirlEmit.SpreadAngle = Vector2.new(90, 90)
	swirlEmit.LightInfluence = 0.7; swirlEmit.Rotation = NumberRange.new(-180, 180)
	swirlEmit.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.15, 0.07),
		NumberSequenceKeypoint.new(0.8, 0.05), NumberSequenceKeypoint.new(1, 0) })
	swirlEmit.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.28),
		NumberSequenceKeypoint.new(0.85, 0.38), NumberSequenceKeypoint.new(1, 1) })
	swirlEmit.Color = ColorSequence.new(Color3.fromRGB(208, 228, 255))

	return {
		folder = folder, topPart = snowTop, snowEmitter = snowMain,
		blizzPart = blizzPart, blizzEmitter = blizzEmit,
		swirlPart = swirlPart, swirlEmitter = swirlEmit,
	}
end
local snowSystem = buildSnowSystem()

-- Leaf and bug particles
local function buildLeafSystem()
	local folder = Instance.new("Folder", workspace)
	folder.Name = "LeafFX"

	local part = Instance.new("Part", folder)
	part.Name = "LeafPart"; part.Size = Vector3.new(32, 1, 32)
	part.Anchored = true; part.CanCollide = false
	part.Transparency = 1; part.CastShadow = false

	local le = Instance.new("ParticleEmitter", part)
	le.Name = "LeafEmitter"; le.Enabled = false; le.Rate = 0
	le.Lifetime       = NumberRange.new(3.5, 7.0)
	le.Speed          = NumberRange.new(2, 9)
	le.SpreadAngle    = Vector2.new(50, 50)
	le.LightInfluence = 0.78; le.LightEmission = 0.0
	le.Rotation       = NumberRange.new(-180, 180)
	le.RotSpeed       = NumberRange.new(-65, 65)
	le.Acceleration   = Vector3.new(0, -2.8, 0)
	le.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0,    0.0),
		NumberSequenceKeypoint.new(0.08, 0.18),
		NumberSequenceKeypoint.new(0.85, 0.14),
		NumberSequenceKeypoint.new(1.0,  0.0),
	})
	le.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0,    1.0),
		NumberSequenceKeypoint.new(0.08, 0.12),
		NumberSequenceKeypoint.new(0.82, 0.32),
		NumberSequenceKeypoint.new(1.0,  1.0),
	})
	le.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(188, 128, 38)),
		ColorSequenceKeypoint.new(0.35, Color3.fromRGB(158, 95,  22)),
		ColorSequenceKeypoint.new(0.65, Color3.fromRGB(215, 158, 52)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(142, 85,  18)),
	})

	local be = Instance.new("ParticleEmitter", part)
	be.Name = "BugEmitter"; be.Enabled = false; be.Rate = 0
	be.Lifetime       = NumberRange.new(5.0, 10.0)
	be.Speed          = NumberRange.new(0.5, 3.5)
	be.SpreadAngle    = Vector2.new(180, 35)
	be.LightInfluence = 0.55; be.LightEmission = 0.18
	be.Rotation       = NumberRange.new(-180, 180)
	be.RotSpeed       = NumberRange.new(-120, 120)
	be.Acceleration   = Vector3.new(0, 0.4, 0)
	be.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0,   0.05),
		NumberSequenceKeypoint.new(0.5, 0.07),
		NumberSequenceKeypoint.new(1.0, 0.05),
	})
	be.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0,   1.0),
		NumberSequenceKeypoint.new(0.1, 0.0),
		NumberSequenceKeypoint.new(0.9, 0.0),
		NumberSequenceKeypoint.new(1.0, 1.0),
	})
	be.Color = ColorSequence.new(Color3.fromRGB(30, 22, 8))

	return { folder = folder, part = part, leafEmitter = le, bugEmitter = be }
end
local leafSystem  = buildLeafSystem()
local lastLeafRate = -1

-- Snow intensity
local currentSnowIntensity = -1
local currentWeatherId     = "ClearSunny"
local currentPreset        = Types and Types.ClearSunny or nil

local function updateSnow(intensity)
	intensity = math.clamp(intensity, 0, 1)
	local snapped = math.floor(intensity * 40 + 0.5) / 40
	if snapped == currentSnowIntensity then return end
	currentSnowIntensity = snapped

	local isStorm = currentPreset and currentPreset.mountainBlizzard

	if intensity <= 0 then
		snowSystem.snowEmitter.Enabled  = false; snowSystem.snowEmitter.Rate  = 0
		snowSystem.blizzEmitter.Enabled = false; snowSystem.blizzEmitter.Rate = 0
		snowSystem.swirlEmitter.Enabled = false; snowSystem.swirlEmitter.Rate = 0
	else
		local mainRate = math.floor(intensity * (isStorm and 300 or 200))
		snowSystem.snowEmitter.Enabled = true; snowSystem.snowEmitter.Rate = mainRate
		local sp = 5 + intensity * (isStorm and 28 or 16)
		snowSystem.snowEmitter.Speed = NumberRange.new(sp * 0.55, sp * 1.5)

		local blizzT = math.max(0, (intensity - 0.35) / 0.65)
		local blizzRate = math.floor(blizzT * (isStorm and 400 or 200))
		snowSystem.blizzEmitter.Enabled = blizzRate > 5
		snowSystem.blizzEmitter.Rate    = blizzRate
		local bsp = 20 + blizzT * (isStorm and 60 or 35)
		snowSystem.blizzEmitter.Speed = NumberRange.new(bsp * 0.6, bsp * 1.5)

		local swirlRate = math.floor(math.max(0, intensity - 0.5) / 0.5 * (isStorm and 180 or 100))
		snowSystem.swirlEmitter.Enabled = swirlRate > 5
		snowSystem.swirlEmitter.Rate    = swirlRate
	end

	if currentPreset and currentPreset.snowColorOverride then
		snowSystem.snowEmitter.Color = ColorSequence.new(currentPreset.snowColorOverride)
	else
		snowSystem.snowEmitter.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(225, 238, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 222, 252)) })
	end
end

local function getAltSnowIntensity(y)
	local isStorm = currentPreset and currentPreset.mountainBlizzard
	local hasSnow = currentPreset and currentPreset.snow
	if hasSnow then
		local baseRate = (currentPreset.snowRate or 150) / 550
		if y > ALT.SNOW_START then
			local altBoost = math.clamp((y - ALT.SNOW_START) / (ALT.SNOW_HEAVY - ALT.SNOW_START), 0, 1)
			return math.min(baseRate + altBoost * 0.5, 1.0)
		end
		return math.clamp(baseRate, 0, 1)
	end
	if y < ALT.SNOW_START then return isStorm and 0.08 or 0 end
	local base = math.clamp((y - ALT.SNOW_START) / (ALT.SNOW_HEAVY - ALT.SNOW_START), 0, 1)
	return isStorm and math.min(base * 1.8, 1.0) or base
end

local function getAltRainMul(y)
	if y < ALT.SNOW_START then return 1.0 end
	return math.clamp(1.0 - (y - ALT.SNOW_START) / (ALT.SNOW_HEAVY - ALT.SNOW_START), 0, 1)
end

-- Lighting effect objects
local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
	or Instance.new("Atmosphere", Lighting)

local weatherCC = Lighting:FindFirstChild("WeatherCC")
	or Instance.new("ColorCorrectionEffect", Lighting)
weatherCC.Name = "WeatherCC"

local altCC = Lighting:FindFirstChild("AltitudeCC")
	or Instance.new("ColorCorrectionEffect", Lighting)
altCC.Name = "AltitudeCC"; altCC.Enabled = true

local weatherBlur = Lighting:FindFirstChild("WeatherBlur")
	or Instance.new("BlurEffect", Lighting)
weatherBlur.Name = "WeatherBlur"; weatherBlur.Size = 0

local sunRaysEffect = Lighting:FindFirstChildOfClass("SunRaysEffect")
	or Instance.new("SunRaysEffect", Lighting)
sunRaysEffect.Name = "WeatherSunRays"
sunRaysEffect.Intensity = 0; sunRaysEffect.Spread = 0.5

local clouds = workspace.Terrain:FindFirstChildOfClass("Clouds")
if not clouds then
	clouds = Instance.new("Clouds")
	clouds.Parent = workspace.Terrain
end

-- Lightning
local lightningGui = Instance.new("ScreenGui", player.PlayerGui)
lightningGui.Name = "LightningGui"; lightningGui.ResetOnSpawn = false
lightningGui.IgnoreGuiInset = true; lightningGui.DisplayOrder = 200
lightningGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local lightningFrame = Instance.new("Frame", lightningGui)
lightningFrame.Size = UDim2.new(1, 0, 1, 0)
lightningFrame.BackgroundColor3 = Color3.fromRGB(220, 232, 255)
lightningFrame.BackgroundTransparency = 1; lightningFrame.BorderSizePixel = 0

local isThunderActive = false
local thunderLoopTask = nil

local function doLightning()
	lightningFrame.BackgroundTransparency = 0.52; task.wait(0.06)
	lightningFrame.BackgroundTransparency = 0.82; task.wait(0.04)
	lightningFrame.BackgroundTransparency = 0.62; task.wait(0.05)
	TweenService:Create(lightningFrame,
		TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ BackgroundTransparency = 1 }):Play()
	if not soundsActive then return end
	task.delay(math.random(10, 38) / 10, function()
		if not soundsActive then return end
		local s = thunderSounds[math.random(1, #thunderSounds)]
		if s then s.Volume = math.random(42, 80) / 100; pcall(function() s:Play() end) end
	end)
end

local function startThunder()
	if thunderLoopTask then return end
	isThunderActive = true
	thunderLoopTask = task.spawn(function()
		while isThunderActive do
			task.wait(math.random(7, 26))
			if not isThunderActive then break end
			doLightning()
		end
	end)
end

local function stopThunder()
	isThunderActive = false
	if thunderLoopTask then pcall(function() task.cancel(thunderLoopTask) end) end
	thunderLoopTask = nil
end

-- Biome helpers
local FOREST_CFG = { autoDetect = true, manualCenter = Vector3.new(1156.537, 104.983, 172.408), radius = 0 }
local forestCenter = FOREST_CFG.manualCenter

local function findForestCenter()
	if not FOREST_CFG.autoDetect then return end
	for _, name in ipairs({ "FOREST" }) do
		local obj = workspace:FindFirstChild(name, true)
		if obj then
			if obj:IsA("BasePart") then forestCenter = obj.Position; return
			elseif obj:IsA("Model") then
				local ok, p = pcall(function() return obj:GetPivot().Position end)
				if ok then forestCenter = p; return end
			end
		end
	end
end

local function getPlayerY()
	local c = player.Character; local h = c and c:FindFirstChild("HumanoidRootPart")
	return h and h.Position.Y or 0
end

local function checkInForest()
	local c = player.Character; local h = c and c:FindFirstChild("HumanoidRootPart")
	if not h then return false end
	if h.Position.Y > ALT.FOREST_CUTOFF then return false end
	return (h.Position - forestCenter).Magnitude <= FOREST_CFG.radius
end

local function getTimeCategory()
	local t = os.date("!*t"); local h = (t.hour + UTC_OFFSET) % 24
	if h >= 5  and h < 8  then return "dawn"      end
	if h >= 8  and h < 12 then return "morning"   end
	if h >= 12 and h < 17 then return "afternoon" end
	if h >= 17 and h < 20 then return "evening"   end
	return "night"
end

-- Altitude systems
local lastAltWindT  = -1
local lastAltCCT    = -1
local breathPlaying = false

local function updateAltitudeWind(y)
	if not soundsActive then return end
	local t  = math.clamp((y - ALT.WIND_START) / (ALT.WIND_MAX - ALT.WIND_START), 0, 1)
	local tr = math.floor(t * 20 + 0.5) / 20
	if tr == lastAltWindT then return end
	lastAltWindT = tr
	local activeLayers = math.floor(t * 10 + 0.5)
	for i, snd in ipairs(altWindSounds) do
		if i <= activeLayers then
			local layerT = math.clamp((t * 10 - (i - 1)) / 1.0, 0, 1)
			fadeSound(snd, math.min(layerT * (0.07 + i * 0.034), 0.88), 3.5)
		else
			fadeSound(snd, 0, 3.0)
		end
	end
	local isStorm = currentPreset and currentPreset.mountainBlizzard
	local blizzVol = isStorm
		and math.clamp((y - ALT.SNOW_START) / 400, 0, 1) * 0.9
		or  math.clamp((y - ALT.SNOW_HEAVY) / 300, 0, 1) * 0.55
	fadeSound(sBlizzard, blizzVol, 4.0)
	if y >= ALT.ECHO_START then
		fadeSound(sWindEcho, math.clamp((y - ALT.ECHO_START) / 200, 0, 1) * 0.45, 4.0)
	else
		fadeSound(sWindEcho, 0, 3.0)
	end
end

local function updateAltCC(y)
	local t  = math.clamp((y - ALT.FOREST_CUTOFF) / (ALT.WIND_MAX - ALT.FOREST_CUTOFF), 0, 1)
	local tr = math.floor(t * 20 + 0.5) / 20
	if tr == lastAltCCT then return end
	lastAltCCT = tr
	TweenService:Create(altCC, TweenInfo.new(4.0, Enum.EasingStyle.Sine), {
		Brightness = -t * 0.14, Contrast = t * 0.10, Saturation = -t * 0.38,
		TintColor  = Color3.fromRGB(math.floor(255 - t * 45), math.floor(255 - t * 28), 255),
	}):Play()
end

local function updateBreath(y)
	if not soundsActive then return end
	local t = math.clamp((y - ALT.BREATHE_START) / 500, 0, 1)
	if t > 0.05 and not breathPlaying then
		breathPlaying = true
		if sBreath then sBreath.Volume = t * 0.35; pcall(function() sBreath:Play() end) end
	elseif t <= 0.05 and breathPlaying then
		breathPlaying = false; fadeSound(sBreath, 0, 1.5)
	elseif breathPlaying and sBreath then
		sBreath.Volume = t * 0.35
	end
end

local gustLoopActive = false
local gustTask       = nil

local function startGustLoop()
	if gustLoopActive then return end
	gustLoopActive = true
	gustTask = task.spawn(function()
		while gustLoopActive do
			local y = getPlayerY()
			local t = math.clamp((y - ALT.GUST_BASE_ALT) / (ALT.WIND_MAX - ALT.GUST_BASE_ALT), 0, 1)
			if t <= 0 then task.wait(5); continue end
			task.wait(18 - t * 14 + math.random() * 7)
			if not gustLoopActive or not soundsActive then break end
			local gust = gustSounds[math.random(1, #gustSounds)]
			if gust then gust.Volume = 0.28 + t * 0.58; pcall(function() gust:Play() end) end
		end
	end)
end

local function stopGustLoop()
	gustLoopActive = false
	if gustTask then pcall(function() task.cancel(gustTask) end); gustTask = nil end
end

-- Ambient zones
local soundWeatherZones = {}
local inAmbientZone     = false
local ambientLoopConn   = nil

local function addZone(obj)
	if obj.Name ~= "TheSoundWeather" then return end
	if obj:IsA("BasePart") then
		table.insert(soundWeatherZones, { cf = obj.CFrame, half = obj.Size / 2, part = obj })
	elseif obj:IsA("Model") then
		local ok, cf, sz = pcall(function() return obj:GetBoundingBox() end)
		if ok then table.insert(soundWeatherZones, { cf = cf, half = sz / 2, part = obj }) end
	end
end

local function removeZone(obj)
	for i = #soundWeatherZones, 1, -1 do
		if soundWeatherZones[i].part == obj then
			table.remove(soundWeatherZones, i)
		end
	end
end

local function findSoundWeatherZones()
	soundWeatherZones = {}
	for _, obj in ipairs(workspace:GetDescendants()) do addZone(obj) end
	workspace.DescendantAdded:Connect(addZone)
	workspace.DescendantRemoving:Connect(removeZone)
end

local function isInSoundZone()
	local c = player.Character; local h = c and c:FindFirstChild("HumanoidRootPart")
	if not h then return false end
	local pos = h.Position
	for _, z in ipairs(soundWeatherZones) do
		if z.part and z.part.Parent then
			if z.part:IsA("BasePart") then z.cf = z.part.CFrame end
			local lp = z.cf:PointToObjectSpace(pos)
			if math.abs(lp.X) <= z.half.X and math.abs(lp.Y) <= z.half.Y and math.abs(lp.Z) <= z.half.Z then
				return true
			end
		end
	end
	return false
end

local function startAmbientLoop()
	if ambientLoopConn then return end
	ambientLoopConn = task.spawn(function()
		while inAmbientZone do
			task.wait(4 + math.random() * 13)
			if not inAmbientZone or not soundsActive then break end
			local snd = ambientSounds[math.random(1, #ambientSounds)]
			if snd then snd.Volume = 0.16 + math.random() * 0.28; pcall(function() snd:Play() end) end
		end
		ambientLoopConn = nil
	end)
end

local function stopAmbientLoop()
	inAmbientZone = false
	if ambientLoopConn then pcall(function() task.cancel(ambientLoopConn) end) end
	ambientLoopConn = nil
end

-- Sound update per weather and biome
local function updateSounds()
	if not soundsActive then return end
	local family = currentPreset and currentPreset.family or "Clear"
	local inF    = checkInForest()
	local tk     = getTimeCategory()
	local y      = getPlayerY()
	local isHigh = y > ALT.FOREST_CUTOFF
	local isN    = tk == "night"
	local isD    = tk == "dawn"
	local isM    = tk == "morning"

	local base = {
		sRainLight, sRainHeavy, sWindLight, sWindMedium, sWindStrong,
		sBirdsOpen, sBirdsMorn, sForestDay, sForestBirds,
		sCrickets, sNightWind, sFogAmbient,
	}
	for _, s in ipairs(base) do fadeSound(s, 0, 1.5) end

	task.delay(0.75, function()
		if (currentPreset and currentPreset.family) ~= family or not soundsActive then return end

		if isHigh then
			if family == "Rain"  then fadeSound(sRainLight, 0.38, 2.5) end
			if family == "Storm" then fadeSound(sRainHeavy, 0.55, 2.0); fadeSound(sRainLight, 0.22, 2.5) end
			if family == "Snow"  then fadeSound(sWindMedium, 0.30, 2.5) end
			return
		end

		if family == "Rain" then
			fadeSound(sRainLight, 0.52, 2.5); fadeSound(sWindMedium, 0.22, 2.0)
		elseif family == "Storm" then
			fadeSound(sRainHeavy, 0.72, 2.0); fadeSound(sRainLight, 0.28, 2.5)
			fadeSound(sWindStrong, 0.58, 2.0)
		elseif family == "Snow" then
			fadeSound(sWindMedium, 0.28, 2.5)
			if isN then fadeSound(sNightWind, 0.18, 2.5) end
		elseif family == "Fog" then
			fadeSound(sFogAmbient, 0.16, 2.5); fadeSound(sWindLight, 0.10, 2.0)
			if isN or isD then fadeSound(sCrickets, 0.18, 2.0) end
		elseif family == "Cloudy" then
			fadeSound(sWindMedium, 0.20, 2.0)
			if isN then
				fadeSound(sCrickets, 0.22, 2.0); fadeSound(sNightWind, 0.14, 2.5)
			elseif inF then
				fadeSound(sForestDay, 0.22, 2.5)
			elseif isM or isD then
				fadeSound(sBirdsMorn, 0.16, 2.5)
			else
				fadeSound(sBirdsOpen, 0.14, 2.5)
			end
		elseif family == "Special" then
			fadeSound(sWindMedium, 0.25, 2.5)
			if isN then fadeSound(sNightWind, 0.22, 2.5); fadeSound(sCrickets, 0.15, 2.0) end
		else -- Clear
			fadeSound(sWindLight, 0.10, 2.5)
			if isN then
				fadeSound(sCrickets, 0.32, 2.0); fadeSound(sNightWind, 0.08, 2.5)
			elseif inF then
				fadeSound(sForestBirds, 0.38, 2.5); fadeSound(sForestDay, 0.22, 2.5)
			elseif isD or isM then
				fadeSound(sBirdsMorn, 0.42, 2.5); fadeSound(sBirdsOpen, 0.18, 3.0)
			else
				fadeSound(sBirdsOpen, 0.32, 2.5)
			end
		end
	end)
end

-- Visual apply
local activeTweens = {}
local function cancelTweens()
	for _, tw in ipairs(activeTweens) do pcall(function() tw:Cancel() end) end
	activeTweens = {}
end

local function addTween(obj, info, props)
	if not obj then return end
	local tw = TweenService:Create(obj, info, props)
	table.insert(activeTweens, tw); tw:Play()
end

local function swapSky(presetName, delay)
	task.delay(delay, function()
		local pf = ReplicatedStorage:FindFirstChild("WeatherPresets")
		if not pf then return end
		local preset = pf:FindFirstChild(presetName)
		if not preset then return end
		local sky = preset:FindFirstChildOfClass("Sky")
		if not sky then return end
		for _, s in ipairs(Lighting:GetChildren()) do if s:IsA("Sky") then s:Destroy() end end
		sky:Clone().Parent = Lighting
	end)
end

local function applyWeatherVisuals(preset, transitionTime)
	if not preset then return end
	cancelTweens()
	local info = TweenInfo.new(transitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	addTween(Lighting,      info, preset.lighting)
	addTween(atmo,          info, preset.atmosphere)
	addTween(weatherCC,     info, preset.colorCorrection)
	addTween(weatherBlur,   info, { Size = preset.blur or 0 })
	addTween(sunRaysEffect, info, { Intensity = preset.sunRays or 0 })
	if preset.clouds then addTween(clouds, info, preset.clouds) end
	if preset.skyPreset then swapSky(preset.skyPreset, transitionTime * 0.5) end
end

local function setRain(preset, transitionTime)
	if preset.rain then
		local tr  = preset.rainRate   or 0
		local ts  = preset.splashRate or 0
		local mul = getAltRainMul(getPlayerY())
		tr = math.floor(tr * mul); ts = math.floor(ts * mul)
		task.spawn(function()
			local steps = math.max(1, math.floor(transitionTime / 2))
			local st    = transitionTime / steps
			for i = 1, steps do
				rainSystem.rainEmitter.Enabled   = true
				rainSystem.rainEmitter.Rate      = math.floor(tr * (i / steps))
				rainSystem.splashEmitter.Enabled = ts > 0
				rainSystem.splashEmitter.Rate    = math.floor(ts * (i / steps))
				task.wait(st)
			end
		end)
	else
		task.spawn(function()
			local sr = rainSystem.rainEmitter.Rate
			local ss = rainSystem.splashEmitter.Rate
			local steps = 20; local st = (transitionTime * 0.3) / steps
			for i = 1, steps do
				local t = 1 - (i / steps)
				rainSystem.rainEmitter.Rate   = math.floor(sr * t)
				rainSystem.splashEmitter.Rate = math.floor(ss * t)
				task.wait(st)
			end
			rainSystem.rainEmitter.Enabled   = false; rainSystem.rainEmitter.Rate   = 0
			rainSystem.splashEmitter.Enabled = false; rainSystem.splashEmitter.Rate = 0
		end)
	end
end

-- Main loop
local tutorialReady  = false
local weatherStarted = false
local lastBiome      = nil
local lastTimeKey    = nil

local function tryStartWeather()
	if weatherStarted or not tutorialReady then return end
	weatherStarted = true
	soundsActive   = true
	for _, s in ipairs(bgSounds) do
		if s and s.Looped then pcall(function() s:Play() end) end
	end
	updateSounds()
	print("[WeatherClient] sounds streaming from WeatherSounds")
end

local weatherEvent = ReplicatedStorage:WaitForChild("WeatherChanged", 30)
if weatherEvent then
	weatherEvent.OnClientEvent:Connect(function(weatherId, transitionTime)
		local preset = Types and Types._ById and Types._ById[weatherId]
		if not preset then
			preset = Types and Types[weatherId]
			if not preset then return end
		end

		currentWeatherId     = weatherId
		currentPreset        = preset
		currentSnowIntensity = -1
		lastLeafRate         = -1

		applyWeatherVisuals(preset, transitionTime)
		setRain(preset, transitionTime)
		if preset.thunder then startThunder() else stopThunder() end
		if soundsActive then updateSounds() end
	end)
end

-- Particle position tracking
RunService.RenderStepped:Connect(function()
	local c = player.Character; local h = c and c:FindFirstChild("HumanoidRootPart")
	if not h then return end
	local pos = h.Position

	if rainSystem.rainEmitter.Enabled then
		rainSystem.rainPart.CFrame   = CFrame.new(pos.X, pos.Y + 22, pos.Z) * CFrame.Angles(math.pi, 0, 0)
		rainSystem.splashPart.CFrame = CFrame.new(pos.X, pos.Y - 2.5, pos.Z)
	end
	if snowSystem.snowEmitter.Enabled or snowSystem.blizzEmitter.Enabled then
		snowSystem.topPart.CFrame   = CFrame.new(pos.X, pos.Y + 20, pos.Z) * CFrame.Angles(math.pi, 0, 0)
		snowSystem.blizzPart.CFrame = CFrame.new(pos.X, pos.Y, pos.Z)
		snowSystem.swirlPart.CFrame = CFrame.new(pos.X, pos.Y, pos.Z)
	end

	if leafSystem.leafEmitter.Enabled or leafSystem.bugEmitter.Enabled then
		leafSystem.part.CFrame = CFrame.new(pos.X, pos.Y + 14, pos.Z)
			* CFrame.Angles(math.pi, 0, 0)
	end
end)

-- Polling loop, 1 Hz
task.spawn(function()
	findForestCenter()
	findSoundWeatherZones()
	startGustLoop()
	task.wait(3)

	while true do
		task.wait(1)
		local y  = getPlayerY()
		local nb = checkInForest()
		local nt = getTimeCategory()

		updateAltitudeWind(y)
		updateAltCC(y)
		updateBreath(y)

		local snowIntensity = getAltSnowIntensity(y)
		updateSnow(snowIntensity)

		if currentPreset and currentPreset.rain and rainSystem.rainEmitter.Enabled then
			local mul = getAltRainMul(y)
			rainSystem.rainEmitter.Rate   = math.floor((currentPreset.rainRate   or 0) * mul)
			rainSystem.splashEmitter.Rate = math.floor((currentPreset.splashRate or 0) * mul)
		end

		local windStr = currentPreset and (currentPreset.wind or 0) or 0
		local family  = currentPreset and currentPreset.family or "Clear"
		local isRainy = family == "Rain" or family == "Storm"
		local isNight = nt == "night"

		local leafRate = 0
		local bugRate  = 0

		if nb and not isRainy then
			local base = windStr * 28
			if family == "Cloudy" then base = base * 1.4 end
			leafRate = math.floor(math.clamp(base + 4, 4, 55))
			if not isNight and family ~= "Fog" then
				bugRate = math.floor(math.clamp(windStr * 6 + 2, 0, 12))
			end
		end

		local snappedLeaf = math.floor(leafRate * 5 + 0.5) / 5
		if snappedLeaf ~= lastLeafRate then
			lastLeafRate = snappedLeaf
			leafSystem.leafEmitter.Enabled = leafRate > 0
			leafSystem.leafEmitter.Rate    = leafRate
			leafSystem.leafEmitter.Speed   = NumberRange.new(
				2 + windStr * 5, 9 + windStr * 12)
			leafSystem.bugEmitter.Enabled  = bugRate > 0
			leafSystem.bugEmitter.Rate     = bugRate
		end

		if nb ~= lastBiome or nt ~= lastTimeKey then
			lastBiome = nb; lastTimeKey = nt
			if soundsActive then updateSounds() end
		end

		local inZ = isInSoundZone()
		if inZ and not inAmbientZone then
			inAmbientZone = true; startAmbientLoop()
		elseif not inZ and inAmbientZone then
			stopAmbientLoop()
		end
	end
end)

-- Startup
task.spawn(function()
	if GameReady and not GameReady.IsReady() then GameReady.Wait() end
	tutorialReady = true
	tryStartWeather()
end)

-- Cleanup on character remove
player.CharacterRemoving:Connect(function()
	rainSystem.rainEmitter.Enabled   = false; rainSystem.splashEmitter.Enabled = false
	snowSystem.snowEmitter.Enabled   = false; snowSystem.blizzEmitter.Enabled  = false
	snowSystem.swirlEmitter.Enabled  = false
	leafSystem.leafEmitter.Enabled   = false; leafSystem.bugEmitter.Enabled    = false
	stopGustLoop(); stopAmbientLoop()
	if soundGroup then
		for _, snd in ipairs(soundGroup:GetChildren()) do
			if snd:IsA("Sound") and snd.IsPlaying then
				pcall(function() snd:Stop() end)
			end
		end
	end
	soundsActive = false
end)
-- Restart sounds on respawn
player.CharacterAdded:Connect(function()
	if not weatherStarted then return end
	task.wait(1.5)
	soundsActive  = true
	breathPlaying = false
	lastBiome     = nil
	lastTimeKey   = nil
	lastAltWindT  = -1
	lastAltCCT    = -1
	for _, s in ipairs(bgSounds) do
		if s and s.Looped then
			pcall(function() s:Play() end)
		end
	end
	updateSounds()
	print("[WeatherClient] sounds restarted after respawn")
end)

player.AncestryChanged:Connect(function()
	stopGustLoop(); stopAmbientLoop(); stopThunder()
end)

print("[WeatherClient] ready")
