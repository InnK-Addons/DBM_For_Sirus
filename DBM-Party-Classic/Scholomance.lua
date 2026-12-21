local _, Classic = ...

Classic.Track("KirtonostheHerald", 13, nil, 10506)

Classic.Track("JandiceBarov", 13, nil, 10503)

Classic.Track("Rattlegore", 13, nil, 11622)

Classic.Track("MardukBlackpool", 13, nil, 10433)

Classic.Track("Vectus", 13, nil, 10432)

Classic.Track("RasFrostwhisper", 13, nil, 10508)

Classic.Track("InstructorMalicia", 13, nil, 10505)

Classic.Track("DoctorTheolenKrastinov", 13, nil, 11261)

Classic.Track("LorekeeperPolkelt", 13, nil, 10901)

Classic.Track("TheRavenian", 13, nil, 10507)

do
	local mod = Classic.New("LordAlexeiBarov", 13)

	mod:SetCreatureID(10504)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 17820"
	)

	local warningVeilofShadow			= mod:NewTargetNoFilterAnnounce(17820, 2, nil, "RemoveCurse")

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 17820 then
			warningVeilofShadow:CombinedShow(0.5, args.destName)
		end
	end
end

Classic.Track("LadyIlluciaBarov", 13, nil, 10502)

do
	local mod = Classic.New("DarkmasterGandling", 13)

	mod:SetCreatureID(1853)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 17950"
	)

	local warningShadowPortal		= mod:NewSpellAnnounce(17950, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17950 then
			warningShadowPortal:Show()
		end
	end
end
