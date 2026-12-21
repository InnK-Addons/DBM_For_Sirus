local _, BC = ...
local mod = BC.New("541", 9, 18472)
mod:SetModelScale(0.9)
mod:RegisterEventsInCombat("SPELL_SUMMON 33537 33538 33539 33540", "SPELL_CAST_SUCCESS 21401 12548")

local summon = mod:NewAnnounce("warnSummon", 3, 33537)
local shock = mod:NewCDTimer(10, 21401, nil, nil, nil, 3)

function mod:SPELL_SUMMON()
	if self:AntiSpam(3, 1) then
		summon:Show()
		shock:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if self:GetCIDFromGUID(args.sourceGUID) == 18472 then shock:Start() end
end
