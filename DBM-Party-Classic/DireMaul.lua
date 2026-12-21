local _, Classic = ...

do
	local mod = Classic.New(402, 6, 230)

	mod:SetCreatureID(11490)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 22651"
	)

	local warnSacrifice				= mod:NewTargetNoFilterAnnounce(22651, 4)

	local yellSacrifice				= mod:NewYell(22651)

	function mod:SacTarget(targetname)
		if not targetname then return end
		warnSacrifice:Show(targetname)
		if targetname == UnitName("player") then
			yellSacrifice:Yell()
		end
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 22651 and args:IsSrcTypeHostile() then
			self:BossTargetScanner(args.sourceGUID, "SacTarget", 0.1, 8)
		end
	end
end

Classic.Track(403, 6, 230, 13280)

Classic.Track(404, 6, 230, 14327)

Classic.Track(405, 6, 230, 11492)

Classic.Track(406, 6, 230, 11489)

Classic.Track(407, 6, 230, 11488)

Classic.Track(408, 6, 230, 11487)

Classic.Track(409, 6, 230, 11496)

Classic.Track(410, 6, 230, 11486)

Classic.Track(411, 6, 230, 14326)

Classic.Track(412, 6, 230, 14322)

Classic.Track(413, 6, 230, 14321)

Classic.Track(414, 6, 230, 14323)

Classic.Track(415, 6, 230, 14325)

do
	local mod = Classic.New(416, 6, 230)
	local L		= mod:GetLocalizedStrings()

	mod:SetCreatureID(14324)

	mod:RegisterCombat("combat")
	mod:RegisterKill("yell", L.Defeat)
end

Classic.Track(417, 6, 230, 11501)
