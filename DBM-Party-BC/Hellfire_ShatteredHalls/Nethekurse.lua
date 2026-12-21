local _, BC = ...
local mod = BC.New("566", 3, 16807)
mod:SetModelOffset(-1, 0.4, -0.4)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 30496"
)

local warnShadowFissure = mod:NewSpellAnnounce(30496, 3)

local timerShadowFissureCD = mod:NewNextTimer(8.5, 30496, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(timerShadowFissureCD, 8.3, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 30496 then
		warnShadowFissure:Show()
		timerShadowFissureCD:Start()
	end
end
