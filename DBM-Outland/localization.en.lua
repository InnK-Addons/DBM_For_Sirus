local L

L = DBM:GetModLocalization("Kazzak")

L:SetGeneralLocalization({
	name = "Doom Lord Kazzak"
})

L:SetMiscLocalization({
	DBM_KAZZAK_EMOTE_ENRAGE		= "%s becomes enraged!"
})

L = DBM:GetModLocalization("Doomwalker")

L:SetGeneralLocalization({
	name = "Doomwalker"
})

L:SetMiscLocalization({
	DBM_DOOMW_EMOTE_ENRAGE	= "%s becomes enraged!"
})

L = DBM:GetModLocalization("Quest")

L:SetGeneralLocalization({
	name = "Quest",
})

L:SetOptionLocalization({
	Timers = "Show timers for some escort quests"
})
