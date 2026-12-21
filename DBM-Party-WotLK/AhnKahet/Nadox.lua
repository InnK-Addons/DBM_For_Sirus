local _, P = ...
local mod = P.New("Nadox", 1, 29309)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 56130 59467 56153",
	"SPELL_AURA_REMOVED 56130 59467"
)

local warningPlague = mod:NewTargetAnnounce(56130, 2, nil, "Healer")

local warningGuardian = mod:NewSpellAnnounce(56153, 3)
local timerPlague = mod:NewTargetTimer(30, 56130, nil, "Healer", nil, 3)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(56130, 59467) then
		warningPlague:Show(args.destName)
		timerPlague:Start(args.destName)
	elseif args.spellId == 56153 and self:AntiSpam(30) then
		warningGuardian:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(56130, 59467) then
		timerPlague:Stop(args.destName)
	end
end
