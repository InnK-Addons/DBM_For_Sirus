if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Magtheridon")

L:SetGeneralLocalization{
	name 					= "Магтеридон"
}

L:SetTimerLocalization{
	TimerGates = "Демонические врата",
	Pull 					= "Активация босса"
}

L:SetWarningLocalization({
	WarnGatesSoon = "Скоро демонические врата"
})

L:SetOptionLocalization{
	TimerGates = "Отсчёт до открытия демонических врат",
	WarnGatesSoon = "Предупреждать за 5 секунд до открытия демонических врат",
	Pull 					= "Отсчет времени до активации босса"
}

L:SetMiscLocalization{
	YellPullAcolytes 		= "начинает ослабевать!",
	YellPullShort 			= "удалось почти освободиться от пут!",
	YellPhase2 				= "Меня так просто не возьмешь! Пусть стены темницы содрогнутся... и падут!",
	YellHand				= "Печать Магтеридона на мне!",
	YellHandfail			= "Я взорвал Печать Магтеридона!",
	YellPhase1				= "Я... свободен!",
	Heroic					= "Героический режим",
	Normal					= "Обычный режим",
	Quake					= "Сотрясение",
	General					= "Общее"
}

L:SetOptionLocalization({AnnounceSeal = "Сообщать в рейд о взрыве вашей печати"})
