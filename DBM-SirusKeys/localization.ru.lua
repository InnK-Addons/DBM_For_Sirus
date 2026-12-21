if GetLocale() ~= "ruRU" then return end

local L = DBM:GetModLocalization("KeyBjarngrin")
L:SetGeneralLocalization({ name = "Генерал Бьярнгрим" })
L:SetTimerLocalization({ TimerStance = "Смена стойки" })
L:SetOptionLocalization({ TimerStance = "Отсчёт до смены стойки генерала" })

L = DBM:GetModLocalization("KeyIonar")
L:SetGeneralLocalization({ name = "Ионар" })

L = DBM:GetModLocalization("KeyVolkhan")
L:SetGeneralLocalization({ name = "Волхан" })
L:SetWarningLocalization({
	WarnGolems = "Волхан куёт големов",
	WarnShatter = "Топот — отойдите от хрупких големов!"
})
L:SetTimerLocalization({
	TimerGolems = "Новые големы"
})
L:SetOptionLocalization({
	WarnGolems = "Предупреждать о ковке големов",
	WarnShatter = "Спецпредупреждение об отходе от хрупких големов при $spell:52237",
	TimerGolems = "Отсчёт до следующей ковки големов"
})

L = DBM:GetModLocalization("KeyLoken")
L:SetGeneralLocalization({ name = "Локен" })
L:SetWarningLocalization({
	WarnNovaOut = "Вспышка молнии — отойдите за 20 м!",
	WarnShock = "Шоковые волны — подойдите ближе к Локену!",
	WarnNovaBack = "Вспышка прошла — вернитесь к Локену!"
})
L:SetOptionLocalization({
	WarnNovaOut = "Предупреждать об отходе от Локена при $spell:59835",
	WarnShock = "Предупреждать, если $spell:199565 снимает от 10% запаса здоровья за удар вне вспышки",
	WarnNovaBack = "Подсказывать, когда вернуться к Локену, чтобы снизить урон от $spell:199565"
})

L = DBM:GetModLocalization("KeyHoLTrash")
L:SetGeneralLocalization({ name = "Чертоги Молний — противники" })
L:SetWarningLocalization({
	WarnCleave = "Рассекающий удар — не стойте рядом с танком!",
	WarnGrievous = "Тяжкая рана (%d) — поднимите здоровье выше 90%%!"
})
L:SetOptionLocalization({
	WarnCleave = "Предупреждать о $spell:312583 у разорителя",
	WarnGrievous = "Предупреждать при 3 и более эффектах $spell:382506 на вас"
})

L = DBM:GetModLocalization("KeyTheMaker")
L:SetGeneralLocalization({ name = "Мастер" })

L = DBM:GetModLocalization("KeyBroggok")
L:SetGeneralLocalization({ name = "Броггок" })

L = DBM:GetModLocalization("KeyKelidan")
L:SetGeneralLocalization({ name = "Кели'дан Разрушитель" })
L:SetTimerLocalization({
	Explosion = "Взрыв"
})
L:SetOptionLocalization({
	Explosion = "Отсчитывать время до взрыва"
})

L = DBM:GetModLocalization("KeyBloodFurnaceTrash")
L:SetGeneralLocalization({ name = "Кузня Крови — противники" })
L:SetWarningLocalization({ WarnMine = "Техник бросил мину — отойдите от неё!" })
L:SetTimerLocalization({ TimerMine = "Взвод мины" })
L:SetOptionLocalization({
	WarnMine = "Предупреждать, когда техник бросает мину",
	TimerMine = "Отсчёт до взвода мины техника"
})

L = DBM:GetModLocalization("Key570")
L:SetGeneralLocalization({ name = "Менну Предатель" })
L:SetTimerLocalization({ TimerFireNova = "Взрыв тотема" })
L:SetOptionLocalization({ TimerFireNova = "Отсчёт до $spell:199861 после появления тотема вспышки" })

L = DBM:GetModLocalization("Key571")
L:SetGeneralLocalization({ name = "Рокмар Трескун" })
L:SetWarningLocalization({ WarnMoss = "Ведьмин мох — рассейте магию с группы!" })
L:SetOptionLocalization({ WarnMoss = "Предупреждать о рассеивании $spell:199060 на группе" })

L = DBM:GetModLocalization("Key572")
L:SetGeneralLocalization({ name = "Зыбун" })
L:SetWarningLocalization({ WarnPoison = "Ядовитый град — снимите яд с группы!" })
L:SetOptionLocalization({ WarnPoison = "Предупреждать о снятии $spell:39340 с группы" })

L = DBM:GetModLocalization("KeySlavePensTrash")
L:SetGeneralLocalization({ name = "Узилище — противники" })
