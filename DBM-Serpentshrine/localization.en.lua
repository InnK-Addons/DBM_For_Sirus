local L

L = DBM:GetModLocalization("Hydross")

L:SetGeneralLocalization({
	name = "Hydross the Unstable"
})

L:SetWarningLocalization({
	WarnMark 		= "%s : %s",
	WarnPhase		= "%s Phase",
	SpecWarnMark	= "%s : %s"
})

L:SetTimerLocalization({
	TimerMark	= "Next %s : %s"
})

L:SetOptionLocalization({
	WarnMark		= "Show warning for Marks",
	WarnPhase		= "Show warning for next phase",
	SpecWarnMark	= "Show warning when Marks debuff damage over 100%",
	TimerMark		= "Show timer for next Marks"
})

L:SetMiscLocalization({
	Frost	= "Frost",
	Nature	= "Nature"
})

L = DBM:GetModLocalization("LurkerBelow")

L:SetGeneralLocalization({
	name = "The Lurker Below"
})

L:SetWarningLocalization({
	WarnSubmerge		= "Submerged",
	WarnEmerge			= "Emerged"
})

L:SetTimerLocalization({
	TimerSubmerge		= "Submerge CD",
	TimerEmerge			= "Emerge CD"
})

L:SetOptionLocalization({
	WarnSubmerge		= "Show warning when submerge",
	WarnEmerge			= "Show warning when emerge",
	TimerSubmerge		= "Show time for submerge",
	TimerEmerge			= "Show time for emerge"
})

L = DBM:GetModLocalization("Leotheras")

L:SetGeneralLocalization({
	name = "Leotheras the Blind"
})

L:SetWarningLocalization({
	WarnPhase		= "%s Phase"
})

L:SetTimerLocalization({
	TimerPhase	= "Next %s Phase"
})

L:SetOptionLocalization({
	WarnPhase		= "Show warning for next phase",
	TimerPhase		= "Show time for next phase"
})

L:SetMiscLocalization({
	Human		= "Human",
	Demon		= "Demon",
	YellDemon	= "Be gone, trifling elf%.%s*I am in control now!",
	YellPhase2	= "No... no! What have you done? I am the master! Do you hear me? I am... aaggh! Can't... contain him."
})

L = DBM:GetModLocalization("Fathomlord")

L:SetGeneralLocalization({
	name = "Fathom-Lord Karathress"
})

L:SetMiscLocalization({
	Caribdis	= "Fathom-Guard Caribdis",
	Tidalvess	= "Fathom-Guard Tidalvess",
	Sharkkis	= "Fathom-Guard Sharkkis"
})

L = DBM:GetModLocalization("Tidewalker")

L:SetGeneralLocalization({
	name = "Morogrim Tidewalker"
})

L:SetWarningLocalization({
	SpecWarnMurlocs	= "Murlocs Coming!"
})

L:SetTimerLocalization({
	TimerMurlocs	= "Murlocs"
})

L:SetOptionLocalization({
	SpecWarnMurlocs	= "Show special warning when Murlocs spawning",
	TimerMurlocs	= "Show timer for Murlocs spawning"
})

L = DBM:GetModLocalization("Vashj")

L:SetGeneralLocalization({
	name = "Lady Vashj"
})

L:SetWarningLocalization({
	WarnElemental		= "Tainted Elemental Soon (%s)",
	WarnStrider			= "Strider Soon (%s)",
	WarnNaga			= "Naga Soon (%s)",
	WarnShield			= "Shield %d/4 down",
	WarnLoot			= "Tainted Core on >%s<",
	SpecWarnElemental	= "Tainted Elemental - Switch!"
})

L:SetTimerLocalization({
	TimerElementalActive	= "Elemental Active",
	TimerElemental			= "Elemental CD (%d)",
	TimerStrider			= "Next Strider (%d)",
	TimerNaga				= "Next Naga (%d)"
})

L:SetOptionLocalization({
	WarnElemental		= "Show pre-warning for next Tainted Elemental",
	WarnStrider			= "Show pre-warning for next Strider",
	WarnNaga			= "Show pre-warning for next Naga",
	WarnShield			= "Show warning for Phase 2 shield down",
	WarnLoot			= "Show warning for Tainted Core loot",
	TimerElementalActive	= "Show timer for how long Tainted Elemental is active",
	TimerElemental		= "Show timer for Tainted Elemental cooldown",
	TimerStrider		= "Show timer for next Strider",
	TimerNaga			= "Show timer for next Naga",
	SpecWarnElemental	= "Show special warning when Tainted Elemental coming",
	AutoChangeLootToFFA	= "Switch loot mode to Free for All in Phase 2"
})

L:SetMiscLocalization({
	DBM_VASHJ_YELL_PHASE2	= "The time is now! Leave none standing!",
	DBM_VASHJ_YELL_PHASE3	= "You may want to take cover.",
	LootMsg					= "([^%s]+).*Hitem:(%d+)"
})

L = DBM:GetModLocalization("Hydross")

L:SetTimerLocalization({
	TimerMarkOfHydross = "Mark of Hydross %s%%",
	TimerMarkOfCorruption = "Mark of Corruption %s%%"
})

L:SetWarningLocalization({
	WarnMarkOfHydross = "Mark of Hydross %s%%",
	WarnMarkOfCorruption = "Mark of Corruption %s%%",
	SpecWarnThreatReset = "Threat reset - stop attacking!",
	Yad = "Corrupted phase - enter the pool",
	Chis = "Clean phase"
})

L:SetOptionLocalization({
	TimerMarkOfHydross = "Show timer for Mark of Hydross",
	TimerMarkOfCorruption = "Show timer for Mark of Corruption",
	WarnMarkOfHydross = "Show warning for Mark of Hydross",
	WarnMarkOfCorruption = "Show warning for Mark of Corruption",
	SpecWarnThreatReset = "Show warning for Threat reset - stop attacking!",
	SetIconOnSklepTargets = "Mark water tomb targets",
	SetIconOnKorTargets = "Mark corrosion targets",
	Yad = "Show warning for Corrupted phase - enter the pool",
	Chis = "Show warning for Clean phase",
	AnnounceSklep = "Announce water tomb targets",
	AnnounceKor = "Announce corrosion targets"
})

L:SetMiscLocalization({
	YellPull = "I cannot allow you to interfere!",
	YellPoison = "Aaghh, the poison...",
	YellWater = "Better, much better.",
	SklepIcon = "Water Tomb {rt%d} on %s",
	KorIcon = "Corrosion {rt%d} on %s"
})

L = DBM:GetModLocalization("Tidewalker")

L:SetTimerLocalization({
	TimerMurlocks = "Murlocs"
})

L:SetWarningLocalization({
	WarnMurlocksSoon = "Murlocs soon",
	WarnGlobes = "Water globules!"
})

L:SetOptionLocalization({
	WarnMurlocksSoon = "Show warning for Murlocs soon",
	WarnGlobes = "Show warning for Water globules!",
	TimerMurlocks = "Show timer for Murlocs"
})

L:SetMiscLocalization({
	YellPull = "Flood of the deep, take you!",
	EmoteMurlocs = "The violent earthquake has alerted nearby murlocs!",
	EmoteGraves = "%s sends his enemies to their watery graves!",
	EmoteGlobes = "%s summons watery globules!"
})

L = DBM:GetModLocalization("Leotheras")

L:SetTimerLocalization({
	TimerDemon = "Demon form",
	TimerNormal = "Normal form",
	TimerInnerDemons = "Mind control"
})

L:SetOptionLocalization({
	TimerDemon = "Show timer for Demon form",
	TimerNormal = "Show timer for Normal form",
	TimerInnerDemons = "Show timer for Mind control",
	KleiIcon = "Mark brand targets",
	SetIconOnDemonTargets = "Mark Inner Demon targets",
	SetIconOnPepelTargets = "Mark Incinerate targets",
	AnnounceKlei = "Announce brand targets",
	PepelShieldFrame = "Show the remaining shield",
	AnnouncePepel = "Announce Incinerate targets"
})

L:SetMiscLocalization({
	YellPull = "Finally, my banishment ends!",
	YellShadow = "No... no! What have you done? I am the master! You hear me? I... aaghh, I cannot contain him.",
	PepelIcon = "Incinerate {rt%d} on %s",
	IncinerateTarget = "Incinerate on %s",
	Power = "Energy",
	Klei = "Brand {rt%d} on %s"
})

L = DBM:GetModLocalization("LurkerBelow")

L:SetTimerLocalization({
	Submerge = "Submerge",
	Emerge = "Emerge"
})

L:SetOptionLocalization({
	Submerge = "Show timer for Submerge",
	Emerge = "Show timer for Emerge"
})

L:SetMiscLocalization({
	EmoteSpout = "%s takes a deep breath."
})

L = DBM:GetModLocalization("Fathomlord")

L:SetOptionLocalization({
	HealthFrameBoss = "Show council health",
	SetIconOnSvazTargets = "Mark Flame Link targets",
	SetIconOnStrela = "Mark arrow targets",
	AnnounceSvaz = "Announce Flame Link targets"
})

L:SetMiscLocalization({
	YellPull = "Guards, attention! We have visitors...",
	SvazIcon = "Flame Link {rt%d} on %s",
	Karat = "Karathress",
	Volni = "Tidalvess",
	Shark = "Sharkkis",
	Karib = "Caribdis"
})

L = DBM:GetModLocalization("Vashj")

L:SetTimerLocalization({
	Strider = "Strider",
	TaintedElemental = "Tainted Elemental",
	Naga = "Elite"
})

L:SetWarningLocalization({
	WarnCore = "%s has the Tainted Core",
	WarnPhase = "Phase %d",
	SpecWarnStaticAngerNear = "Static Charge nearby - move away!"
})

L:SetOptionLocalization({
	WarnCore = "Show warning for target has the Tainted Core",
	WarnPhase = "Show warning for Phase %d",
	Strider = "Show timer for Strider",
	TaintedElemental = "Show timer for Tainted Elemental",
	Naga = "Show timer for Elite",
	Elem = "Mark elementals",
	AnnounceStatic = "Announce Static Charge targets",
	SpecWarnStaticAngerNear = "Show warning for Static Charge nearby - move away!"
})

L:SetMiscLocalization({
	YellPhase2 = "The time is now! Leave none standing!",
	YellPhase3 = "You may want to take cover.",
	TaintedElemental = "Tainted Elemental",
	StaticIcon = "Static Charge {rt%d} on %s"
})

L = DBM:GetModLocalization("Gorelac")

L:SetGeneralLocalization({
	name = "Gore'lac"
})

L = DBM:GetModLocalization("TrashMobs")

L:SetGeneralLocalization({
	name = "Serpentshrine trash"
})
