local addon, BC = ...

local instances = {248, 256, 259, 260, 262, 261, 247, 250, 252, 253, 772, 768, 258, 257, 254, 249}

function BC.New(id, tab, ...)
	local mod = DBM:NewMod(id, addon, tab, instances[tab])
	mod:SetRevision("20261220000000")
	mod:SetZone(mod.addon.mapId[tab], mod.addon.subTabs[tab])
	if select("#", ...) > 0 then
		mod:SetCreatureID(...)
		mod:RegisterCombat("combat")
	else
		mod.isTrashMod = true
		mod.noStatistics = true
	end
	return mod, mod:GetLocalizedStrings()
end

BC.Open = DBM.Dungeon.Open

function BC.TrashTimers(mod, cooldowns, first)
	local timers = {}
	for spell, cd in pairs(cooldowns) do
		timers[spell] = mod:NewCDTimer(cd, spell, nil, nil, nil, 3)
	end

	mod:RegisterEvents("PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "UNIT_DIED")

	function mod:PLAYER_REGEN_DISABLED()
		if not self.Options.Enabled then return end
		local guid = UnitGUID("target")
		local opening = guid and first[DBM:GetCIDFromGUID(guid)]
		if opening then
			for spell, delay in pairs(opening) do
				timers[spell]:Start(delay, guid)
			end
		end
	end

	function mod:UNIT_DIED(args)
		if not args.destGUID or not DBM:IsNonPlayableGUID(args.destGUID) then return end
		for _, timer in pairs(timers) do timer:Stop(args.destGUID) end
	end

	function mod:PLAYER_REGEN_ENABLED()
		for _, timer in pairs(timers) do timer:Stop() end
	end

	return function(spell, guid, delay)
		if guid and DBM:IsNonPlayableGUID(guid) then
			timers[spell]:Start(delay, guid)
		end
	end
end
