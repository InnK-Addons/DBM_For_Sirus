local _, BC = ...
local mod = BC.New("Yor", 8, 22930)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 36405 34716",
	"SPELL_CAST_START 38361 41438"
)

local warnStomp = mod:NewSpellAnnounce(36405, 2)
local timerBreathCD = mod:NewCDTimer(7.5, 38361)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(38361, 41438) then
		timerBreathCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(36405, 34716) then
		warnStomp:Show()
	end
end
