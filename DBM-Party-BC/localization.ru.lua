if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Galgolmar")
L:SetGeneralLocalization({ name = "Начальник стражи Гарголмар" })

L = DBM:GetModLocalization("Omor")
L:SetGeneralLocalization({ name = "Омор Неодолимый" })

L = DBM:GetModLocalization("529")
L:SetGeneralLocalization({ name = "Назан и Вазруден" })
L:SetMiscLocalization({
	EmoteNazan = "Назан спускается"
})

L = DBM:GetModLocalization("HRTrash")
L:SetGeneralLocalization({ name = "Противники" })
L:SetTimerLocalization({
	Dogs = "Боевые псы"
})
L:SetOptionLocalization({
	Dogs = "Отсчитывать время до появления боевых псов"
})
L:SetMiscLocalization({
	yellDogs = "Незваные гости! Задержите их, а я спущу бойцовых псов!"
})

L = DBM:GetModLocalization("TheMaker")
L:SetGeneralLocalization({ name = "Мастер" })

L = DBM:GetModLocalization("Broggok")
L:SetGeneralLocalization({ name = "Броггок" })

L = DBM:GetModLocalization("Kelidan")
L:SetGeneralLocalization({ name = "Кели'дан Разрушитель" })
L:SetTimerLocalization({
	Explosion = "Взрыв"
})
L:SetOptionLocalization({
	Explosion = "Отсчитывать время до взрыва"
})

L = DBM:GetModLocalization("BloodFurnaceTrash")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("566")
L:SetGeneralLocalization({ name = "Главный чернокнижник Пустоклят" })

L = DBM:GetModLocalization("728")
L:SetGeneralLocalization({ name = "Кровавый страж Порунг" })

L = DBM:GetModLocalization("568")
L:SetGeneralLocalization({ name = "О'мрогг Завоеватель" })

L = DBM:GetModLocalization("569")
L:SetGeneralLocalization({ name = "Вождь Каргат Острорук" })
L:SetWarningLocalization({
	warnHeathen = "Стражи-язычники (%s)",
	warnReaver = "Стражи-разорители (%s)",
	warnSharpShooter = "Снайперы (%s)"
})
L:SetTimerLocalization({
	timerHeathen = "Стражи-язычники",
	timerReaver = "Стражи-разорители",
	timerSharpShooter = "Снайперы"
})
L:SetOptionLocalization({
	warnHeathen = "Объявлять о появлении стражей-язычников",
	warnReaver = "Объявлять о появлении стражей-разорителей",
	warnSharpShooter = "Объявлять о появлении снайперов",
	timerHeathen = "Отсчитывать время до появления стражей-язычников",
	timerReaver = "Отсчитывать время до появления стражей-разорителей",
	timerSharpShooter = "Отсчитывать время до появления снайперов"
})

L = DBM:GetModLocalization("570")
L:SetGeneralLocalization({ name = "Менну Предатель" })

L = DBM:GetModLocalization("571")
L:SetGeneralLocalization({ name = "Рокмар Трескун" })

L = DBM:GetModLocalization("572")
L:SetGeneralLocalization({ name = "Зыбун" })

L = DBM:GetModLocalization("SlavePensTrash")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("576")
L:SetGeneralLocalization({ name = "Топеглад" })

L = DBM:GetModLocalization("Ghaz'an")
L:SetGeneralLocalization({ name = "Газ'ан" })

L = DBM:GetModLocalization("578")
L:SetGeneralLocalization({ name = "Владыка болот Мусел'ек" })

L = DBM:GetModLocalization("The Black Stalker")
L:SetGeneralLocalization({ name = "Черная Охотница" })

L = DBM:GetModLocalization("UnderbogTrash")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("573")
L:SetGeneralLocalization({ name = "Гидромантка Теспия" })

L = DBM:GetModLocalization("574")
L:SetGeneralLocalization({ name = "Анжинер Паропуск" })
L:SetWarningLocalization({
	warnSummon = "Убейте механиков!"
})
L:SetOptionLocalization({
	warnSummon = "Показывать спецпредупреждение при появлении механиков"
})
L:SetMiscLocalization({
	Mechs = "Эй, ребята, тут надо кое-что настроить!"
})

L = DBM:GetModLocalization("575")
L:SetGeneralLocalization({ name = "Полководец Калитреш" })

L = DBM:GetModLocalization("Shirrak")
L:SetGeneralLocalization({ name = "Ширрак Страж Мертвых" })
L:SetMiscLocalization({
	Focus = "оказывается в зоне внимания",
	FocusTarget = "^([^ ]+) оказывается в зоне внимания"
})

L = DBM:GetModLocalization("Maladaar")
L:SetGeneralLocalization({ name = "Экзарх Маладаар" })

L = DBM:GetModLocalization("AuctTombsTrash")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("Pandemonius")
L:SetGeneralLocalization({ name = "Пандемоний" })

L = DBM:GetModLocalization("Tavarok")
L:SetGeneralLocalization({ name = "Таварок" })

L = DBM:GetModLocalization("Shaffar")
L:SetGeneralLocalization({ name = "Принц Шаффар" })
L:SetTimerLocalization({
	TimerEtherealOrb = "Эфириальный маяк",
	TimerEtherealSpawn = "Ученик-эфириал"
})
L:SetOptionLocalization({
	TimerEtherealOrb = "Отсчитывать время до появления эфириального маяка",
	TimerEtherealSpawn = "Отсчитывать время до появления ученика-эфириала"
})

L = DBM:GetModLocalization("Yor")
L:SetGeneralLocalization({ name = "Йор" })

L = DBM:GetModLocalization("541")
L:SetGeneralLocalization({ name = "Темнопряд Сит" })
L:SetWarningLocalization({
	warnSummon = "Призваны элементали"
})
L:SetOptionLocalization({
	warnSummon = "Объявлять о призыве элементалей"
})

L = DBM:GetModLocalization("542")
L:SetGeneralLocalization({ name = "Анзу" })
L:SetWarningLocalization({
	warnBrood = "Скоро появится стая Анзу",
	warnStoned = "%s обращается в камень"
})
L:SetOptionLocalization({
	warnBrood = "Предупреждать о скором появлении стаи Анзу",
	warnStoned = "Объявлять о превращении духов в камень"
})
L:SetMiscLocalization({
	BirdStone = "обращается в камень"
})

L = DBM:GetModLocalization("543")
L:SetGeneralLocalization({ name = "Король воронов Айкисс" })

L = DBM:GetModLocalization("TrashSethek")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("544")
L:SetGeneralLocalization({ name = "Посол Гиблочрев" })

L = DBM:GetModLocalization("545")
L:SetGeneralLocalization({ name = "Черносерд Подстрекатель" })

L = DBM:GetModLocalization("546")
L:SetGeneralLocalization({ name = "Великий мастер Ворпил" })

L = DBM:GetModLocalization("547")
L:SetGeneralLocalization({ name = "Бормотун" })

L = DBM:GetModLocalization("538")
L:SetGeneralLocalization({ name = "Лейтенант Дрейк" })

L = DBM:GetModLocalization("539")
L:SetGeneralLocalization({ name = "Капитан Скарлок" })

L = DBM:GetModLocalization("540")
L:SetGeneralLocalization({ name = "Охотник Вечности" })

L = DBM:GetModLocalization("552")
L:SetGeneralLocalization({ name = "Повелитель времени Дежа" })

L = DBM:GetModLocalization("553")
L:SetGeneralLocalization({ name = "Темпорус" })

L = DBM:GetModLocalization("554")
L:SetGeneralLocalization({ name = "Эонус" })

L = DBM:GetModLocalization("PT")
L:SetGeneralLocalization({ name = "Тёмный портал" })
L:SetTimerLocalization({
	TimerNextPortal = "Портал %d"
})
L:SetWarningLocalization({
	WarnWavePortalSoon = "Скоро откроется портал",
	WarnWavePortal = "Открылся портал %d",
	WarnBossPortal = "Открылся портал босса"
})
L:SetOptionLocalization({
	TimerNextPortal = "Отсчитывать время до следующего портала",
	WarnWavePortalSoon = "Предупреждать о скором открытии портала",
	WarnWavePortal = "Объявлять номера порталов",
	WarnBossPortal = "Объявлять о порталах с боссами",
	ShowAllPortalTimers = "Отсчитывать время и между обычными волнами"
})
L:SetMiscLocalization({
	Shielddown = "Нет! Будь проклята эта жалкая смертная оболочка!"
})

L = DBM:GetModLocalization("Gyrokill")
L:SetGeneralLocalization({ name = "Страж ворот Точеный Нож" })

L = DBM:GetModLocalization("Ironhand")
L:SetGeneralLocalization({ name = "Страж ворот Стальная Клешня" })
L:SetMiscLocalization({
	JackHammer = "угрожающе поднимает свой молот"
})

L = DBM:GetModLocalization("563")
L:SetGeneralLocalization({ name = "Механолорд Конденсарон" })

L = DBM:GetModLocalization("564")
L:SetGeneralLocalization({ name = "Пустомант Сепетрея" })

L = DBM:GetModLocalization("565")
L:SetGeneralLocalization({ name = "Паталеон Вычислитель" })

L = DBM:GetModLocalization("558")
L:SetGeneralLocalization({ name = "Командир Сараннис" })

L = DBM:GetModLocalization("559")
L:SetGeneralLocalization({ name = "Верховный ботаник Фрейвин" })

L = DBM:GetModLocalization("560")
L:SetGeneralLocalization({ name = "Скалезуб Скорбный" })

L = DBM:GetModLocalization("561")
L:SetGeneralLocalization({ name = "Ладж" })

L = DBM:GetModLocalization("562")
L:SetGeneralLocalization({ name = "Узлодревень" })

L = DBM:GetModLocalization("548")
L:SetGeneralLocalization({ name = "Зерекет Бездонный" })

L = DBM:GetModLocalization("549")
L:SetGeneralLocalization({ name = "Даллия Глашатай Судьбы" })

L = DBM:GetModLocalization("550")
L:SetGeneralLocalization({ name = "Провидец Гнева Соккорат" })

L = DBM:GetModLocalization("551")
L:SetGeneralLocalization({ name = "Предвестник Скайрисс" })
L:SetWarningLocalization({
	warnSplitSoon = "Скоро появится иллюзия",
	warnSplit = "Призвана иллюзия"
})
L:SetTimerLocalization({
	TimerNxtPrisoner = "Следующий пленник",
	TimerPullBoss = "Предвестник Скайрисс"
})
L:SetOptionLocalization({
	warnSplitSoon = "Предупреждать о скором появлении иллюзии",
	warnSplit = "Объявлять о появлении иллюзии",
	TimerNxtPrisoner = "Отсчитывать время до освобождения пленника",
	TimerPullBoss = "Отсчитывать время до вступления Скайрисса в бой"
})
L:SetMiscLocalization({
	Split = "Мы бесчисленны, как звезды! Мы заполоним вселенную!",
	Prisoner1 = "Я знаю, принцу это не понравится",
	Prisoner2 = "еще одно ужасное создание",
	Prisoner3 = "Как я здесь очутился",
	Prisoner4 = "Осталась последняя камера"
})

L = DBM:GetModLocalization("530")
L:SetGeneralLocalization({ name = "Селин Огненное Сердце" })
L:SetWarningLocalization({
	warningFelCrystal = "Разрушьте кристалл Скверны!"
})
L:SetTimerLocalization({
	timerFelCrystal = "Кристалл Скверны"
})
L:SetOptionLocalization({
	warningFelCrystal = "Предупреждать, когда Селин поглощает энергию кристалла",
	timerFelCrystal = "Отсчитывать время до следующего кристалла"
})
L:SetMiscLocalization({
	ChannelCrystalRU = "начинает поглощать энергию"
})

L = DBM:GetModLocalization("531")
L:SetGeneralLocalization({ name = "Вексалиус" })
L:SetWarningLocalization({
	warnEnergy = "Убейте чистую энергию!"
})
L:SetOptionLocalization({
	warnEnergy = "Предупреждать о появлении чистой энергии"
})
L:SetMiscLocalization({
	DischargeRU = "Не...удержать"
})

L = DBM:GetModLocalization("532")
L:SetGeneralLocalization({ name = "Жрица Делрисса" })

L = DBM:GetModLocalization("533")
L:SetGeneralLocalization({ name = "Кель'тас Солнечный Скиталец" })
L:SetMiscLocalization({
	KaelP2 = "Я переверну ваш мир... вверх... дном."
})
