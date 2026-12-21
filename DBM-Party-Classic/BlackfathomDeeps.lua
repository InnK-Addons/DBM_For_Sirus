local _, Classic = ...

do
	local mod = Classic.New("GhamooRa", 1)

	mod:SetCreatureID(4887)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 5568"
	)

	local warningTrample			= mod:NewSpellAnnounce(5568, 2)

	local timerTrampleCD			= mod:NewAITimer(180, 5568, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerTrampleCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 5568 then
			warningTrample:Show()
			timerTrampleCD:Start()
		end
	end
end

do
	local mod = Classic.New("LadySerevess", 1)

	mod:SetCreatureID(4831)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 246",
		"SPELL_AURA_APPLIED 246"
	)

	local warningSlow			= mod:NewTargetNoFilterAnnounce(246, 2)

	local timerSlowCD			= mod:NewAITimer(180, 246, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerSlowCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 246 and args:IsSrcTypeHostile() then
			timerSlowCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 246 and args:IsDestTypePlayer() then
			warningSlow:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Gelihast", 1)

	mod:SetCreatureID(6243)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 6533",
		"SPELL_AURA_APPLIED 6533"
	)

	local warningNet			= mod:NewTargetNoFilterAnnounce(6533, 2)

	local timerNetCD			= mod:NewAITimer(180, 6533, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerNetCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6533 then
			timerNetCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6533 then
			warningNet:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("TwilightLordKelris", 1)

	mod:SetCreatureID(4832)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8399",
		"SPELL_AURA_APPLIED 8399"
	)

	local warningSleep			= mod:NewTargetNoFilterAnnounce(8399, 2)

	local timerSleepCD			= mod:NewAITimer(180, 8399, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerSleepCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8399 and args:IsSrcTypeHostile() then
			timerSleepCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8399 and args:IsDestTypePlayer() then
			warningSleep:Show(args.destName)
		end
	end
end

Classic.Track("OldSerrakis", 1, nil, 4830)

do
	local mod = Classic.New("Akumai", 1)

	mod:SetCreatureID(4829)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 3815",
		"SPELL_CAST_SUCCESS 3490"
	)

	local warningPoisonCloud		= mod:NewSpellAnnounce(3815, 4)
	local warningFrenziedRage		= mod:NewSpellAnnounce(3490, 4)

	local timerPoisonCloudCD		= mod:NewAITimer(180, 3815, nil, nil, nil, 3)
	local timerFrenziedRageCD		= mod:NewAITimer(180, 3490, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerPoisonCloudCD:Start(1-delay)
		timerFrenziedRageCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 3490 then
			warningFrenziedRage:Show()
			timerFrenziedRageCD:Start()
		end
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 3815 then
			warningPoisonCloud:Show()
			timerPoisonCloudCD:Start()
		end
	end
end
