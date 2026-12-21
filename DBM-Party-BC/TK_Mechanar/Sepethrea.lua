local _, BC = ...
local mod = BC.New("564", 13, 19221)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 19695",
	"SPELL_AURA_APPLIED 29964 19695",
	"SPELL_AURA_REMOVED 29964 19695"
)

local breath = mod:NewTargetAnnounce(29964, 3)
local burning = mod:NewTargetTimer(6, 29964, nil, nil, nil, 3)
local inferno = mod:NewSpecialWarningRun(19695, "Melee", nil, nil, 4, 2)
local fire = mod:NewBuffActiveTimer(8, 19695, nil, nil, nil, 3)

function mod:SPELL_CAST_START()
	if self:AntiSpam(2, 1) then
		inferno:Show()
		inferno:Play("justrun")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 29964 then
		breath:Show(args.destName)
		burning:Start(nil, args.destName)
	else
		self:SPELL_CAST_START()
		fire:Start(nil, args.destGUID)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 29964 then
		burning:Stop(args.destName)
	else
		fire:Stop(args.destGUID)
	end
end
