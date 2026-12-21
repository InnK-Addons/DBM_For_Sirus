local _, Classic = ...

do
	local mod = Classic.New(467, 18, 239)

	mod:SetCreatureID(6910)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 16006 15801"
	)

	local specWarnChainLightning			= mod:NewSpecialWarningInterrupt(16006, "HasInterrupt", nil, nil, 1, 2)
	local specWarnLightningBolt				= mod:NewSpecialWarningInterrupt(15801, false, nil, nil, 1, 2)

	local timerChainLightningCD				= mod:NewAITimer(180, 16006, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerLightningBoltCD				= mod:NewAITimer(180, 15801, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerChainLightningCD:Start(1-delay)
		timerLightningBoltCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 16006 and args:IsSrcTypeHostile() then
			timerChainLightningCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnChainLightning:Show(args.sourceName)
				specWarnChainLightning:Play("kickcast")
			end
		elseif args.spellId == 15801 and args:IsSrcTypeHostile() then
			timerLightningBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnLightningBolt:Show(args.sourceName)
				specWarnLightningBolt:Play("kickcast")
			end
		end
	end
end

if UnitFactionGroup("player") ~= "Alliance" then
	local mod = Classic.New(468, 18, 239)

	mod:SetCreatureID(6906, 6907, 6908)

	mod:SetBossHPInfoToHighest()

	mod:RegisterCombat("combat")
end

do
	local mod = Classic.New(469, 18, 239)

	mod:SetCreatureID(7228)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 8374 11876"
	)

	local warningArcingSmash			= mod:NewSpellAnnounce(8374, 2)
	local warningWarStomp				= mod:NewSpellAnnounce(11876, 2)

	local timerArcingSmashCD			= mod:NewAITimer(180, 8374, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerWarStompCD				= mod:NewAITimer(180, 11876, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerArcingSmashCD:Start(1-delay)
		timerWarStompCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8374 then
			warningArcingSmash:Show()
			timerArcingSmashCD:Start()
		elseif args.spellId == 11876 then
			warningWarStomp:Show()
			timerWarStompCD:Start()
		end
	end
end

do
	local mod = Classic.New(748, 18, 239)

	mod:SetCreatureID(7023)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10072",
		"SPELL_AURA_APPLIED 9941"
	)

	local warningReflection				= mod:NewTargetNoFilterAnnounce(9941, 2)
	local warningSplinteredObsidian		= mod:NewSpellAnnounce(10072, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 10072 and self:AntiSpam(3, 1) then
			warningSplinteredObsidian:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 9941 and self:AntiSpam(3, args.destName) then
			warningReflection:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(470, 18, 239)

	mod:SetCreatureID(7206)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10132 10094"
	)

	local warningSandStorms				= mod:NewSpellAnnounce(10132, 2)

	local timerSandStormsCD				= mod:NewAITimer(180, 10132, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerSandStormsCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args:IsSpellID(10132, 10094) then
			warningSandStorms:Show()
			timerSandStormsCD:Start()
		end
	end
end

do
	local mod = Classic.New(471, 18, 239)

	mod:SetCreatureID(7291)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 6725 3356 11969"
	)

	local warningFireNova				= mod:NewSpellAnnounce(11969, 2)

	local specWarnFlameSpike			= mod:NewSpecialWarningInterrupt(6725, "HasInterrupt", nil, nil, 1, 2)
	local specWarnFlameLash				= mod:NewSpecialWarningInterrupt(3356, "HasInterrupt", nil, nil, 1, 2)

	local timerFireNovaCD				= mod:NewAITimer(180, 11969, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerFireNovaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 6725 then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnFlameSpike:Show(args.sourceName)
				specWarnFlameSpike:Play("kickcast")
			end
		elseif args.spellId == 3356 then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnFlameLash:Show(args.sourceName)
				specWarnFlameLash:Play("kickcast")
			end
		elseif args.spellId == 11969 then
			warningFireNova:Show()
			timerFireNovaCD:Start()
		end
	end
end

do
	local mod = Classic.New(472, 18, 239)

	mod:SetCreatureID(4854)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8292 12167",
		"SPELL_CAST_SUCCESS 6742",
		"SPELL_AURA_APPLIED 6742 9906 3636"
	)

	local warningBloodlust				= mod:NewTargetNoFilterAnnounce(6742, 3)
	local warningReflection				= mod:NewTargetNoFilterAnnounce(9906, 4)
	local warningCrystallineSlumber		= mod:NewTargetNoFilterAnnounce(3636, 4, nil, "RemoveMagic")

	local specWarnChainBolt				= mod:NewSpecialWarningInterrupt(8292, "HasInterrupt", nil, nil, 1, 2)
	local specWarnLightningBolt			= mod:NewSpecialWarningInterrupt(12167, false, nil, nil, 1, 2)

	local timerChainBoltCD				= mod:NewAITimer(180, 8292, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerLightningBoltCD			= mod:NewAITimer(180, 12167, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerBloodlustCD				= mod:NewAITimer(180, 6742, nil, nil, nil, 5, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerChainBoltCD:Start(1-delay)
		timerLightningBoltCD:Start(1-delay)
		timerBloodlustCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8292 and args:IsSrcTypeHostile() then
			timerChainBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnChainBolt:Show(args.sourceName)
				specWarnChainBolt:Play("kickcast")
			end
		elseif args.spellId == 12167 and args:IsSrcTypeHostile() then
			timerLightningBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnLightningBolt:Show(args.sourceName)
				specWarnLightningBolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6742 and args:IsSrcTypeHostile() then
			timerBloodlustCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6742 and args:IsDestTypeHostile() then
			warningBloodlust:Show(args.destName)
		elseif args.spellId == 9906 then
			warningReflection:Show(args.destName)
		elseif args.spellId == 3636 then
			warningCrystallineSlumber:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(473, 18, 239)

	mod:SetCreatureID(2748)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 10252 10258",
		"SPELL_CAST_SUCCESS 6524"
	)

	local warningAwakenEarthenGuardians		= mod:NewSpellAnnounce(10252, 2)
	local warningAwakenVaultWarder			= mod:NewSpellAnnounce(10258, 2)
	local warningGroundTremor				= mod:NewSpellAnnounce(6524, 3)

	local timerAwakenEarthenGuardiansCD		= mod:NewAITimer(180, 10252, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerGroundTremorCD				= mod:NewAITimer(180, 6524, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerAwakenEarthenGuardiansCD:Start(1-delay)
		timerGroundTremorCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 10252 then
			warningAwakenEarthenGuardians:Show()
			timerAwakenEarthenGuardiansCD:Start()
		elseif args.spellId == 10258 then
			warningAwakenVaultWarder:Show()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6524 then
			warningGroundTremor:Show()
			timerGroundTremorCD:Start()
		end
	end
end
