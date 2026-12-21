local L

L = DBM:GetModLocalization("Norigorn")

L:SetGeneralLocalization({
	name = "Norigorn"
})

L = DBM:GetModLocalization("Zort")

L:SetGeneralLocalization({
	name = "Zort"
})

L:SetWarningLocalization({
	KnopSv = "Break the chain now!"
})

L:SetMiscLocalization({
	Flame = "Nightmare Flame {rt%d} on %s",
	Razr = "Breaking the chain",
	Sveaz = "Nightmare Chain {rt%d} on %s",
	Zort = "Zort"
})

L:SetOptionLocalization({
	SetIconOnSveazTarget = "Mark chain targets",
	SetIconOnFlameTarget = "Mark flame targets",
	AnnounceFlame = "Announce flame targets",
	RangeFrame = "Show range frame",
	AnnounceKnopk = "Announce when to break the chain",
	AnnounceOFF = "Announce chain removal",
	AnnounceSveaz = "Announce chain targets",
	Testicepi = "Show chain warnings"
})

L = DBM:GetModLocalization("Zort")
L:SetWarningLocalization({
	Cowardice = "Seal of Cowardice - attack the boss and spread 6 yards!"
})
L:SetOptionLocalization({
	Cowardice = "Seal of Cowardice - attack the boss and spread 6 yards!"
})
