local L

L = DBM:GetModLocalization("Lucifron")

L:SetGeneralLocalization({
	name = "Lucifron"
})

L = DBM:GetModLocalization("Magmadar")

L:SetGeneralLocalization({
	name = "Magmadar"
})

L = DBM:GetModLocalization("Gehennas")

L:SetGeneralLocalization({
	name = "Gehennas"
})

L = DBM:GetModLocalization("Garr-Classic")

L:SetGeneralLocalization({
	name = "Garr"
})

L = DBM:GetModLocalization("Geddon")

L:SetGeneralLocalization({
	name = "Baron Geddon"
})

L = DBM:GetModLocalization("Shazzrah")

L:SetGeneralLocalization({
	name = "Shazzrah"
})

L = DBM:GetModLocalization("Sulfuron")

L:SetGeneralLocalization({
	name = "Sulfuron Harbinger"
})

L = DBM:GetModLocalization("Golemagg")

L:SetGeneralLocalization({
	name = "Golemagg the Incinerator"
})

L = DBM:GetModLocalization("Majordomo")

L:SetGeneralLocalization({
	name = "Majordomo Executus"
})

L:SetTimerLocalization({
	timerShieldCD		= "Next Shield"
})

L:SetOptionLocalization({
	timerShieldCD		= "Show timer for next Damage/Reflect Shield"
})

L = DBM:GetModLocalization("Ragnaros-Classic")

L:SetGeneralLocalization({
	name = "Ragnaros"
})

L:SetWarningLocalization({
	WarnSubmerge		= "Submerge",
	WarnEmerge			= "Emerge"
})

L:SetTimerLocalization({
	TimerSubmerge		= "Submerge",
	TimerEmerge			= "Emerge",
	timerCombatStart	= "~" .. DBM_CORE_L.GENERIC_TIMER_COMBAT
})

L:SetOptionLocalization({
	WarnSubmerge		= "Show warning for submerge",
	TimerSubmerge		= "Show timer for submerge",
	WarnEmerge			= "Show warning for emerge",
	TimerEmerge			= "Show timer for emerge",
	timerCombatStart	= DBM_CORE_L.OPTION_TIMER_COMBAT
})

L:SetMiscLocalization({
	Submerge	= "COME FORTH, MY SERVANTS! DEFEND YOUR MASTER!",
	Pull		= "Impudent whelps! You've rushed headlong to your own deaths! See now, the master stirs!\r\n"
})

L = DBM:GetModLocalization("MCTrash")

L:SetGeneralLocalization({
	name = "MC: Trash"
})
