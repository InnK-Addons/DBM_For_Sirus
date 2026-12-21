local _, BC = ...
local mod = BC.New("Tavarok", 8, 18343)
mod:SetModelScale(0.5)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 33919",
	"SPELL_AURA_APPLIED 32361 33919",
	"SPELL_AURA_REMOVED 32361"
)

local WarnPrison = mod:NewTargetNoFilterAnnounce(32361, 3)

local specWarnQuake = mod:NewSpecialWarningSpell(33919, nil, nil, nil, 2, 2)

local timerEarthquakeCD = mod:NewCDTimer(22, 33919, nil, nil, nil, 2)
local timerPrisonCD = mod:NewCDTimer(17.8, 32361, nil, nil, nil, 2)
local timerPrison = mod:NewTargetTimer(5, 32361, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(timerEarthquakeCD, 10, delay)
	BC.Open(timerPrisonCD, 17, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 33919 then
		specWarnQuake:Show()
		specWarnQuake:Play("stunsoon")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 32361 then
		WarnPrison:Show(args.destName)
		timerPrison:Start(nil, args.destName)
		timerPrisonCD:Start()
	elseif self:AntiSpam(1, 1) then
		timerEarthquakeCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 32361 then
		timerPrison:Stop(args.destName)
	end
end
