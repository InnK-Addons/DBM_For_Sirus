local _, Classic = ...

do
	local mod = Classic.New(474, 19, 240)

	mod:SetCreatureID(3671)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040 23381",
		"SPELL_AURA_APPLIED 8040"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)
	local warningHealingTouch			= mod:NewCastAnnounce(23381, 2)

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	local timerDruidsSlumberCD			= mod:NewAITimer(180, 8040, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingTouchCD			= mod:NewAITimer(180, 23381, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerDruidsSlumberCD:Start(1-delay)
		timerHealingTouchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		elseif args.spellId == 23381 and args:IsSrcTypeHostile() then
			warningHealingTouch:Show()
			timerHealingTouchCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(476, 19, 240)

	mod:SetCreatureID(3670)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040 23381",
		"SPELL_AURA_APPLIED 8040"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)
	local warningHealingTouch			= mod:NewCastAnnounce(23381, 2)

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	local timerDruidsSlumberCD			= mod:NewAITimer(180, 8040, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingTouchCD			= mod:NewAITimer(180, 23381, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerDruidsSlumberCD:Start(1-delay)
		timerHealingTouchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		elseif args.spellId == 23381 and args:IsSrcTypeHostile() then
			warningHealingTouch:Show()
			timerHealingTouchCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(475, 19, 240)

	mod:SetCreatureID(3669)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040 23381",
		"SPELL_CAST_SUCCESS 7965 17330",
		"SPELL_AURA_APPLIED 8040 17330"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)
	local warningHealingTouch			= mod:NewCastAnnounce(23381, 2)
	local warningPoison					= mod:NewTargetNoFilterAnnounce(17330, 2, nil, "RemovePoison")

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	local timerDruidsSlumberCD			= mod:NewAITimer(180, 8040, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingTouchCD			= mod:NewAITimer(180, 23381, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerPoisonCD					= mod:NewAITimer(180, 17330, nil, "RemovePoison", nil, 5, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerDruidsSlumberCD:Start(1-delay)
		timerHealingTouchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		elseif args.spellId == 23381 and args:IsSrcTypeHostile() then
			warningHealingTouch:Show()
			timerHealingTouchCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7965 then
			timerDruidsSlumberCD:Stop()
			timerHealingTouchCD:Stop()
			timerPoisonCD:Start(1)
		elseif args.spellId == 17330 and args:IsSrcTypeHostile() then
			timerPoisonCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		elseif args.spellId == 17330 and args:IsDestTypePlayer() and self:CheckDispelFilter() then
			warningPoison:Show(args.destName)
		end
	end
end

Classic.Track(477, 19, 240, 3653)

do
	local mod = Classic.New(478, 19, 240)

	mod:SetCreatureID(3674)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 6254"
	)

	local timerChainedBoltCD			= mod:NewAITimer(180, 6254, nil, nil, nil, 3)

	mod:AddRangeFrameOption(10, 6254)

	function mod:OnCombatStart(delay)
		timerChainedBoltCD:Start(1-delay)
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(10)
		end
	end

	function mod:OnCombatEnd()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 6254 and args:IsSrcTypeHostile() then
			timerChainedBoltCD:Start()
		end
	end
end

do
	local mod = Classic.New(479, 19, 240)

	mod:SetCreatureID(3673)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040 23381",
		"SPELL_AURA_APPLIED 8040"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)
	local warningHealingTouch			= mod:NewCastAnnounce(23381, 2)

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	local timerDruidsSlumberCD			= mod:NewAITimer(180, 8040, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingTouchCD			= mod:NewAITimer(180, 23381, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerDruidsSlumberCD:Start(1-delay)
		timerHealingTouchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		elseif args.spellId == 23381 and args:IsSrcTypeHostile() then
			warningHealingTouch:Show()
			timerHealingTouchCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(480, 19, 240)

	mod:SetCreatureID(5775)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8142"
	)

	local warnVines			= mod:NewSpellAnnounce(8142, 2)

	local timerVinesCD		= mod:NewAITimer(180, 8142, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerVinesCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8142 and args:IsDestTypePlayer() then
			warnVines:Show(args.sourceName)
			timerVinesCD:Start()
		end
	end
end

do
	local mod = Classic.New(481, 19, 240)

	mod:SetCreatureID(3654)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 7967",
		"SPELL_CAST_SUCCESS 7399 8150",
		"SPELL_AURA_APPLIED 7399"
	)

	local warningNaralexsNightmare		= mod:NewTargetNoFilterAnnounce(7967, 2)
	local warningTerrify				= mod:NewTargetNoFilterAnnounce(7399, 2)

	local specWarnNaralexsNightmare		= mod:NewSpecialWarningInterrupt(7967, "HasInterrupt", nil, nil, 1, 2)

	local timerNaralexsNightmareCD		= mod:NewAITimer(180, 7967, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerTerrifyCD				= mod:NewAITimer(180, 7399, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerThundercrackCD			= mod:NewAITimer(180, 8150, nil, nil, nil, 2, nil, DBM_COMMON_L.HEALER_ICON)

	function mod:OnCombatStart(delay)
		timerNaralexsNightmareCD:Start(1-delay)
		timerTerrifyCD:Start(1-delay)
		timerThundercrackCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 7967 then
			if args.destName then warningNaralexsNightmare:Show(args.destName) end
			timerNaralexsNightmareCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnNaralexsNightmare:Show(args.sourceName)
				specWarnNaralexsNightmare:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7399 then
			timerTerrifyCD:Start()
		elseif args.spellId == 8150 then
			timerThundercrackCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7399 then
			warningTerrify:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("DeviateFaerie", 19)

	mod:SetCreatureID(5912)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040",
		"SPELL_AURA_APPLIED 8040"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		end
	end
end
