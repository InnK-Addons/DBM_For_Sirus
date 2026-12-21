local _, P = ...
local mod = P.New("Loken", 6, 28923)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 52960 59835",
	"SPELL_CAST_SUCCESS 52921"
)

local warningNova = mod:NewSpellAnnounce(52960, 3)

local timerNovaCD = mod:NewCDTimer(30, 52960, nil, nil, nil, 2)

local warningArc = mod:NewTargetAnnounce(52921, 2)
local timerArc = mod:NewCDTimer(15, 52921)

function mod:SPELL_CAST_SUCCESS(args)
	if self:AntiSpam(1) then
		warningArc:Show(args.destName)
		timerArc:Start()
	end
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28923 then return end
	if args:IsSpellID(52960, 59835) then
		warningNova:Show()
		timerNovaCD:Start()
	end
end
