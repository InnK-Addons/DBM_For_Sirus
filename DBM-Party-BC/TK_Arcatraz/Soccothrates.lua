local _, BC = ...
local mod = BC.New("550", 15, 20886)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 39006 35759",
	"SPELL_CAST_SUCCESS 36512 35769",
	"SPELL_AURA_APPLIED 35759 39006"
)

local warnKnockaway = mod:NewSpellAnnounce(36512, 2, nil, nil, nil, nil, nil, 2)

local specwarnFelFireShock = mod:NewSpecialWarningDispel(35759, "Healer", nil, nil, 1, 2)

local charge = mod:NewCDTimer(11, 35769, nil, nil, nil, 3)
local shock = mod:NewCDTimer(60, 39006, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(charge, 11, delay)
	BC.Open(shock, 35, delay)
end

function mod:SPELL_CAST_START()
	shock:Start()
end

function mod:SPELL_CAST_SUCCESS(args)
	charge:Start()
	if args.spellId == 36512 then
		warnKnockaway:Show()
		warnKnockaway:Play("carefly")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(35759, 39006) and self:CheckDispelFilter("magic") then
		specwarnFelFireShock:Show(args.destName)
		specwarnFelFireShock:Play("dispelnow")
	end
end
