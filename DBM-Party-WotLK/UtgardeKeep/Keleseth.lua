local _, P = ...
local mod = P.New("Keleseth", 10, 23953)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 48400",
	"SPELL_AURA_REMOVED 48400"
)

local warningTomb = mod:NewTargetNoFilterAnnounce(48400, 4)

local timerTomb = mod:NewTargetTimer(10, 48400)
local timerTombCD = mod:NewCDTimer(17, 48400)

function mod:OnCombatStart(delay)
	P.Open(timerTombCD, 17, delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 48400 then
		warningTomb:Show(args.destName)
		timerTomb:Start(args.destName)
		timerTombCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 48400 then
		timerTomb:Stop(args.destName)
	end
end
