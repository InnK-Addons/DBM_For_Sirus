local L

L = DBM:GetModLocalization("Nalorakk")

L:SetGeneralLocalization({
	name = "Nalorakk"
})

L:SetWarningLocalization({
	WarnBear		= "Bear Form",
	WarnBearSoon	= "Bear Form in 5 sec",
	WarnNormal		= "Normal Form",
	WarnNormalSoon	= "Normal Form in 5 sec"
})

L:SetTimerLocalization({
	TimerBear		= "Bear Form",
	TimerNormal		= "Normal Form"
})

L:SetOptionLocalization({
	WarnBear		= "Show warning for Bear form",
	WarnBearSoon	= "Show pre-warning for Bear form",
	WarnNormal		= "Show warning for Normal form",
	WarnNormalSoon	= "Show pre-warning for Normal form",
	TimerBear		= "Show timer for Bear form",
	TimerNormal		= "Show timer for Normal form"
})

L:SetMiscLocalization({
	YellBear 	= "You call on da beast, you gonna get more dan you bargain for!",
	YellNormal	= "Make way for Nalorakk!"
})

L = DBM:GetModLocalization("Akilzon")

L:SetGeneralLocalization({
	name = "Akil'zon"
})

L = DBM:GetModLocalization("Janalai")

L:SetGeneralLocalization({
	name = "Jan'alai"
})

L:SetMiscLocalization({
	YellBomb	= "I burn ya now!",
	YellAdds	= "Where ma hatcha? Get to work on dem eggs!"
})

L = DBM:GetModLocalization("Halazzi")

L:SetGeneralLocalization({
	name = "Halazzi"
})

L:SetWarningLocalization({
	WarnSpirit	= "Spirit Phase",
	WarnNormal	= "Normal Phase"
})

L:SetOptionLocalization({
	WarnSpirit	= "Show warning for Spirit phase",
	WarnNormal	= "Show warning for Normal phase"
})

L:SetMiscLocalization({
	YellSpirit	= "I fight wit' untamed spirit....",
	YellNormal	= "Spirit, come back to me!"
})

L = DBM:GetModLocalization("Malacrass")

L:SetGeneralLocalization({
	name = "Hex Lord Malacrass"
})

L:SetMiscLocalization({
	YellPull	= "Da shadow gonna fall on you...."
})

L = DBM:GetModLocalization("ZulJin")

L:SetGeneralLocalization({
	name = "Zul'jin"
})

L:SetMiscLocalization({
	YellPhase2	= "Got me some new tricks... like me brudda bear....",
	YellPhase3	= "Dere be no hidin' from da eagle!",
	YellPhase4	= "Let me introduce you to me new bruddas: fang and claw!",
	YellPhase5	= "Ya don' have to look to da sky to see da dragonhawk!"
})

L = DBM:GetModLocalization("Nalorakk")

L:SetWarningLocalization({
	WarnTroll = "Troll form",
	WarnTrollSoon = "Troll form in 5 seconds"
})

L:SetTimerLocalization({
	TimerTroll = "Troll form"
})

L:SetOptionLocalization({
	WarnTroll = "Show warning for Troll form",
	WarnTrollSoon = "Show warning for Troll form in 5 seconds",
	TimerTroll = "Show timer for Troll form"
})

L:SetMiscLocalization({
	YellTroll = "Make way for Nalorakk!",
	YellPullNal = "You be dead soon enough!"
})

L = DBM:GetModLocalization("Akilzon")

L:SetWarningLocalization({
	WarnWind = "%s is airborne!"
})

L:SetOptionLocalization({
	SetIconOnElectricStorm = "Mark Electrical Storm targets",
	SayOnElectricStorm = "Announce Electrical Storm in say",
	WarnWind = "Show warning for target is airborne!"
})

L:SetMiscLocalization({
	YellPullAKil = "I be da predator! You da prey..."
})

L = DBM:GetModLocalization("Janalai")

L:SetTimerLocalization({
	Hatchers = "Hatchers",
	Bombs = "Bombs",
	Explosion = "Explosion!"
})

L:SetOptionLocalization({
	Hatchers = "Show timer for Hatchers",
	Bombs = "Show timer for Bombs",
	Explosion = "Show timer for Explosion!"
})

L:SetMiscLocalization({
	YellBombs = "I burn ya now!",
	YellHatcher = "Where ma hatcha? Get to work on dem eggs!",
	YellHatchAll = "I show you strength... in numbers!",
	YellPullJan = "Spirits of da wind be your doom!"
})

L = DBM:GetModLocalization("Malacrass")

L:SetTimerLocalization({
	TimerSpecial = "Special ability: %s"
})

L:SetWarningLocalization({
	WarnSiphon = "Malacrass steals abilities from %s",
	SpecWarnMelee = "%s - move away!",
	SpecWarnMove = "%s - move away!"
})

L:SetOptionLocalization({
	TimerSpecial = "Show timer for the next stolen ability",
	SpecWarnMelee = "Show warning for target - move away!",
	SpecWarnMove = "Show warning for target - move away!",
	WarnSiphon = "Show warning for Malacrass steals abilities from target"
})

L:SetMiscLocalization({
	YellPullMal = "Da shadow gonna fall on you..."
})

L = DBM:GetModLocalization("ZulJin")

L:SetMiscLocalization({
	Bear = "bear",
	Hawk = "eagle",
	Lynx = "lynx",
	Dragon = "dragonhawk",
	YellBearZul = "Got me some new tricks... like me brudda bear!",
	YellLynx = "Let me introduce you to me new bruddas: fang and claw!",
	YellPullZul = "Nobody badduh dan me!"
})

L:SetWarningLocalization({
	WarnJump = "Bleed on >%s<!",
	WarnNextPhaseSoon = "%s form soon",
	WarnFlamePillar = "Pillar of Fire on >%s<!"
})

L:SetOptionLocalization({
	WarnJump = "Show warning for Bleed on >target<!",
	WarnNextPhaseSoon = "Show warning before a form change",
	WarnFlamePillar = "Show warning for Pillar of Fire on >target<!"
})
