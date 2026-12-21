local addon, Keys = ...

Keys.Open = DBM.Dungeon.Open
Keys.Below = DBM.Dungeon.Below
Keys.Interrupt = DBM.Dungeon.Interrupt
Keys.Trash = DBM.Dungeon.Trash

local dungeons = {
	{ id = 4, area = 524 },
	{ id = 6, area = 839 },
	{ id = 8, area = 535 },
	{ id = 9, area = 526 },
	{ id = 10, area = 836 },
	{ id = 11, area = 843 },
	{ id = 13, area = 723 },
}

local tabs = {}
for _, pack in ipairs(DBM.AddOns) do
	if pack.modId == addon then
		pack.keyDungeons = {}
		for _, dungeon in ipairs(dungeons) do
			local tab = DBM:tIndexOf(pack.mapId, dungeon.area)
			tabs[dungeon.id] = tab
			pack.keyDungeons[tab] = dungeon
		end
		break
	end
end

function Keys.New(baseID, challengeID, ...)
	local tab = tabs[challengeID]
	local mod = DBM:NewMod("Key"..baseID, addon, tab)
	mod:SetRevision("20261221000000")
	mod:SetZone(mod.addon.mapId[tab], mod.addon.zone[tab])
	mod.addon.keyDungeons[tab].ready = true
	DBM.Dungeon.RegisterKey(mod, baseID, challengeID)
	if ... then
		mod:SetCreatureID(...)
		mod:RegisterCombat("combat")
	else
		mod.isTrashMod = true
		mod.noStatistics = true
		mod:RemoveOption("HealthFrame")
	end
	return mod, mod:GetLocalizedStrings()
end
