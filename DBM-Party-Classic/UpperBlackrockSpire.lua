local _, Classic = ...

do
	local mod = Classic.New("PyroguardEmberseer", 4)
	local L		= mod:GetLocalizedStrings()

	mod:SetCreatureID(9816)

	mod:RegisterCombat("combat")

	mod:RegisterEvents(
		"CHAT_MSG_MONSTER_EMOTE"
	)

	local timerCombatStart	= mod:NewCombatTimer(64)

	function mod:CHAT_MSG_MONSTER_EMOTE(msg)
		if msg == L.Pull or msg:find(L.Pull) then
			timerCombatStart:Start()
		end
	end
end

Classic.Track("SolakarFlamewreath", 4, nil, 10264)

Classic.Track("GoralukAnvilcrack", 4, nil, 10899)

Classic.Track("JedRunewatcher", 4, nil, 10509)

do
	local mod = Classic.New("WarchiefRendBlackhand", 4)

	mod:SetCreatureID(10339, 10429)
	mod:SetMainBossID(10429)
	mod:SetModelID(10429)

	mod:RegisterCombat("combat")
end

Classic.Track("TheBeast", 4, nil, 10430)

do
	local mod = Classic.New("GeneralDrakkisath", 4)

	mod:SetCreatureID(10363)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 16805",
		"SPELL_AURA_REMOVED 16805"
	)

	local warnConflagration		= mod:NewTargetNoFilterAnnounce(16805, 2)

	local timerConflagration	= mod:NewTargetTimer(10, 16805, nil, nil, nil, 3)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 16805 then
			warnConflagration:Show(args.destName)
			timerConflagration:Start(args.destName)
		end
	end

	function mod:SPELL_AURA_REMOVED(args)
		if args.spellId == 16805 then
			timerConflagration:Stop(args.destName)
		end
	end
end
