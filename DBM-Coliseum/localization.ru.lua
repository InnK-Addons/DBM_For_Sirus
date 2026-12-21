if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("NorthrendBeasts")

L:SetGeneralLocalization({
	name = "Чудовища Нордскола"
})

L:SetWarningLocalization({
	WarningSnobold = "Призыв снобольда-вассала на >%s<",
})

L:SetTimerLocalization({
	TimerNextBoss = "Прибытие следующего босса",
	TimerEmerge   = "Появление",
	TimerSubmerge = "Зарывание"
})

L:SetOptionLocalization({
	WarningSnobold      = "Предупреждение о призыве Снобольда-вассала",
	PingCharge          = "Показать на миникарте место, куда попадает Ледяной Рев, если он избрал вас целью",
	ClearIconsOnIceHowl = "Снимать все иконки перед Топотом",
	TimerNextBoss       = "Отсчет времени до появления следующего противника",
	TimerEmerge         = "Отсчет времени до появления",
	TimerSubmerge       = "Отсчет времени до зарывания",
	IcehowlArrow        = "Показывать стрелку, когда Ледяной Рев готовится сделать рывок на цель рядом с вами"
})

L:SetMiscLocalization({
	Charge      = "^%%s глядит на (%S+) и испускает гортанный вой!",
	CombatStart = "Из самых глубоких и темных пещер Грозовой Гряды был призван Гормок Пронзающий Бивень! В бой, герои!",
	Phase2      = "Приготовьтесь к схватке с близнецами-чудовищами, Кислотной Утробой и Жуткой Чешуей!",
	Phase3      =
	"В воздухе повеяло ледяным дыханием следующего бойца: на арену выходит Ледяной Рев! Сражайтесь или погибните, чемпионы!",
	Gormok      = "Гормок Пронзающий Бивень",
	Acidmaw     = "Кислотная Утроба",
	Dreadscale  = "Жуткая Чешуя",
	Icehowl     = "Ледяной Рев"
})

L = DBM:GetModLocalization("Jaraxxus")

L:SetGeneralLocalization({
	name = "Лорд Джараксус"
})

L:SetOptionLocalization({
	IncinerateShieldFrame = "Показать здоровье босса с индикатором здоровья для Испепеления плоти"
})

L:SetMiscLocalization({
	IncinerateTarget = "Испепеление плоти: %s",
	FirstPull        = "Сейчас великий чернокнижник Вилфред Непопамс призовет вашего нового противника. Готовьтесь к бою!",
	Pull20           = "АГА! Получилось! Трепещи перед всевластным Вилфредом Непопамсом, мастером призыва! Ты покорен мне, демон!"
})

L = DBM:GetModLocalization("Champions")

L:SetGeneralLocalization({
	name = "Чемпионы фракций"
})

L:SetMiscLocalization({

	Gorgrim         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:64:64:96|t Горгрим Темный Раскол",
	Birana          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Бирана Штормовое Копыто",
	Erin            = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Эрин Мглистое Копыто",
	Rujkah          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:32:64|t Руж'ка",
	Ginselle        =
	"|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:0:32|t Гинзелль Отразительница Гнили",
	Liandra         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Лиандра Зовущая Солнце",
	Malithas        = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Малитас Сияющий Клинок",
	Caiphus         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Каифа Неумолимый",
	Vivienne        = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Вивьен Шепот Тьмы",
	Mazdinah        = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:0:32|t Маз'дина",
	Thrakgar        = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Тракгар",
	Broln           = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Бролн Крепкий Рог",
	Harkzog         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:32:64|t Харкзог",
	Narrhok         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:0:32|t Наррок Крушитель Стали",

	Tyrius          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:64:64:96|t Тирий Клинок Сумерек",
	Kavina          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Кавина Песня Рощи",
	Melador         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:0:32|t Меладор Дальний Гонец",
	Alyssia         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:32:64|t Алисса Лунопард",
	Noozle          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:0:32|t Нуззл Чудодей",
	Baelnor         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Бельнор Светоносный",
	Velanaa         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:64:96|t Веланаа",
	Anthar          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Антар Очистительный Горн",
	Brienna         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:32:64|t Бриенна Приход Ночи",
	Irieth          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:63.5:95:0:32|t Ириэт Шаг Сквозь Тень",
	Saamul          = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Саамул",
	Shaabad         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:32:63.5:32:64|t Шаабад",
	Serissa         =
	"|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:95:126.5:32:64|t Серисса Мрачная Кропильщица",
	Shocuul         = "|TInterface\\WorldStateFrame\\Icons-Classes.blp:24:24:0:0:128:128:0:32:0:32|t Шокул",

	AllianceVictory = "СЛАВА АЛЬЯНСУ!",
	HordeVictory    = "Это было лишь пробой того, что ждет нас в будущем! ЗА ОРДУ!"

})

L = DBM:GetModLocalization("The Twin Val'kyr")

L:SetGeneralLocalization({
	name = "Валь'киры-близнецы"
})

L:SetTimerLocalization({
	TimerSpecialSpell = "Следующая спец-способность",
	TimerAnubRoleplay = "Представление перед падением"
})

L:SetWarningLocalization({
	WarnSpecialSpellSoon    = "Скоро спец-способность",
	SpecWarnSpecial         = "Смена цвета",
	SpecWarnSwitchTarget    = "Смена цели",
	SpecWarnKickNow         = "Прерывание",
	WarningTouchDebuff      = "Отрицательный эффект на |3-5(>%s<)",
	WarningPoweroftheTwins2 = "Сила близнецов - больше исцеления на |3-3(>%s<)",
})

L:SetMiscLocalization({

	Fjola  = "Фьола Погибель Света",
	Eydis  = "Эйдис Погибель Тьмы",
	AnubRP =
	"Король-лич понес тяжелую потерю! Вы проявили себя как бесстрашные герои Серебряного Авангарда! Мы вместе нанесем удар по Цитадели Ледяной Короны и разнесем в клочья остатки Плети! Нет такого испытания, которое мы бы не могли пройти сообща!"
})

L:SetOptionLocalization({
	TimerSpecialSpell       = "Отсчет времени до перезарядки спец-способности",
	TimerAnubRoleplay       = "Таймер представления перед падением (после победы)",
	WarnSpecialSpellSoon    = "Предупреждение о следующуюей спец-способность",
	SpecWarnSpecial         = "Спец-предупреждение для смены цветов",
	SpecWarnSwitchTarget    = "Спец-предупреждение для других, когда босс читает заклинание",
	SpecWarnKickNow         = "Спец-предупреждение, когда вы должы прервать заклинание",
	SpecialWarnOnDebuff     = "Спец-предупреждение, когда отрицательный эффект",
	SetIconOnDebuffTarget   = "Установить метку на получившего отрицательный эффект (героический режим)",
	WarningTouchDebuff      = "Объявлять цели, получившие отрицательный эффект",
	WarningPoweroftheTwins2 = "Объявлять цель под воздействем Силы близнецов",
})

L = DBM:GetModLocalization("Anub'arak_Coliseum")

L:SetGeneralLocalization({
	name = "Ануб'арак"
})

L:SetTimerLocalization({
	TimerEmerge   = "Появление через",
	TimerSubmerge = "Зарывание через",
	timerAdds     = "Призыв помощников через"
})

L:SetWarningLocalization({
	WarnEmerge       = "Ануб'арак появляется",
	WarnEmergeSoon   = "Появление через 10 сек",
	WarnSubmerge     = "Ануб'арак зарывается",
	WarnSubmergeSoon = "Зарывание через 10 сек",
	warnAdds         = "Новые помощники"
})

L:SetMiscLocalization({

	Emerge           = "вылезает на поверхность!",
	Burrow           = "зарывается в землю!",
	YellBurrow       = "Ауум на-л ак-к-к-к, ишшш. Вставайте, слуги мои. Время пожирать...",
	PcoldIconSet     = "Метка холода {rt%d} установлена на: %s",
	PcoldIconRemoved = "Метка холода снята с: %s"
})

L:SetOptionLocalization({
	WarnEmerge                = "Предупреждение о появлении",
	WarnEmergeSoon            = "Предупреждать заранее о появлении",
	WarnSubmerge              = "Предупреждение о зарывании",
	WarnSubmergeSoon          = "Предупреждать заранее о зарывании",
	warnAdds                  = "Предупреждение о призыве помощников",
	timerAdds                 = "Отсчет времени до призыва помощников",
	TimerEmerge               = "Отсчет времени до появления",
	TimerSubmerge             = "Отсчет времени до зарывания",
	AnnouncePColdIcons        =
	"Объявлять метки целей заклинания $spell:68510 в рейд-чат (требуются права лидера или помощника)",
	AnnouncePColdIconsRemoved =
	"Объявлять также о снятии меток с целей заклинания $spell:68510 (требуется предыдущая опция)",
	RemoveHealthBuffsInP3     = "Удалять усиления здоровья в начале фазы 3"
})
