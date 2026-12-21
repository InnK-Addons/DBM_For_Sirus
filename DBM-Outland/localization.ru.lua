if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Kazzak")

L:SetGeneralLocalization({
	name = "Владыка судеб Каззак"
})

L:SetMiscLocalization({
	DBM_KAZZAK_EMOTE_ENRAGE		= "%s впадает в бешенство!"
})

L = DBM:GetModLocalization("Doomwalker")

L:SetGeneralLocalization({
	name = "Судьболом"
})

L:SetMiscLocalization({
	DBM_DOOMW_EMOTE_ENRAGE	= "%s впадает в бешенство!"
})

L = DBM:GetModLocalization("Quest")

L:SetGeneralLocalization({
	name = "Квест",
})

L:SetOptionLocalization({
	Timers = "Показывать таймеры для некоторых квестов сопровождений"
})
