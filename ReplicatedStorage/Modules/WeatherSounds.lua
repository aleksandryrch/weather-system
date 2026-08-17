-- SoundService.WeatherSounds snapshot from the live place, 44 sounds.
-- Volume is 0 on all of them, WeatherClient raises the layers on fade.
-- SoundGroup property is unset everywhere, sounds are only parented to the group.

return {
	groupVolume = 1,

	defaults = {
		Volume = 0,
		PlaybackSpeed = 1,
		RollOffMode = Enum.RollOffMode.Inverse,
		RollOffMinDistance = 10,
		RollOffMaxDistance = 0,
	},

	-- { name, soundId, looped, overrides? }
	sounds = {
		{ "AltWind1",       "rbxassetid://687874741",       true },
		{ "AltWind2",       "rbxassetid://5813077875",      true },
		{ "AltWind3",       "rbxassetid://71355334615705",  true },
		{ "AltWind4",       "rbxassetid://1843290066",      true },
		{ "AltWind5",       "rbxassetid://85887231881180",  true },
		{ "AltWind6",       "rbxassetid://93035214379043",  true },
		{ "AltWind7",       "rbxassetid://112777481845857", true },
		{ "AltWind8",       "rbxassetid://102981000969960", true },
		{ "AltWind9",       "rbxassetid://71284123166666",  true },
		{ "AltWind10",      "rbxassetid://119669684568685", true },

		{ "WindLight",      "rbxassetid://85130100012890",  true },
		{ "WindMedium",     "rbxassetid://687874741",       true },
		{ "WindStrong",     "rbxassetid://5813077875",      true },
		{ "WindEcho",       "rbxassetid://93479650467127",  true },
		{ "NightWind",      "rbxassetid://551546110",       true },
		{ "Blizzard",       "rbxassetid://5813077875",      true },

		{ "Gust1",          "rbxassetid://87881866459911",  false },
		{ "Gust2",          "rbxassetid://78986566857896",  false },
		{ "Gust3",          "rbxassetid://82777187791045",  false },

		{ "RainLight",      "rbxassetid://131928764763824", true },
		{ "RainHeavy",      "rbxassetid://6657181480",      true },

		{ "Thunder1",       "rbxassetid://116622008125698", false },
		{ "Thunder2",       "rbxassetid://111792757907",    false },
		{ "Thunder3",       "rbxassetid://102331984100037", false },

		{ "FogAmbient",     "rbxassetid://9114228774",      true },

		{ "BirdsMorning",   "rbxassetid://105181901513148", true },
		{ "BirdsOpen",      "rbxassetid://97460432720442",  true },
		{ "ForestBirds",    "rbxassetid://73192181587769",  true },
		{ "ForestDay",      "rbxassetid://9112805029",      true },
		{ "Crickets",       "rbxassetid://117579322290590", true },

		{ "BushRustle",     "rbxassetid://102120315342894", false },
		{ "CreakTree",      "rbxassetid://131494663373391", false },
		{ "DistBird",       "rbxassetid://18494236868",     false },
		{ "DryLeaf",        "rbxassetid://81737474865307",  false },
		{ "RustleGrass",    "rbxassetid://138857137409750", false },
		{ "RustleLeaves",   "rbxassetid://139559715087666", false },
		{ "TwigSnap",       "rbxassetid://9117278690",      false },
		{ "FootstepDirt",   "rbxassetid://138750508569819", false },
		{ "FootstepGrass",  "rbxassetid://114178506366446", false },
		{ "HeavyBreath",    "rbxassetid://134265364689886", false },
		{ "UnknownStep",    "rbxassetid://137782073700276", false },

		-- SoundId is empty in the live place, kept as is
		{ "SpeedWindLight", "", false, {
			Volume = 0.5,
			RollOffMode = Enum.RollOffMode.InverseTapered,
			RollOffMaxDistance = 10000,
		} },
		{ "SpeedWindHeavy", "", false, {
			Volume = 0.5,
			RollOffMode = Enum.RollOffMode.InverseTapered,
			RollOffMaxDistance = 10000,
		} },
		{ "SpeedWindPeak",  "", false, {
			Volume = 0.5,
			RollOffMode = Enum.RollOffMode.InverseTapered,
			RollOffMaxDistance = 10000,
		} },
	},
}
