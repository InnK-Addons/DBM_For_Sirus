local _, BC = ...
local mod = BC.New("548", 15, 20870)
mod:RegisterEventsInCombat(
	"SPELL_DAMAGE 36121 39004",
	"SPELL_MISSED 36121 39004",
	"SPELL_PERIODIC_DAMAGE 36121 39004",
	"SPELL_PERIODIC_MISSED 36121 39004",
	"SPELL_CAST_START 36127 39005",
	"SPELL_CAST_SUCCESS 36119 30533",
	"SPELL_AURA_APPLIED 39367 32863 36123",
	"SPELL_AURA_REMOVED 39367 32863 36123"
)

local warnVoid = mod:NewSpellAnnounce(36119, 3)

local specwarnNova = mod:NewSpecialWarningSpell(39005, nil, nil, nil, 2, 2)
local specwarnSoC = mod:NewSpecialWarningDispel(39367, "Healer", nil, nil, 1, 2)
local specWarnGTFO = mod:NewSpecialWarningGTFO(36121, nil, nil, nil, 1, 8)

local timerSoC = mod:NewTargetTimer(18, 39367, nil, "Healer", nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(36127, 39005) then
		specwarnNova:Show()
		specwarnNova:Play("aesoon")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(36119, 30533) then
		warnVoid:Show()
	end
end

do
	local player = UnitGUID("player")

	function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
		if (spellId == 36121 or spellId == 39004) and destGUID == player and self:AntiSpam(4, 1) then
			specWarnGTFO:Show(spellName)
			specWarnGTFO:Play("watchfeet")
		end
	end
	mod.SPELL_MISSED = mod.SPELL_DAMAGE
	mod.SPELL_PERIODIC_DAMAGE = mod.SPELL_DAMAGE
	mod.SPELL_PERIODIC_MISSED = mod.SPELL_DAMAGE
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39367, 32863, 36123) then
		if self:CheckDispelFilter("magic") then
			specwarnSoC:Show(args.destName)
			specwarnSoC:Play("dispelnow")
		end
		timerSoC:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39367, 32863, 36123) then
		timerSoC:Stop(args.destName)
	end
end
