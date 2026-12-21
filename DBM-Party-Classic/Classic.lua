local addon, Classic = ...
local maps = {
	{874},
	{881},
	{883},
	{883},
	{887, 926},
	{880},
	{876},
	{885},
	{681},
	{888},
	{889},
	{890, 937, 939, 940, 941},
	{891},
	{892},
	{875},
	{893},
	{688},
	{877},
	{750, 938},
	{872},
}

function Classic.New(id, tab, instance)
	local mod = DBM:NewMod(id, addon, tab, instance)
	mod:SetRevision("20261220000000")
	mod:SetZone(unpack(maps[tab]))
	return mod
end

function Classic.Track(id, tab, instance, ...)
	local mod = Classic.New(id, tab, instance)
	mod:SetCreatureID(...)
	mod:RegisterCombat("combat")
end
