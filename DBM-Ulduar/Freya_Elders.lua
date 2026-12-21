local addon = ...
local mod = DBM:NewMod("Freya_Elders", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetModelID(32914)

mod:RegisterEvents(
	"SPELL_CAST_START 62344 62325 62932",
	"SPELL_AURA_APPLIED 62310 62928",
	"SPELL_AURA_REMOVED 62310 62928",
	"UNIT_DIED"
)

local specWarnImpale			= mod:NewSpecialWarningTaunt(62928, nil, nil, nil, 1, 2)
local specWarnFistofStone		= mod:NewSpecialWarningRun(62344, "Tank", nil, nil, 4, 2)
local specWarnGroundTremor		= mod:NewSpecialWarningCast(62932, "SpellCaster", nil, nil, 1, 2)

local timerImpale				= mod:NewTargetTimer(5, 62928, nil, "Healer|Tank", nil, 5)

function mod:SPELL_CAST_START(args)
	if args.spellId == 62344 then
		specWarnFistofStone:Show()
		specWarnFistofStone:Play("justrun")
	elseif args:IsSpellID(62325, 62932) then
		specWarnGroundTremor:Show()
		specWarnGroundTremor:Play("stopcast")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(62310, 62928) then
		if not args:IsPlayer() then
			specWarnImpale:Show(args.destName)
			specWarnImpale:Play("tauntboss")
		end
		timerImpale:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(62310, 62928) then
		timerImpale:Stop(args.destName)
	end
end

function mod:UNIT_DIED(args)
	if self.Options.TrashRespawnTimer and not DBT:GetBar(L.TrashRespawnTimer) then
		local guid = args:GetDestCreatureID()
		if guid == 33430 or guid == 33355 or guid == 33354 then
			DBT:CreateBar(7200, L.TrashRespawnTimer)
		end
	end
end
