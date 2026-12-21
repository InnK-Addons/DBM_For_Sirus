local _, Classic = ...

Classic.Track("Targorr", 15, nil, 1696)

Classic.Track("KamDeepfury", 15, nil, 1666)

do
	local mod = Classic.New("Hamhock", 15)

	mod:SetCreatureID(1717)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 6742"
	)

	local warningBloodlust				= mod:NewTargetNoFilterAnnounce(6742, 2)

	mod:AddRangeFrameOption("10")

	function mod:OnCombatStart(delay)
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(10)
		end
	end

	function mod:OnCombatEnd()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6742 and args:IsDestTypeHostile() then
			warningBloodlust:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("BazilThredd", 15)

	mod:SetCreatureID(1716)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7964"
	)

	local warningSmokeBomb			= mod:NewSpellAnnounce(7964, 2)

	local timerSmokeBombCD			= mod:NewCDTimer(15.8, 7964, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerSmokeBombCD:Start(8-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7964 and args:IsSrcTypeHostile() then
			warningSmokeBomb:Show()
			timerSmokeBombCD:Start()
		end
	end
end

Classic.Track("DextrenWard", 15, nil, 1663)

Classic.Track("BruegalIronknuckle", 15, nil, 1720)
