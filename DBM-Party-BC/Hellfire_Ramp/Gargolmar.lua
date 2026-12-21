local _, BC = ...
local mod = BC.New("Galgolmar", 1, 17306)
mod:SetModelOffset(-0.2, 0, -0.3)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 34645 19196 22857",
	"SPELL_AURA_APPLIED 36814 30641",
	"SPELL_AURA_APPLIED_DOSE 36814 30641"
)

local wound = mod:NewCDTimer(10, 36814, nil, nil, nil, 1)
local charge = mod:NewCDTimer(7, 34645, nil, nil, nil, 2)
local retaliation = mod:NewBuffActiveTimer(17, 22857, nil, "Melee", nil, 5)
local stacks = mod:NewStackAnnounce(36814, 2, nil, "Tank|Healer")
local stop = mod:NewSpecialWarningReflect(22857, "Melee", nil, nil, 1, 2)

function mod:SPELL_AURA_APPLIED(args)
	wound:Start()
	if args.amount then stacks:Show(args.destName, args.amount) end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 22857 then
		retaliation:Start()
		stop:Show(args.sourceName)
		stop:Play("stopattack")
	else
		charge:Start()
	end
end
