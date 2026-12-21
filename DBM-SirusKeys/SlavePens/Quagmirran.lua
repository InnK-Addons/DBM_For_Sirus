local _, Keys = ...
local mod = Keys.New("572", 6, 17942)
mod:SetModelOffset(-2, 0.4, -1)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199061",
	"SPELL_CAST_SUCCESS 39340 199033",
	"SPELL_AURA_APPLIED 199058 39340",
	"SPELL_DAMAGE 32055",
	"SPELL_MISSED 32055"
)

local poisonCD = mod:NewCDTimer("v12-17.1", 39340, nil, nil, nil, 2)
local cleaveCD = mod:NewCDTimer("v15.5-20.1", 199061, nil, "Melee", nil, 2)
local sprayCD = mod:NewCDTimer(20, 199033, nil, nil, nil, 3)
local sprayTarget = mod:NewTargetTimer(5, 199033, nil, nil, nil, 3)
local uppercutCD = mod:NewCDTimer("v20-20.5", 32055, nil, "Tank", nil, 5)
local poison = mod:NewSpecialWarning("WarnPoison", "RemovePoison", nil, nil, 1, 2, nil, 39340, 39340)
local cleave = mod:NewSpecialWarningDodge(199061, "-Tank", nil, nil, 1, 2)
local spray = mod:NewTargetAnnounce(199033, 3)
local sprayYou = mod:NewSpecialWarningMoveAway(199033, nil, nil, nil, 1, 2)
local frenzy = mod:NewSpellAnnounce(199058, 4)

function mod:OnCombatStart(delay)
	Keys.Open(poisonCD, 6.4, delay)
	Keys.Open(cleaveCD, 9.3, delay)
	Keys.Open(sprayCD, 10.4, delay)
	Keys.Open(uppercutCD, 15.5, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17942 then return end
	cleaveCD:Start()
	cleave:Show()
	cleave:Play("frontal")
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() ~= 17942 then return end
	if args.spellId == 39340 then
		poisonCD:Start()
	elseif args.spellId == 199033 then
		sprayCD:Start()
		if not args.destName or not args:IsDestTypePlayer() then return end
		sprayTarget:Start(nil, args.destName)
		if args:IsPlayer() then
			sprayYou:Show()
			sprayYou:Play("runout")
		else
			spray:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() ~= 17942 then return end
	if args.spellId == 199058 then
		if args:GetDestCreatureID() == 17942 then frenzy:Show() end
	elseif args:IsDestTypePlayer() and self:AntiSpam(2, 39340) and self:CheckDispelFilter("poison") then
		poison:Show()
		poison:Play("helpdispel")
	end
end

function mod:SPELL_DAMAGE(sourceGUID)
	if DBM:GetCIDFromGUID(sourceGUID) == 17942 and self:AntiSpam(2, 32055) then
		uppercutCD:Start()
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE
