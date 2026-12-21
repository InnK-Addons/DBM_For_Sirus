local _, Classic = ...

Classic.Track(419, 7, 231, 7361)

do
	local mod = Classic.New(420, 7, 231)

	mod:SetCreatureID(7079)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 21687"
	)

	local warningToxicVolley			= mod:NewSpellAnnounce(21687, 2, nil, "Healer|RemovePoison")

	local timerToxicVolleyCD			= mod:NewAITimer(180, 21687, nil, nil, nil, 3, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerToxicVolleyCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 21687 then
			warningToxicVolley:Show()
			timerToxicVolleyCD:Start()
		end
	end
end

do
	local mod = Classic.New(421, 7, 231)

	mod:SetCreatureID(6235)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 11082 11085",
		"SPELL_CAST_SUCCESS 11084"
	)

	local warningShock				= mod:NewSpellAnnounce(11084, 2, nil, "Tank|Healer")

	local specWarnMegavolt			= mod:NewSpecialWarningInterrupt(11082, "HasInterrupt", nil, nil, 1, 2)
	local specWarnChainBolt			= mod:NewSpecialWarningInterrupt(11085, "HasInterrupt", nil, nil, 1, 2)

	local timerMegavoltCD			= mod:NewAITimer(180, 11082, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerChainBoltCD			= mod:NewAITimer(180, 11085, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerShockCD				= mod:NewAITimer(180, 11084, nil, "Tank|Healer", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerMegavoltCD:Start(1-delay)
		timerChainBoltCD:Start(1-delay)
		timerShockCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 11082 then
			timerMegavoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnMegavolt:Show(args.sourceName)
				specWarnMegavolt:Play("kickcast")
			end
		elseif args.spellId == 11085 then
			timerChainBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnChainBolt:Show(args.sourceName)
				specWarnChainBolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11084 then
			warningShock:Show()
			timerShockCD:Start()
		end
	end
end

do
	local mod = Classic.New(418, 7, 231)

	mod:SetCreatureID(6229)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10887 8374"
	)

	local specWarnCrowdPummel			= mod:NewSpecialWarningSpell(10887, "Melee", nil, nil, 2, 2)

	local timerCrowdPummelCD			= mod:NewAITimer(180, 10887, nil, nil, nil, 2)

	local timerArcingSmashD				= mod:NewAITimer(180, 8374, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerCrowdPummelCD:Start(1-delay)
		timerArcingSmashD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 10887 then
			specWarnCrowdPummel:Show()
			specWarnCrowdPummel:Play("carefly")
			timerCrowdPummelCD:Start()
		elseif args.spellId == 8374 then
			timerArcingSmashD:Start()
		end
	end
end

do
	local mod = Classic.New(422, 7, 231)
	local L		= mod:GetLocalizedStrings()

	mod:SetCreatureID(7800)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10101 11130",
		"CHAT_MSG_MONSTER_YELL"
	)

	local warningKnockAway			= mod:NewSpellAnnounce(10101, 2)
	local warningActivateBomb		= mod:NewSpellAnnounce(11511, 2)

	local timerKnockAwayCD			= mod:NewAITimer(180, 10101, nil, nil, nil, 2)
	local timerActivateBomb			= mod:NewNextTimer(30, 11511, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerKnockAwayCD:Start(1-delay)
		timerActivateBomb:Start(-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args:IsSpellID(10101, 11130) then
			warningKnockAway:Show()
			timerKnockAwayCD:Start()
		end
	end

	function mod:CHAT_MSG_MONSTER_YELL(msg)
		if msg == L.YellBomb and self:AntiSpam(3, 1) then
			warningActivateBomb:Show()
			timerActivateBomb:Start()
		end
	end
end
