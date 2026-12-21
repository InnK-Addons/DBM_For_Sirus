local _, BC = ...
local mod = BC.New("562", 14, 17977)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 39133",
	"SPELL_CAST_SUCCESS 34716 34741",
	"SPELL_SUMMON 34727"
)

local warnTreants = mod:NewSpellAnnounce(34727, 3)
local warnStomp = mod:NewSpellAnnounce(34716, 4)

local timerTreants = mod:NewNextTimer(45, 34727, nil, nil, nil, 1)
local timerStomp = mod:NewBuffActiveTimer(5, 34716, nil, nil, nil, 3)

local volley = mod:NewCDTimer(32, 39133, nil, nil, nil, 2)
local stomp = mod:NewCDTimer(32, 34716, nil, nil, nil, 2)

function mod:SPELL_CAST_START()
	volley:Start()
end

function mod:OnCombatStart(delay)
	BC.Open(volley, 10, delay)
	BC.Open(timerTreants, 15, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 34716 then
		warnStomp:Show()
		timerStomp:Start()
		stomp:Start()
	else
		self:SPELL_SUMMON()
	end
end

function mod:SPELL_SUMMON()
	if self:AntiSpam(3, 1) then
		warnTreants:Show()
		timerTreants:Start()
	end
end
