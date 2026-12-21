local addon, P = ...

function P.New(id, tab, ...)
	local mod = DBM:NewMod(id, addon, tab)
	mod:SetRevision("20261220000000")
	mod:SetZone(mod.addon.mapId[tab], mod.addon.zone[tab])
	if ... then
		mod:SetCreatureID(...)
	else
		mod.noStatistics = true
		mod:RemoveOption("HealthFrame")
	end
	return mod, mod:GetLocalizedStrings()
end

P.Open = DBM.Dungeon.Open
P.Below = DBM.Dungeon.Below
P.Trash = DBM.Dungeon.Trash
P.Interrupt = DBM.Dungeon.Interrupt

function P.Wave(pattern, maximum)
	for i = 1, GetNumWorldStateUI() do
		local text = select(3, GetWorldStateUIInfo(i))
		if type(text) == "string" then
			local wave = tonumber(text:match(pattern) or text:match("(%d+)%s*/%s*" .. maximum .. "%s*$"))
			if wave and wave >= 0 and wave <= maximum then return wave end
		end
	end
end
