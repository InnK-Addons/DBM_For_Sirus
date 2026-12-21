local _, P = ...
local mod, L = P.New("GrandChampions", 13, 34657, 34701, 34702, 34703, 34705, 35569, 35570, 35571, 35572, 35617)
mod:RegisterCombat("combat")
mod:SetWipeTime(60)
mod:SetDetectCombatInVehicle(false)

mod:RegisterKill("yell", L.YellCombatEnd)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68318 67528",
	"SPELL_CAST_SUCCESS 66045",
	"SPELL_AURA_APPLIED 66043 68311 67534 67594 68316"
)

local warnHealingWave = mod:NewSpellAnnounce(67528, 2)
local warnPolymorph = mod:NewTargetAnnounce(66043, 1)

local specWarnPoison = mod:NewSpecialWarningMove(67594, nil, nil, nil, 1, 8)
local specWarnHaste = mod:NewSpecialWarningDispel(66045, "MagicDispeller", nil, nil, 1, 2)
local specWarnHex = mod:NewSpecialWarningDispel(67534, "RemoveCurse", nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(68318, 67528) then
		warnHealingWave:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 66045 and not args:IsDestTypePlayer() then
		specWarnHaste:Show(args.destName)
		specWarnHaste:Play("dispelboss")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(66043, 68311) then
		warnPolymorph:Show(args.destName)
	elseif args.spellId == 67534 and self:CheckDispelFilter("curse") then
		specWarnHex:Show(args.destName)
		specWarnHex:Play("helpdispel")
	elseif args:IsSpellID(67594, 68316) and args:IsPlayer() then
		specWarnPoison:Show()
		specWarnPoison:Play("watchfeet")
	end
end
