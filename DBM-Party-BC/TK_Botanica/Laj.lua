local _, BC = ...
local mod = BC.New("561", 14, 17980)
mod:SetModelScale(0.8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 38549",
	"SPELL_AURA_APPLIED 34697",
	"SPELL_AURA_REMOVED 34697"
)

local warnAllergic = mod:NewTargetNoFilterAnnounce(34697, 2)

local timerAllergic = mod:NewTargetTimer(18, 34697, nil, nil, nil, 3)

local teleport = mod:NewCDTimer(20, 38549, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(teleport, 20, delay)
end

function mod:SPELL_CAST_SUCCESS()
	teleport:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 34697 then
		warnAllergic:Show(args.destName)
		timerAllergic:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 34697 then
		timerAllergic:Stop(args.destName)
	end
end
