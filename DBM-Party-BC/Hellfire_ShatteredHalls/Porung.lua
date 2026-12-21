local _, BC = ...
local mod = BC.New("728", 3, 20923)
mod.statTypes = "heroic,mythic"
mod:RegisterEventsInCombat("SPELL_CAST_SUCCESS 845")

local cleave = mod:NewSpellAnnounce(845, 2, nil, "Melee")

function mod:SPELL_CAST_SUCCESS(args)
	if self:GetCIDFromGUID(args.sourceGUID) == 20923 then cleave:Show() end
end
