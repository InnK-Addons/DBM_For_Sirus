local _, P = ...
local mod = P.New("JedogaShadowseeker", 1, 29310)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 56926 60029 60032",
	"SPELL_DAMAGE 56926 60029",
	"SPELL_CAST_START 56855 60030"
)

local warningThundershock = mod:NewSpellAnnounce(56926, 3)
local warningCycloneStrike = mod:NewSpellAnnounce(56855, 3)

local warningBolt = mod:NewTargetAnnounce(60032, 2)
local move = mod:NewSpecialWarningGTFO(56926, nil, nil, nil, 1, 8)
local timerBolt = mod:NewCDTimer(20, 60032)
local timerShock = mod:NewCDTimer(15, 56926)

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, _, spellName)
	if destGUID == UnitGUID("player") and self:AntiSpam(3) then
		move:Show(spellName)
		move:Play("watchfeet")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(56926, 60029) then
		warningThundershock:Show()
		timerShock:Start()
	elseif args.spellId == 60032 then
		warningBolt:Show(args.destName)
		timerBolt:Start()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(56855, 60030) then
		warningCycloneStrike:Show()
	end
end
