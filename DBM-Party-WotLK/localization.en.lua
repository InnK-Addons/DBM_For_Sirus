local L

L = DBM:GetModLocalization("Taldaram")
L:SetGeneralLocalization({ name = "Prince Taldaram" })

L = DBM:GetModLocalization("Nadox")
L:SetGeneralLocalization({ name = "Elder Nadox" })

L = DBM:GetModLocalization("JedogaShadowseeker")
L:SetGeneralLocalization({ name = "Jedoga Shadowseeker" })

L = DBM:GetModLocalization("Volazj")
L:SetGeneralLocalization({ name = "Herald Volazj" })

L = DBM:GetModLocalization("Amanitar")
L:SetGeneralLocalization({ name = "Amanitar" })

L = DBM:GetModLocalization("Krikthir")
L:SetGeneralLocalization({ name = "Krik'thir the Gatewatcher" })

L = DBM:GetModLocalization("Hadronox")
L:SetGeneralLocalization({ name = "Hadronox" })

L = DBM:GetModLocalization("Anubarak")
L:SetGeneralLocalization({ name = "Anub'arak (Party)" })
L:SetTimerLocalization({ TimerEmerge = "Emerge" })
L:SetOptionLocalization({ TimerEmerge = "Show timer until Anub'arak resurfaces" })

L = DBM:GetModLocalization("Meathook")
L:SetGeneralLocalization({ name = "Meathook" })

L = DBM:GetModLocalization("SalrammTheFleshcrafter")
L:SetGeneralLocalization({ name = "Salramm the Fleshcrafter" })

L = DBM:GetModLocalization("ChronoLordEpoch")
L:SetGeneralLocalization({ name = "Chrono-Lord Epoch" })

L = DBM:GetModLocalization("MalGanis")
L:SetGeneralLocalization({ name = "Mal'Ganis" })
L:SetMiscLocalization({
	Outro = "Your journey has just begun, young prince. Gather your forces and meet me in the arctic land of Northrend. It is there that we shall settle the score between us. It is there that your true destiny will unfold."
})

L = DBM:GetModLocalization("StratWaves")
L:SetGeneralLocalization({ name = "Stratholme Waves" })
L:SetWarningLocalization({
	WarningWaveNow = "Wave %d: %s spawned"
})
L:SetTimerLocalization({
	TimerWaveIn = "Next wave (6)",
	TimerRoleplay = "Arthas roleplay"
})
L:SetOptionLocalization({
	WarningWaveNow = "Show warning for new wave",
	TimerWaveIn = "Show timer for next set of waves (after wave 5 boss)",
	TimerRoleplay = "Show timer for opening roleplay event."
})
L:SetMiscLocalization({
	Meathook = "Meathook",
	Salramm = "Salramm the Fleshcrafter",
	Devouring = "Devouring Ghoul",
	Enraged = "Enraging Ghoul",
	Necro = "Necromancer",
	Fiend = "Crypt Fiend",
	Stalker = "Tomb Stalker",
	Abom = "Patchwork Construct",
	Acolyte = "Acolyte",
	Wave1 = "%d %s",
	Wave2 = "%d %s and %d %s",
	Wave3 = "%d %s, %d %s and %d %s",
	Wave4 = "%d %s, %d %s, %d %s and %d %s",
	WaveBoss = "%s",
	WaveCheck = "Scourge Wave = (%d+)/10",
	Roleplay = "Glad you could make it, Uther.",
	Roleplay2 = "Everyone looks ready. Remember, these people are all infected with the plague and will die soon. We must purge Stratholme to protect the remainder of Lordaeron from the Scourge. Let's go."
})

L = DBM:GetModLocalization("Trollgore")
L:SetGeneralLocalization({ name = "Trollgore" })
L:SetMiscLocalization({
	YellExplosion = "Corpse go boom!"
})

L = DBM:GetModLocalization("NovosTheSummoner")
L:SetGeneralLocalization({ name = "Novos the Summoner" })
L:SetWarningLocalization({
	WarnCrystalHandler = "Crystal Handler spawned (%d remaining)"
})
L:SetTimerLocalization({
	timerCrystalHandler = "Crystal Handler spawns"
})
L:SetOptionLocalization({
	WarnCrystalHandler = "Show warning when Crystal Handler spawns",
	timerCrystalHandler = "Show timer for next Crystal Handler spawn"
})
L:SetMiscLocalization({
	YellPull = "The chill you feel is the herald of your doom!",
	HandlerYell = "Bolster my defenses! Hurry, curse you!",
	Phase2 = "Surely you can see the futility of it all!",
	YellKill = "Your efforts... are in vain."
})

L = DBM:GetModLocalization("KingDred")
L:SetGeneralLocalization({ name = "King Dred" })

L = DBM:GetModLocalization("ProphetTharonja")
L:SetGeneralLocalization({ name = "The Prophet Tharon'ja" })

L = DBM:GetModLocalization("Sladran")
L:SetGeneralLocalization({ name = "Slad'ran" })

L = DBM:GetModLocalization("Moorabi")
L:SetGeneralLocalization({ name = "Moorabi" })

L = DBM:GetModLocalization("BloodstoneAnnihilator")
L:SetGeneralLocalization({ name = "Drakkari Colossus" })
L:SetWarningLocalization({
	WarningElemental = "Phase 2: The Elemental",
	WarningStone = "Phase 1: The Colossus"
})
L:SetOptionLocalization({
	WarningElemental = "Show warning for Phase 2: The Elemental",
	WarningStone = "Show warning for Phase 1: The Colossus"
})

L = DBM:GetModLocalization("Galdarah")
L:SetGeneralLocalization({ name = "Gal'darah" })
L:SetWarningLocalization({
	WarnPhase2 = "Stage 2: The Avatar of Akali",
	WarnPhase1 = "Stage 1: High Prophet of Akali"
})
L:SetTimerLocalization({
	TimerPhase2 = "Stage 2: The Avatar of Akali",
	TimerPhase1 = "Stage 1: High Prophet of Akali"
})
L:SetOptionLocalization({
	WarnPhase1 = "Announce stage one",
	WarnPhase2 = "Announce stage two",
	TimerPhase1 = "Show timer for stage one",
	TimerPhase2 = "Show timer for stage two"
})
L:SetMiscLocalization({
	YellPhase2_1 = "Ain't gonna be nothin' left after this!",
	YellPhase2_2 = "You wanna see power? I'm gonna show you power!"
})

L = DBM:GetModLocalization("Eck")
L:SetGeneralLocalization({ name = "Eck the Ferocious" })

L = DBM:GetModLocalization("Bjarngrin")
L:SetGeneralLocalization({ name = "General Bjarngrim" })

L = DBM:GetModLocalization("Ionar")
L:SetGeneralLocalization({ name = "Ionar" })

L = DBM:GetModLocalization("Volkhan")
L:SetGeneralLocalization({ name = "Volkhan" })

L = DBM:GetModLocalization("Loken")
L:SetGeneralLocalization({ name = "Loken" })

L = DBM:GetModLocalization("MaidenOfGrief")
L:SetGeneralLocalization({ name = "Maiden of Grief" })

L = DBM:GetModLocalization("Krystallus")
L:SetGeneralLocalization({ name = "Krystallus" })

L = DBM:GetModLocalization("SjonnirTheIronshaper")
L:SetGeneralLocalization({ name = "Sjonnir the Ironshaper" })

L = DBM:GetModLocalization("BrannBronzebeard")
L:SetGeneralLocalization({ name = "Brann Escort Event" })
L:SetWarningLocalization({
	WarningPhase = "Phase %d"
})
L:SetTimerLocalization({
	timerEvent = "Time remaining"
})
L:SetOptionLocalization({
	WarningPhase = "Show warning for phase change",
	timerEvent = "Show timer for event duration"
})
L:SetMiscLocalization({
	Pull = "Now keep an eye out! I'll have this licked in two shakes of a--",
	Phase1 = "Security breach in progress. Analysis of historical archives transferred to lower-priority queue. Countermeasures engaged.",
	Phase2 = "Threat index threshold exceeded.  Celestial archive aborted. Security level heightened.",
	Phase3 = "Critical threat index. Void analysis diverted. Initiating sanitization protocol.",
	Kill = "Alert: security fail-safes deactivated. Beginning memory purge and... "
})

L = DBM:GetModLocalization("Anomalus")
L:SetGeneralLocalization({ name = "Anomalus" })

L = DBM:GetModLocalization("OrmorokTheTreeShaper")
L:SetGeneralLocalization({ name = "Ormorok the Tree-Shaper" })

L = DBM:GetModLocalization("GrandMagusTelestra")
L:SetGeneralLocalization({ name = "Grand Magus Telestra" })
L:SetWarningLocalization({
	WarningSplitSoon = "Split soon",
	WarningSplitNow = "Split",
	WarningMerge = "Merge"
})
L:SetOptionLocalization({
	WarningSplitSoon = "Show warning for Split soon",
	WarningSplitNow = "Show warning for Split",
	WarningMerge = "Show warning for Merge"
})
L:SetMiscLocalization({
	SplitTrigger1 = "There's plenty of me to go around.",
	SplitTrigger2 = "I'll give you more than you can handle.",
	MergeTrigger = "Now to finish the job!"
})

L = DBM:GetModLocalization("Keristrasza")
L:SetGeneralLocalization({ name = "Keristrasza" })

L = DBM:GetModLocalization("Commander")

L:SetGeneralLocalization({ name = UnitFactionGroup("player") == "Alliance" and "Commander Kolurg" or "Commander Stoutbeard" })

L = DBM:GetModLocalization("DrakosTheInterrogator")
L:SetGeneralLocalization({ name = "Drakos the Interrogator" })
L:SetOptionLocalization({
	MakeitCountTimer = "Show timer for Make It Count (achievement)"
})
L:SetMiscLocalization({
	MakeitCountTimer = "Make It Count"
})

L = DBM:GetModLocalization("MageLordUrom")
L:SetGeneralLocalization({ name = "Mage-Lord Urom" })
L:SetMiscLocalization({
	CombatStart = "Poor blind fools!"
})

L = DBM:GetModLocalization("VarosCloudstrider")
L:SetGeneralLocalization({ name = "Varos Cloudstrider" })

L = DBM:GetModLocalization("LeyGuardianEregos")
L:SetGeneralLocalization({ name = "Ley-Guardian Eregos" })
L:SetMiscLocalization({
	MakeitCountTimer = "Make It Count"
})

L = DBM:GetModLocalization("Keleseth")
L:SetGeneralLocalization({ name = "Prince Keleseth" })

L = DBM:GetModLocalization("ConstructorAndController")
L:SetGeneralLocalization({ name = "Skarvald & Dalronn" })

L = DBM:GetModLocalization("IngvarThePlunderer")
L:SetGeneralLocalization({ name = "Ingvar the Plunderer" })
L:SetMiscLocalization({
	YellIngvarPhase2 = "I return! A second chance to carve your skull!",
	YellCombatEnd = "No! I can do... better! I can..."
})

L = DBM:GetModLocalization("SkadiTheRuthless")
L:SetGeneralLocalization({ name = "Skadi the Ruthless" })
L:SetMiscLocalization({

	Phase2 = "You motherless knaves! Your corpses will make fine morsels for my new drake!"
})

L = DBM:GetModLocalization("Ymiron")
L:SetGeneralLocalization({ name = "King Ymiron" })

L = DBM:GetModLocalization("SvalaSorrowgrave")
L:SetGeneralLocalization({ name = "Svala Sorrowgrave" })
L:SetTimerLocalization({
	timerRoleplay = "Svala Sorrowgrave active"
})
L:SetOptionLocalization({
	timerRoleplay = "Show timer for roleplay before Svala Sorrowgrave becomes active"
})
L:SetMiscLocalization({
	SvalaRoleplayStart = "My liege! I have done as you asked, and now beseech you for your blessing!"
})

L = DBM:GetModLocalization("GortokPalehoof")
L:SetGeneralLocalization({ name = "Gortok Palehoof" })

L = DBM:GetModLocalization("Cyanigosa")
L:SetGeneralLocalization({ name = "Cyanigosa" })
L:SetMiscLocalization({
	CyanArrived = "A valiant defense, but this city must be razed. I will fulfill Malygos's wishes myself!"
})

L = DBM:GetModLocalization("Erekem")
L:SetGeneralLocalization({ name = "Erekem" })

L = DBM:GetModLocalization("Ichoron")
L:SetGeneralLocalization({ name = "Ichoron" })
L:SetMiscLocalization({ IchoronPull = "I... am... fury" })

L = DBM:GetModLocalization("Lavanthor")
L:SetGeneralLocalization({ name = "Lavanthor" })

L = DBM:GetModLocalization("Moragg")
L:SetGeneralLocalization({ name = "Moragg" })

L = DBM:GetModLocalization("Xevoss")
L:SetGeneralLocalization({ name = "Xevozz" })
L:SetMiscLocalization({ XevossPull = "Back in business" })

L = DBM:GetModLocalization("Zuramat")
L:SetGeneralLocalization({ name = "Zuramat the Obliterator" })

L = DBM:GetModLocalization("PortalTimers")
L:SetGeneralLocalization({ name = "Portal Timers" })
L:SetWarningLocalization({
	WarningPortalSoon = "New portal soon",
	WarningPortalNow = "Portal #%d",
	WarningBossNow = "Boss incoming"
})
L:SetTimerLocalization({
	TimerPortalIn = "Portal #%d",
	TimerTrashIn = "Enemies emerge",
})
L:SetOptionLocalization({
	WarningPortalNow = "Show warning for new portal",
	WarningPortalSoon = "Show pre-warning for new portal",
	WarningBossNow = "Show warning for boss incoming",
	TimerPortalIn = "Show timer for next portal (after Boss)",
	TimerTrashIn = "Show timer for enemies emerging from a portal",
	ShowAllPortalTimers = "Show timers for all portals (inaccurate)"
})
L:SetMiscLocalization({
	Sealbroken = "We've broken through the prison gate! The way into Dalaran is clear! Now we finally put an end to the Nexus War!",
	WavePortal = "Portals Opened: (%d+)/18"
})

L = DBM:GetModLocalization("BlackKnight")
L:SetGeneralLocalization({ name = "The Black Knight" })
L:SetOptionLocalization({
	AchievementCheck = "Announce 'I've Had Worse' achievement failure to party"
})
L:SetMiscLocalization({
	Pull = "Well done. You have proven yourself today-",
	AchievementFailed = ">> ACHIEVEMENT FAILED: %s was hit by Ghoul Explode <<",
	YellCombatEnd = "My congratulations, champions. Through trials both planned and unexpected, you have triumphed."
})

L = DBM:GetModLocalization("GrandChampions")
L:SetGeneralLocalization({ name = "Grand Champions" })
L:SetMiscLocalization({
	YellCombatEnd = "Well fought! Your next challenge comes from the Crusade's own ranks. You will be tested against their considerable prowess."
})

L = DBM:GetModLocalization("Confessor")
L:SetGeneralLocalization({ name = "Argent Confessor Paletress" })
L:SetMiscLocalization({
	YellCombatEnd = "Excellent work!"
})

L = DBM:GetModLocalization("EadricthePure")
L:SetGeneralLocalization({ name = "Eadric the Pure" })
L:SetMiscLocalization({
	YellCombatEnd = "I yield! I submit. Excellent work. May I run away now?"
})

L = DBM:GetModLocalization("Ick")
L:SetGeneralLocalization({ name = "Ick and Krick" })

L = DBM:GetModLocalization("ForgemasterGarfrost")
L:SetGeneralLocalization({ name = "Forgemaster Garfrost" })
L:SetOptionLocalization({
	AchievementCheck = "Announce 'Doesn't Go to Eleven' achievement warnings to party"
})
L:SetMiscLocalization({
	SaroniteRockThrow = "hurls a massive saronite boulder at you!",
	AchievementWarning = "Warning: %s has %d stacks of Permafrost",
	AchievementFailed = ">> ACHIEVEMENT FAILED: %s has %d stacks of Permafrost <<"
})

L = DBM:GetModLocalization("ScourgelordTyrannus")
L:SetGeneralLocalization({ name = "Scourgelord Tyrannus" })
L:SetMiscLocalization({
	CombatStart = "Alas, brave, brave adventurers, your meddling has reached its end. Do you hear the clatter of bone and steel coming up the tunnel behind you? That is the sound of your impending demise.",
	HoarfrostTarget = "The frostwyrm Rimefang gazes at (%S+) and readies an icy attack!",

})

L = DBM:GetModLocalization("Bronjahm")
L:SetGeneralLocalization({ name = "Bronjahm" })

L = DBM:GetModLocalization("Devourer of Souls")
L:SetGeneralLocalization({ name = "Devourer of Souls" })

L = DBM:GetModLocalization("HoRWaveTimer")
L:SetGeneralLocalization({ name = "Wave Timers" })
L:SetWarningLocalization({
	WarnNewWaveSoon = "New wave soon",
	WarnNewWave = "%s incoming"
})
L:SetTimerLocalization({
	TimerNextWave = "Next wave"
})
L:SetOptionLocalization({
	WarnNewWave = "Show warning for boss incoming",
	WarnNewWaveSoon = "Show pre-warning for new wave (after wave 5 boss)",
	ShowAllWaveWarnings = "Show warnings for all waves",
	TimerNextWave = "Show timer for next set of waves (after wave 5 boss)",
	ShowAllWaveTimers = "Show pre-warning and timers for all waves (Inaccurate)"
})
L:SetMiscLocalization({
	Boss = "Boss",
	Wave = "Wave",
	WaveCheck = "Spirit Wave = (%d+)/10"
})

L = DBM:GetModLocalization("Falric")
L:SetGeneralLocalization({ name = "Falric" })

L = DBM:GetModLocalization("Marwyn")
L:SetGeneralLocalization({ name = "Marwyn" })

L = DBM:GetModLocalization("LichKingEvent")
L:SetGeneralLocalization({ name = "Lich King event" })
L:SetWarningLocalization({
	WarnWave = "%s"
})
L:SetOptionLocalization({
	WarnWave = "Show warning for incoming waves"
})
L:SetMiscLocalization({
	Ghoul = "Raging Ghoul",
	Abom = "Lumbering Abomination",
	WitchDoctor = "Risen Witch Doctor",
	Wave1 = "There is no escape!",
	Wave2 = "Succumb to the chill of the grave.",
	Wave3 = "Another dead end.",
	Wave4 = "How long can you fight it?"
})

L = DBM:GetModLocalization("AhnKahetTrash")
L:SetGeneralLocalization({ name = "Ahn'kahet Trash" })

L = DBM:GetModLocalization("HoLTrash")
L:SetGeneralLocalization({ name = "Halls of Lightning Trash" })

L = DBM:GetModLocalization("UtgardeKeepTrash")
L:SetGeneralLocalization({ name = "Utgarde Keep Trash" })
