local _, P = ...
local mod = P.New("Bjarngrin", 6, 28586)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 52027 52028",
	"SPELL_AURA_APPLIED 36096"
)

local warningWhirlwind = mod:NewSpellAnnounce(52027, 3)

local specWarnWhirlwind = mod:NewSpecialWarningRun(52027, "Melee", nil, nil, 4, 2)

local warningReflect = mod:NewSpellAnnounce(36096, 3)
local timerReflect = mod:NewCDTimer(9, 36096)

function mod:SPELL_AURA_APPLIED(args)
	if args:GetDestCreatureID() ~= 28586 then return end
	warningReflect:Show()
	timerReflect:Start()
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() == 28586 and self:AntiSpam(3, 52027) then
		if self.Options.SpecWarn52027run then
			specWarnWhirlwind:Show()
			specWarnWhirlwind:Play("runout")
		else
			warningWhirlwind:Show()
		end
	end
end
