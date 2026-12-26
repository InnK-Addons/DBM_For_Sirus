local _, Classic = ...

do
	local mod = Classic.New(457, 17, 237)

	mod:SetCreatureID(8443)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12889 12888",
		"SPELL_AURA_APPLIED 12889 12888"
	)

	local warningCurseofTongues			= mod:NewTargetNoFilterAnnounce(12889, 2, nil, "RemoveCurse")
	DBM.MindControl:Register(mod, 12888)
	local warningCauseInsanity			= mod:NewTargetNoFilterAnnounce(12888, 4)

	local timerCurseofTonguesCD			= mod:NewAITimer(180, 12889, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
	local timerCauseInsanityCD			= mod:NewAITimer(180, 12888, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerCurseofTonguesCD:Start(1-delay)
		timerCauseInsanityCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12889 then
			timerCurseofTonguesCD:Start()
		elseif args.spellId == 12888 then
			timerCauseInsanityCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12889 then
			warningCurseofTongues:Show(args.destName)
		elseif args.spellId == 12888 then
			warningCauseInsanity:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(458, 17, 237)

	mod:SetCreatureID(5710)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12492 12468 8376 12471",
		"SPELL_CAST_SUCCESS 12479",
		"SPELL_AURA_APPLIED 12479 11639 12493",
		"UNIT_DIED"
	)

	local warningHealingWave				= mod:NewCastAnnounce(12492, 2)
	local warningEarthgrabTotem				= mod:NewSpellAnnounce(8376, 2)
	local warningFlamestrike				= mod:NewCastAnnounce(12468, 2)
	local warningHexofJammalan				= mod:NewTargetNoFilterAnnounce(12479, 2)

	local warningCurseofWeakness			= mod:NewTargetNoFilterAnnounce(12493, 2, nil, "RemoveCurse")
	local warningShadowWordPain				= mod:NewTargetNoFilterAnnounce(11639, 2, nil, "RemoveMagic")

	local specWarnHexofJammalan				= mod:NewSpecialWarningYou(12479, nil, nil, nil, 1, 2)
	local yellHexofJammalan					= mod:NewYell(12479)

	local specWarnShadowBolt				= mod:NewSpecialWarningInterrupt(12471, "HasInterrupt", nil, nil, 1, 2)

	local timerEarthgrabTotemCD				= mod:NewAITimer(180, 8376, nil, nil, nil, 1)
	local timerHexofJammalanCD				= mod:NewAITimer(180, 12479, nil, nil, nil, 3)

	local timerShadowBoltCD					= mod:NewAITimer(180, 12471, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)

		timerEarthgrabTotemCD:Start(1-delay)
		timerHexofJammalanCD:Start(1-delay)
		timerShadowBoltCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12492 and args:IsSrcTypeHostile() then
			warningHealingWave:Show()

		elseif args.spellId == 12468 and args:IsSrcTypeHostile() then
			warningFlamestrike:Show()
		elseif args.spellId == 8376 and args:IsSrcTypeHostile() then
			warningEarthgrabTotem:Show()
			timerEarthgrabTotemCD:Start()
		elseif args.spellId == 12471 and args:IsSrcTypeHostile() then
			timerShadowBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnShadowBolt:Show(args.sourceName)
				specWarnShadowBolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12479 then
			timerHexofJammalanCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12479 then
			if args:IsPlayer() then
				specWarnHexofJammalan:Show()
				specWarnHexofJammalan:Play("targetyou")
				yellHexofJammalan:Yell()

			else
				warningHexofJammalan:Show(args.destName)
			end
		elseif args.spellId == 11639 and args:IsDestTypePlayer() then
			warningShadowWordPain:Show(args.destName)
		elseif args.spellId == 12493 and args:IsDestTypePlayer() then
			warningCurseofWeakness:Show(args.destName)
		end
	end

	function mod:UNIT_DIED(args)
		if self:GetCIDFromGUID(args.destGUID) == 5711 then
			timerShadowBoltCD:Stop()
		end
	end
end

do
	local mod = Classic.New("Dreamscythe", 17)

	mod:SetCreatureID(5721)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12882 12884"
	)

	local warnWingFlap						= mod:NewSpellAnnounce(12882, 2)
	local warnAcidBreath					= mod:NewSpellAnnounce(12884, 2)

	local timerWingFlapCD					= mod:NewAITimer(180, 12882, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerAcidBreathCD					= mod:NewAITimer(180, 12884, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerWingFlapCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12882 and args:IsSrcTypeHostile() then
			warnWingFlap:Show()
			timerWingFlapCD:Start()
		elseif args.spellId == 12884 then
			warnAcidBreath:Show()
			timerAcidBreathCD:Start()
		end
	end
end

do
	local mod = Classic.New("Weaver", 17)

	mod:SetCreatureID(5720)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12882 12884"
	)

	local warnWingFlap						= mod:NewSpellAnnounce(12882, 2)
	local warnAcidBreath					= mod:NewSpellAnnounce(12884, 2)

	local timerWingFlapCD					= mod:NewAITimer(180, 12882, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerAcidBreathCD					= mod:NewAITimer(180, 12884, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerWingFlapCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12882 and args:IsSrcTypeHostile() then
			warnWingFlap:Show()
			timerWingFlapCD:Start()
		elseif args.spellId == 12884 then
			warnAcidBreath:Show()
			timerAcidBreathCD:Start()
		end
	end
end

do
	local mod = Classic.New("Morphaz", 17)

	mod:SetCreatureID(5719)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12882 12884"
	)

	local warnWingFlap						= mod:NewSpellAnnounce(12882, 2)
	local warnAcidBreath					= mod:NewSpellAnnounce(12884, 2)

	local timerWingFlapCD					= mod:NewAITimer(180, 12882, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerAcidBreathCD					= mod:NewAITimer(180, 12884, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerWingFlapCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12882 and args:IsSrcTypeHostile() then
			warnWingFlap:Show()
			timerWingFlapCD:Start()
		elseif args.spellId == 12884 then
			warnAcidBreath:Show()
			timerAcidBreathCD:Start()
		end
	end
end

do
	local mod = Classic.New("Hazzas", 17)

	mod:SetCreatureID(5722)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12882 12884"
	)

	local warnWingFlap						= mod:NewSpellAnnounce(12882, 2)
	local warnAcidBreath					= mod:NewSpellAnnounce(12884, 2)

	local timerWingFlapCD					= mod:NewAITimer(180, 12882, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerAcidBreathCD					= mod:NewAITimer(180, 12884, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerWingFlapCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12882 and args:IsSrcTypeHostile() then
			warnWingFlap:Show()
			timerWingFlapCD:Start()
		elseif args.spellId == 12884 then
			warnAcidBreath:Show()
			timerAcidBreathCD:Start()
		end
	end
end

do
	local mod = Classic.New(463, 17, 237)

	mod:SetCreatureID(5709)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12890 12533 24375",
		"SPELL_AURA_APPLIED 12890"
	)

	local warningDeepSlumber			= mod:NewTargetNoFilterAnnounce(12890, 2)
	local warningAcidBreath				= mod:NewSpellAnnounce(12533, 2)
	local warningWarStomp				= mod:NewSpellAnnounce(24375, 2)

	local timerDeepSlumberCD			= mod:NewAITimer(180, 12890, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerAcidBreathCD				= mod:NewAITimer(180, 12533, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerWarStompCD				= mod:NewAITimer(180, 24375, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerDeepSlumberCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
		timerWarStompCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12890 then
			timerDeepSlumberCD:Start()
		elseif args.spellId == 12533 then
			warningAcidBreath:Show()
			timerAcidBreathCD:Start()
		elseif args.spellId == 24375 and args:IsSrcTypeHostile() then
			warningWarStomp:Show()
			timerWarStompCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12890 then
			warningDeepSlumber:Show(args.destName)
		end
	end
end
