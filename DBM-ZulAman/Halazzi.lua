local addon = ...
local mod	= DBM:NewMod("Halazzi", addon)

mod:SetRevision("20261220000000")

mod:SetCreatureID(23577)
mod:RegisterCombat("combat",23577)

mod:RegisterEventsInCombat(

	"SPELL_AURA_APPLIED 41254 43303"

)

local isDispeller = select(2, UnitClass("player")) == "PRIEST" or select(2, UnitClass("player")) == "PALADIN"

local specWarnFrenzy		= mod:NewSpecialWarningDispel(41254, select(2, UnitClass("player")) == "HUNTER")
local specWarnDispelShock	= mod:NewSpecialWarningDispel(43303, isDispeller)
local berserkTimer = mod:NewBerserkTimer(300)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23577, "Halazzi")
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23577, "Halazzi", wipe)
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(41254) then
		specWarnFrenzy:Show()
	elseif args:IsSpellID(43303) then
		specWarnDispelShock:Show(args.destName)
	end
end
