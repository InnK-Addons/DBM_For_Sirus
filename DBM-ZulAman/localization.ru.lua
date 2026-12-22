if GetLocale() ~= "ruRU" then return end
local L
local DBML = DBM_CORE_L

L = DBM:GetModLocalization("Nalorakk")

L:SetGeneralLocalization({
	name = "Налоракк"
})

L:SetWarningLocalization({
	WarnBear      = "Форма медведя",
	WarnBearSoon  = "Форма медведя через 5 секунд",
	WarnTroll     = "Форма тролля",
	WarnTrollSoon = "Форма тролля через 5 секунд",
})

L:SetTimerLocalization({
	TimerBear  = "Форма медведя",
	TimerTroll = "Форма тролля",
})

L:SetOptionLocalization({
	WarnBear      = "Предупреждение при форме медведя",
	WarnBearSoon  = "Предупреждать заранее о следующей форме медведя",
	WarnTroll     = "Предупреждение при форме тролля",
	WarnTrollSoon = "Предупреждать заранее о следующей форме тролля",
	TimerBear     = "Отсчет времени до следующей формы медведя",
	TimerTroll    = "Отсчет времени до следующей формы тролля"

})

L:SetMiscLocalization({
	YellBear    = "Хотели разбудить во мне зверя? Вам это удалось.",
	YellTroll   = "C дороги!",
	YellPullNal = "Очень скоро вы умрете!"
})

L = DBM:GetModLocalization("Akilzon")

L:SetGeneralLocalization({
	name = "Акил'зон"
})

L:SetWarningLocalization {
	WarnWind = "%s УЛЕТЕЛ!"
}

L:SetOptionLocalization {
	SetIconOnElectricStorm = "Отмечать на ком Электрическая буря",
	SayOnElectricStorm = "Говорить в чат на ком Электрическая буря",
	WarnWind = DBML.AUTO_ANNOUNCE_OPTIONS.spell:format(43621)
}

L:SetMiscLocalization {
	SayStorm = "Электрическая буря на мне!",
	YellPullAKil = "Я – охотник! Вы – добыча!"
}

L = DBM:GetModLocalization("Janalai")

L:SetGeneralLocalization({
	name = "Джан'алай"
})
L:SetTimerLocalization {
	Hatchers = "Смотрители кладки",
	Bombs = "Бомбы",
	Explosion = "Взрыв!"
}

L:SetOptionLocalization {
	Hatchers = "Отсчет времени до прихода смотрителей",
	Bombs = "Отсчет времени до начала установки бомб",
	Explosion = "Отсчет времени до взрыва"
}
L:SetMiscLocalization({
	YellBombs   = "Щас я вас сожгу!",
	YellHatcher = "Эй, хранители! Займитесь яйцами!",
	YellHatchAll = "Я покажу вам... что такое численное превосходство!",
	YellPullJan = "Духи ветра станут вашей погибелью!"
})

L = DBM:GetModLocalization("Halazzi")

L:SetGeneralLocalization({
	name = "Халаззи"
})

L:SetWarningLocalization({
	WarnSpirit = "Призывает дух",
	WarnNormal = "Дух исчезает"
})

L:SetOptionLocalization({
	WarnSpirit = "Показывать предупреждение для призрачной фазы",
	WarnNormal = "Показывать предупреждение для обычной фазы"
})

L:SetMiscLocalization({
	YellSpirit = "Сейчас я тебя располосую!",
	YellNormal = "Дух мой, вернись ко мне!"
})

L = DBM:GetModLocalization("Malacrass")

L:SetGeneralLocalization({
	name = "Малакрасс"
})

L:SetTimerLocalization {
	TimerSpecial = "Спец. способность %s"
}

L:SetWarningLocalization {
	WarnSiphon = "Малакрасс крадёт способности у %s",
	SpecWarnMelee = "%s отойдите!",
	SpecWarnMove = "%s отойдите!"
}

L:SetOptionLocalization {
	TimerSpecial = "Отсчитывать время до применения украденной способности",
	SpecWarnMelee = "Предупреждать об опасных способностях в ближнем бою",
	SpecWarnMove = "Предупреждать, если нужно выйти из опасной зоны",
	WarnSiphon = DBML.AUTO_ANNOUNCE_OPTIONS.spell:format(43501, GetSpellInfo(43501))

}

L:SetMiscLocalization({
	YellPullMal = "Тьма поглотит вас!"
})

L = DBM:GetModLocalization("ZulJin")

L:SetGeneralLocalization({
	name = "Зул'джин"
})

L:SetMiscLocalization({
	Bear          = "медведя",
	Hawk          = "орла",
	Lynx          = "рыси",
	Dragon        = "дракондора",
	YellBearZul   = "Сейчас-сейчас. Выучил вот пару новых фокусов... вместе с братишкой-медведем.",
	YellLynx      = "Знакомьтесь, мои новые братишки: клык и коготь!",
	FrostPresence = "Власть льда",
	DriudBearForm = "Облик лютого медведя",
	YellPhase2    = "Несколько новых трюков от брата медведя!",
	YellPhase3    = "Вам никуда не спрятаться от орла!",
	YellPhase4    = "Познакомьтесь с моими новыми братьями: клык и коготь!",
	YellPhase5    = "Не нужно смотреть в небо, чтобы увидеть дракондора!",
	YellPullZul   =
	"У нас вечно хотят что-то отнять. Теперь мы вернем себе все. Любой, кто встанет у нас на пути, захлебнется в собственной крови! Империя Амани возрождается...ради мщения. И начнем мы...с вас!"
})
L:SetWarningLocalization {
	WarnThrow = "Кровотечение на >%s<!",
	WarnJump = "Кровотечение на >%s<!",
	WarnNextPhaseSoon = "Скоро облик %s",
	WarnFlamePillar = "Столб огня на >%s<!"
}

L:SetOptionLocalization {
	WarnThrow = "Анонсировать цели кровотечения на фазе тролля",
	WarnJump = "Анонсировать цели кровотечения на фазе рыси",
	WarnNextPhaseSoon = "Предупреждать о скорой смене облика",
	WarnFlamePillar = "Объявлять цель Столба огня"
}
