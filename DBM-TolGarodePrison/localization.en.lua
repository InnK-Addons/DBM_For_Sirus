local L = DBM:GetModLocalization("Gogonash")
L:SetGeneralLocalization { name = "Gogonash" }
L:SetOptionLocalization {
	SetIconMarkofFilthTargets = "Set icons on $spell:317544 targets",
	AnnounceMarkofFilth = "Announce targets of $spell:317544",
	BossHealthFrame = "Show boss health"
}
L:SetMiscLocalization { MarkofFilthIcon = "Mark of Filth {rt%d} on %s" }

L = DBM:GetModLocalization("Ctrax")
L:SetGeneralLocalization { name = "Ctrax the Mind Devourer" }
L:SetWarningLocalization { Immersion = "Run into the shadow well!" }
L:SetOptionLocalization {
	BossHealthFrame = "Show boss health",
	PowerPercent = "Boss energy",
	Immersion = "Warn to enter the shadow well for $spell:317604"
}
L:SetMiscLocalization { PowerPercent = "Boss energy" }

L = DBM:GetModLocalization("MagicEater")
L:SetGeneralLocalization { name = "Magic Devourer" }
L:SetMiscLocalization { Puk = "The Devourer snaps its jaws furiously!" }
