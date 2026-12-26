local _, Classic = ...

Classic.Track("Rethilgore", 14, nil, 3914)

Classic.Track("RazorclawtheButcher", 14, nil, 3886)

do
	local mod = Classic.New("BaronSilverlaine", 14)

	mod:SetCreatureID(3887)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 7068",
		"SPELL_AURA_APPLIED 7068"
	)

	local warningVeilofShadow			= mod:NewTargetNoFilterAnnounce(7068, 2)

	local timerVeilofShadowCD			= mod:NewAITimer(180, 7068, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)

	function mod:OnCombatStart(delay)
		timerVeilofShadowCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 7068 then
			timerVeilofShadowCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7068 then
			warningVeilofShadow:Show(args.destName)
		end
	end
end

Classic.Track("CommanderSpringvale", 14, nil, 4278)

Classic.Track("OdotheBlindwatcher", 14, nil, 4279)

Classic.Track("DeathswornCaptain", 14, nil, 3872)

do
	local mod = Classic.New("FenrustheDevourer", 14)

	mod:SetCreatureID(4274)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7125",
		"SPELL_AURA_APPLIED 7125"
	)

	local warningToxicSaliva				= mod:NewTargetNoFilterAnnounce(7125, 2, nil, "RemovePoison")

	local timerToxicSalivaCD				= mod:NewAITimer(180, 7125, nil, nil, nil, 3, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerToxicSalivaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7125 then
			timerToxicSalivaCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7125 and self:CheckDispelFilter() then
			warningToxicSaliva:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("WolfMasterNandos", 14)

	mod:SetCreatureID(3927)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 7487 7489 7488"
	)

	local warningBleakWorg		= mod:NewSpellAnnounce(7487, 2)
	local warningLupineHorror	= mod:NewSpellAnnounce(7489, 2)
	local warningSlaveringWorg	= mod:NewSpellAnnounce(7488, 2)

	local timerBleakWorgCD		= mod:NewAITimer(180, 7487, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerLupineHorrorCD	= mod:NewAITimer(180, 7489, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerSlaveringWorgCD	= mod:NewAITimer(180, 7488, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)

	function mod:OnCombatStart(delay)
		timerBleakWorgCD:Start(1-delay)
		timerLupineHorrorCD:Start(1-delay)
		timerSlaveringWorgCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 7487 then
			warningBleakWorg:Show()
			timerBleakWorgCD:Start()
		elseif args.spellId == 7489 then
			warningLupineHorror:Show()
			timerLupineHorrorCD:Start()
		elseif args.spellId == 7488 then
			warningSlaveringWorg:Show()
			timerSlaveringWorgCD:Start()
		end
	end
end

do
	local mod = Classic.New("ArchmageArugal", 14)

	mod:SetCreatureID(4275)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7621 7587",
		"SPELL_AURA_APPLIED 7621"
	)

	DBM.MindControl:Register(mod, 7621)
	local warningArugalsCurse			= mod:NewTargetNoFilterAnnounce(7621, 2)
	local warningShadowPort				= mod:NewSpellAnnounce(7587, 2)

	local timerArugalsCurseCD			= mod:NewAITimer(180, 7621, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
	local timerShadowPortCD				= mod:NewAITimer(180, 7587, nil, nil, nil, 6)

	function mod:OnCombatStart(delay)
		timerArugalsCurseCD:Start(1-delay)
		timerShadowPortCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7621 then
			timerArugalsCurseCD:Start()
		elseif args.spellId == 7587 then
			warningShadowPort:Show()
			timerShadowPortCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7621 then
			warningArugalsCurse:Show(args.destName)
		end
	end
end
