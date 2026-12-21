local _, P = ...
local mod = P.New("Volazj", 1, 29311)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"UNIT_SPELLCAST_START boss1",
	"SPELL_CAST_START 57496",
	"SPELL_CAST_SUCCESS 59974 59975"
)

local warningInsanity = mod:NewCastAnnounce(57496, 3)
local warningFlay = mod:NewTargetAnnounce(59974, 4)
local warningVolley = mod:NewSpellAnnounce(59975, 2)
local timerInsanity = mod:NewCastTimer(5, 57496, nil, nil, nil, 6)
local timerFlay = mod:NewCDTimer(20, 59974)
local timerVolley = mod:NewCDTimer(6, 59975)

function mod:OnCombatStart(delay)
	if self:IsDifficulty("normal5") then return end
	P.Open(timerFlay, 8, delay)
	P.Open(timerVolley, 16, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 59974 then
		warningFlay:Show(args.destName)
		timerFlay:Start()
	else
		warningVolley:Show()
		timerVolley:Start()
	end
end

function mod:SPELL_CAST_START()
	if self:AntiSpam(2) then
		warningInsanity:Show()
		timerInsanity:Start()
	end
end

function mod:UNIT_SPELLCAST_START(_, spellName)
	if spellName == GetSpellInfo(57496) then self:SPELL_CAST_START() end
end
