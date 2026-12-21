if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Maulgar")

L:SetGeneralLocalization{
	name = "Король Молгар"
}

L:SetTimerLocalization{
	TimerWhirl = "Вихрь!",
	timerActive = "%s активен"
}

L:SetWarningLocalization{
	WarnMight = "%s активен",
	Move = "%s отойдите!",
	KickNow = "Прерывание %s"
}

L:SetOptionLocalization{
	WarnMight = "Объявлять активацию минибоссов",
	Move = "Объявлять опасные способности для милизоны",
	AnnounceToChat = "Анонсировать об активации в чат",
	KickNow = "Объявлять прерывание заклинания",
	TimerWhirl = "Отсчитывать время до окончания вихря"
}

L = DBM:GetModLocalization("Gruul")

L:SetGeneralLocalization{
	name = "Груул Драконобой"
}

L:SetTimerLocalization{
	Strike = "Удар «Зова камня»",
	TimerFurnaceActive = "Печь активна",
	TimerFurnaceInactive = "Печь не активна",
	TimerBurnedFlesh = "Обожженная плоть (х2 урон)"

}

L:SetOptionLocalization{
	Strike = "Отсчёт до удара «Зова камня»",
	TimerFurnaceActive = "Отсчет времени пока печь активна",
	TimerFurnaceInactive = "Отсчет времени пока печь не активна",
	TimerBurnedFlesh = "Отсчет времени пока длится х2 урон по боссу",
	Blow = "Отсчет до Ошеломляющего удара",
	Hate = "Отсчет до Удара ненависти"
}
