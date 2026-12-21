local _, P = ...
local mod = P.New("Hadronox", 2, 28921)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 53400 59419 57731 53406",
	"SPELL_AURA_APPLIED 53030 59417",
	"SPELL_PERIODIC_DAMAGE 53400 59419",
	"SPELL_PERIODIC_MISSED 53400 59419"
)

local warningLeech = mod:NewSpellAnnounce(53030, 1)

local warningCloud = mod:NewSpellAnnounce(53400, 3)
local warningGrab = mod:NewSpellAnnounce(57731, 2)
local specWarnGTFO = mod:NewSpecialWarningGTFO(53400, nil, nil, nil, 1, 8)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(53400, 59419) then
		warningCloud:Show()
	else
		warningGrab:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(53030, 59417) and args:IsPlayer() then
		warningLeech:Show()
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
	if (spellId == 53400 or spellId == 59419) and destGUID == UnitGUID("player") and self:AntiSpam(3, 1) then
		specWarnGTFO:Show(spellName)
		specWarnGTFO:Play("watchfeet")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE
