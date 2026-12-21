local _, BC = ...
local mod = BC.New("Kelidan", 2, 17377)
mod:SetModelOffset(0, 0, -0.1)
mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 30935",
	"SPELL_AURA_APPLIED 30940 30939"
)

local circle = mod:NewCDTimer(28, 30940, nil, nil, nil, 2)
local explosion = mod:NewTimer(5, "Explosion", 37371, nil, nil, 2)
local volley = mod:NewCDTimer(25, 30939, nil, nil, nil, 2)
local run = mod:NewSpecialWarningRun(30940, nil, nil, nil, 4, 2)

function mod:SPELL_AURA_REMOVED()
	circle:Start(15)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 30940 then
		run:Show()
		run:Play("justrun")
		circle:Start()
		explosion:Start()
	elseif self:AntiSpam(1, 1) then
		volley:Start()
	end
end
