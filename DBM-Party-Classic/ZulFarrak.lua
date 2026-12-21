local _, Classic = ...

do
	local mod = Classic.New(483, 20, 241)

	mod:SetCreatureID(7273)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 11836",
		"SPELL_CAST_SUCCESS 11902",
		"SPELL_AURA_APPLIED 11836"
	)

	local warningFreezeSolid			= mod:NewTargetNoFilterAnnounce(11836, 2)
	local warningSlam					= mod:NewSpellAnnounce(11902, 2)

	local timerFreezeSolidCD			= mod:NewAITimer(180, 11836, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerSlamCD					= mod:NewAITimer(180, 11902, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerFreezeSolidCD:Start(1-delay)
		timerSlamCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 11836 and args:IsSrcTypeHostile() then
			timerFreezeSolidCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 11836 and args:IsDestTypePlayer() then
			warningFreezeSolid:Show(args.destName)
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11902 and args:IsSrcTypeHostile() then
			warningSlam:Show()
			timerSlamCD:Start()
		end
	end
end

do
	local mod = Classic.New(484, 20, 241)

	mod:SetCreatureID(8127)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 11895 15982 4971 8376",
		"SPELL_CAST_SUCCESS 11894"
	)

	local warningEarthgrabTotem			= mod:NewSpellAnnounce(8376, 2)
	local warningHealingWard			= mod:NewSpellAnnounce(4971, 4)

	local specWarnHealingWaveSelf			= mod:NewSpecialWarningInterrupt(11895, "HasInterrupt", nil, nil, 1, 2)
	local specWarnHealingWaveAlly			= mod:NewSpecialWarningInterrupt(15982, "HasInterrupt", nil, nil, 1, 2)
	local specWarnMinions					= mod:NewSpecialWarningSwitch(11894, "Dps", nil, nil, 1, 2)

	local timerHealingWaveSelfCD			= mod:NewAITimer(180, 11895, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingWaveAllyCD			= mod:NewAITimer(180, 15982, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerMinionsCD					= mod:NewAITimer(180, 11894, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)

	function mod:OnCombatStart(delay)
		timerHealingWaveSelfCD:Start(1-delay)
		timerHealingWaveAllyCD:Start(1-delay)
		timerMinionsCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 11895 then
			timerHealingWaveSelfCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHealingWaveSelf:Show(args.sourceName)
				specWarnHealingWaveSelf:Play("kickcast")
			end
		elseif args.spellId == 15982 and args:IsSrcTypeHostile() then
			timerHealingWaveAllyCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHealingWaveAlly:Show(args.sourceName)
				specWarnHealingWaveAlly:Play("kickcast")
			end
		elseif args.spellId == 8376 and args:IsSrcTypeHostile() then
			warningEarthgrabTotem:Show()
		elseif args.spellId == 4971 and args:IsSrcTypeHostile() then
			warningHealingWard:Show()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11894 then
			specWarnMinions:Show()
			specWarnMinions:Play("killmob")
			timerMinionsCD:Start()
		end
	end
end

do
	local mod = Classic.New(485, 20, 241)

	mod:SetCreatureID(7272)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 11089",
		"SPELL_AURA_APPLIED 8600"
	)

	local warningFeveredPlague			= mod:NewTargetNoFilterAnnounce(8600, 2, nil, "RemoveDisease")
	local warningThekaTransoform		= mod:NewSpellAnnounce(11089, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11089 then
			warningThekaTransoform:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8600 and args:IsDestTypePlayer() and self:CheckDispelFilter() then
			warningFeveredPlague:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(486, 20, 241)

	mod:SetCreatureID(7271)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12491 15245",
		"SPELL_CAST_SUCCESS 11086"
	)

	local warningWardZumrah				= mod:NewSpellAnnounce(11086, 2)

	local specWarnHealingWave			= mod:NewSpecialWarningInterrupt(12491, "HasInterrupt", nil, nil, 1, 2)
	local specWarnShadowBoltVolley		= mod:NewSpecialWarningInterrupt(15245, "HasInterrupt", nil, nil, 1, 2)

	local timerWardZumrahCD				= mod:NewAITimer(180, 11086, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerHealingWaveCD			= mod:NewAITimer(180, 12491, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerShadowBoltVolleyCD		= mod:NewAITimer(180, 15245, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerWardZumrahCD:Start(1-delay)
		timerHealingWaveCD:Start(1-delay)
		timerShadowBoltVolleyCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12491 and args:IsSrcTypeHostile() then
			timerHealingWaveCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHealingWave:Show(args.sourceName)
				specWarnHealingWave:Play("kickcast")
			end
		elseif args.spellId == 15245 and args:IsSrcTypeHostile() then
			timerShadowBoltVolleyCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnShadowBoltVolley:Show(args.sourceName)
				specWarnShadowBoltVolley:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11086 then
			warningWardZumrah:Show()
			timerWardZumrahCD:Start()
		end
	end
end

do
	local mod = Classic.New("HydromancerVelrath", 20)

	mod:SetCreatureID(7795)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12491"
	)

	local specWarnHealingWave			= mod:NewSpecialWarningInterrupt(12491, "HasInterrupt", nil, nil, 1, 2)

	local timerHealingWaveCD			= mod:NewAITimer(180, 12491, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerHealingWaveCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12491 and args:IsSrcTypeHostile() then
			timerHealingWaveCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHealingWave:Show(args.sourceName)
				specWarnHealingWave:Play("kickcast")
			end
		end
	end
end

do
	local mod = Classic.New(487, 20, 241)

	mod:SetCreatureID(7796, 7275)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8362 12039",
		"SPELL_CAST_SUCCESS 13704",
		"SPELL_AURA_APPLIED 8600",
		"UNIT_DIED"
	)

	local warningFeveredPlague			= mod:NewTargetNoFilterAnnounce(8600, 2, nil, "RemoveDisease")

	local specWarnRenew					= mod:NewSpecialWarningInterrupt(8362, "HasInterrupt", nil, nil, 1, 2)
	local specWarnHeal					= mod:NewSpecialWarningInterrupt(12039, "HasInterrupt", nil, nil, 1, 2)

	local timerRenewCD					= mod:NewAITimer(180, 8362, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealCD					= mod:NewAITimer(180, 12039, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerPsychicScreamCD			= mod:NewAITimer(180, 13704, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerRenewCD:Start(1-delay)
		timerHealCD:Start(1-delay)
		timerPsychicScreamCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8362 and args:IsSrcTypeHostile() then
			timerRenewCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnRenew:Show(args.sourceName)
				specWarnRenew:Play("kickcast")
			end
		elseif args.spellId == 12039 and args:IsSrcTypeHostile() then
			timerHealCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHeal:Show(args.sourceName)
				specWarnHeal:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 13704 and args:IsSrcTypeHostile() then
			timerPsychicScreamCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8600 and args:IsDestTypePlayer() and self:CheckDispelFilter() then
			warningFeveredPlague:Show(args.destName)
		end
	end

	function mod:UNIT_DIED(args)
		if self:GetCIDFromGUID(args.destGUID) == 7275 then
			timerRenewCD:Stop()
			timerHealCD:Stop()
			timerPsychicScreamCD:Stop()
		end
	end
end

do
	local mod = Classic.New(489, 20, 241)

	mod:SetCreatureID(7267)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8269"
	)

	local warningEnrage			= mod:NewTargetNoFilterAnnounce(8269, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8269 and args:IsDestTypePlayer() then
			warningEnrage:Show(args.destName)
		end
	end
end
