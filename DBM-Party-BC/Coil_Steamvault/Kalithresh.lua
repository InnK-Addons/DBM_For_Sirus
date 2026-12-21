local _, BC = ...
local mod = BC.New("575", 6, 17798)
mod:SetModelScale(0.95)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 31543",
	"SPELL_AURA_APPLIED 31534"
)

local WarnChannel = mod:NewSpellAnnounce(31543, 2)

local specWarnReflect = mod:NewSpecialWarningReflect(31534, "-Melee", nil, nil, 1, 2)

local timerReflect = mod:NewBuffActiveTimer(8, 31534, nil, nil, nil, 5)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 31543 then
		WarnChannel:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31534 then
		timerReflect:Start()
		specWarnReflect:Show(args.destName)
		specWarnReflect:Play("stopattack")
	end
end
