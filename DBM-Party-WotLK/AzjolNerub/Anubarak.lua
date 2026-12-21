local _, P = ...
local mod = P.New("Anubarak", 2, 29120)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 53472 59433",
	"SPELL_AURA_REMOVED 53467 53468"
)

local warningPound = mod:NewSpellAnnounce(53472, 3)

local timerEmerge = mod:NewTimer(60, "TimerEmerge", 53467)

function mod:SPELL_AURA_REMOVED()
	if self:AntiSpam(5) then timerEmerge:Start() end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(53472, 59433) then
		warningPound:Show()
	end
end
