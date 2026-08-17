-- Weather presets: 37 schedulable plus 5 cinematic and menu ones.
-- Each preset carries lighting, atmosphere, colorCorrection, clouds and sound settings.

local W = {}
local C = Color3.fromRGB

-- Clear family

W.ClearSunny = {
	id = "ClearSunny", family = "Clear", displayName = "Clear Sunny",
	exposureCompensation = 0.18,
	lighting = {
		Ambient               = C(10, 14, 28),
		Brightness            = 3.20,
		OutdoorAmbient        = C(88, 102, 145),
		EnvironmentDiffuseScale  = 0.18,
		EnvironmentSpecularScale = 1.10,
		ColorShift_Top    = C(4, 6, 14),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.220,
		Offset  = 0.24,
		Haze    = 0.18,
		Glare   = 0.28,
		Color   = C(155, 178, 215),
	},
	colorCorrection = {
		Brightness = 0.06, Contrast = 0.22, Saturation = 0.12,
		TintColor  = C(255, 252, 244),
	},
	clouds = { Cover = 0.04, Density = 0.10, Color = C(255, 254, 252) },
	sunRays = 0.45, blur = 0, wind = 0.06,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_day",
	skyPreset    = "Preset_Clear",
	transition   = 120,
}

W.ClearHazy = {
	id = "ClearHazy", family = "Clear", displayName = "Clear Hazy",
	exposureCompensation = 0.08,
	lighting = {
		Ambient               = C(18, 22, 38),
		Brightness            = 2.80,
		OutdoorAmbient        = C(95, 102, 130),
		EnvironmentDiffuseScale  = 0.12,
		EnvironmentSpecularScale = 0.80,
		ColorShift_Top    = C(3, 4, 8),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.340,
		Offset  = 0.18,
		Haze    = 0.55,
		Glare   = 0.16,
		Color   = C(188, 198, 215),
	},
	colorCorrection = {
		Brightness = 0.02, Contrast = 0.14, Saturation = 0.04,
		TintColor  = C(252, 248, 238),
	},
	clouds = { Cover = 0.08, Density = 0.18, Color = C(255, 252, 246) },
	sunRays = 0.28, blur = 0, wind = 0.10,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_day",
	skyPreset    = "Preset_Clear",
	transition   = 140,
}

W.Sunrise = {
	id = "Sunrise", family = "Clear", displayName = "Sunrise",
	exposureCompensation = -0.30,
	lighting = {
		Ambient               = C(20, 15, 28),
		Brightness            = 1.65,
		OutdoorAmbient        = C(98, 70, 58),
		EnvironmentDiffuseScale  = 0.08,
		EnvironmentSpecularScale = 0.55,
		ColorShift_Top    = C(12, 6, 2),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.380,
		Offset  = 0.06,
		Haze    = 0.65,
		Glare   = 0.60,
		Color   = C(255, 135, 55),
	},
	colorCorrection = {
		Brightness = -0.06, Contrast = 0.22, Saturation = 0.14,
		TintColor  = C(255, 210, 158),
	},
	clouds = { Cover = 0.12, Density = 0.22, Color = C(255, 175, 95) },
	sunRays = 0.88, blur = 0, wind = 0.05,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_morning",
	skyPreset    = "Preset_Clear",
	transition   = 80,
}

W.GoldenHour = {
	id = "GoldenHour", family = "Clear", displayName = "Golden Hour",
	exposureCompensation = -0.10,
	lighting = {
		Ambient               = C(28, 12, 5),
		Brightness            = 2.20,
		OutdoorAmbient        = C(155, 85, 38),
		EnvironmentDiffuseScale  = 0.10,
		EnvironmentSpecularScale = 0.72,
		ColorShift_Top    = C(22, 10, 2),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.295,
		Offset  = 0.10,
		Haze    = 0.30,
		Glare   = 0.52,
		Color   = C(248, 162, 78),
	},
	colorCorrection = {
		Brightness = -0.02, Contrast = 0.24, Saturation = 0.20,
		TintColor  = C(255, 218, 168),
	},
	clouds = { Cover = 0.18, Density = 0.28, Color = C(255, 195, 115) },
	sunRays = 0.72, blur = 0, wind = 0.08,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_evening",
	skyPreset    = "Preset_Clear",
	transition   = 90,
}

W.ClearNight = {
	id = "ClearNight", family = "Clear", displayName = "Clear Night",
	exposureCompensation = -1.10,
	lighting = {
		Ambient               = C(18, 28, 58),
		Brightness            = 2.30,
		OutdoorAmbient        = C(58, 78, 152),
		EnvironmentDiffuseScale  = 0.10,
		EnvironmentSpecularScale = 0.55,
		ColorShift_Top    = C(2, 4, 14),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.265,
		Offset  = 0.15,
		Haze    = 0.55,
		Glare   = 0.0,
		Color   = C(85, 115, 195),
	},
	colorCorrection = {
		Brightness = -0.05, Contrast = 0.32, Saturation = 0.05,
		TintColor  = C(195, 215, 255),
	},
	clouds = { Cover = 0.02, Density = 0.08, Color = C(48, 62, 105) },
	sunRays = 0, blur = 0, wind = 0.08,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_night",
	skyPreset    = "Preset_Night",
	transition   = 155,
}

W.MoonlitNight = {
	id = "MoonlitNight", family = "Clear", displayName = "Moonlit Night",
	exposureCompensation = -0.75,
	lighting = {
		Ambient               = C(28, 38, 78),
		Brightness            = 2.85,
		OutdoorAmbient        = C(78, 102, 178),
		EnvironmentDiffuseScale  = 0.14,
		EnvironmentSpecularScale = 0.78,
		ColorShift_Top    = C(4, 8, 22),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.245,
		Offset  = 0.18,
		Haze    = 0.40,
		Glare   = 0.18,
		Color   = C(108, 142, 215),
	},
	colorCorrection = {
		Brightness = 0.0, Contrast = 0.28, Saturation = 0.10,
		TintColor  = C(208, 222, 255),
	},
	clouds = { Cover = 0.08, Density = 0.12, Color = C(72, 92, 145) },
	sunRays = 0.10, blur = 0, wind = 0.07,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_night",
	skyPreset    = "Preset_Night",
	transition   = 165,
}

W.WinterClearNight = {
	id = "WinterClearNight", family = "Clear", displayName = "Winter Clear Night",
	exposureCompensation = -0.95,
	lighting = {
		Ambient               = C(22, 32, 68),
		Brightness            = 2.55,
		OutdoorAmbient        = C(72, 95, 168),
		EnvironmentDiffuseScale  = 0.10,
		EnvironmentSpecularScale = 0.72,
		ColorShift_Top    = C(2, 5, 16),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.180,
		Offset  = 0.22,
		Haze    = 0.22,
		Glare   = 0.05,
		Color   = C(95, 130, 195),
	},
	colorCorrection = {
		Brightness = -0.08, Contrast = 0.34, Saturation = -0.08,
		TintColor  = C(202, 218, 252),
	},
	clouds = { Cover = 0.0, Density = 0.06, Color = C(45, 58, 98) },
	sunRays = 0.05, blur = 0, wind = 0.04,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_night",
	skyPreset    = "Preset_Night",
	transition   = 170,
}

-- Cloudy family

W.PartlyCloudy = {
	id = "PartlyCloudy", family = "Cloudy", displayName = "Partly Cloudy",
	exposureCompensation = 0.0,
	lighting = {
		Ambient               = C(22, 26, 38),
		Brightness            = 2.10,
		OutdoorAmbient        = C(72, 80, 105),
		EnvironmentDiffuseScale  = 0.08,
		EnvironmentSpecularScale = 0.55,
		ColorShift_Top    = C(2, 2, 5),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.268,
		Offset  = 0.20,
		Haze    = 0.40,
		Glare   = 0.08,
		Color   = C(178, 192, 218),
	},
	colorCorrection = {
		Brightness = -0.02, Contrast = 0.14, Saturation = -0.04,
		TintColor  = C(240, 244, 255),
	},
	clouds = { Cover = 0.42, Density = 0.48, Color = C(228, 232, 242) },
	sunRays = 0.14, blur = 0, wind = 0.18,
	rain = false, snow = false, thunder = false,
	soundProfile = "cloudy",
	skyPreset    = "Preset_Cloudy",
	transition   = 130,
}

W.Overcast = {
	id = "Overcast", family = "Cloudy", displayName = "Overcast",
	exposureCompensation = -0.35,
	lighting = {
		Ambient               = C(28, 32, 44),
		Brightness            = 1.60,
		OutdoorAmbient        = C(58, 65, 82),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.18,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.425,
		Offset  = 0.08,
		Haze    = 0.88,
		Glare   = 0.0,
		Color   = C(168, 178, 198),
	},
	colorCorrection = {
		Brightness = -0.08, Contrast = 0.12, Saturation = -0.20,
		TintColor  = C(225, 232, 248),
	},
	clouds = { Cover = 0.88, Density = 0.68, Color = C(158, 168, 188) },
	sunRays = 0, blur = 0, wind = 0.28,
	rain = false, snow = false, thunder = false,
	soundProfile = "cloudy",
	skyPreset    = "Preset_Cloudy",
	transition   = 140,
}

W.OvercastDark = {
	id = "OvercastDark", family = "Cloudy", displayName = "Dark Overcast",
	exposureCompensation = -0.40,
	lighting = {
		Ambient               = C(26, 30, 42),
		Brightness            = 1.55,
		OutdoorAmbient        = C(58, 68, 92),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.18,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.485,
		Offset  = 0.05,
		Haze    = 1.40,
		Glare   = 0.0,
		Color   = C(155, 168, 192),
	},
	colorCorrection = {
		Brightness = -0.10, Contrast = 0.22, Saturation = -0.20,
		TintColor  = C(218, 228, 248),
	},
	clouds = { Cover = 1.0, Density = 0.85, Color = C(122, 132, 158) },
	sunRays = 0, blur = 0, wind = 0.36,
	rain = false, snow = false, thunder = false,
	soundProfile = "cloudy_heavy",
	skyPreset    = "Preset_Cloudy",
	transition   = 110,
}

W.MackerelSky = {
	id = "MackerelSky", family = "Cloudy", displayName = "Mackerel Sky",
	exposureCompensation = 0.05,
	lighting = {
		Ambient               = C(18, 22, 35),
		Brightness            = 2.20,
		OutdoorAmbient        = C(80, 88, 118),
		EnvironmentDiffuseScale  = 0.10,
		EnvironmentSpecularScale = 0.60,
		ColorShift_Top    = C(4, 4, 10),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.245,
		Offset  = 0.22,
		Haze    = 0.28,
		Glare   = 0.15,
		Color   = C(168, 182, 215),
	},
	colorCorrection = {
		Brightness = 0.04, Contrast = 0.16, Saturation = 0.08,
		TintColor  = C(242, 245, 255),
	},
	clouds = { Cover = 0.55, Density = 0.35, Color = C(235, 238, 248) },
	sunRays = 0.20, blur = 0, wind = 0.32,
	rain = false, snow = false, thunder = false,
	soundProfile = "cloudy",
	skyPreset    = "Preset_Cloudy",
	transition   = 145,
}

W.CloudyNight = {
	id = "CloudyNight", family = "Cloudy", displayName = "Cloudy Night",
	exposureCompensation = -1.40,
	lighting = {
		Ambient               = C(20, 26, 48),
		Brightness            = 2.05,
		OutdoorAmbient        = C(48, 62, 102),
		EnvironmentDiffuseScale  = 0.06,
		EnvironmentSpecularScale = 0.22,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.485,
		Offset  = 0.02,
		Haze    = 1.40,
		Glare   = 0.04,
		Color   = C(78, 95, 142),
	},
	colorCorrection = {
		Brightness = -0.10, Contrast = 0.28, Saturation = -0.10,
		TintColor  = C(195, 215, 248),
	},
	clouds = { Cover = 0.82, Density = 0.62, Color = C(58, 72, 110) },
	sunRays = 0, blur = 0, wind = 0.22,
	rain = false, snow = false, thunder = false,
	soundProfile = "cloudy_night",
	skyPreset    = "Preset_Night",
	transition   = 145,
}

-- Fog family

W.LightFog = {
	id = "LightFog", family = "Fog", displayName = "Light Fog",
	exposureCompensation = -0.40,
	lighting = {
		Ambient               = C(42, 50, 65),
		Brightness            = 1.45,
		OutdoorAmbient        = C(72, 82, 102),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.06,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.620,
		Offset  = -0.04,
		Haze    = 2.20,
		Glare   = 0.0,
		Color   = C(185, 192, 208),
	},
	colorCorrection = {
		Brightness = -0.10, Contrast = 0.06, Saturation = -0.35,
		TintColor  = C(215, 225, 242),
	},
	clouds = { Cover = 0.65, Density = 0.42, Color = C(182, 190, 205) },
	sunRays = 0, blur = 1.8, wind = 0.12,
	rain = false, snow = false, thunder = false,
	soundProfile = "fog",
	skyPreset    = "Preset_Fog",
	transition   = 165,
}

W.HeavyFog = {
	id = "HeavyFog", family = "Fog", displayName = "Heavy Fog",
	exposureCompensation = -0.65,
	lighting = {
		Ambient               = C(52, 60, 75),
		Brightness            = 1.25,
		OutdoorAmbient        = C(82, 92, 112),
		EnvironmentDiffuseScale  = 0.03,
		EnvironmentSpecularScale = 0.03,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.920,
		Offset  = -0.06,
		Haze    = 5.50,
		Glare   = 0.0,
		Color   = C(155, 168, 185),
	},
	colorCorrection = {
		Brightness = -0.18, Contrast = 0.04, Saturation = -0.55,
		TintColor  = C(198, 215, 235),
	},
	clouds = { Cover = 0.95, Density = 0.52, Color = C(148, 158, 178) },
	sunRays = 0, blur = 4.5, wind = 0.08,
	rain = false, snow = false, thunder = false,
	soundProfile = "fog_heavy",
	skyPreset    = "Preset_Fog",
	transition   = 185,
}

W.MorningMist = {
	id = "MorningMist", family = "Fog", displayName = "Morning Mist",
	exposureCompensation = -0.25,
	lighting = {
		Ambient               = C(32, 38, 52),
		Brightness            = 1.72,
		OutdoorAmbient        = C(88, 82, 72),
		EnvironmentDiffuseScale  = 0.07,
		EnvironmentSpecularScale = 0.16,
		ColorShift_Top    = C(6, 5, 2),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.505,
		Offset  = -0.02,
		Haze    = 2.0,
		Glare   = 0.12,
		Color   = C(195, 188, 172),
	},
	colorCorrection = {
		Brightness = -0.04, Contrast = 0.10, Saturation = -0.20,
		TintColor  = C(238, 230, 218),
	},
	clouds = { Cover = 0.38, Density = 0.38, Color = C(212, 208, 198) },
	sunRays = 0.18, blur = 2.5, wind = 0.08,
	rain = false, snow = false, thunder = false,
	soundProfile = "fog_morning",
	skyPreset    = "Preset_Fog",
	transition   = 155,
}

W.ValleyInversion = {
	id = "ValleyInversion", family = "Fog", displayName = "Valley Inversion",
	exposureCompensation = 0.12,
	lighting = {
		Ambient               = C(16, 22, 42),
		Brightness            = 2.85,
		OutdoorAmbient        = C(95, 108, 148),
		EnvironmentDiffuseScale  = 0.16,
		EnvironmentSpecularScale = 0.95,
		ColorShift_Top    = C(4, 5, 12),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.285,
		Offset  = 0.45,
		Haze    = 0.35,
		Glare   = 0.32,
		Color   = C(162, 182, 222),
	},
	colorCorrection = {
		Brightness = 0.08, Contrast = 0.20, Saturation = 0.10,
		TintColor  = C(250, 248, 238),
	},
	clouds = { Cover = 0.0, Density = 0.08, Color = C(255, 255, 255) },
	sunRays = 0.52, blur = 0, wind = 0.04,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_day",
	skyPreset    = "Preset_Clear",
	transition   = 160,
	altOverride  = { fogBelow = 400, clearAbove = 400 },
}

W.NightFog = {
	id = "NightFog", family = "Fog", displayName = "Night Fog",
	exposureCompensation = -1.50,
	lighting = {
		Ambient               = C(28, 38, 62),
		Brightness            = 1.80,
		OutdoorAmbient        = C(58, 78, 122),
		EnvironmentDiffuseScale  = 0.05,
		EnvironmentSpecularScale = 0.10,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.755,
		Offset  = -0.05,
		Haze    = 3.50,
		Glare   = 0.06,
		Color   = C(105, 128, 175),
	},
	colorCorrection = {
		Brightness = -0.12, Contrast = 0.18, Saturation = -0.25,
		TintColor  = C(195, 215, 248),
	},
	clouds = { Cover = 0.72, Density = 0.48, Color = C(58, 72, 108) },
	sunRays = 0.04, blur = 3.5, wind = 0.12,
	rain = false, snow = false, thunder = false,
	soundProfile = "fog_night",
	skyPreset    = "Preset_Night",
	transition   = 172,
}

W.IceFog = {
	id = "IceFog", family = "Fog", displayName = "Ice Fog",
	exposureCompensation = -0.55,
	lighting = {
		Ambient               = C(42, 52, 82),
		Brightness            = 1.55,
		OutdoorAmbient        = C(82, 102, 152),
		EnvironmentDiffuseScale  = 0.05,
		EnvironmentSpecularScale = 0.12,
		ColorShift_Top    = C(2, 4, 12),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.720,
		Offset  = -0.03,
		Haze    = 3.20,
		Glare   = 0.10,
		Color   = C(192, 205, 240),
	},
	colorCorrection = {
		Brightness = -0.08, Contrast = 0.14, Saturation = -0.30,
		TintColor  = C(212, 225, 252),
	},
	clouds = { Cover = 0.55, Density = 0.40, Color = C(168, 178, 215) },
	sunRays = 0.08, blur = 2.8, wind = 0.04,
	rain = false, snow = false, thunder = false,
	soundProfile = "fog",
	skyPreset    = "Preset_Fog",
	transition   = 175,
}

-- Rain family

W.Drizzle = {
	id = "Drizzle", family = "Rain", displayName = "Drizzle",
	exposureCompensation = -0.42,
	lighting = {
		Ambient               = C(35, 40, 52),
		Brightness            = 1.52,
		OutdoorAmbient        = C(62, 70, 88),
		EnvironmentDiffuseScale  = 0.05,
		EnvironmentSpecularScale = 0.10,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.480,
		Offset  = 0.02,
		Haze    = 1.25,
		Glare   = 0.0,
		Color   = C(142, 158, 182),
	},
	colorCorrection = {
		Brightness = -0.10, Contrast = 0.12, Saturation = -0.28,
		TintColor  = C(220, 232, 248),
	},
	clouds = { Cover = 0.80, Density = 0.65, Color = C(148, 158, 178) },
	sunRays = 0, blur = 0.8, wind = 0.22,
	rain = true, rainRate = 85, splashRate = 18,
	snow = false, thunder = false,
	soundProfile = "rain_drizzle",
	skyPreset    = "Preset_Rain",
	transition   = 115,
}

W.LightRain = {
	id = "LightRain", family = "Rain", displayName = "Light Rain",
	exposureCompensation = -0.55,
	lighting = {
		Ambient               = C(28, 34, 48),
		Brightness            = 1.35,
		OutdoorAmbient        = C(55, 64, 82),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.07,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.535,
		Offset  = 0.02,
		Haze    = 1.65,
		Glare   = 0.0,
		Color   = C(122, 140, 165),
	},
	colorCorrection = {
		Brightness = -0.12, Contrast = 0.15, Saturation = -0.30,
		TintColor  = C(212, 228, 248),
	},
	clouds = { Cover = 0.78, Density = 0.68, Color = C(135, 145, 168) },
	sunRays = 0, blur = 1.2, wind = 0.32,
	rain = true, rainRate = 195, splashRate = 50,
	snow = false, thunder = false,
	soundProfile = "rain_light",
	skyPreset    = "Preset_Rain",
	transition   = 100,
}

W.MediumRain = {
	id = "MediumRain", family = "Rain", displayName = "Moderate Rain",
	exposureCompensation = -0.65,
	lighting = {
		Ambient               = C(26, 32, 46),
		Brightness            = 1.32,
		OutdoorAmbient        = C(52, 62, 85),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.08,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.625,
		Offset  = 0.03,
		Haze    = 2.20,
		Glare   = 0.0,
		Color   = C(118, 138, 168),
	},
	colorCorrection = {
		Brightness = -0.14, Contrast = 0.22, Saturation = -0.30,
		TintColor  = C(208, 225, 248),
	},
	clouds = { Cover = 0.92, Density = 0.78, Color = C(125, 135, 162) },
	sunRays = 0, blur = 2.2, wind = 0.46,
	rain = true, rainRate = 365, splashRate = 98,
	snow = false, thunder = false,
	soundProfile = "rain_medium",
	skyPreset    = "Preset_Rain",
	transition   = 88,
}

W.HeavyRain = {
	id = "HeavyRain", family = "Rain", displayName = "Heavy Rain",
	exposureCompensation = -0.55,
	lighting = {
		Ambient               = C(22, 28, 42),
		Brightness            = 1.45,
		OutdoorAmbient        = C(48, 58, 82),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.08,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.700,
		Offset  = 0.04,
		Haze    = 3.0,
		Glare   = 0.0,
		Color   = C(105, 122, 152),
	},
	colorCorrection = {
		Brightness = -0.16, Contrast = 0.28, Saturation = -0.32,
		TintColor  = C(202, 222, 245),
	},
	clouds = { Cover = 1.0, Density = 0.88, Color = C(98, 108, 132) },
	sunRays = 0, blur = 3.0, wind = 0.64,
	rain = true, rainRate = 545, splashRate = 148,
	snow = false, thunder = false,
	soundProfile = "rain_heavy",
	skyPreset    = "Preset_Rain",
	transition   = 68,
}

W.RainNight = {
	id = "RainNight", family = "Rain", displayName = "Rainy Night",
	exposureCompensation = -1.55,
	lighting = {
		Ambient               = C(20, 26, 48),
		Brightness            = 1.85,
		OutdoorAmbient        = C(48, 64, 105),
		EnvironmentDiffuseScale  = 0.05,
		EnvironmentSpecularScale = 0.18,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.658,
		Offset  = 0.03,
		Haze    = 2.55,
		Glare   = 0.04,
		Color   = C(82, 102, 145),
	},
	colorCorrection = {
		Brightness = -0.14, Contrast = 0.30, Saturation = -0.18,
		TintColor  = C(188, 210, 248),
	},
	clouds = { Cover = 0.96, Density = 0.82, Color = C(48, 60, 92) },
	sunRays = 0, blur = 2.5, wind = 0.48,
	rain = true, rainRate = 395, splashRate = 106,
	snow = false, thunder = false,
	soundProfile = "rain_night",
	skyPreset    = "Preset_Night",
	transition   = 98,
}

-- Storm family

W.Thunderstorm = {
	id = "Thunderstorm", family = "Storm", displayName = "Thunderstorm",
	exposureCompensation = -0.65,
	lighting = {
		Ambient               = C(20, 25, 40),
		Brightness            = 1.40,
		OutdoorAmbient        = C(48, 60, 88),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.10,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.730,
		Offset  = 0.04,
		Haze    = 3.50,
		Glare   = 0.0,
		Color   = C(95, 112, 142),
	},
	colorCorrection = {
		Brightness = -0.18, Contrast = 0.36, Saturation = -0.35,
		TintColor  = C(192, 215, 248),
	},
	clouds = { Cover = 1.0, Density = 0.96, Color = C(72, 82, 108) },
	sunRays = 0, blur = 3.0, wind = 1.0,
	rain = true, rainRate = 620, splashRate = 168,
	snow = false, thunder = true,
	mountainBlizzard = true,
	soundProfile = "storm",
	skyPreset    = "Preset_Rain",
	transition   = 32,
}

W.ThunderstormNight = {
	id = "ThunderstormNight", family = "Storm", displayName = "Night Thunderstorm",
	exposureCompensation = -1.85,
	lighting = {
		Ambient               = C(16, 22, 42),
		Brightness            = 1.65,
		OutdoorAmbient        = C(38, 52, 92),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.14,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.768,
		Offset  = 0.04,
		Haze    = 3.95,
		Glare   = 0.0,
		Color   = C(72, 88, 128),
	},
	colorCorrection = {
		Brightness = -0.18, Contrast = 0.40, Saturation = -0.30,
		TintColor  = C(178, 200, 245),
	},
	clouds = { Cover = 1.0, Density = 1.0, Color = C(38, 48, 78) },
	sunRays = 0, blur = 3.5, wind = 1.0,
	rain = true, rainRate = 575, splashRate = 155,
	snow = false, thunder = true,
	mountainBlizzard = true,
	soundProfile = "storm_night",
	skyPreset    = "Preset_Night",
	transition   = 28,
}

W.ValleyStorm = {
	id = "ValleyStorm", family = "Storm", displayName = "Valley Storm",
	exposureCompensation = -0.50,
	lighting = {
		Ambient               = C(24, 30, 48),
		Brightness            = 1.55,
		OutdoorAmbient        = C(55, 68, 95),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.10,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.668,
		Offset  = 0.06,
		Haze    = 2.95,
		Glare   = 0.0,
		Color   = C(108, 125, 155),
	},
	colorCorrection = {
		Brightness = -0.14, Contrast = 0.30, Saturation = -0.32,
		TintColor  = C(198, 218, 245),
	},
	clouds = { Cover = 0.96, Density = 0.92, Color = C(85, 95, 122) },
	sunRays = 0, blur = 2.5, wind = 0.88,
	rain = true, rainRate = 495, splashRate = 135,
	snow = false, thunder = true,
	soundProfile = "storm_valley",
	skyPreset    = "Preset_Rain",
	transition   = 38,
}

W.MountainStorm = {
	id = "MountainStorm", family = "Storm", displayName = "Mountain Storm",
	exposureCompensation = -0.75,
	lighting = {
		Ambient               = C(18, 24, 42),
		Brightness            = 1.30,
		OutdoorAmbient        = C(42, 55, 82),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.08,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.815,
		Offset  = 0.06,
		Haze    = 4.50,
		Glare   = 0.0,
		Color   = C(82, 98, 132),
	},
	colorCorrection = {
		Brightness = -0.20, Contrast = 0.36, Saturation = -0.38,
		TintColor  = C(188, 208, 245),
	},
	clouds = { Cover = 1.0, Density = 1.0, Color = C(58, 68, 95) },
	sunRays = 0, blur = 3.8, wind = 1.0,
	rain = true, rainRate = 415, splashRate = 85,
	snow = false, thunder = true,
	mountainBlizzard = true,
	soundProfile = "storm_mountain",
	skyPreset    = "Preset_Rain",
	transition   = 32,
	altOverride  = { snowAbove = 600, rainBelow = 600 },
}

-- Snow family

W.LightSnow = {
	id = "LightSnow", family = "Snow", displayName = "Light Snowfall",
	exposureCompensation = -0.22,
	lighting = {
		Ambient               = C(35, 42, 58),
		Brightness            = 1.45,
		OutdoorAmbient        = C(72, 82, 112),
		EnvironmentDiffuseScale  = 0.06,
		EnvironmentSpecularScale = 0.14,
		ColorShift_Top    = C(2, 3, 8),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.448,
		Offset  = 0.02,
		Haze    = 1.35,
		Glare   = 0.02,
		Color   = C(175, 188, 218),
	},
	colorCorrection = {
		Brightness = -0.06, Contrast = 0.08, Saturation = -0.30,
		TintColor  = C(218, 228, 250),
	},
	clouds = { Cover = 0.72, Density = 0.62, Color = C(168, 178, 202) },
	sunRays = 0, blur = 1.0, wind = 0.22,
	rain = false, snow = true, snowRate = 125,
	thunder = false,
	soundProfile = "snow_light",
	skyPreset    = "Preset_Cloudy",
	transition   = 142,
}

W.MediumSnow = {
	id = "MediumSnow", family = "Snow", displayName = "Snowfall",
	exposureCompensation = -0.38,
	lighting = {
		Ambient               = C(28, 35, 50),
		Brightness            = 1.25,
		OutdoorAmbient        = C(60, 72, 98),
		EnvironmentDiffuseScale  = 0.04,
		EnvironmentSpecularScale = 0.08,
		ColorShift_Top    = C(0, 2, 6),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.568,
		Offset  = 0.02,
		Haze    = 2.05,
		Glare   = 0.0,
		Color   = C(158, 172, 202),
	},
	colorCorrection = {
		Brightness = -0.12, Contrast = 0.12, Saturation = -0.40,
		TintColor  = C(210, 222, 246),
	},
	clouds = { Cover = 0.88, Density = 0.74, Color = C(142, 155, 185) },
	sunRays = 0, blur = 2.0, wind = 0.38,
	rain = false, snow = true, snowRate = 235,
	thunder = false,
	soundProfile = "snow_medium",
	skyPreset    = "Preset_Cloudy",
	transition   = 118,
}

W.HeavySnow = {
	id = "HeavySnow", family = "Snow", displayName = "Heavy Snow",
	exposureCompensation = -0.50,
	lighting = {
		Ambient               = C(26, 32, 48),
		Brightness            = 1.18,
		OutdoorAmbient        = C(55, 68, 95),
		EnvironmentDiffuseScale  = 0.03,
		EnvironmentSpecularScale = 0.06,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.692,
		Offset  = 0.03,
		Haze    = 3.0,
		Glare   = 0.0,
		Color   = C(148, 162, 195),
	},
	colorCorrection = {
		Brightness = -0.16, Contrast = 0.20, Saturation = -0.40,
		TintColor  = C(202, 218, 246),
	},
	clouds = { Cover = 1.0, Density = 0.88, Color = C(125, 138, 168) },
	sunRays = 0, blur = 3.0, wind = 0.58,
	rain = false, snow = true, snowRate = 368,
	thunder = false,
	soundProfile = "snow_heavy",
	skyPreset    = "Preset_Cloudy",
	transition   = 88,
}

W.Blizzard = {
	id = "Blizzard", family = "Snow", displayName = "Blizzard",
	exposureCompensation = -0.65,
	lighting = {
		Ambient               = C(22, 28, 48),
		Brightness            = 1.0,
		OutdoorAmbient        = C(45, 55, 82),
		EnvironmentDiffuseScale  = 0.02,
		EnvironmentSpecularScale = 0.04,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.880,
		Offset  = 0.04,
		Haze    = 5.20,
		Glare   = 0.0,
		Color   = C(128, 142, 175),
	},
	colorCorrection = {
		Brightness = -0.20, Contrast = 0.24, Saturation = -0.45,
		TintColor  = C(190, 210, 245),
	},
	clouds = { Cover = 1.0, Density = 1.0, Color = C(95, 105, 138) },
	sunRays = 0, blur = 5.5, wind = 1.0,
	rain = false, snow = true, snowRate = 580,
	blizzardStreaks = true,
	thunder = false,
	mountainBlizzard = true,
	soundProfile = "blizzard",
	skyPreset    = "Preset_Cloudy",
	transition   = 38,
}

W.SnowNight = {
	id = "SnowNight", family = "Snow", displayName = "Snowy Night",
	exposureCompensation = -1.30,
	lighting = {
		Ambient               = C(24, 32, 58),
		Brightness            = 2.10,
		OutdoorAmbient        = C(58, 78, 128),
		EnvironmentDiffuseScale  = 0.08,
		EnvironmentSpecularScale = 0.22,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.495,
		Offset  = 0.01,
		Haze    = 1.55,
		Glare   = 0.06,
		Color   = C(98, 122, 175),
	},
	colorCorrection = {
		Brightness = -0.10, Contrast = 0.30, Saturation = -0.15,
		TintColor  = C(195, 215, 248),
	},
	clouds = { Cover = 0.78, Density = 0.62, Color = C(58, 72, 110) },
	sunRays = 0.05, blur = 1.5, wind = 0.28,
	rain = false, snow = true, snowRate = 172,
	thunder = false,
	soundProfile = "snow_night",
	skyPreset    = "Preset_Night",
	transition   = 138,
}

-- Heatwave family

W.HeatHaze = {
	id = "HeatHaze", family = "Heatwave", displayName = "Heat Haze",
	exposureCompensation = 0.28,
	lighting = {
		Ambient               = C(22, 20, 18),
		Brightness            = 3.50,
		OutdoorAmbient        = C(125, 112, 85),
		EnvironmentDiffuseScale  = 0.14,
		EnvironmentSpecularScale = 1.20,
		ColorShift_Top    = C(8, 6, 2),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.385,
		Offset  = 0.22,
		Haze    = 0.75,
		Glare   = 0.42,
		Color   = C(215, 205, 175),
	},
	colorCorrection = {
		Brightness = 0.12, Contrast = 0.18, Saturation = 0.08,
		TintColor  = C(255, 248, 225),
	},
	clouds = { Cover = 0.02, Density = 0.06, Color = C(255, 255, 248) },
	sunRays = 0.32, blur = 0, wind = 0.03,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_day",
	skyPreset    = "Preset_Clear",
	transition   = 135,
}

W.HeatStormApproaching = {
	id = "HeatStormApproaching", family = "Heatwave", displayName = "Heat Storm Approaching",
	exposureCompensation = 0.05,
	lighting = {
		Ambient               = C(28, 18, 8),
		Brightness            = 2.40,
		OutdoorAmbient        = C(138, 88, 42),
		EnvironmentDiffuseScale  = 0.08,
		EnvironmentSpecularScale = 0.68,
		ColorShift_Top    = C(18, 8, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.415,
		Offset  = 0.12,
		Haze    = 0.95,
		Glare   = 0.48,
		Color   = C(242, 158, 68),
	},
	colorCorrection = {
		Brightness = 0.04, Contrast = 0.28, Saturation = 0.18,
		TintColor  = C(255, 228, 172),
	},
	clouds = { Cover = 0.35, Density = 0.50, Color = C(180, 135, 78) },
	sunRays = 0.65, blur = 0, wind = 0.18,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_evening",
	skyPreset    = "Preset_Clear",
	transition   = 85,
}

-- Special family

W.BloodMoon = {
	id = "BloodMoon", family = "Special", displayName = "Blood Moon",
	exposureCompensation = -1.20,
	lighting = {
		Ambient               = C(38, 12, 12),
		Brightness            = 1.90,
		OutdoorAmbient        = C(105, 28, 28),
		EnvironmentDiffuseScale  = 0.08,
		EnvironmentSpecularScale = 0.42,
		ColorShift_Top    = C(22, 4, 2),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.462,
		Offset  = 0.04,
		Haze    = 1.35,
		Glare   = 0.18,
		Color   = C(185, 65, 52),
	},
	colorCorrection = {
		Brightness = -0.08, Contrast = 0.38, Saturation = 0.10,
		TintColor  = C(255, 145, 122),
	},
	clouds = { Cover = 0.18, Density = 0.28, Color = C(125, 32, 25) },
	sunRays = 0.18, blur = 0, wind = 0.14,
	rain = false, snow = false, thunder = false,
	soundProfile = "blood_moon",
	skyPreset    = "Preset_Night",
	transition   = 210,
}

W.AshFall = {
	id = "AshFall", family = "Special", displayName = "Ash Fall",
	exposureCompensation = -0.45,
	lighting = {
		Ambient               = C(35, 28, 22),
		Brightness            = 1.28,
		OutdoorAmbient        = C(78, 62, 45),
		EnvironmentDiffuseScale  = 0.03,
		EnvironmentSpecularScale = 0.06,
		ColorShift_Top    = C(8, 5, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.625,
		Offset  = 0.04,
		Haze    = 2.60,
		Glare   = 0.0,
		Color   = C(162, 138, 108),
	},
	colorCorrection = {
		Brightness = -0.12, Contrast = 0.22, Saturation = -0.46,
		TintColor  = C(225, 205, 172),
	},
	clouds = { Cover = 0.82, Density = 0.72, Color = C(125, 108, 85) },
	sunRays = 0, blur = 2.5, wind = 0.32,
	rain = false, snow = true, snowRate = 85,
	thunder = false,
	soundProfile = "ash",
	skyPreset    = "Preset_Cloudy",
	transition   = 148,
	snowColorOverride = C(148, 135, 118),
}

W.AuroraNight = {
	id = "AuroraNight", family = "Special", displayName = "Aurora Night",
	exposureCompensation = -1.05,
	lighting = {
		Ambient               = C(18, 38, 52),
		Brightness            = 2.20,
		OutdoorAmbient        = C(32, 88, 105),
		EnvironmentDiffuseScale  = 0.10,
		EnvironmentSpecularScale = 0.55,
		ColorShift_Top    = C(0, 12, 8),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.220,
		Offset  = 0.20,
		Haze    = 0.50,
		Glare   = 0.08,
		Color   = C(72, 168, 142),
	},
	colorCorrection = {
		Brightness = -0.05, Contrast = 0.32, Saturation = 0.28,
		TintColor  = C(175, 240, 215),
	},
	clouds = { Cover = 0.02, Density = 0.06, Color = C(35, 78, 68) },
	sunRays = 0.12, blur = 0, wind = 0.06,
	rain = false, snow = false, thunder = false,
	soundProfile = "clear_night",
	skyPreset    = "Preset_Night",
	transition   = 220,
}

-- Prologue, not scheduled

W._Prologue = {
	id = "_Prologue", family = "Cinematic", displayName = "Prologue",
	clockTime = 2.2, exposureCompensation = 0.4,
	lighting = {
		Ambient               = C(52, 65, 115),
		Brightness            = 2.6,
		OutdoorAmbient        = C(72, 88, 165),
		EnvironmentDiffuseScale  = 0.03,
		EnvironmentSpecularScale = 0.08,
		ColorShift_Top    = C(0, 0, 0),
		ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.825, Offset = 0.14, Haze = 4.20,
		Glare   = 0.0, Color = C(138, 158, 225),
	},
	colorCorrection = {
		Brightness = 0.02, Contrast = 0.40, Saturation = -0.18,
		TintColor  = C(210, 225, 255),
	},
	clouds = { Cover = 0.90, Density = 0.80, Color = C(32, 42, 65) },
	sunRays = 0, blur = 2.5, wind = 0.55,
	rain = false, snow = true, snowRate = 80,
	thunder = false,
	soundProfile = "prologue",
	skyPreset    = "Preset_Night",
	transition   = 3.5,
}

-- Menu presets, not scheduled

W._MenuDefault = {
	id = "_MenuDefault", family = "Menu", displayName = "Menu - Mountains",
	clockTime = 18.5, exposureCompensation = -0.05,
	lighting = {
		Ambient               = C(22, 30, 55),  Brightness = 2.30,
		OutdoorAmbient        = C(72, 92, 158),
		EnvironmentDiffuseScale  = 0.08, EnvironmentSpecularScale = 0.32,
		ColorShift_Top = C(3, 4, 12), ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = {
		Density = 0.460,
		Offset  = 0.04,
		Haze    = 2.40,
		Glare   = 0.06,
		Color   = C(105, 128, 188),
	},
	colorCorrection = {
		Brightness = -0.04, Contrast = 0.26, Saturation = -0.05,
		TintColor  = C(195, 215, 250),
	},
	clouds = { Cover = 0.78, Density = 0.60, Color = C(48, 60, 92) },
	sunRays = 0.08, blur = 1.5, wind = 0.28,
	rain = false, snow = true, snowRate = 400, thunder = false,
	soundProfile = "menu", skyPreset = "Preset_Cloudy", transition = 4,
}

W._MenuGarage = {
	id = "_MenuGarage", family = "Menu", displayName = "Menu - Garage",
	clockTime = 21.0, exposureCompensation = 0.35,
	lighting = {
		Ambient               = C(18, 22, 38),  Brightness = 1.55,
		OutdoorAmbient        = C(48, 58, 88),
		EnvironmentDiffuseScale  = 0.06, EnvironmentSpecularScale = 0.22,
		ColorShift_Top = C(2, 2, 5), ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = { Density = 0.355, Offset = 0.02, Haze = 1.05, Glare = 0.06, Color = C(95, 115, 162) },
	colorCorrection = { Brightness = -0.08, Contrast = 0.28, Saturation = -0.10, TintColor = C(202, 218, 248) },
	clouds = { Cover = 0.42, Density = 0.38, Color = C(58, 68, 95) },
	sunRays = 0.08, blur = 0.5, wind = 0.18,
	rain = false, snow = false, thunder = false,
	soundProfile = "menu", skyPreset = "Preset_Night", transition = 4,
}

W._MenuValley = {
	id = "_MenuValley", family = "Menu", displayName = "Menu - Valley Dawn",
	clockTime = 6.2, exposureCompensation = 0.3,
	lighting = {
		Ambient               = C(25, 28, 40),  Brightness = 1.48,
		OutdoorAmbient        = C(75, 80, 108),
		EnvironmentDiffuseScale  = 0.08, EnvironmentSpecularScale = 0.34,
		ColorShift_Top = C(5, 5, 10), ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = { Density = 0.435, Offset = 0.06, Haze = 1.85, Glare = 0.10, Color = C(172, 192, 225) },
	colorCorrection = { Brightness = -0.05, Contrast = 0.20, Saturation = -0.10, TintColor = C(218, 228, 246) },
	clouds = { Cover = 0.55, Density = 0.48, Color = C(178, 172, 165) },
	sunRays = 0.18, blur = 0.6, wind = 0.26,
	rain = false, snow = false, thunder = false,
	soundProfile = "menu", skyPreset = "Preset_Clear", transition = 4,
}

W._MenuHighway = {
	id = "_MenuHighway", family = "Menu", displayName = "Menu - Highway Dusk",
	clockTime = 18.4, exposureCompensation = 0.1,
	lighting = {
		Ambient               = C(22, 16, 12),  Brightness = 1.58,
		OutdoorAmbient        = C(115, 75, 48),
		EnvironmentDiffuseScale  = 0.06, EnvironmentSpecularScale = 0.50,
		ColorShift_Top = C(14, 6, 0), ColorShift_Bottom = C(0, 0, 0),
	},
	atmosphere = { Density = 0.285, Offset = 0.04, Haze = 0.92, Glare = 0.26, Color = C(238, 168, 102) },
	colorCorrection = { Brightness = 0.02, Contrast = 0.22, Saturation = 0.08, TintColor = C(252, 222, 188) },
	clouds = { Cover = 0.28, Density = 0.34, Color = C(205, 138, 88) },
	sunRays = 0.44, blur = 0, wind = 0.20,
	rain = false, snow = false, thunder = false,
	soundProfile = "menu", skyPreset = "Preset_Clear", transition = 4,
}

-- Indexes

W._AllSchedulable = {}
W._ById = {}
for key, preset in pairs(W) do
	if type(preset) == "table" and preset.id and key:sub(1,1) ~= "_" then
		table.insert(W._AllSchedulable, preset.id)
		W._ById[preset.id] = preset
	end
end

return W