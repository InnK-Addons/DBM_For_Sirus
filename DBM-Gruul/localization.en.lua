local L

L = DBM:GetModLocalization("Maulgar")

L:SetGeneralLocalization{
	name = "High King Maulgar"
}

L:SetTimerLocalization{
	TimerWhirl = "Whirlwind",
	timerActive = "%s active"
}

L:SetWarningLocalization{
	WarnMight = "%s active",
	Move = "%s - move away!",
	KickNow = "Interrupt %s"
}

L:SetOptionLocalization{
	WarnMight = "Announce active council members",
	Move = "Warn melee players",
	AnnounceToChat = "Report the active council member to the raid",
	KickNow = "Warn when a cast can be interrupted",
	TimerWhirl = "Show time until Whirlwind ends"
}

L = DBM:GetModLocalization("Gruul")

L:SetGeneralLocalization{
	name = "Gruul the Dragonkiller"
}

L:SetTimerLocalization{
	Strike = "Stone Call impact",
	TimerFurnaceActive = "Furnace active",
	TimerFurnaceInactive = "Furnace inactive",
	TimerBurnedFlesh = "Burned Flesh (double damage)"
}

L:SetOptionLocalization{
	Strike = "Show time until Stone Call hits",
	TimerFurnaceActive = "Show active furnace duration",
	TimerFurnaceInactive = "Show inactive furnace duration",
	TimerBurnedFlesh = "Show remaining double damage duration"
}
