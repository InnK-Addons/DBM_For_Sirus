local L

L = DBM:GetModLocalization("Magtheridon")

L:SetGeneralLocalization({
	name = "Magtheridon"
})

L:SetTimerLocalization({
	TimerGates = "Demonic gates",
	Pull = "Boss activation"
})

L:SetWarningLocalization({
	WarnGatesSoon = "Demonic gates soon"
})

L:SetOptionLocalization({
	TimerGates = "Show time until demonic gates open",
	WarnGatesSoon = "Warn 5 seconds before demonic gates open",
	Pull = "Show timer for Boss activation"
})

L:SetMiscLocalization({
	YellPullAcolytes = "begins to weaken",
	YellPullShort = "is nearly free of his bonds",
	YellPhase2 = "I will not be taken so easily! Let the walls of this prison tremble... and fall!",
	YellHandfail = "My Seal of Magtheridon exploded!",
	YellPhase1 = "I... am... free!",
	Heroic = "Heroic",
	Normal = "Normal",
	Quake = "Quake"
})

L:SetOptionLocalization({AnnounceSeal = "Report your seal explosion to the raid"})
