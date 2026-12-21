local _, P = ...
local mod = P.New("Erekem", 12, 29315)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 54479 59471"
)

local warningES = mod:NewSpellAnnounce(54479, 3)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(54479, 59471) and args:GetSrcCreatureID() == 29315 then
		warningES:Show()
	end
end
