local _, Classic = ...

do
	local mod = Classic.New("RhahkZor", 5)

	mod:SetCreatureID(644)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 6304",
		"SPELL_AURA_APPLIED 6304"
	)

	local warningSlam			= mod:NewTargetNoFilterAnnounce(6304, 2)

	local timerSlamCD			= mod:NewAITimer(180, 6304, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerSlamCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6304 then
			timerSlamCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6304 then
			warningSlam:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("MinerJohnson", 5)

	mod:SetCreatureID(3586)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12097",
		"SPELL_AURA_APPLIED 12097"
	)

	local warningPierceArmor			= mod:NewTargetNoFilterAnnounce(12097, 2)

	local timerPierceArmorCD			= mod:NewAITimer(180, 12097, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerPierceArmorCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12097 then
			timerPierceArmorCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12097 then
			warningPierceArmor:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("SneedsShredder", 5)

	mod:SetCreatureID(642, 643)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7399 6713 5141",
		"SPELL_AURA_APPLIED 7399 6713"
	)

	local warningFear			= mod:NewTargetNoFilterAnnounce(7399, 2)
	local warningDisarm			= mod:NewTargetNoFilterAnnounce(6713, 2)
	local warningEjectSneed		= mod:NewSpellAnnounce(5141, 2)

	local timerFearCD			= mod:NewAITimer(180, 7399, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerDisarmCD			= mod:NewAITimer(180, 6713, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerFearCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7399 and args:IsSrcTypeHostile() then
			timerFearCD:Start()
		elseif args.spellId == 6713 and args:IsSrcTypeHostile() then
			timerDisarmCD:Start()
		elseif args.spellId == 5141 then
			warningEjectSneed:Show()
			timerFearCD:Stop()
			timerDisarmCD:Start(1)
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7399 and args:IsDestTypePlayer() then
			warningFear:Show(args.destName)
		elseif args.spellId == 6713 and args:IsDestTypePlayer() then
			warningDisarm:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Gilnid", 5)

	mod:SetCreatureID(1763)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 5213",
		"SPELL_AURA_APPLIED 5213"
	)

	local warningMoltenMetal	= mod:NewTargetNoFilterAnnounce(5213, 2)

	local timerMoltenMetalCD	= mod:NewAITimer(180, 5213, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerMoltenMetalCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 5213 then
			timerMoltenMetalCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 5213 then
			warningMoltenMetal:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("MrSmite", 5)

	mod:SetCreatureID(646)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 6432",
		"SPELL_AURA_APPLIED 6435 6264"
	)

	local warningSmiteSlam		= mod:NewTargetNoFilterAnnounce(6435, 2)
	local warningNimbleReflexes	= mod:NewTargetNoFilterAnnounce(6264, 2)

	local timerSmiteStomp		= mod:NewBuffFadesTimer(10, 6432, nil, nil, nil, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6432 then
			timerSmiteStomp:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6435 then
			warningSmiteSlam:Show(args.destName)
		elseif args.spellId == 6264 then
			warningNimbleReflexes:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("CaptainGreenskin", 5)

	mod:SetCreatureID(647)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 5208",
		"SPELL_AURA_APPLIED 5208"
	)

	local warningPoisonedHarpoon		= mod:NewTargetNoFilterAnnounce(5208, 2, nil, "RemovePoison")

	local timerPoisonedHarpoonCD		= mod:NewAITimer(30, 5208, nil, "RemovePoison", nil, 5, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerPoisonedHarpoonCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 5208 then
			timerPoisonedHarpoonCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 5208 then
			warningPoisonedHarpoon:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("EdwinVanCleef", 5)

	mod:SetCreatureID(639)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 5200",
		"SPELL_AURA_APPLIED 3391"
	)

	local warningThrash					= mod:NewSpellAnnounce(3391, 3)
	local warningAllies					= mod:NewSpellAnnounce(5200, 3)

	local timerTrashD					= mod:NewAITimer(180, 3391, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerTrashD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 5200 and self:AntiSpam(3, 1) then
			warningAllies:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 3391 and args:IsDestTypeHostile() then
			warningThrash:Show()
			timerTrashD:Start()
		end
	end
end

do
	local mod = Classic.New("Cookie", 5)

	mod:SetCreatureID(645)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 5174"
	)

	local specWarnHeal			= mod:NewSpecialWarningInterrupt(5174, "HasInterrupt", nil, nil, 1, 2)

	local timerHealCD			= mod:NewAITimer(180, 5174, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerHealCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 5174 then
			timerHealCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHeal:Show(args.sourceName)
				specWarnHeal:Play("kickcast")
			end
		end
	end
end
