local _, BC = ...
local mod = BC.New("Ghaz'an", 5, 18105)
mod:RegisterEventsInCombat("SPELL_AURA_APPLIED 15716", "SPELL_CAST_SUCCESS 34290 34268 38737 34267")

local enrage = mod:NewSpellAnnounce(15716, 4)
local breath = mod:NewCDTimer(6, 34268, nil, nil, nil, 3)
local swipe = mod:NewCDTimer(10, 38737, nil, nil, nil, 3)
local spit = mod:NewCDTimer(8, 34290, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(breath, 2, delay)
	BC.Open(swipe, 10, delay)
end

function mod:SPELL_AURA_APPLIED()
	enrage:Show()
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 34290 then
		spit:Start()
	elseif args.spellId == 34268 then
		breath:Start()
	else
		swipe:Start()
	end
end
