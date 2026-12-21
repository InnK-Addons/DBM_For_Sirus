local _, Classic = ...

Classic.Track("Oggleflint", 9, nil, 11517)

do
	local mod = Classic.New("Taragaman", 9)

	mod:SetCreatureID(11520)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 18072 11970"
	)

	local warningUppercut			= mod:NewSpellAnnounce(18072, 3, nil, "Tank", 2)
	local warningFireNova			= mod:NewSpellAnnounce(11970, 3)

	local timerUppercutCD			= mod:NewAITimer(180, 18072, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerFireNovaCD			= mod:NewAITimer(180, 11970, nil, nil, nil, 2, nil, DBM_COMMON_L.HEALER_ICON)

	function mod:OnCombatStart(delay)
		timerUppercutCD:Start(1-delay)
		timerFireNovaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 18072 then
			warningUppercut:Show()
			timerUppercutCD:Start()
		elseif args.spellId == 11970 then
			warningFireNova:Show()
			timerFireNovaCD:Start()
		end
	end
end

do
	local mod = Classic.New("Jergosh", 9)

	mod:SetCreatureID(11518)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 18267 20800",
		"SPELL_AURA_APPLIED 18267 20800"
	)

	local warningCurseofWeakness			= mod:NewTargetNoFilterAnnounce(18267, 2)
	local warningImmolate					= mod:NewTargetNoFilterAnnounce(20800, 2, nil, "Healer|RemoveMagic")

	local timerCurseofWeaknessCD			= mod:NewAITimer(180, 18267, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
	local timerImmolateCD					= mod:NewAITimer(180, 20800, nil, "Healer|RemoveMagic", nil, 5, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerCurseofWeaknessCD:Start(1-delay)
		timerImmolateCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 18267 then
			timerCurseofWeaknessCD:Start()
		elseif args.spellId == 20800 then
			timerImmolateCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 18267 then
			warningCurseofWeakness:Show(args.destName)
		elseif args.spellId == 20800 then
			warningImmolate:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Bazzalan", 9)

	mod:SetCreatureID(11519)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 744",
		"SPELL_AURA_APPLIED 744"
	)

	local warningDeadlyPoison			= mod:NewTargetNoFilterAnnounce(744, 2, nil, "RemovePoison")

	local timerDeadlyPoisonCD			= mod:NewAITimer(180, 744, nil, "RemovePoison", nil, 5, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerDeadlyPoisonCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 744 and args:IsSrcTypeHostile() then
			timerDeadlyPoisonCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 744 and args:IsDestTypePlayer() and self:CheckDispelFilter() then
			warningDeadlyPoison:Show(args.destName)
		end
	end
end
