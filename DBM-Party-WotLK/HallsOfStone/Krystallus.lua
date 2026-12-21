local _, P = ...
local mod = P.New("Krystallus", 7, 27977)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 50833"
)

local warningShatter = mod:NewSpellAnnounce(50810, 3)

local timerShatterCD = mod:NewCDTimer(25, 50810, nil, nil, nil, 2)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 50833 then
		warningShatter:Show()
		timerShatterCD:Start()
	end
end
