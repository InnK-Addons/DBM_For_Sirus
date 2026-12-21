local _, P = ...
local mod = P.New("Sladran", 5, 29304)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 55081 59842"
)

local warningNova = mod:NewSpellAnnounce(55081, 3)

local timerNovaCD = mod:NewCDTimer(24, 55081, nil, nil, nil, 2)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(55081, 59842) then
		warningNova:Show()
		timerNovaCD:Start()
	end
end
