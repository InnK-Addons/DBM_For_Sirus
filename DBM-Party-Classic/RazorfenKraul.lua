local _, Classic = ...

do
	local mod = Classic.New("Roogug", 11)

	mod:SetCreatureID(6168)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 8270"
	)

	local warningSummonEarthRumbler		= mod:NewSpellAnnounce(8270, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8270 then
			warningSummonEarthRumbler:Show()
		end
	end
end

do
	local mod = Classic.New("AggemThorncurse", 11)

	mod:SetCreatureID(4424)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 14900",
		"SPELL_CAST_SUCCESS 8286"
	)

	local warningSummonBoar		= mod:NewSpellAnnounce(8286, 2)

	local specWarnHeal			= mod:NewSpecialWarningInterrupt(14900, "HasInterrupt", nil, nil, 1, 2)

	local timerSummonBoarCD		= mod:NewAITimer(180, 8286, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerHealCD			= mod:NewAITimer(180, 14900, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart()

	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 14900 and args:IsSrcTypeHostile() then
			timerHealCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHeal:Show(args.sourceName)
				specWarnHeal:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8286 then
			warningSummonBoar:Show()
			timerSummonBoarCD:Start()
		end
	end
end

do
	local mod = Classic.New("DeathSpeakerJargba", 11)

	mod:SetCreatureID(4428)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 14515",
		"SPELL_CAST_SUCCESS 14515",
		"SPELL_AURA_APPLIED 14515"
	)

	DBM.MindControl:Register(mod, 14515)
	local warningMCCast			= mod:NewCastAnnounce(14515, 3)
	local warningMC				= mod:NewTargetNoFilterAnnounce(14515, 4, nil, false, 2)

	local timerMCCD				= mod:NewAITimer(180, 14515, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)

	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 14515 then
			warningMCCast:Show()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 14515 then
			timerMCCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 14515 then
			warningMC:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("OverlordRamtusk", 11)

	mod:SetCreatureID(4420)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8259"
	)

	local warningWhirlingBarrage		= mod:NewCastAnnounce(8259, 2)

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8259 and self:AntiSpam(3, 1) then
			warningWhirlingBarrage:Show()
		end
	end
end

do
	local mod = Classic.New("AgathelostheRaging", 11)

	mod:SetCreatureID(4422)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8269"
	)

	local warningEnrage				= mod:NewTargetNoFilterAnnounce(8269, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8269 and args:IsDestTypeHostile() then
			warningEnrage:Show(args.destName)
		end
	end
end

Classic.Track("BlindHunter", 11, nil, 4425)

do
	local mod = Classic.New("EarthcallerHalmgar", 11)

	mod:SetCreatureID(4842)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 8270"
	)

	local warningSummonEarthRumbler		= mod:NewSpellAnnounce(8270, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8270 then
			warningSummonEarthRumbler:Show()
		end
	end
end

do
	local mod = Classic.New("CharlgaRazorflank", 11)

	mod:SetCreatureID(4421)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8292",
		"SPELL_CAST_SUCCESS 8358",
		"SPELL_AURA_APPLIED 8361"
	)

	local warningPurity				= mod:NewTargetNoFilterAnnounce(8361, 2)
	local warningManaSpike			= mod:NewSpellAnnounce(8358, 2)

	local specWarnChainBolt			= mod:NewSpecialWarningInterrupt(8292, "HasInterrupt", nil, nil, 1, 2)

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8292 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnChainBolt:Show(args.sourceName)
				specWarnChainBolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8358 then
			warningManaSpike:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8361 then
			warningPurity:Show(args.destName)
		end
	end
end
