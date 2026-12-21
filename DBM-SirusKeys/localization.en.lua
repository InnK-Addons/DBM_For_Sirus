local L = DBM:GetModLocalization("KeyBjarngrin")
L:SetGeneralLocalization({ name = "General Bjarngrim" })
L:SetTimerLocalization({ TimerStance = "Stance change" })
L:SetOptionLocalization({ TimerStance = "Show timer for the General's next stance change" })

L = DBM:GetModLocalization("KeyIonar")
L:SetGeneralLocalization({ name = "Ionar" })

L = DBM:GetModLocalization("KeyVolkhan")
L:SetGeneralLocalization({ name = "Volkhan" })
L:SetWarningLocalization({
	WarnGolems = "Volkhan is forging golems",
	WarnShatter = "Stomp — move away from Brittle Golems!"
})
L:SetTimerLocalization({
	TimerGolems = "New golems"
})
L:SetOptionLocalization({
	WarnGolems = "Announce when Volkhan starts forging golems",
	WarnShatter = "Show a special warning to move away from Brittle Golems during $spell:52237",
	TimerGolems = "Show timer for the next wave of golems"
})

L = DBM:GetModLocalization("KeyLoken")
L:SetGeneralLocalization({ name = "Loken" })
L:SetWarningLocalization({
	WarnNovaOut = "Lightning Nova — move more than 20 yards away!",
	WarnShock = "Pulsing Shockwave — move closer to Loken!",
	WarnNovaBack = "Nova ended — move back to Loken!"
})
L:SetOptionLocalization({
	WarnNovaOut = "Warn to move away from Loken for $spell:59835",
	WarnShock = "Warn if $spell:199565 deals at least 10% of your maximum health outside Lightning Nova",
	WarnNovaBack = "Warn to return to Loken to reduce damage from $spell:199565"
})

L = DBM:GetModLocalization("KeyHoLTrash")
L:SetGeneralLocalization({ name = "Halls of Lightning Trash" })
L:SetWarningLocalization({
	WarnCleave = "Cleave — stay away from the tank!",
	WarnGrievous = "Grievous Wound (%d) — heal above 90%%!"
})
L:SetOptionLocalization({
	WarnCleave = "Warn about $spell:312583 from a Ravager",
	WarnGrievous = "Warn when you have 3 or more stacks of $spell:382506"
})

L = DBM:GetModLocalization("KeyTheMaker")
L:SetGeneralLocalization({ name = "The Maker" })

L = DBM:GetModLocalization("KeyBroggok")
L:SetGeneralLocalization({ name = "Broggok" })

L = DBM:GetModLocalization("KeyKelidan")
L:SetGeneralLocalization({ name = "Keli'dan the Breaker" })
L:SetTimerLocalization({
	Explosion = "Explosion"
})
L:SetOptionLocalization({
	Explosion = "Show a timer for the explosion"
})

L = DBM:GetModLocalization("KeyBloodFurnaceTrash")
L:SetGeneralLocalization({ name = "Blood Furnace Trash" })
L:SetWarningLocalization({ WarnMine = "Mine deployed — watch your feet!" })
L:SetTimerLocalization({ TimerMine = "Mine arming" })
L:SetOptionLocalization({
	WarnMine = "Warn when a technician deploys a mine",
	TimerMine = "Show time until a technician's mine is armed"
})

L = DBM:GetModLocalization("Key570")
L:SetGeneralLocalization({ name = "Mennu the Betrayer" })
L:SetTimerLocalization({ TimerFireNova = "Totem explosion" })
L:SetOptionLocalization({ TimerFireNova = "Show time until $spell:199861 after the Fire Nova Totem spawns" })

L = DBM:GetModLocalization("Key571")
L:SetGeneralLocalization({ name = "Rokmar the Crackler" })
L:SetWarningLocalization({ WarnMoss = "Ensnaring Moss — dispel the party!" })
L:SetOptionLocalization({ WarnMoss = "Warn to dispel $spell:199060 from the party" })

L = DBM:GetModLocalization("Key572")
L:SetGeneralLocalization({ name = "Quagmirran" })
L:SetWarningLocalization({ WarnPoison = "Poison Bolt Volley — cleanse the party!" })
L:SetOptionLocalization({ WarnPoison = "Warn to remove $spell:39340 from the party" })

L = DBM:GetModLocalization("KeySlavePensTrash")
L:SetGeneralLocalization({ name = "Slave Pens Trash" })
