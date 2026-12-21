local _, BC = ...
local mod = BC.New("532", 16, 24560, 24553, 24554, 24555, 24556, 24557, 24558, 24559, 24561)
mod:SetMainBossID(24560)
mod:RegisterKill("kill", 24560)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 17843 44256 46181",
	"SPELL_CAST_SUCCESS 27621 44178 46195",
	"SPELL_AURA_APPLIED 13323 44141 44175 44291 46193 44174 46192"
)

local warnWindFury = mod:NewSpellAnnounce(27621, 2, nil, false)
local warnBlizzard = mod:NewSpellAnnounce(46195, 2)
local warnRenew = mod:NewTargetAnnounce(46192, 3, nil, false)
local warnSoC = mod:NewTargetAnnounce(44141, 2, nil, false)
local warnPolymorph = mod:NewTargetAnnounce(13323, 4)

local specWarnFlashHeal = mod:NewSpecialWarningInterrupt(17843, "HasInterrupt", nil, nil, 1, 2)
local specWarnLHW = mod:NewSpecialWarningInterrupt(46181, "HasInterrupt", nil, nil, 1, 2)
local specWarnPWS = mod:NewSpecialWarningDispel(44175, "MagicDispeller", nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 17843 and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		specWarnFlashHeal:Show(args.sourceName)
		specWarnFlashHeal:Play("kickcast")
	elseif args:IsSpellID(44256, 46181) and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		specWarnLHW:Show(args.sourceName)
		specWarnLHW:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 27621 and self:IsInCombat() then
		warnWindFury:Show()
	elseif args:IsSpellID(44178, 46195) then
		warnBlizzard:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 13323 then
		warnPolymorph:Show(args.destName)
	elseif spellId == 44141 then
		warnSoC:Show(args.destName)
	elseif args:IsSpellID(44175, 44291, 46193) and not args:IsDestTypePlayer() then
		specWarnPWS:Show(args.destName)
		specWarnPWS:Play("dispelboss")
	elseif args:IsSpellID(44174, 46192) and not args:IsDestTypePlayer() then
		warnRenew:Show(args.destName)
	end
end
