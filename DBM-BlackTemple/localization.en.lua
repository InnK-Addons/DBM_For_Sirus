local _, BT = ...

BT.Healing = "DBM: %s healed for %s (%.1f%% of max HP)"
BT.HealingTotal = "DBM: %s healed for %s over the fight (%.1f%% of max HP)"

local healOptions = {
	RaidReportHeal = "Report healing to the raid after each cast",
	RaidReportHealEnd = "Report total healing to the raid at the end of combat"
}

local L = DBM:GetModLocalization("Najentus")
L:SetGeneralLocalization({ name = "High Warlord Naj'entus" })
L:SetMiscLocalization({ Strike = "%d of %d" })

L = DBM:GetModLocalization("Supremus")
L:SetGeneralLocalization({ name = "Supremus" })

L = DBM:GetModLocalization("Akama")
L:SetGeneralLocalization({ name = "Shade of Akama" })
L:SetWarningLocalization({
	AttackShade = "Attack the Shade of Akama",
	AttackSorcerer = "Attack the Ashtongue Sorcerer",
	MissedHeal = "Interrupt missed! The Shade was healed"
})
L:SetTimerLocalization({
	Defenders = "Defenders (%d)",
	Adds = "Reinforcements (%d)",
	Stage = "Stage %d"
})
L:SetOptionLocalization({
	AttackShade = "Warn when the Shade can be attacked",
	AttackSorcerer = "Warn when a sorcerer can be attacked",
	MissedHeal = "Warn when the Shade is healed by $spell:322750",
	RaidSay = "Report missed interrupts on $spell:322750 to the raid"
})
L:SetMiscLocalization({
	SummonPepel = "breaks free of his trance",
	Sorcerer = "Ashtongue Sorcerer",
	Spiritbinder = "Ashtongue Spiritbinder",
	Elementalist = "Ashtongue Elementalist",
	Rogue = "Ashtongue Rogue",
	Defender = "Ashtongue Defender",
	YellKill = "The Broken of the Ashtongue tribe, your leader speaks!",
	HealMessage = "DBM: The Shade was healed!"
})

L = DBM:GetModLocalization("TeronGorefiend")
L:SetGeneralLocalization({ name = "Teron Gorefiend" })
L:SetTimerLocalization({ NextStage = "Next stage: %s" })
L:SetWarningLocalization({ StageSoon = "Soon: %s" })
L:SetOptionLocalization({
	StageSoon = "Warn before the next stage",
	RaidTimer = "Show additional pull and stage timers"
})
L:SetMiscLocalization({
	CamStart = "I was the first, you know",
	Pull = "Pull",
	StageChange = "Stage change"
})

L = DBM:GetModLocalization("Bloodboil")
L:SetGeneralLocalization({ name = "Gurtogg Bloodboil" })
L:SetOptionLocalization({ RemoveHealthBuffs = "Remove health buffs at the start of combat" })

L = DBM:GetModLocalization("EssenceOfSouls")
L:SetGeneralLocalization({ name = "Reliquary of Souls" })
L:SetWarningLocalization({ StageSoon = "Soon: %s" })
L:SetTimerLocalization({
	NextEssence = "Next: %s",
	StageDuration = "Next stage"
})
L:SetOptionLocalization({
	StageSoon = "Warn before the next essence",
	NextEssence = "Show time until the next essence appears",
	StageDuration = "Show the stage duration"
})
L:SetMiscLocalization({
	Anger = "Essence of Anger",
	Desire = "Essence of Desire",
	Suffering = "Essence of Suffering"
})

L = DBM:GetModLocalization("Shahraz")
L:SetGeneralLocalization({ name = "Mother Shahraz" })
L:SetTimerLocalization({ Stage = "Stage %d" })
L:SetOptionLocalization({ RemoveHealthBuffs = "Remove Shadow Protection at the start of combat" })
L:SetMiscLocalization({ PhaseM = "Don't be shy" })

L = DBM:GetModLocalization("Council")
L:SetGeneralLocalization({ name = "Illidari Council" })
L:SetWarningLocalization({ Immune = "Malande is immune to %s for 15 sec" })
L:SetOptionLocalization(healOptions)
L:SetOptionLocalization({ Immune = "Warn when Malande becomes immune to melee attacks or spells" })
L:SetMiscLocalization({
	Gathios = "Gathios the Shatterer",
	Malande = "Lady Malande",
	Zerevor = "High Nethermancer Zerevor",
	Veras = "Veras Darkshadow",
	Melee = "melee attacks",
	Spell = "spells"
})

L = DBM:GetModLocalization("Illidan")
L:SetGeneralLocalization({ name = "Illidan Stormrage" })
L:SetWarningLocalization({
	WarnHuman = "Human form",
	WarnDemon = "Demon form"
})
L:SetTimerLocalization({
	TimerNextHuman = "Human form",
	TimerNextDemon = "Demon form",
	TimerChangeForm = "Changing form"
})
L:SetOptionLocalization(healOptions)
L:SetOptionLocalization({
	WarnHuman = "Announce human form",
	WarnDemon = "Announce demon form",
	TimerNextHuman = "Show time until human form",
	TimerNextDemon = "Show time until demon form",
	TimerChangeForm = "Show time until the form change"
})
L:SetMiscLocalization({
	Pull = "Akama. Your duplicity is hardly surprising.",
	Pullf = "Your reign is over, Illidan",
	Flight = "I will not be touched by rabble such as you!",
	Flames = "Behold the flames of Azzinoth!",
	Eyebeam = "Stare into the eyes of the Betrayer!",
	Demon = "Behold the power... of the demon within!",
	End = "You are not prepared!",
	Phase4 = "Is this it, mortals? Is this all the fury you can muster?"
})
