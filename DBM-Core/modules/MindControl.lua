local _, private = ...
local module = private:NewModule("MindControl")
DBM.MindControl = module

local L = DBM_CORE_L
local lastSlot = select(2, UnitClass("player")) == "HUNTER" and 18 or 17
local weapons, effects = {}, {}
local activeMod, retries

local function freeSlots(count)
	local slots = {}
	for bag = 0, NUM_BAG_SLOTS do
		local free, family = GetContainerNumFreeSlots(bag)
		if free > 0 and family == 0 then
			for slot = 1, GetContainerNumSlots(bag) do
				local texture, _, locked = GetContainerItemInfo(bag, slot)
				if not texture and not locked then
					slots[#slots + 1] = {bag = bag, slot = slot}
					if #slots == count then return slots end
				end
			end
		end
	end
end

local function findWeapon(item)
	if GetContainerItemLink(item.bag, item.slot) == item.link then return true end
	for bag = 0, NUM_BAG_SLOTS do
		for slot = 1, GetContainerNumSlots(bag) do
			if GetContainerItemLink(bag, slot) == item.link then
				item.bag, item.slot = bag, slot
				return true
			end
		end
	end
end

local function controlled()
	if UnitIsCharmed("player") or UnitIsPossessed("player") then return true end
	for id in pairs(effects) do
		if DBM:UnitDebuff("player", id) or DBM:UnitBuff("player", id) then return true end
	end
end

local function restore()
	if not next(weapons) then
		table.wipe(effects)
		return
	end
	if UnitIsDeadOrGhost("player") or controlled() then
		DBM:Schedule(1, restore)
		return
	end
	table.wipe(effects)
	local busy = GetCursorInfo() or SpellIsTargeting()
	for inv = 16, lastSlot do
		local item = weapons[inv]
		if item and not IsInventoryItemLocked(inv) then
			if GetInventoryItemLink("player", inv) then
				-- The server can still be processing a removal after a very short charm.
				if item.equipping or GetTime() - item.sent > 1 then weapons[inv] = nil end
			elseif not busy and retries < 24 and (not item.equipping or GetTime() - item.equipping >= 1)
				and findWeapon(item) and not select(3, GetContainerItemInfo(item.bag, item.slot)) then
				PickupContainerItem(item.bag, item.slot)
				if CursorHasItem() then
					if CursorCanGoInSlot(inv) then
						PickupInventoryItem(inv)
						item.equipping = GetTime()
					end
					if CursorHasItem() then ClearCursor() end
				end
			end
		end
	end
	if next(weapons) then
		if retries < 24 then
			retries = retries + 1
			DBM:Schedule(retries == 24 and 1.5 or 0.5, restore)
		else
			table.wipe(weapons)
			DBM:AddMsg(L.MC_RESTORE_FAILED)
		end
	end
end

local function removeWeapons(mod)
	if not mod or mod ~= activeMod or not mod.inCombat or not mod.Options.Enabled or not mod.Options.RemoveWeaponOnMindControl then return end
	if UnitIsDeadOrGhost("player") or GetCursorInfo() or SpellIsTargeting() then return end
	local count = 0
	for inv = 16, lastSlot do
		if IsInventoryItemLocked(inv) then return end
		if GetInventoryItemLink("player", inv) then
			local item = weapons[inv]
			if item and not item.equipping and GetTime() - item.sent < 1 then return end
			count = count + 1
		end
	end
	if count == 0 then return end
	local slots = freeSlots(count)
	if not slots then
		if mod:AntiSpam(3, "MCBags") then DBM:AddMsg(L.MC_NO_SPACE) end
		return
	end
	for inv = lastSlot, 16, -1 do
		local link = GetInventoryItemLink("player", inv)
		if link then
			local item = table.remove(slots)
			PickupInventoryItem(inv)
			if not CursorHasItem() then break end
			PickupContainerItem(item.bag, item.slot)
			if CursorHasItem() then
				ClearCursor()
				break
			end
			item.link, item.sent = link, GetTime()
			weapons[inv] = item
		end
	end
end

local function restoreAfter(delay)
	DBM:Unschedule(removeWeapons)
	DBM:Unschedule(restore)
	retries = 0
	DBM:Schedule(delay, restore)
end

function module:Disarm(mod, spellId, grace)
	if not mod or mod ~= activeMod or not mod.inCombat or not mod.Options.Enabled or not mod.Options.RemoveWeaponOnMindControl then return end
	if UnitIsDeadOrGhost("player") then return end
	if spellId then effects[spellId] = true end
	restoreAfter(grace)
	removeWeapons(mod)
	DBM:Schedule(0.12, removeWeapons, mod)
	DBM:Schedule(0.6, removeWeapons, mod)
	DBM:Schedule(1.55, removeWeapons, mod)
end

local function prepare(mod)
	if mod.Options.EqUneqTimer then module:Disarm(mod, nil, 3) end
end

function module:Prepare(mod, delay)
	mod:Unschedule(prepare)
	if mod.Options.EqUneqTimer and delay > 0 then mod:Schedule(delay, prepare, mod) end
end

local function targetsPlayer(args)
	if args.destGUID and args.destGUID ~= "" then return args.destGUID == UnitGUID("player") end
	return args.destName == UnitName("player")
end

-- Some casts (e.g. Prince Malchezaar) identify the player before the charm lands.
function module:SPELL_CAST_START(args)
	if not targetsPlayer(args) then return end
	local castMS = select(7, GetSpellInfo(args.spellId))
	self:Disarm(activeMod, args.spellId, (castMS or 0) / 1000 + 2)
end

function module:SPELL_AURA_APPLIED(args)
	if targetsPlayer(args) then self:Disarm(activeMod, args.spellId, 2) end
end

module.SPELL_CAST_SUCCESS = module.SPELL_AURA_APPLIED

function module:SPELL_AURA_REMOVED(args)
	if effects[args.spellId] and targetsPlayer(args) then
		effects[args.spellId] = nil
		restoreAfter(0.1)
	end
end

function module:OnModuleEnd()
	if not activeMod then return end
	self:UnregisterShortTermEvents()
	activeMod = nil
	table.wipe(effects)
	restoreAfter(0.2)
end

function module:Register(mod, spellId, ...)
	mod:AddBoolOption("RemoveWeaponOnMindControl", true, nil, nil, nil, nil, spellId)
	mod.mindControlSpells = table.concat({spellId, ...}, " ")
end

DBM:RegisterCallback("DBM_Pull", function(_, mod)
	local spells = mod.mindControlSpells
	if not spells then return end
	if activeMod then module:OnModuleEnd() end
	activeMod = mod
	module:RegisterShortTermEvents(
		"SPELL_CAST_START "..spells,
		"SPELL_CAST_SUCCESS "..spells,
		"SPELL_AURA_APPLIED "..spells,
		"SPELL_AURA_REMOVED "..spells
	)
end)
