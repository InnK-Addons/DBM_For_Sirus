local L
local DBML = DBM_CORE_L

L = DBM:GetModLocalization("Alar")

L:SetGeneralLocalization{
	name = "Al'ar"
}

L:SetTimerLocalization{
	NextPlatform	= "Next Platform"
}

L:SetOptionLocalization{
	NextPlatform	= "Show timer for when Al'ar changes platforms"
}

L = DBM:GetModLocalization("VoidReaver")

L:SetGeneralLocalization{
	name = "Void Reaver"
}

L:SetOptionLocalization{
	YellOnOrb	= "Yell on $spell:34172"
}

L:SetMiscLocalization{
	YellOrb	= "Arcane Orb on ME!"
}

L = DBM:GetModLocalization("Solarian")

L:SetGeneralLocalization{
	name = "High Astromancer Solarian"
}

L:SetWarningLocalization{
	WarnSplit		= "Split",
	WarnSplitSoon	= "Split in 5 seconds",
	WarnAgent		= "Agents spawned",
	WarnPriest		= "Priests and Solarian spawned"

}

L:SetTimerLocalization{
	TimerSplit		= "Next Split",
	TimerAgent		= "Agents incoming",
	TimerPriest		= "Priests & Solarian incoming"
}

L:SetOptionLocalization{
	TimerNextPlat = "Show time until the next platform",
	TwilightCutterCast = "Show an early warning for $spell:308631",
	WarnSplit		= "Show warning for Split",
	WarnSplitSoon	= "Show pre-warning for Split",
	WarnAgent		= "Show warning for Agents spawn",
	WarnPriest		= "Show warning for Priests and Solarian spawn",
	TimerSplit		= "Show timer for Split",
	TimerAgent		= "Show timer for Agents spawn",
	TimerPriest		= "Show timer for Priests and Solarian spawn",
	WrathIcon		= DBML.AUTO_ICONS_OPTION_TARGETS:format(42783),
	WrathWhisper	= "Send whisper to $spell:42783 targets (requires Raid Leader)"
}

L:SetMiscLocalization{
	WrathWhisper	= "Wrath on you!",
	YellSplit1		= "I will crush your delusions of grandeur!",
	YellSplit2		= "You are hopelessly outmatched!",
	YellPhase2		= "I become"
}

L = DBM:GetModLocalization("KaelThas")

L:SetGeneralLocalization{
	name = "Kael'thas Sunstrider"
}

L:SetWarningLocalization{
	WarnGaze		= "Gaze on >%s<",
	WarnMobDead		= "%s down",
	WarnEgg			= "Pheonix Egg spawned",
	SpecWarnGaze	= "Gaze on YOU - Run away!",
	SpecWarnEgg		= "Pheonix Egg spawned - Change Target!"
}

L:SetTimerLocalization{
	TimerPhase		= "Next Phase",
	TimerPhase1mob	= "%s",
	TimerNextGaze	= "New Gaze target",
	TimerRebirth	= "Phoenix Rebirth"
}

L:SetOptionLocalization{
	WarnGaze		= "Show warning for Thaladred's Gaze target",
	WarnMobDead		= "Show warning for Phase 2 mob down",
	WarnEgg			= "Show warning when Phoenix Egg spawn",
	SpecWarnGaze	= "Show special warning when Gaze on you",
	SpecWarnEgg		= "Show special warning when Phoenix Egg spawn",
	TimerPhase		= "Show time for next phase",
	TimerPhase1mob	= "Show time for Phase 1 mob active",
	TimerNextGaze	= "Show timer for Thaladred's Gaze target changes",
	TimerRebirth	= "Show timer for Phoenix Egg rebirth remaining",
	RangeFrame		= "Show range frame (10 yards)",
	GazeWhisper		= "Send whisper to Thaladred's Gaze target (requires Raid Leader)",
	MCIcon			= DBML.AUTO_ICONS_OPTION_TARGETS:format(36797),
	GazeIcon		= "Set icon on Thaladred's Gaze target"
}

L:SetMiscLocalization{
	YellPull1	= "Energy. Power. My people are addicted to it... a dependence made manifest after the Sunwell was destroyed. Welcome... to the future. A pity you are too late to stop it. No one can stop me now! Selama ashal'anore!",
	YellPull2	= "Energy. Power. My people are addicted to it... a dependence made manifest after the Sunwell was destroyed. Welcome to the future. A pity you are too late to stop it. No one can stop me now! Selama ashal'anore!",
	YellPhase2	= "As you see, I have many weapons in my arsenal....",
	YellPhase3	= "Perhaps I underestimated you. It would be unfair to make you fight all four advisors at once, but... fair treatment was never shown to my people. I'm just returning the favor.",
	YellPhase4	= "Alas, sometimes one must take matters into one's own hands. Balamore shanal!",
	YellPhase5	= "I have not come this far to be stopped! The future I have planned will not be jeopardized! Now you will taste true power!!",
	YellSang	= "You have persevered against some of my best advisors... but none can withstand the might of the Blood Hammer. Behold, Lord Sanguinar!",
	YellCaper	= "Capernian will see to it that your stay here is a short one.",
	YellTelo	= "Well done, you have proven worthy to test your skills against my master engineer, Telonicus.",
	EmoteGaze	= "sets eyes on ([^%s]+)!",
	GazeWhisper	= "Gaze on YOU!",
	Thaladred	= "Thaladred the Darkener",
	Sanguinar	= "Lord Sanguinar",
	Capernian	= "Grand Astromancer Capernian",
	Telonicus	= "Master Engineer Telonicus",
	Bow			= "Netherstrand Longbow",
	Axe			= "Devastation",
	Mace		= "Cosmic Infuser",
	Dagger		= "Infinity Blades",
	Sword		= "Warp Slicer",
	Shield		= "Phaseshift Bulwark",
	Staff		= "Staff of Disintegration",
	Egg			= "Phoenix Egg"
}

L = DBM:GetModLocalization("Alar")

L:SetTimerLocalization({
	TimerNextPlat = "Next platform"
})

L:SetWarningLocalization({
	WarnPlatSoon = "New platform soon",
	WarnPhase2Soon = "Phase 2 soon",
	WarnPhase2 = "Phase 2 - run!",
	WarnFireSign = "Mark of Fire"
})

L:SetOptionLocalization({
	TimerNextPlat = "Show timer for Next platform",
	WarnPlatSoon = "Show warning for New platform soon",
	YellOnFeather = "Yell when targeted by a feather",
	FeatherIcon = "Mark feather targets",
	FeatherArrow = "Show the arrow for feathers",
	WarnPhase2Soon = "Show warning for Phase 2 soon",
	WarnPhase2 = "Show warning for Phase 2 - run!",
	WarnFireSign = "Show warning for Mark of Fire"
})

L = DBM:GetModLocalization("Solarian")

L:SetTimerLocalization({
	TimerAdds = "Agents",
	TimerPriests = "Priests"
})

L:SetOptionLocalization({
	TimerAdds = "Show timer for Agents",
	TimerPriests = "Show timer for Priests",
	Zrec = "Show priests",
	SetPriestIcon = "Mark priests"
})

L:SetMiscLocalization({
	YellPull = "Tal anu'men no Sin'dorei!",
	YellAdds = "You are hopelessly outmatched!",
	YellPriests = "I will crush your delusions of grandeur!",
	PriestH = "Solarian Priest",
	PriestN = "Solarium Priest",
	Provid = "Solarian Seer"
})

L = DBM:GetModLocalization("VoidReaver")

L:SetWarningLocalization({
	Phase1 = "Reduced damage phase",
	Phase2 = "Increased damage phase"
})

L:SetOptionLocalization({
	Phase1 = "Show warning for Reduced damage phase",
	Phase2 = "Show warning for Increased damage phase",
	SetIconOnSignTargets = "Mark Arcane Sign targets",
	AnnounceSign = "Announce Arcane Sign targets"
})

L:SetMiscLocalization({
	YellPull = "Alert! You are marked for extermination!",
	SignIcon = "Arcane Sign {rt%d} on %s"
})

L = DBM:GetModLocalization("KaelThas")

L:SetTimerLocalization({
	TimerNextAdd = "%s",
	TimerPhase3 = "Phase 3",
	TimerPhase4 = "Phase 4",
	TimerTalaTarget = "Gaze on %s",
	Keltac = "Kael'thas"
})

L:SetWarningLocalization({
	WarnNextAdd = "%s soon",
	WarnPhase = "%s",
	WarnTalaTarget = "Thaladred is watching %s",
	SpecWarnTalaTarget = "Thaladred is watching you - run!"
})

L:SetOptionLocalization({
	WarnNextAdd = "Show warning for target soon",
	TimerNextAdd = "Show timer for next add",
	WarnPhase = "Show warning for target",
	TimerPhase3 = "Show timer for Phase 3",
	TimerPhase4 = "Show timer for Phase 4",
	WarnTalaTarget = "Show warning for Thaladred is watching target",
	SpecWarnTalaTarget = "Show warning for Thaladred is watching you - run!",
	TimerTalaTarget = "Show timer for Gaze on next add",
	SetIconOnMC = "Mark mind-controlled players",
	SayBoom = "Announce explosions in say",
	BoomIcon = "Mark explosion targets",
	SayBomb = "Announce bombs in say",
	SetIconOnBombTargets = "Mark bomb targets",
	Avenger = "Show Avenger's Shield",
	YellOnAvenger = "Yell when targeted by Avenger's Shield",
	AvengerLatencyCheck = "Check latency for Avenger's Shield",
	Keltac = "Show timer for Kael'thas"
})

L:SetMiscLocalization({
	YellTelon = "Well done. You have proven worthy to test your skills against my master engineer, Telonicus.",
	NamesAdds = {Thaladred = "Thaladred", ["Lord Sanguinar"] = "Lord Sanguinar", Capernian = "Capernian", Telonicus = "Telonicus"},
	WarnPhase1 = "Phase 1 - Thaladred",
	WarnPhase2 = "Phase 2 - Weapons",
	WarnPhase3 = "Phase 3 - Advisors",
	WarnPhase4 = "Phase 4 - Kael'thas",
	WarnPhase5 = "Phase 5",
	TalaTarget = "sets eyes on (%S+)",
	Kel = "Kael'thas Sunstrider",
	Vzriv = "Explosion {rt%d} on %s",
	YellAvenger = "{rt8} Avenger's Shield on me! {rt8}"
})

L = DBM:GetModLocalization("Trash")

L:SetGeneralLocalization({
	name = "Tempest Keep trash"
})

L = DBM:GetModLocalization("KaelThas")
L:SetWarningLocalization({
	StopCastingNear = "Avenger's Shield nearby - stop casting!"
})
L:SetOptionLocalization({
	StopCastingNear = "Avenger's Shield nearby - stop casting!"
})

L = DBM:GetModLocalization("KaelThas")
L:SetMiscLocalization({
	YellBomb = "{rt8} Living Bomb of Terror on me! {rt8}"
})
