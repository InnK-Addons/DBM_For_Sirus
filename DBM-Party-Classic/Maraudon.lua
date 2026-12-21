local _, Classic = ...

do
	local mod = Classic.New(423, 8, 232)

	mod:SetCreatureID(13282)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10966 21707"
	)

	local warningSpawns					= mod:NewSpellAnnounce(21707, 2)
	local warningUppercut				= mod:NewSpellAnnounce(10966, 2)

	local timerSpawnsCD					= mod:NewAITimer(180, 21707, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerUppercutCD				= mod:NewAITimer(180, 10966, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerSpawnsCD:Start(1-delay)
		timerUppercutCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 10966 then
			warningUppercut:Show()
			timerUppercutCD:Start()
		elseif args.spellId == 21707 then
			warningSpawns:Show()
			timerSpawnsCD:Start()
		end
	end
end

Classic.Track(424, 8, 232, 12258)

do
	local mod = Classic.New(425, 8, 232)

	mod:SetCreatureID(13601)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 21833"
	)

	local warningGoblinDragonGun		= mod:NewSpellAnnounce(21833, 2)

	local timerGoblinDragonGunCD		= mod:NewCDTimer(20.7, 21833, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerGoblinDragonGunCD:Start(12.8-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 21833 then
			warningGoblinDragonGun:Show()
			timerGoblinDragonGunCD:Start()
		end
	end
end

do
	local mod = Classic.New(427, 8, 232)

	mod:SetCreatureID(12236)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7964"
	)

	local warningSmokeBomb				= mod:NewSpellAnnounce(7964, 2)

	local timerSmokeBombCD				= mod:NewCDTimer(14.6, 7964, nil, nil, nil, 3)

	function mod:OnCombatStart()

	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7964 and args:IsSrcTypeHostile() then
			warningSmokeBomb:Show()
			timerSmokeBombCD:Start()
		end
	end
end

do
	local mod = Classic.New(428, 8, 232)

	mod:SetCreatureID(12225)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 21807",
		"SPELL_CAST_SUCCESS 21968",
		"SPELL_AURA_APPLIED 12747"
	)

	local warningEntanglingRoots		= mod:NewTargetNoFilterAnnounce(12747, 2)
	local warningCorruptForces			= mod:NewSpellAnnounce(21968, 2, nil, false)

	local specWarnWrath					= mod:NewSpecialWarningInterrupt(21807, "HasInterrupt", nil, nil, 1, 2)

	function mod:SPELL_CAST_START(args)
		if args.spellId == 21807 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnWrath:Show(args.sourceName)
				specWarnWrath:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 21968 then
			warningCorruptForces:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12747 and args:IsDestTypePlayer() then
			warningEntanglingRoots:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(429, 8, 232)

	mod:SetCreatureID(12203)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 21808",
		"SPELL_CAST_SUCCESS 11130 5568"
	)

	local warningLandSlide				= mod:NewSpellAnnounce(21808, 2)
	local warningKnockAway				= mod:NewSpellAnnounce(11130, 2)
	local warningTrample				= mod:NewSpellAnnounce(5568, 2)

	local timerLandslideCD				= mod:NewAITimer(180, 21808, nil, nil, nil, 1)
	local timerKnockAwayCD				= mod:NewCDTimer(15.9, 11130, nil, nil, nil, 2)
	local timerTrampleCD				= mod:NewCDTimer(13.4, 5568, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerTrampleCD:Start(6-delay)
		timerKnockAwayCD:Start(9-delay)
		timerLandslideCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 21808 then
			warningLandSlide:Show()
			timerLandslideCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11130 then
			warningKnockAway:Show()
			timerKnockAwayCD:Start()
		elseif args.spellId == 5568 and args:IsSrcTypeHostile() then
			warningTrample:Show()
			timerTrampleCD:Start()
		end
	end
end

do
	local mod = Classic.New(430, 8, 232)

	mod:SetCreatureID(13596)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 16495"
	)

	local warningFatalBite				= mod:NewSpellAnnounce(16495, 3)

	local timerFatalBiteCD				= mod:NewAITimer(180, 16495, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerFatalBiteCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 16495 then
			warningFatalBite:Show()
			timerFatalBiteCD:Start()
		end
	end
end

do
	local mod = Classic.New(431, 8, 232)

	mod:SetCreatureID(12201)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 21832",
		"SPELL_CAST_SUCCESS 21869 21909"

	)

	local warningRepulsiveGaze			= mod:NewSpellAnnounce(21869, 2)
	local warningBoulder				= mod:NewSpellAnnounce(21832, 2)
	local warningDustField				= mod:NewSpellAnnounce(21909, 2)

	local specWarnDustField				= mod:NewSpecialWarningRun(21909, "Melee", nil, nil, 4, 2)

	local timerRespulsiveGazeCD			= mod:NewCDTimer(26.8, 21869, nil, nil, nil, 3)
	local timerDustFieldCD				= mod:NewCDTimer(21.9, 21909, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerRespulsiveGazeCD:Start(7-delay)
		timerDustFieldCD:Start(8-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 21832 and args:GetSrcCreatureID() == 12201 then
			warningBoulder:Show()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 21869 then
			warningRepulsiveGaze:Show()
			timerRespulsiveGazeCD:Start()
		elseif args.spellId == 21909 then
			if self.Options.SpecWarn21909run and not self:IsTrivial(60) then
				specWarnDustField:Show()
				specWarnDustField:Play("justrun")
			else
				warningDustField:Show()
			end
			timerDustFieldCD:Start()
		end
	end
end
