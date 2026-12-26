local _, Classic = ...

do
	local mod = Classic.New("Tutenkash", 10)

	mod:SetCreatureID(7355)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12255 12252",
		"SPELL_AURA_APPLIED 12255"
	)

	local warningCurseofTut				= mod:NewTargetNoFilterAnnounce(12255, 2, nil, "RemoveCurse")
	local warningWebSpray				= mod:NewSpellAnnounce(12252, 2)

	local timerCurseofTutCD				= mod:NewAITimer(180, 12255, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
	local timerWebSprayCD				= mod:NewAITimer(180, 12252, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerCurseofTutCD:Start(1-delay)
		timerWebSprayCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12255 then
			timerCurseofTutCD:Start()
		elseif args.spellId == 12252 then
			warningWebSpray:Show()
			timerWebSprayCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12255 and self:CheckDispelFilter() then
			warningCurseofTut:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("MordreshFireEye", 10)

	mod:SetCreatureID(7357)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12466",
		"SPELL_CAST_SUCCESS 12470"
	)

	local warningFireNova			= mod:NewSpellAnnounce(12470, 2)

	local specWarnFireball			= mod:NewSpecialWarningInterrupt(12466, "HasInterrupt", nil, nil, 1, 2)

	local timerFireballCD			= mod:NewAITimer(180, 12466, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerFireNovaCD			= mod:NewAITimer(180, 12470, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)

	function mod:OnCombatStart(delay)
		timerFireballCD:Start(1-delay)
		timerFireNovaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12466 and args:IsSrcTypeHostile() then
			timerFireballCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnFireball:Show(args.sourceName)
				specWarnFireball:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12470 then
			warningFireNova:Show()
			timerFireNovaCD:Start()
		end
	end
end

do
	local mod = Classic.New("Glutton", 10)

	mod:SetCreatureID(8567)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12795"
	)

	local warningEnrage					= mod:NewSpellAnnounce(12795, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12795 and args:IsSrcTypeHostile() then
			warningEnrage:Show()
		end
	end
end

do
	local mod = Classic.New("Ragglesnout", 10)

	mod:SetCreatureID(7354)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12039 7645",
		"SPELL_AURA_APPLIED 7645"
	)

	DBM.MindControl:Register(mod, 7645)
	local warningDominateMind			= mod:NewTargetNoFilterAnnounce(7645, 2)

	local specWarnHeal					= mod:NewSpecialWarningInterrupt(12039, "HasInterrupt", nil, nil, 1, 2)

	local timerHealCD					= mod:NewAITimer(180, 12039, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerDominateMindCD			= mod:NewAITimer(180, 7645, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerHealCD:Start(1-delay)
		timerDominateMindCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12039 and args:IsSrcTypeHostile() then
			timerHealCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHeal:Show(args.sourceName)
				specWarnHeal:Play("kickcast")
			end
		elseif args.spellId == 7645 then
			timerDominateMindCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7645 then
			warningDominateMind:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("AmnennartheColdbringer", 10)

	mod:SetCreatureID(7358)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12675",
		"SPELL_CAST_SUCCESS 13009 12642"
	)

	local warningAmnennarsWrath			= mod:NewSpellAnnounce(13009, 2)

	local specWarnFrostbolt				= mod:NewSpecialWarningInterrupt(12675, "HasInterrupt", nil, nil, 1, 2)
	local specWarnFrostSpectres			= mod:NewSpecialWarningSwitch(13322, "-Healer", nil, nil, 1, 2)

	local timerAmnennarsWrathCD			= mod:NewAITimer(180, 13009, nil, nil, nil, 2)
	local timerFrostboltCD				= mod:NewAITimer(180, 12675, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerSummonFrostSpectresCD	= mod:NewAITimer(180, 13322, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)

	function mod:OnCombatStart(delay)
		timerAmnennarsWrathCD:Start(1-delay)
		timerFrostboltCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12675 and args:IsSrcTypeHostile()  then
			timerFrostboltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnFrostbolt:Show(args.sourceName)
				specWarnFrostbolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 13009 then
			warningAmnennarsWrath:Show()
			timerAmnennarsWrathCD:Start()
		elseif args.spellId == 12642 then
			specWarnFrostSpectres:Show()
			specWarnFrostSpectres:Play("killmob")
			timerSummonFrostSpectresCD:Start()
		end
	end
end

do
	local mod = Classic.New("PlaguemawtheRotting", 10)

	mod:SetCreatureID(7356)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12946",
		"SPELL_AURA_APPLIED 12946 11442"
	)

	local warningWitheredTouch			= mod:NewTargetNoFilterAnnounce(11442, 2, nil, "RemoveDisease")

	local specWarnPutridStench			= mod:NewSpecialWarningDispel(12946, "RemoveDisease", nil, nil, 1, 2)

	local timerPutridStenchCD			= mod:NewAITimer(180, 12946, nil, nil, nil, 5, nil, DBM_COMMON_L.DISEASE_ICON)

	function mod:OnCombatStart(delay)
		timerPutridStenchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12946 then
			timerPutridStenchCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12946 and self:CheckDispelFilter() then
			specWarnPutridStench:Show(args.destName)
			specWarnPutridStench:Play("helpdispel")
		elseif args.spellId == 11442 and self:CheckDispelFilter() then
			warningWitheredTouch:Show(args.destName)
		end
	end
end
