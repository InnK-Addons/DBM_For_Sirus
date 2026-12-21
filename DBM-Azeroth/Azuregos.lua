local addon = ...
local mod	= DBM:NewMod("Azuregos", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(6109)

mod:EnableWBEngageSync()

mod:RegisterCombat("yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 21099",
	"SPELL_CAST_SUCCESS 22067 21147"
)

local warningFrostBreath		= mod:NewSpellAnnounce(21099, 3)

local specWarnArcaneVacuum		= mod:NewSpecialWarningSpell(21147, nil, nil, nil, 2, 5)
local specWarnReflection		= mod:NewSpecialWarningSpell(22067, "CasterDps", nil, nil, 1, 2)

function mod:OnCombatStart(_, yellTriggered)
	if yellTriggered then

	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 21099 and self:AntiSpam(3, 2) then
		warningFrostBreath:Show()

	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 22067 then
		specWarnReflection:Show()
		specWarnReflection:Play("stilldanger")

	elseif args.spellId == 21147 and self:AntiSpam(5, 1) then
		specWarnArcaneVacuum:Show()
		specWarnArcaneVacuum:Play("teleyou")

	end
end
