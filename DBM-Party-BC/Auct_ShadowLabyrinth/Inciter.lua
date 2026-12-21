local _, BC = ...
local mod = BC.New("545", 10, 18667)
mod:SetModelScale(0.95)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 33676 33707"
)

local warnChaos = mod:NewSpellAnnounce(33676, 4)

local timerChaos = mod:NewBuffActiveTimer(15, 33676, nil, nil, nil, 3)
local timerNextChaos = mod:NewNextTimer(70, 33676, nil, nil, nil, 6)

local stomp = mod:NewCDTimer(37, 33707, nil, nil, nil, 2)

function mod:OnCombatStart(delay)
	BC.Open(stomp, 19, delay)
	BC.Open(timerNextChaos, 15, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 33707 then
		stomp:Start()
	else
		warnChaos:Show()
		timerChaos:Start()
		timerNextChaos:Start()
	end
end
