local _, private = ...

local twipe = table.wipe
local IsInGroup = IsInGroup
local UnitExists, UnitPlayerOrPetInRaid, UnitGUID =
	UnitExists, UnitPlayerOrPetInRaid, UnitGUID

local module = private:NewModule("TargetScanning")

--Traditional loop scanning method tables
local targetScanCount = {}
local bossuIdCache = {}
--UNIT_TARGET scanning method table
local repeatedScanEnabled = {}
local unitMonitor = {}

function module:OnModuleEnd()
	twipe(targetScanCount)
	twipe(bossuIdCache)
	self:BossUnitTargetScannerAbort()
	twipe(repeatedScanEnabled)
end

do
	local CL = DBM_COMMON_L

	local bossTargetuIds, fullUids = private.bossUnits, private.targetUnits

	local function getBossTarget(guid, scanOnlyBoss)
		local name, uid, bossuid
		local cacheuid = bossuIdCache[guid] or "boss1"
		--Try to check last used unit token cache before iterating again.
		if UnitGUID(cacheuid) == guid then
			bossuid = cacheuid
			name = DBM:GetUnitFullName(cacheuid.."target")
			uid = cacheuid.."target"
			bossuIdCache[guid] = bossuid
		end
		if name then return name, uid, bossuid end
		--Else, perform iteration again
		local unitID = DBM:GetUnitIdFromGUID(guid, scanOnlyBoss)
		if unitID then
			bossuid = unitID
			name = DBM:GetUnitFullName(unitID.."target")
			uid = unitID.."target"
			bossuIdCache[guid] = bossuid
		end
		return name, uid, bossuid
	end

	function module:GetBossTarget(mod, cidOrGuid, scanOnlyBoss)
		cidOrGuid = cidOrGuid or mod.creatureId
		if not cidOrGuid or cidOrGuid == 0 then return end
		local name, uid, bossuid
		DBM:Debug("GetBossTarget firing for :"..tostring(mod).." "..tostring(cidOrGuid).." "..tostring(scanOnlyBoss), 3)
		if type(cidOrGuid) == "number" then--CID passed, slower and slighty more hacky scan
			local cacheuid = bossuIdCache[cidOrGuid] or "boss1"
			if mod:GetUnitCreatureId(cacheuid) == cidOrGuid then
				bossuIdCache[cidOrGuid] = cacheuid
				bossuIdCache[UnitGUID(cacheuid)] = cacheuid
				name, uid, bossuid = getBossTarget(UnitGUID(cacheuid), scanOnlyBoss)
			else
				local usedTable = scanOnlyBoss and bossTargetuIds or fullUids
				for _, uId in ipairs(usedTable) do
					if mod:GetUnitCreatureId(uId) == cidOrGuid then
						bossuIdCache[cidOrGuid] = uId
						bossuIdCache[UnitGUID(uId)] = uId
						name, uid, bossuid = getBossTarget(UnitGUID(uId), scanOnlyBoss)
						break
					end
				end
			end
		else
			name, uid, bossuid = getBossTarget(cidOrGuid, scanOnlyBoss)
		end
		if uid then
			local cid = mod:GetUnitCreatureId(uid)
			if cid == 24207 or cid == 80258 or cid == 87519 then--Filter useless units, like "Army of the Dead", that would otherwise throw off the target scan
				return
			end
		end
		return name, uid, bossuid
	end

	function module:GetBossUnitByCreatureId(mod, cid)
		for _, uId in ipairs(bossTargetuIds) do
			if mod:GetUnitCreatureId(uId) == cid then
				return uId
			end
		end
		return "target"
	end

	function module:BossTargetScannerAbort(mod, cidOrGuid, returnFunc)
		targetScanCount[cidOrGuid] = nil--Reset count for later use.
		mod:UnscheduleMethod("BossTargetScanner", cidOrGuid, returnFunc)
		DBM:Debug("Boss target scan for "..cidOrGuid.." should be aborting.", 2)
	end

	function module:BossTargetScanner(mod, cidOrGuid, returnFunc, scanInterval, scanTimes, scanOnlyBoss, isEnemyScan, isFinalScan, targetFilter, tankFilter, onlyPlayers)
		--Increase scan count
		cidOrGuid = cidOrGuid or mod.creatureId
		if not cidOrGuid then return end
		if not targetScanCount[cidOrGuid] then
			targetScanCount[cidOrGuid] = 0
			DBM:Debug("Boss target scan started for "..cidOrGuid, 2)
		end
		targetScanCount[cidOrGuid] = targetScanCount[cidOrGuid] + 1
		--Set default values
		scanInterval = scanInterval or 0.05
		scanTimes = scanTimes or 16
		local targetname, targetuid, bossuid = self:GetBossTarget(mod, cidOrGuid, scanOnlyBoss)
		DBM:Debug("Boss target scan "..targetScanCount[cidOrGuid].." of "..scanTimes..", found target "..(targetname or "nil").." using "..(bossuid or "nil"), 3)--Doesn't hurt to keep this, as level 3
		--Do scan
		if targetname and targetname ~= CL.UNKNOWN and (not targetFilter or (targetFilter and targetFilter ~= targetname)) then
			if not IsInGroup() then scanTimes = 1 end--Solo, no reason to keep scanning, give faster warning. But only if first scan is actually a valid target, which is why i have this check HERE
			if (isEnemyScan and UnitIsFriend("player", targetuid) or (onlyPlayers and not UnitIsPlayer(targetuid)) or mod:IsTanking(targetuid, bossuid, nil, true)) and not isFinalScan then--On player scan, ignore tanks. On enemy scan, ignore friendly player. On Only player, ignore npcs and pets
				if targetScanCount[cidOrGuid] < scanTimes then--Make sure no infinite loop.
					mod:ScheduleMethod(scanInterval, "BossTargetScanner", cidOrGuid, returnFunc, scanInterval, scanTimes, scanOnlyBoss, isEnemyScan, nil, targetFilter, tankFilter, onlyPlayers)--Scan multiple times to be sure it's not on something other then tank (or friend on enemy scan, or npc/pet on only person)
				else--Go final scan.
					self:BossTargetScanner(mod, cidOrGuid, returnFunc, scanInterval, scanTimes, scanOnlyBoss, isEnemyScan, true, targetFilter, tankFilter, onlyPlayers)
				end
			else--Scan success. (or failed to detect right target.) But some spells can be used on tanks, anyway warns tank if player scan. (enemy scan block it)
				local scanningTime = math.min(targetScanCount[cidOrGuid], scanTimes) * scanInterval
				targetScanCount[cidOrGuid] = nil--Reset count for later use.
				mod:UnscheduleMethod("BossTargetScanner", cidOrGuid, returnFunc)--Unschedule all checks just to be sure none are running, we are done.
				if (tankFilter and mod:IsTanking(targetuid, bossuid, nil, true)) or (isFinalScan and isEnemyScan) or onlyPlayers and not UnitIsPlayer(targetuid) then return end--If enemyScan and playerDetected, return nothing
				mod[returnFunc](mod, targetname, targetuid, bossuid, scanningTime)--Return results to warning function with all variables.
				DBM:Debug("BossTargetScanner has ended for "..cidOrGuid, 2)
			end
		else--target was nil, lets schedule a rescan here too.
			if targetScanCount[cidOrGuid] < scanTimes then--Make sure not to infinite loop here as well.
				mod:ScheduleMethod(scanInterval, "BossTargetScanner", cidOrGuid, returnFunc, scanInterval, scanTimes, scanOnlyBoss, isEnemyScan, nil, targetFilter, tankFilter, onlyPlayers)
			else
				targetScanCount[cidOrGuid] = nil--Reset count for later use.
				mod:UnscheduleMethod("BossTargetScanner", cidOrGuid, returnFunc)--Unschedule all checks just to be sure none are running, we are done.
			end
		end
	end
end

do
	local function clearScan(unit)
		local scan = unitMonitor[unit]
		if not scan then return end
		unitMonitor[unit] = nil
		scan.mod:UnscheduleMethod("BossUnitTargetScannerAbort", unit)
		if not next(unitMonitor) then module:UnregisterShortTermEvents() end
	end

	local function validTarget(unit)
		return UnitExists(unit) and (not IsInGroup() or UnitPlayerOrPetInRaid(unit) or UnitPlayerOrPetInParty(unit))
	end

	function module:UNIT_TARGET_UNFILTERED(unit)
		local scan = unitMonitor[unit]
		if not scan then return end
		local target = unit.."target"
		if not validTarget(target) then return end
		if not scan.allowTank then
			local tanking, status = UnitDetailedThreatSituation(target, unit)
			if tanking or status == 3 then return end
		end
		clearScan(unit)
		scan.mod[scan.callback](scan.mod, DBM:GetUnitFullName(target), target, unit)
	end

	function module:BossUnitTargetScannerAbort(mod, unit)
		if not unit then
			for token, scan in pairs(unitMonitor) do
				if not mod or scan.mod == mod then clearScan(token) end
			end
			return
		end
		local scan = unitMonitor[unit]
		if not scan or scan.mod ~= mod then return end
		clearScan(unit)
		local target = unit.."target"
		if (scan.allowTank or not IsInGroup()) and validTarget(target) then
			mod[scan.callback](mod, DBM:GetUnitFullName(target), target, unit)
		end
	end

	function module:BossUnitTargetScanner(mod, unit, returnFunc, scanTime, allowTank)
		clearScan(unit)
		if not next(unitMonitor) then self:RegisterShortTermEvents("UNIT_TARGET_UNFILTERED") end
		unitMonitor[unit] = {mod = mod, callback = returnFunc, allowTank = allowTank}
		mod:ScheduleMethod(scanTime or 1.5, "BossUnitTargetScannerAbort", unit)
	end
end

do
	local function repeatScan(scan)
		local mod = scan.mod
		if not repeatedScanEnabled[mod] or repeatedScanEnabled[mod][scan.callback] ~= scan then return end
		local name, target, boss = module:GetBossTarget(mod, scan.id, scan.onlyBoss)
		if name and (scan.includeTank or not mod:IsTanking(target, boss, nil, true)) then
			mod[scan.callback](mod, name, target, boss)
		end
		if repeatedScanEnabled[mod] and repeatedScanEnabled[mod][scan.callback] == scan then
			mod:Schedule(scan.interval, repeatScan, scan)
		end
	end

	function module:StartRepeatedScan(mod, cidOrGuid, returnFunc, scanInterval, scanOnlyBoss, includeTank)
		self:StopRepeatedScan(mod, returnFunc)
		local scan = {mod = mod, id = cidOrGuid or mod.creatureId, callback = returnFunc,
			interval = scanInterval or 0.1, onlyBoss = scanOnlyBoss, includeTank = includeTank}
		repeatedScanEnabled[mod] = repeatedScanEnabled[mod] or {}
		repeatedScanEnabled[mod][returnFunc] = scan
		repeatScan(scan)
	end

	function module:StopRepeatedScan(mod, returnFunc)
		local scans = repeatedScanEnabled[mod]
		if not scans or not scans[returnFunc] then return end
		mod:Unschedule(repeatScan, scans[returnFunc])
		scans[returnFunc] = nil
		if not next(scans) then repeatedScanEnabled[mod] = nil end
	end
end
