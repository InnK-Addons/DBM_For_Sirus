local _, Classic = ...

do
	local mod = Classic.New(443, 16, 236)

	mod:SetCreatureID(10558)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 16798",
		"SPELL_AURA_APPLIED 16798"
	)

	local warningEnchantingLullaby		= mod:NewTargetNoFilterAnnounce(16798, 2)

	local specWarnEnchantingLullaby		= mod:NewSpecialWarningInterrupt(16798, "HasInterrupt", nil, nil, 1, 2)

	local timerEnchantingLullabyCD		= mod:NewAITimer(180, 16798, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerEnchantingLullabyCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 16798 then
			timerEnchantingLullabyCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnEnchantingLullaby:Show(args.sourceName)
				specWarnEnchantingLullaby:Play("kickcast")
			end
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 16798 then
			warningEnchantingLullaby:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(445, 16, 236)

	mod:SetCreatureID(10808)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8599"
	)

	local warningEnrage		= mod:NewTargetNoFilterAnnounce(8599, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8599 and args:IsDestTypeHostile() then
			warningEnrage:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(749, 16, 236)

	mod:SetCreatureID(11032)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 15245",
		"SPELL_CAST_SUCCESS 12734"
	)

	local warningGroundSmash				= mod:NewSpellAnnounce(12734, 2)

	local specWarnShadowBoltVolley			= mod:NewSpecialWarningInterrupt(15245, "HasInterrupt", nil, nil, 1, 2)

	local timerShadowBoltVolleyCD			= mod:NewAITimer(180, 15245, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerGroundSmashCD				= mod:NewAITimer(180, 12734, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerShadowBoltVolleyCD:Start(1-delay)
		timerGroundSmashCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 15245 then
			timerShadowBoltVolleyCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnShadowBoltVolley:Show(args.sourceName)
				specWarnShadowBoltVolley:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12734 and args:IsSrcTypeHostile() then
			warningGroundSmash:Show()
			timerGroundSmashCD:Start()
		end
	end
end

do
	local mod = Classic.New(446, 16, 236)

	mod:SetCreatureID(10997)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 17279"
	)

	local warningSummonRisenRifleman		= mod:NewSpellAnnounce(17279, 2, nil, false)

	local timerSummonRisenRiflemanCD		= mod:NewAITimer(180, 17279, nil, nil, nil, 1)

	function mod:OnCombatStart(delay)
		timerSummonRisenRiflemanCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17279 then
			warningSummonRisenRifleman:Show()
			timerSummonRisenRiflemanCD:Start()
		end
	end
end

do
	local mod = Classic.New(448, 16, 236)

	mod:SetCreatureID(10811)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 17293",
		"SPELL_CAST_SUCCESS 17366",
		"SPELL_AURA_APPLIED 17293"
	)

	local warningBurningWinds			= mod:NewTargetNoFilterAnnounce(17293, 2)
	local warningFireNova				= mod:NewSpellAnnounce(17366, 2)

	local timerBurningWindsCD			= mod:NewAITimer(180, 17293, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerFireNovaCD				= mod:NewAITimer(180, 17366, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerBurningWindsCD:Start(1-delay)
		timerFireNovaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17366 and args:IsSrcTypeHostile() then
			warningFireNova:Show()
			timerFireNovaCD:Start()
		end
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 17293 then
			timerBurningWindsCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 17293 then
			warningBurningWinds:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(449, 16, 236)

	mod:SetCreatureID(10812, 10813)
	mod:SetModelID(10813)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 17405 13704",
		"SPELL_AURA_APPLIED 17405",
		"UNIT_DIED"
	)

	DBM.MindControl:Register(mod, 17405)
	local warningDomination					= mod:NewTargetNoFilterAnnounce(17405, 4)

	local warningPsychicScream				= mod:NewSpellAnnounce(13704, 3)

	local timerDominationCD					= mod:NewAITimer(180, 17405, nil, nil, nil, 3)

	local timerPsychicScreamCD				= mod:NewAITimer(180, 13704, nil, nil, nil, 2, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)

	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17405 and args:IsSrcTypeHostile() then
			timerDominationCD:Start()
		elseif args.spellId == 13704 and args:IsSrcTypeHostile() then
			warningPsychicScream:Show()
			timerPsychicScreamCD:Start()

		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 17405 and args:IsDestTypePlayer() then
			warningDomination:Show(args.destName)

		end
	end

	function mod:UNIT_DIED(args)
		if self:GetCIDFromGUID(args.destGUID) == 10813 then
			DBM:EndCombat(self)
		end
	end
end

Classic.Track(450, 16, 236, 10516)

do
	local mod = Classic.New(451, 16, 236)

	mod:SetCreatureID(10436)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(

		"SPELL_AURA_APPLIED 17244 16867 18327"
	)

	local warningBansheeCurse		= mod:NewTargetNoFilterAnnounce(16867, 2, nil, "RemoveCurse")
	local warningSilence			= mod:NewTargetNoFilterAnnounce(18327, 2, nil, "RemoveMagic")

	DBM.MindControl:Register(mod, 17244)
	local specWarnPossess			= mod:NewSpecialWarningTargetChange(17244, nil, nil, nil, 1, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 17244 then
			specWarnPossess:Show(args.destName)
			specWarnPossess:Play("targetchange")
		elseif args.spellId == 16867 then
			warningBansheeCurse:CombinedShow(0.5, args.destName)
		elseif args.spellId == 18327 and args:IsDestTypePlayer() then
			warningSilence:CombinedShow(0.5, args.destName)
		end
	end
end

do
	local mod = Classic.New(452, 16, 236)

	mod:SetCreatureID(10437)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 17235",
		"SPELL_CAST_SUCCESS 6016",
		"SPELL_AURA_APPLIED 6016"
	)

	local warningRaiseUndeadScarab		= mod:NewSpellAnnounce(17235, 2)
	local warningPierceArmor			= mod:NewTargetNoFilterAnnounce(6016, 2, nil, "Tank|Healer", 2)

	local timerRaiseUndeadScarabCD		= mod:NewAITimer(180, 17235, nil, nil, nil, 1)
	local timerPierceArmorCD			= mod:NewAITimer(180, 6016, nil, "Tank|Healer", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerRaiseUndeadScarabCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 17235 then
			warningRaiseUndeadScarab:Show()
			timerRaiseUndeadScarabCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6016 then
			timerPierceArmorCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6016 then
			warningPierceArmor:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(453, 16, 236)

	mod:SetCreatureID(10438)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 16869",
		"SPELL_AURA_APPLIED 16869"
	)

	local warningIceTomb				= mod:NewTargetNoFilterAnnounce(16869, 3)

	local timerIceTombCD				= mod:NewAITimer(180, 16869, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerIceTombCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 16869 then
			timerIceTombCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 16869 then
			warningIceTomb:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(454, 16, 236)

	mod:SetCreatureID(10435)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10887 14099"
	)

	local warningCrowdPummel		= mod:NewSpellAnnounce(10887, 2)
	local warningMightyBlow			= mod:NewSpellAnnounce(14099, 2)

	local timerCrowdPummelCD		= mod:NewAITimer(180, 10887, nil, nil, nil, 2)
	local timerMightyBlowCD			= mod:NewAITimer(180, 14099, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerCrowdPummelCD:Start(1-delay)
		timerMightyBlowCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 10887 then
			warningCrowdPummel:Show()
			timerCrowdPummelCD:Start()
		elseif args.spellId == 14099 then
			warningMightyBlow:Show()
			timerMightyBlowCD:Start()
		end
	end
end

do
	local mod = Classic.New(455, 16, 236)

	mod:SetCreatureID(10439)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 17307 5568"
	)

	local warningKnockout			= mod:NewSpellAnnounce(17307, 2)
	local warningTrample			= mod:NewSpellAnnounce(5568, 2)

	local timerKnockoutCD			= mod:NewAITimer(180, 17307, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerTrampleCD			= mod:NewAITimer(180, 5568, nil, nil, nil, 2)

	mod:AddBoolOption("TimerGuards", true, "timer", nil, 1)

	function mod:OnCombatStart(delay)
		timerKnockoutCD:Start(1-delay)
		timerTrampleCD:Start(1-delay)
	end

	function mod:OnCombatEnd(wipe, isSecondRun)
		if not wipe and not isSecondRun and self.Options.TimerGuards then

			DBT:CreateBar(91, self.localization.timers.TimerGuards, "Interface\\Icons\\Spell_Fire_Fire", nil, nil, nil, nil, self.Options.TimerGuardsTColor, nil, nil, nil, self.Options.TimerGuardsCVoice)
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17307 and args:IsSrcTypeHostile() then
			warningKnockout:Show()
			timerKnockoutCD:Start()
		elseif args.spellId == 5568 and args:IsSrcTypeHostile() then
			warningTrample:Show()
			timerTrampleCD:Start()
		end
	end
end

do
	local mod = Classic.New(456, 16, 236)

	mod:SetCreatureID(10440)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_SUMMON 17480"
	)

	local warningRaiseDead					= mod:NewSpellAnnounce(17473, 2)

	local timerRaiseDeadCD					= mod:NewAITimer(180, 17473, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerDeathPactCD					= mod:NewNextTimer(12, 17471, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON)

	function mod:OnCombatStart(delay)
		timerRaiseDeadCD:Start(1-delay)
	end

	function mod:SPELL_SUMMON(args)
		if args.spellId == 17480 and self:AntiSpam(5, 1) then
			warningRaiseDead:Show()
			timerDeathPactCD:Start()
			timerRaiseDeadCD:Start()
		end
	end
end
