local L

L = DBM:GetModLocalization("Archavon")

L:SetGeneralLocalization({
	name = "Archavon the Stone Watcher"
})

L:SetWarningLocalization({
	WarningGrab	= "Archavon grabbed >%s<"
})

L:SetTimerLocalization({
	ArchavonEnrage	= "Archavon berserk"
})

L:SetOptionLocalization({
	WarningGrab		= "Announce grab targets"
})

L:SetMiscLocalization({
	TankSwitch		= "%%s lunges for (%S+)!",
})

L = DBM:GetModLocalization("Emalon")

L:SetGeneralLocalization({
	name = "Emalon the Storm Watcher"
})

L:SetTimerLocalization({
	timerMobOvercharge	= "Overcharge explosion",
	EmalonEnrage		= "Emalon berserk"
})

L:SetOptionLocalization({
	timerMobOvercharge	= "Show timer for Overcharged mob (stacking debuff)"
})

L = DBM:GetModLocalization("Koralon")

L:SetGeneralLocalization({
	name = "Koralon the Flame Watcher"
})

L:SetTimerLocalization({
	KoralonEnrage	= "Koralon berserk"
})

L = DBM:GetModLocalization("Toravon")

L:SetGeneralLocalization({
	name = "Toravon the Ice Watcher"
})

L:SetTimerLocalization({
	ToravonEnrage	= "Toravon berserk"
})
