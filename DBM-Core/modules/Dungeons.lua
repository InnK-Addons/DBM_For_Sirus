local _, private = ...
local Dungeon = {}
DBM.Dungeon = Dungeon

local counterparts = {}

function Dungeon.RegisterKey(mod, baseID, challengeID)
	counterparts[baseID] = mod.id
	counterparts[mod.id] = baseID
	mod.challengeID = challengeID
end

function private.MatchesDungeonMode(mod)
	local otherID = counterparts[mod.id]
	if not otherID or mod.inCombat then return true end
	local other = DBM:GetModByName(otherID)
	if other and other.inCombat then return false end
	local id = mod.challengeID or other.challengeID
	local active = C_ChallengeMode.GetActiveChallengeMapID() == id and mod:IsKeystone()
	return active == (mod.challengeID ~= nil)
end

function Dungeon.Open(timer, duration, delay, ...)
	if duration > delay then
		timer:Start(duration - delay, ...)
	end
end

function Dungeon.Below(unit, creature, fraction)
	if DBM:GetUnitCreatureId(unit) ~= creature then return false end
	local maximum = UnitHealthMax(unit)
	return maximum > 0 and UnitHealth(unit) <= maximum * fraction
end

function Dungeon.Trash(mod, spells, ...)
	mod.isTrashMod = true
	mod:RegisterEvents("UNIT_DIED", "PLAYER_REGEN_ENABLED", ...)
	local timers = {}
	for _, row in ipairs(spells) do
		local spell, duration, creature, alternate = unpack(row)
		local timer = mod:NewCDTimer(duration, spell)
		timers[creature] = timers[creature] or {}
		timers[creature][spell] = timer
		if alternate then
			timers[alternate] = timers[alternate] or {}
			timers[alternate][spell] = timer
		end
	end

	function mod:UNIT_DIED(args)
		local bySpell = timers[args:GetDestCreatureID()]
		if bySpell then
			for _, timer in pairs(bySpell) do timer:Stop(args.destGUID) end
		end
	end

	function mod:PLAYER_REGEN_ENABLED()
		self:Stop()
	end

	function mod:TrashTimer(sourceGUID, spellId)
		if not self.Options.Enabled then return end
		local bySpell = timers[DBM:GetCIDFromGUID(sourceGUID)]
		return bySpell and bySpell[spellId]
	end

	function mod:TrashCast(args, skipTimer, duration)
		local timer = self:TrashTimer(args.sourceGUID, args.spellId)
		if not timer then return false end
		if not skipTimer then timer:Start(duration, args.sourceGUID) end
		return true
	end
end

function Dungeon.Interrupt(mod, args, warning)
	if mod:CheckInterruptFilter(args.sourceGUID, false, true) then
		warning:Show(args.sourceName)
		warning:Play("kickcast")
		return true
	end
end
