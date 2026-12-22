local _, private = ...

local ipairs = ipairs

private.bossUnits = {"boss1", "boss2", "boss3", "boss4", "boss5", "focus", "target", "mouseover"}
local units = {unpack(private.bossUnits)}
units[#units + 1] = "focustarget"
units[#units + 1] = "targettarget"
units[#units + 1] = "mouseovertarget"
for i = 1, 4 do units[#units + 1] = "party"..i.."target" end
for i = 1, 40 do units[#units + 1] = "raid"..i.."target" end
for i = 1, 40 do units[#units + 1] = "nameplate"..i end
private.targetUnits = units

function private.IsGUID(guid)
	return type(guid) == "string" and #guid == 18 and guid:match("^0x%x+$") ~= nil
end

function private.GetUnitRoles(unit)
	if unit and (unit == "player" or UnitInRaid(unit) or UnitInParty(unit) or UnitIsUnit(unit, "player")) then
		return UnitGroupRolesAssigned(unit)
	end
	return false, false, false
end

function private.GetObjectID(guid)
	if not private.IsGUID(guid) then return 0 end
	local id = C_GUID.GetObjectID(guid)
	if id then return id end
	if C_GUID.IsVehicle(guid) or C_GUID.IsPet(guid) then
		return tonumber(guid:sub(7, 12), 16) or 0
	end
	return 0
end

function private.InstanceDifficulty(_, kind, index, label, size, heroic, dynamic)
	index, size = index or 0, size or 0
	local key = "unknown"
	if kind == "none" then
		key, label = "worldboss", DBM_CORE_L.RAID_INFO_WORLD_BOSS
	elseif kind == "raid" then
		if index == 1 and size == 25 then index = 2 end
		if index == 3 or index == 4 then
			key = index == 3 and "heroic10" or "heroic25"
		elseif index == 1 or index == 2 then
			if dynamic and heroic == 1 then
				key = index == 1 and "heroic10" or "heroic25"
			elseif index == 2 then
				key = "normal25"
			elseif size == 40 or size == 20 then
				key = "normal"..size
			else
				key = "normal10"
			end
		end
	elseif kind == "party" then
		if index == 3 then
			key = "mythic"
		elseif index == 1 or index == 2 then
			key = index == 1 and "normal5" or "heroic5"
		end
	end
	return key, (label or DBM_COMMON_L.UNKNOWN or "").." - ", index, size
end

function private.GetZoneMapID(addons, mapID, zoneName, instanceType)
	if instanceType ~= "raid" and instanceType ~= "party" then return mapID end
	if not zoneName or zoneName == "" then return mapID end
	local candidate
	for _, addon in ipairs(addons) do
		local named = addon.name == zoneName
		for _, name in ipairs(addon.zone) do
			if name == zoneName then named = true break end
		end
		for _, id in ipairs(addon.mapId) do
			if id == mapID and named then return mapID end
			if C_Map.GetAreaNameByID(id) == zoneName then
				if id == mapID then return id end
				candidate = id
			elseif named and #addon.mapId == 1 and not candidate then
				candidate = id
			end
		end
	end
	return candidate or mapID
end

if not _G.CHAT_SPAM_CHARNOTFOUND then
    _G.CHAT_SPAM_CHARNOTFOUND = true
    ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", function(self, event, msg, ...) return msg:match('Персонаж по имени "([^_]+)" в игре не найден') end)
end