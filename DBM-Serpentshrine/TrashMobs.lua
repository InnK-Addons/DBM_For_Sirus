local addon = ...
local mod = DBM:NewMod("TrashMobs", addon)

mod:SetRevision("20261220000000")

mod:SetCreatureID(21251)

mod:RegisterEvents(
	"SPELL_AURA_APPLIED 39042"

)

local specWarnRange = mod:NewSpecialWarningMoveAway(39042)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39042) then
		DBM.RangeCheck:Show(10)
		if args:IsPlayer() and self:AntiSpam(4) then
			specWarnRange:Show()
		end
	end
end

function mod:OnCombatEnd()
	DBM.RangeCheck:Hide()
end
