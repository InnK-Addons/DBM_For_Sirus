local _, P = ...
local mod = P.New("Moorabi", 5, 29305)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 55098",
	"UNIT_HEALTH boss1 target focus"
)

local specWarnTransform = mod:NewSpecialWarningInterruptCount(55098, nil, nil, nil, 1, 2)

local timerTransform = mod:NewCDTimer(10, 55098, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

mod.vb.lowHealth = false
mod.vb.kickCount = 0

function mod:OnCombatStart()
	self.vb.lowHealth = false
	self.vb.kickCount = 0
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 55098 then
		self.vb.kickCount = self.vb.kickCount + 1
		specWarnTransform:Show(args.sourceName, self.vb.kickCount)
		specWarnTransform:Play("kickcast")
		if self.vb.lowHealth then
			timerTransform:Start(5)
		else
			timerTransform:Start()
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.lowHealth and P.Below(uId, 29305, 0.50) then
		self.vb.lowHealth = true
		local remaining = timerTransform:GetRemaining()
		if remaining and remaining > 5 then timerTransform:Start(remaining - 5) end
	end
end
