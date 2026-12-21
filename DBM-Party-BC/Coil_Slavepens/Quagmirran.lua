local _, BC = ...
local mod = BC.New("572", 4, 17942)
mod:SetModelOffset(-2, 0.4, -1)
mod:RegisterEventsInCombat("SPELL_CAST_SUCCESS 38153 39340 34780 32055")

local spray = mod:NewCDTimer(22, 38153, nil, nil, nil, 3)
local poison = mod:NewCDTimer(24, 39340, nil, nil, nil, 2)
local uppercut = mod:NewCDTimer(22, 32055, nil, nil, nil, 5)

function mod:OnCombatStart(delay)
	BC.Open(uppercut, 20, delay)
	BC.Open(spray, 25, delay)
	BC.Open(poison, 33, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 38153 then
		spray:Start()
	elseif args.spellId == 32055 then
		uppercut:Start()
	else
		poison:Start()
	end
end
