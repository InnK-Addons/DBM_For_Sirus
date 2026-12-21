local _, BC = ...
local mod = BC.New("576", 5, 17770)
mod:SetModelOffset(-2, 0.4, -1)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 31673 38739"
)

local warnFoulSpores = mod:NewSpecialWarningRun(31673, nil, nil, nil, 4, 2)

local geyser = mod:NewCDTimer(30, 38739, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(geyser, 30, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 38739 then
		geyser:Start()
	else
		warnFoulSpores:Show()
		warnFoulSpores:Play("runout")
	end
end
