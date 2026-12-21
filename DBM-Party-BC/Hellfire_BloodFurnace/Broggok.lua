local _, BC = ...
local mod = BC.New("Broggok", 2, 17380)
mod:RegisterEventsInCombat("SPELL_CAST_SUCCESS 30916 38459 30917 30913")

local cloud = mod:NewCDTimer(20, 30916, nil, nil, nil, 3)
local poison = mod:NewCDTimer(5, 38459, nil, nil, nil, 3)
local spray = mod:NewSpellAnnounce(30913, 2)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 30916 then
		cloud:Start()
	elseif args.spellId == 30913 then
		spray:Show()
	else
		poison:Start()
	end
end
