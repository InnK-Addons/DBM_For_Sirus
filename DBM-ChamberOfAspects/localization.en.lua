local L
local DBML = DBM_CORE_L

L = DBM:GetModLocalization("Shadron")

L:SetGeneralLocalization({
	name = "Shadron"
})

L = DBM:GetModLocalization("Tenebron")

L:SetGeneralLocalization({
	name = "Tenebron"
})

L = DBM:GetModLocalization("Vesperon")

L:SetGeneralLocalization({
	name = "Vesperon"
})

L = DBM:GetModLocalization("Sartharion")

L:SetGeneralLocalization({
	name = "Sartharion"
})

L:SetWarningLocalization({
	WarningTenebron			= "Tenebron incoming",
	WarningShadron			= "Shadron incoming",
	WarningVesperon			= "Vesperon incoming",
	WarningFireWall			= "Fire Wall",
	WarningWhelpsSoon		= "Tenebron Whelps Soon",
	WarningPortalSoon		= "Shadron Portal Soon",
	WarningReflectSoon		= "Vesperon Reflect Soon",
	WarningVesperonPortal	= "Vesperon's portal",
	WarningTenebronPortal	= "Tenebron's portal",
	WarningShadronPortal	= "Shadron's portal"
})

L:SetTimerLocalization({
	TimerTenebron			= "Tenebron arrives",
	TimerShadron			= "Shadron arrives",
	TimerVesperon			= "Vesperon arrives",
	TimerTenebronWhelps		= "Tenebron Whelps",
	TimerShadronPortal		= "Shadron Portal",
	TimerVesperonPortal		= "Vesperon Portal",
	TimerVesperonPortal2	= "Vesperon Portal 2"
})

L:SetOptionLocalization({
	AnnounceFails			= "Post player fails for Fire Wall and Shadow Fissure to raid chat<br/>(requires announce to be enabled and leader/promoted status)",
	TimerTenebron			= "Show timer for Tenebron's arrival",
	TimerShadron			= "Show timer for Shadron's arrival",
	TimerVesperon			= "Show timer for Vesperon's arrival",
	TimerTenebronWhelps		= "Show timer for Tenebron Whelps",
	TimerShadronPortal		= "Show timer for Shadron Portal",
	TimerVesperonPortal		= "Show timer for Vesperon Portal",
	TimerVesperonPortal2	= "Show timer for Vesperon Portal 2",
	WarningFireWall			= "Show special warning for Fire Wall",
	WarningTenebron			= "Announce Tenebron incoming",
	WarningShadron			= "Announce Shadron incoming",
	WarningVesperon			= "Announce Vesperon incoming",
	WarningWhelpsSoon		= "Announce Tenebron Whelps soon",
	WarningPortalSoon		= "Announce Shadron Portal soon",
	WarningReflectSoon		= "Announce Vesperon Reflect soon",
	WarningTenebronPortal	= "Show special warning for Tenebron's portal",
	WarningShadronPortal	= "Show special warning for Shadron's portal",
	WarningVesperonPortal	= "Show special warning for Vesperon's portal"
})

L:SetMiscLocalization({
	Wall			= "The lava surrounding %s churns!",
	Portal			= "%s begins to open a Twilight Portal!",
	NameTenebron	= "Tenebron",
	NameShadron		= "Shadron",
	NameVesperon	= "Vesperon",
	FireWallOn		= "Fire Wall: %s",
	VoidZoneOn		= "Shadow Fissure: %s",
	VoidZones		= "Shadow Fissure fails (this try): %s",
	FireWalls		= "Fire Wall fails (this try): %s"
})

L = DBM:GetModLocalization("Baltharus")

L:SetGeneralLocalization({
	name = "Baltharus the Warborn"
})

L:SetWarningLocalization({
	WarningSplitSoon	= "Split soon"
})

L:SetOptionLocalization({
	WarningSplitSoon	= "Show pre-warning for Split"
})

L = DBM:GetModLocalization("Saviana")

L:SetGeneralLocalization({
	name = "Saviana Ragefire"
})

L = DBM:GetModLocalization("Zarithrian")

L:SetGeneralLocalization({
	name = "General Zarithrian"
})

L:SetWarningLocalization({
	WarnAdds	= "New adds",
	warnCleaveArmor	= "%s on >%s< (%s)"
})

L:SetTimerLocalization({
	TimerAdds	= "New adds",
	AddsArrive	= "Adds arrive in"
})

L:SetOptionLocalization({
	WarnAdds		= "Announce new adds",
	TimerAdds		= "Show timer for new adds",
	AddsArrive		= "Show timer for adds arrival",
	CancelBuff		= "Remove $spell:10278 and $spell:642 if used to remove $spell:74367",
	warnCleaveArmor	= DBM_CORE_L.AUTO_ANNOUNCE_OPTIONS.spell:format(74367)
})

L:SetMiscLocalization({
	SummonMinions	= "Turn them to ash, minions!"
})

L = DBM:GetModLocalization("Halion")

L:SetGeneralLocalization({
	name = "Halion the Twilight Destroyer"
})

L:SetWarningLocalization({
	TwilightCutterCast	= "Casting Twilight Cutter: 5 sec"
})

L:SetOptionLocalization({
	WhisperOnConsumption = "Whisper players affected by Fiery Combustion or Soul Consumption",
	TwilightCutterCast		= "Show warning when $spell:74769 is being cast",
	AnnounceAlternatePhase	= "Show warnings/timers for phase you aren't in as well",
	SetIconOnConsumption	= "Set icons on $spell:74562 or $spell:74792 targets"
})

L:SetMiscLocalization({
	NormalHalion = "Physical Halion",
	TwilightHalion = "Twilight Halion",
	WhisperConsumption = "Soul Consumption on you! Run to the wall!",
	WhisperCombustion = "Fiery Combustion on you! Run to the wall!",
	Halion					= "Halion",
	PhysicalRealm			= "Physical Realm",
	MeteorCast				= "The heavens burn!",
	Phase2					= "You will find only suffering within the realm of twilight! Enter if you dare!",
	Phase3					= "I am the light and the darkness! Cower, mortals, before the herald of Deathwing!",
	twilightcutter			= "Beware the shadow!",
	Kill					= "Relish this victory, mortals, for it will be your last. This world will burn with the master's return!"
})

L = DBM:GetModLocalization("Imporus")

L:SetGeneralLocalization{
	name = "Imporus"
}

L:SetMiscLocalization{
	YellCrash			= "Temporal Bolt is targeting me!",
}

L:SetWarningLocalization{
	BurningTimeSoon				="Burning Time soon",
	RezonansSoon				="Resonance soon"
}

L:SetOptionLocalization{
	SetIconOnTemporalBeat			= "Set raid icons on $spell:316519 targets",
	YellOnTemporalCrash				= "Yell when targeted by $spell:316519",
	RezonansSoon 					= "Warn before $spell:316523",
	BossHealthFrame					= "Show boss health",
	RangeFrame						= "Show the range frame (10 yards)",
	BurningTimeSoon 				= "Warn before $spell:316526"
}

L = DBM:GetModLocalization("Elonus")

L:SetGeneralLocalization{
	name = "Elonus"
}

L:SetWarningLocalization{
	WarningReplicaSpawned = "An image of Elonus has appeared!",
	WarningReplicaSpawnedSoon = "Image of Elonus soon"
}

L:SetOptionLocalization{
	AnnounceReverCasc			= "Announce $spell:312208 targets in raid chat",
	AnnounceTempCasc			= "Announce $spell:312206 targets in raid chat",
	AnnounceErap				= "Announce $spell:312204 targets in raid chat",
	WarningReplicaSpawned		= "Warn when an image of Elonus appears",
	RangeFrame					= "Show the range frame (6 yards)",
	TempCascIcon 				= DBML.AUTO_ICONS_OPTION_TARGETS:format(312206),
	BossHealthFrame				= "Show boss health"
}

L:SetMiscLocalization{
	RevCasc				= "Reverse Cascade {rt%d} on %s",
	Erapc				= "Power Word: Erase {rt%d} on %s",
	CollapsingStar			= "Image of Elonus",
	IncinerateTarget		= "Shield",
	TempCasc			= "Temporal Cascade {rt%d} on %s"
}

L = DBM:GetModLocalization("Murozond")

L:SetGeneralLocalization{
	name           = "Murozond"
}

L:SetWarningLocalization({
	EndofTimeSoonEnd = "End Time fades in 5 seconds",
	PrePhase = "Stage change soon",
	Cernsfera = "Catch the black orb",
	BelayaSfera = "Catch the white orb",
	Perebejkai = "Move to the opposite side"
})

L:SetOptionLocalization({
	AnnounceOrb = "Warn which orb to catch",
	EndofTimeSoonEnd = "Warn when $spell:313122 is about to end",
	Cernsfera = "Warn to catch the black orb",
	BelayaSfera = "Warn to catch the white orb",
	Perebejkai = "Warn to move to the opposite side",
	BossHealthFrame		= "Show boss health",
	AnnounceFails		= "Announce $spell:317255 targets in raid chat (raid leader or assistant)",
	GibVr				= "Show the cast timer for $spell:317258 (healers)",
	AnnounceFear		= "Say a warning before fear (melee)"
})

L:SetMiscLocalization({
	Ref1 = "Watch your spells",
	Ref2 = "What does not kill me",
	Ref3 = "Can you react in time",
	FearSoon = "Fear soon!",
	FearOn	= "Fear on %s",
	Fear		= "Feared this fight: %s"
})
