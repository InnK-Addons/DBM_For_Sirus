if GetLocale() ~= "ruRU" then return end

local _, BT = ...

BT.Healing = "DBM: %s исцелило на %s (%.1f%% от макс. здоровья)"
BT.HealingTotal = "DBM: %s исцелило за бой на %s (%.1f%% от макс. здоровья)"

local healOptions = {
	RaidReportHeal = "Сообщать в рейд о лечении после каждого применения",
	RaidReportHealEnd = "Сообщать в рейд о суммарном лечении в конце боя"
}

local L = DBM:GetModLocalization("Najentus")
L:SetGeneralLocalization({ name = "Верховный полководец Надж'ентус" })
L:SetMiscLocalization({ Strike = "%d из %d" })

L = DBM:GetModLocalization("Supremus")
L:SetGeneralLocalization({ name = "Супремус" })

L = DBM:GetModLocalization("Akama")
L:SetGeneralLocalization({ name = "Тень Акамы" })
L:SetWarningLocalization({
	AttackShade = "Атакуйте Тень Акамы",
	AttackSorcerer = "Атакуйте Пеплоуста-чаротворца",
	MissedHeal = "Лечение Тени не прервано!"
})
L:SetTimerLocalization({
	Defenders = "Защитники (%d)",
	Adds = "Подкрепление (%d)",
	Stage = "Фаза %d"
})
L:SetOptionLocalization({
	AttackShade = "Предупреждать, когда можно атаковать Тень Акамы",
	AttackSorcerer = "Предупреждать, когда можно атаковать чаротворца",
	MissedHeal = "Предупреждать о лечении Тени от $spell:322750",
	RaidSay = "Сообщать в рейд о пропущенном прерывании $spell:322750"
})
L:SetMiscLocalization({
	SummonPepel = "Один из Пеплоустов-чаротворцев выходит из транса и вступает в бой!",
	Sorcerer = "Пеплоуст-чаротворец",
	Spiritbinder = "Пеплоуст-душелов",
	Elementalist = "Пеплоуст-грозоборец",
	Rogue = "Пеплоуст-разбойник",
	Defender = "Пеплоуст-защитник",
	YellKill = "Сломленные из племени Пеплоустов, ваш предводитель говорит!",
	HealMessage = "DBM: Тень Акамы получила исцеление!"
})

L = DBM:GetModLocalization("TeronGorefiend")
L:SetGeneralLocalization({ name = "Терон Кровожад" })
L:SetTimerLocalization({ NextStage = "Следующая фаза: %s" })
L:SetWarningLocalization({ StageSoon = "Скоро: %s" })
L:SetOptionLocalization({
	StageSoon = "Предупреждать о смене фазы",
	RaidTimer = "Показывать дополнительные таймеры начала боя и фаз"
})
L:SetMiscLocalization({
	CamStart = "Я был первым. Колесо моей жизни сделало уже не один оборот.",
	Pull = "Начало боя",
	StageChange = "Смена фазы"
})

L = DBM:GetModLocalization("Bloodboil")
L:SetGeneralLocalization({ name = "Гуртогг Кипящая Кровь" })
L:SetOptionLocalization({ RemoveHealthBuffs = "Снимать усиления здоровья в начале боя" })

L = DBM:GetModLocalization("EssenceOfSouls")
L:SetGeneralLocalization({ name = "Воплощение Душ" })
L:SetWarningLocalization({ StageSoon = "Скоро: %s" })
L:SetTimerLocalization({
	NextEssence = "Следующая фаза: %s",
	StageDuration = "Смена фазы"
})
L:SetOptionLocalization({
	StageSoon = "Предупреждать о следующем воплощении",
	NextEssence = "Показывать время до появления следующего воплощения",
	StageDuration = "Показывать длительность фазы"
})
L:SetMiscLocalization({
	Anger = "Воплощение Гнева",
	Desire = "Воплощение Желания",
	Suffering = "Воплощение Страдания"
})

L = DBM:GetModLocalization("Shahraz")
L:SetGeneralLocalization({ name = "Матушка Шахраз" })
L:SetTimerLocalization({ Stage = "Фаза %d" })
L:SetOptionLocalization({ RemoveHealthBuffs = "Снимать защиту от темной магии в начале боя" })
L:SetMiscLocalization({ PhaseM = "Не нужно стесняться" })

L = DBM:GetModLocalization("Council")
L:SetGeneralLocalization({ name = "Совет Иллидари" })
L:SetWarningLocalization({ Immune = "Маланда невосприимчива к %s на 15 сек." })
L:SetOptionLocalization(healOptions)
L:SetOptionLocalization({ Immune = "Предупреждать о невосприимчивости Маланды к атакам или заклинаниям" })
L:SetMiscLocalization({
	Gathios = "Гатиос Изувер",
	Malande = "Леди Маланда",
	Zerevor = "Верховный пустомант Зеревор",
	Veras = "Верас Глубокий Мрак",
	Melee = "атакам ближнего боя",
	Spell = "заклинаниям"
})

L = DBM:GetModLocalization("Illidan")
L:SetGeneralLocalization({ name = "Иллидан Ярость Бури" })
L:SetWarningLocalization({
	WarnHuman = "Обычный облик",
	WarnDemon = "Облик демона"
})
L:SetTimerLocalization({
	TimerNextHuman = "Обычный облик",
	TimerNextDemon = "Облик демона",
	TimerChangeForm = "Смена облика"
})
L:SetOptionLocalization(healOptions)
L:SetOptionLocalization({
	WarnHuman = "Объявлять переход в обычный облик",
	WarnDemon = "Объявлять переход в облик демона",
	TimerNextHuman = "Показывать время до обычного облика",
	TimerNextDemon = "Показывать время до облика демона",
	TimerChangeForm = "Показывать длительность смены облика"
})
L:SetMiscLocalization({
	Pull = "Акама. Я не удивлен твоей двуличностью.",
	Pullf = "Твое правление окончено, Иллидан.",
	Flight = "Вы не достойны даже коснуться меня!",
	Flames = "Узрите ПЛАМЯ Аззинота!",
	Eyebeam = "Посмотри в глаза Предателя!",
	Demon = "Узрите силу... истинного демона!",
	End = "Вы не готовы!",
	Phase4 = "Это все, смертные? Это и есть вся ваша ярость?"
})
