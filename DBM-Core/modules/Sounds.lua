local tinsert, unpack = table.insert, unpack

local CL = DBM_COMMON_L

do
	local ru = GetLocale() == "ruRU"
	local counts = {
		{text = ru and "Аларак (5–1)" or "Alarak (RU, 5–1)", value = "Alarak", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Alarak\\", max = 5},
		{text = ru and "Тани (10–1)" or "Tani (RU, 10–1)", value = "Tani", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Tani\\", max = 10},
		{text = ru and "Нади (5–1)" or "Nadi (RU, 5–1)", value = "Nadi", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Nadi\\", max = 5},
		{text = "Anshlun (ptBR)", value = "Anshlun", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Anshlun\\", max = 10},
		{text = "Neryssa (ptBR)", value = "Neryssa", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Neryssa\\", max = 10},
		{text = "Blakbyrd (3–1)", value = "BlakbyrdAlerts", path = "Interface\\AddOns\\DBM-Core\\Sounds\\BlakbyrdAlerts\\", prefix = "Alert", max = 3},
		{	text	= "Corsica",value	= "Corsica", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Corsica\\", max = 10},
		{	text	= "Koltrane",value	= "Kolt", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Kolt\\", max = 10},
		{	text	= "Smooth",value	= "Smooth", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Smooth\\", max = 10},
		{	text	= "Smooth (Reverb)",value	= "SmoothR", path = "Interface\\AddOns\\DBM-Core\\Sounds\\SmoothReverb\\", max = 10},
		{	text	= "Pewsey",value	= "Pewsey", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Pewsey\\", max = 10},
		{	text	= "Bear (Child)",value = "Bear", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Bear\\", max = 10},
		{	text	= "Moshne",	value	= "Mosh", path = "Interface\\AddOns\\DBM-Core\\Sounds\\Mosh\\", max = 5},
	}
	local hasCached = false
	local cachedTable
	DBM.Counts = counts -- @Deprecated: Use new utility functions

	function DBM:GetCountSounds()
		if not hasCached then
			cachedTable = {unpack(counts)}
			hasCached = true
		end
		return cachedTable
	end

	function DBM:GetCountSound(voice)
		if type(voice) ~= "string" then return end
		local path = voice:find("[/\\]") and voice:gsub("/", "\\"):lower()
		for _, count in ipairs(counts) do
			if voice == count.value or (path and path == count.path:lower()) then
				return count.path .. (count.prefix or ""), count.max
			end
		end
		if path then return voice, 5 end
	end

	function DBM:AddCountSound(text, value, path, max)
		tinsert(counts, {
			text	= text,
			value	= value or text,
			path	= path,
			max		= max or 10
		})
		hasCached = false
	end
end

do
	local victory = {
		{text = CL.NONE,value  = "None"},
		{text = CL.RANDOM,value  = "Random"},
		{text = "Alarak: Rak'Shir", value = "Interface\\AddOns\\DBM-Core\\sounds\\Victory\\AlarakRakshir.ogg", length = 4},
		{text = "Vorazun: GG", value = "Interface\\AddOns\\DBM-Core\\sounds\\Victory\\VorazunGG.ogg", length = 4},
		{text = "Vorazun: History", value = "Interface\\AddOns\\DBM-Core\\sounds\\Victory\\VorazunHistory.ogg", length = 3},
		{text = "Classic Fanfare (DBM 9)", value = "Interface\\AddOns\\DBM-Core\\sounds\\Victory\\ClassicFanfare.ogg", length = 4},
		{text = "Blakbyrd: FF Fanfare",value = "Interface\\AddOns\\DBM-Core\\sounds\\Victory\\bbvictory.ogg", length=4},
		{text = "SMG: FF Fanfare",value = "Interface\\AddOns\\DBM-Core\\sounds\\Victory\\SmoothMcGroove_Fanfare.ogg", length=4},
	}
	local hasCached = false
	local cachedTable
	DBM.Victory = victory -- @Deprecated: Use new utility functions

	function DBM:GetVictorySounds()
		if not hasCached then
			cachedTable = {unpack(victory)}
			hasCached = true
		end
		return cachedTable
	end

	function DBM:AddVictorySound(text, value, length)
		tinsert(victory, {
			text	= text,
			value	= value,
			length	= length
		})
		hasCached = false
	end
end

do
	local groups = {
		Start = {
			"cheeki-breeki", "djeep", "ebany_rot", "hello", "idisuda", "mem-okontsovka-filma-to-be-continued",
			"muda", "pull", "startyem", "tobecon", "utro-dobroe", "zdorovo-bratish",
		},
		Defeat = {
			"bearform", "erjan", "fiasco", "kakebnut", "kaktak", "kazino_1", "kazino_2", "kozel",
			"kto-kuda-a-ya-po-delam", "-lejat-sasat", "MC_hurt", "mem_nahuyaprishel", "misha",
			"naher", "na-nas-napali", "neviderj", "noice", "ploho-mne", "pojili-i-hvatit",
			"prishel-uvidel", "v-nature-klass", "vnezapno", "zanyato", "vsego-horoshego",
		},
		Run = {"fear2", "othodi", "podalshe", "run", "surprise", "tolik"},
		Extra = {
			"AAAAA", "AAAA_lew", "FBI", "arestovan", "baklazhan", "bladestorm", "bochok", "bomb_d",
			"bomb_p", "chegob", "cigan", "disarm", "disarm_2", "djeban", "dmg", "dpsslowly", "dramartic",
			"dudos", "enemy_spot", "fireinthe", "gay", "greshnik", "hardbass", "impruved", "inopreshelenec",
			"jhoncena", "kaban", "kakashka", "killthem", "leviosa", "mazafak", "moredots", "namalno",
			"netmozga", "oh", "ohshit", "omaeva", "palku", "pizdaruly", "pokaysya", "rain", "resist",
			"serezno", "sha", "snoopdog", "stop", "suffer_bitch", "taa", "talala", "virgin", "vnoge",
			"welcome", "wow", "ya_vas_ne_zval", "yaytsami",
		},
	}
	local root = "Interface\\AddOns\\DBM-Core\\sounds\\Meme\\"
	local paths = {sebi = root .. "sebi.ogg"}
	for group, sounds in pairs(groups) do
		for _, id in ipairs(sounds) do
			paths[id] = root .. group .. "\\" .. id .. ".ogg"
		end
	end
	tinsert(groups.Run, "kto-kuda-a-ya-po-delam")
	tinsert(groups.Run, "tobecon")

	function DBM:GetMemeSounds(event)
		return groups[event], paths
	end

	function DBM:GetMemeSound(event, preview)
		if not self.Options.Memes and not preview then return end
		local id = self.Options["Meme" .. event]
		if id == "Random" then
			local pool = groups[event]
			id = pool[math.random(#pool)]
		end
		return paths[id]
	end
end

do
	local defeat = {
		{text = CL.NONE,value  = "None"},
		{text = CL.RANDOM,value  = "Random"},
		{text = "Alizabal: Incompetent Raiders",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\VO_BH_ALIZABAL_RESET_01.ogg", length=4},
		{text = "Bwonsamdi: Over Your Head",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\VO_801_Bwonsamdi_35_M.ogg", length=4},
		{text = "Bwonsamdi: Pour Little Thing",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\VO_801_Bwonsamdi_37_M.ogg", length=4},
		{text = "Bwonsamdi: Impressive Death",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\VO_801_Bwonsamdi_38_M.ogg", length=4},
		{text = "Bwonsamdi: All That Armor",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\VO_801_Bwonsamdi_50_M.ogg", length=4},
		{text = "Kologarn: You Fail",value = "Sound\\Creature\\Kologarn\\UR_Kologarn_Slay02.wav", length=4},
		{text = "Hodir: Tragic",value = "Sound\\Creature\\Hodir\\UR_Hodir_Slay01.wav", length=4},
		{text = "Scrollsage Nola: Cycle",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\VO_801_Scrollsage_Nola_34_F.ogg", length=4},
		{text = "Thorim: Failures",value = "Sound\\Creature\\Thorim\\UR_Thorim_P1Wipe01.wav", length=4},
		{text = "Valithria: Failures",value = "Sound\\Creature\\ValithriaDreamwalker\\IC_Valithria_Berserk01.wav", length=4},
		{text = "Yogg-Saron: Laugh",value = "Sound\\Creature\\YoggSaron\\UR_YoggSaron_Slay01.wav", length=4},
	}

	local hasCached = false
	local cachedTable
	DBM.Defeat = defeat -- @Deprecated: Use new utility functions

	function DBM:GetDefeatSounds()
		if not hasCached then
			cachedTable = {unpack(defeat)}
		end
		return cachedTable
	end

	function DBM:AddDefeatSound(text, value, length)
		tinsert(defeat, {
			text	= text,
			value	= value,
			length	= length
		})
		hasCached = false
	end
end

do
	-- Filtered list of media assigned to dungeon/raid background music catagory
	local dungeonMusic = {
		{text = CL.NONE,value  = "None"},
		{text = CL.RANDOM,value  = "Random"},
		{text = "Anduin Part 1 B",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\MUS_70_AnduinPt1_B.mp3", length=140},-- Soundkit: 68230
		{text = "Nightsong",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\MUS_NightElves_GU01.mp3", length=160},-- Soundkit: 71181
		{text = "Ulduar: Titan Orchestra",value = "Sound\\Music\\ZoneMusic\\UlduarRaidInt\\UR_TitanOrchestraIntro.mp3", length=102},-- Soundkit: 15873
	}

	local hasCached = false
	local cachedTable
	DBM.DungeonMusic = dungeonMusic -- @Deprecated: Use new utility functions

	function DBM:GetDungeonMusic()
		if not hasCached then
			cachedTable = {unpack(dungeonMusic)}
		end
		return cachedTable
	end

	function DBM:AddDungeonMusic(text, value, length)
		tinsert(dungeonMusic, {
			text	= text,
			value	= value,
			length	= length
		})
		hasCached = false
	end
end

do
	-- Filtered list of media assigned to boss/encounter background music catagory
	local battleMusic = {
		{text = CL.NONE,value  = "None"},
		{text = CL.RANDOM,value  = "Random"},
		{text = "Anduin Part 2 B",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\MUS_70_AnduinPt2_B.mp3", length=111},-- Soundkit: 68230
		{text = "Bronze Jam",value = "Sound\\Music\\ZoneMusic\\IcecrownRaid\\IR_BronzeJam.mp3", length=116},-- Soundkit: 118800
		{text = "Invincible",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\MUS_Invincible.mp3", length=197},-- Soundkit: 49536
	}

	local hasCached = false
	local cachedTable
	DBM.BattleMusic = battleMusic -- @Deprecated: Use new utility functions

	function DBM:GetBattleMusic()
		if not hasCached then
			cachedTable = {unpack(battleMusic)}
		end
		return cachedTable
	end

	function DBM:AddBattleMusic(text, value, length)
		tinsert(battleMusic, {
			text	= text,
			value	= value,
			length	= length
		})
		hasCached = false
	end
end

do
	-- Contains all music media, period
	local music = {
		{text = CL.NONE,value  = "None"},
		{text = CL.RANDOM,value  = "Random"},
		{text = "Anduin Part 1 B",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\MUS_70_AnduinPt1_B.mp3", length=140},-- Soundkit: 68230
		{text = "Anduin Part 2 B",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\MUS_70_AnduinPt2_B.mp3", length=111},-- Soundkit: 68230
		{text = "Bronze Jam",value = "Sound\\Music\\ZoneMusic\\IcecrownRaid\\IR_BronzeJam.mp3", length=116},-- Soundkit: 118800
		{text = "Invincible",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\MUS_Invincible.mp3", length=197},-- Soundkit: 49536
		{text = "Nightsong",value = "Interface\\AddOns\\DBM-Core\\sounds\\RetailSupport\\MUS_NightElves_GU01.mp3", length=160},-- Soundkit: 71181
		{text = "Ulduar: Titan Orchestra",value = "Sound\\Music\\ZoneMusic\\UlduarRaidInt\\UR_TitanOrchestraIntro.mp3", length=102},-- Soundkit: 15873
	}
	local hasCached = false
	local cachedTable
	DBM.Music = music -- @Deprecated: Use new utility functions

	function DBM:GetMusic()
		if not hasCached then
			cachedTable = {unpack(music)}
		end
		return cachedTable
	end

	function DBM:AddMusic(text, value, length)
		tinsert(music, {
			text	= text,
			value	= value,
			length	= length
		})
		hasCached = false
	end
end
