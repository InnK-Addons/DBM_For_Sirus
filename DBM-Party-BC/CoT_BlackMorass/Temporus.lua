local _, BC = ...
local mod = BC.New("553", 12, 17880)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 31458 38592",
	"SPELL_AURA_REMOVED 31458 38592"
)

local specWarnSpellReflect = mod:NewSpecialWarningReflect(38592, nil, nil, nil, 1, 2)
local specWarnHasten = mod:NewSpecialWarningDispel(31458, "MagicDispeller", nil, nil, 1, 2)

local timerSpellReflect = mod:NewBuffActiveTimer(6, 38592, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerSpellReflectCD = mod:NewCDTimer(30, 38592, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerHasten = mod:NewTargetTimer(10, 31458, nil, "MagicDispeller|Healer|Tank", nil, 5, nil, DBM_COMMON_L.TANK_ICON)

function mod:OnCombatStart(delay)
	BC.Open(timerSpellReflectCD, 30, delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31458 and not args:IsDestTypePlayer() then
		specWarnHasten:Show(args.destName)
		specWarnHasten:Play("dispelboss")
		timerHasten:Start(nil, args.destName)
	elseif args.spellId == 38592 then
		specWarnSpellReflect:Show(args.destName)
		specWarnSpellReflect:Play("stopattack")
		timerSpellReflect:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 31458 then
		timerHasten:Stop(args.destName)
	elseif args.spellId == 38592 then
		timerSpellReflect:Stop()
		timerSpellReflectCD:Start()
	end
end
