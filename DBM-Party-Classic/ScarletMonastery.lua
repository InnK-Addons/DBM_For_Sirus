local _, Classic = ...

do
	local mod = Classic.New("InterrogatorVishas", 12)

	mod:SetCreatureID(3983)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 9034",
		"SPELL_AURA_APPLIED 9034"
	)

	local warningImmolate				= mod:NewTargetNoFilterAnnounce(9034, 2)

	local timerImmolateCD				= mod:NewAITimer(180, 9034, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerImmolateCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 9034 and args:IsSrcTypeHostile() then
			timerImmolateCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 9034 and args:IsDestTypePlayer() then
			warningImmolate:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("BloodmageThalnos", 12)

	mod:SetCreatureID(4543)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8814",
		"SPELL_CAST_SUCCESS 12470"
	)

	local warningFlameSpike				= mod:NewSpellAnnounce(8814, 2)
	local warningFireNova				= mod:NewSpellAnnounce(12470, 2)

	local timerFlameSpikeCD				= mod:NewAITimer(180, 8814, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)

	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8814 then
			warningFlameSpike:Show()
			timerFlameSpikeCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12470 then
			warningFireNova:Show()
		end
	end
end

do
	local mod = Classic.New("HoundmasterLoksey", 12)

	mod:SetCreatureID(3974)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 6742"
	)

	local warningBloodLust		= mod:NewTargetNoFilterAnnounce(6742, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6742 and args:IsDestTypeHostile() then
			warningBloodLust:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("ArcanistDoan", 12)

	mod:SetCreatureID(6487)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 9435 8988",
		"SPELL_CAST_SUCCESS 9433",
		"SPELL_AURA_APPLIED 13323"
	)

	local warningPolymorph				= mod:NewTargetNoFilterAnnounce(13323, 2)
	local warningSilence				= mod:NewCastAnnounce(8988, 2)
	local warningArcaneExplosion		= mod:NewSpellAnnounce(9433, 2, nil, false, 2)

	local specWarnDetonation			= mod:NewSpecialWarningRun(9435, nil, nil, nil, 4, 2)

	local timerSilenceCD				= mod:NewCDTimer(15.5, 8988, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)

		timerSilenceCD:Start(9.9-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 9435 then
			specWarnDetonation:Show()
			specWarnDetonation:Play("justrun")

		elseif args.spellId == 8988 and args:IsSrcTypeHostile() then
			warningSilence:Show()
			timerSilenceCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 9433 and args:IsSrcTypeHostile()  then
			warningArcaneExplosion:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 13323 and args:IsDestTypePlayer() then
			warningPolymorph:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Herod", 12)

	mod:SetCreatureID(3975)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8989 8269"
	)

	local warningEnrage					= mod:NewTargetNoFilterAnnounce(8269, 2)

	local specWarnWhirlwind				= mod:NewSpecialWarningRun(8989, nil, nil, nil, 4, 2)

	local timerWhirlwindCD				= mod:NewCDTimer(18, 8989, nil, nil, nil, 4, nil, DBM_COMMON_L.DEADLY_ICON)

	function mod:OnCombatStart(delay)
		timerWhirlwindCD:Start(10.5-delay)
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8269 and args:IsDestTypeHostile() then
			specWarnWhirlwind:Show()
			specWarnWhirlwind:Play("justrun")
			timerWhirlwindCD:Start()
		elseif args.spellId == 8269 and args:IsDestTypeHostile() then
			warningEnrage:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Mograine_and_Whitemane", 12)

	mod:SetCreatureID(3977, 3976, 99999)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12039",
		"SPELL_CAST_SUCCESS 9256",
		"UNIT_DIED"
	)

	local warnDeepSleep				= mod:NewSpellAnnounce(9256, 2)

	local specWarnHeal				= mod:NewSpecialWarningInterrupt(12039, "HasInterrupt", nil, nil, 1, 2)

	local timerDeepSleep			= mod:NewBuffFadesTimer(10, 9256, nil, nil, nil, 6)

	function mod:OnCombatStart(delay)
		self:SetStage(1)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12039 and args:IsSrcTypeHostile() and self:CheckInterruptFilter(args.sourceGUID, false, true) then
			specWarnHeal:Show(args.sourceName)
			specWarnHeal:Play("kickcast")
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 9256 then
			self:SetStage(3)
			warnDeepSleep:Show()
			timerDeepSleep:Start()
		end
	end

	function mod:UNIT_DIED(args)
		if self:GetCIDFromGUID(args.destGUID) == 3976 then
			if self.vb.phase == 3 then
				DBM:EndCombat(self)
			else
				self:SetStage(2)
			end
		end
	end
end

do
	local mod = Classic.New("Fairbanks", 12)

	mod:SetCreatureID(4542)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8282"
	)

	local warningCurseofBlood			= mod:NewTargetNoFilterAnnounce(8282, 2, nil, "RemoveCurse")

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8282 then
			warningCurseofBlood:Show(args.destName)
		end
	end
end
