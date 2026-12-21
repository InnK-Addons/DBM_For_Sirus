local addon = ...
local mod = DBM:NewMod("Patchwerk", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16028)

mod:RegisterCombat("combat_yell", L.yell1, L.yell2)

mod:RegisterEventsInCombat(
	"UNIT_HEALTH boss1",
	"SPELL_CAST_START 373318 373319 373322",
	"SPELL_DAMAGE 28308 59192",
	"SPELL_MISSED 28308 59192"
)

local enrageTimer	= mod:NewBerserkTimer(360)

mod:AddBoolOption("WarningHateful", false, "announce", nil, nil, nil, 28308)

local timerRot = mod:NewCDTimer(12, 373318)
local timerPlague = mod:NewCDTimer(12, 373319)
local warnRot = mod:NewSpellAnnounce(373318, 2)
local warnPlague = mod:NewSpellAnnounce(373319, 2)
local warnBileSoon = mod:NewSoonAnnounce(373322, 2)
local warnBile = mod:NewSpellAnnounce(373322, 3)

mod.vb.bileThreshold = 80

function mod:UNIT_HEALTH(unit)
	if not self:IsHeroic() or self:GetUnitCreatureId(unit) ~= 16028 then return end
	local maxHealth = UnitHealthMax(unit)
	if maxHealth <= 0 then return end
	local health = UnitHealth(unit) * 100 / maxHealth
	while self.vb.bileThreshold > 0 and health <= self.vb.bileThreshold + 3 do
		if health > self.vb.bileThreshold then warnBileSoon:Show() end
		self.vb.bileThreshold = self.vb.bileThreshold - 20
	end
end

local function announceStrike(target, damage)
	SendChatMessage(L.HatefulStrike:format(target, damage), "RAID")
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		self.vb.bileThreshold = 80
		timerRot:Start(12 - delay)
	end
	enrageTimer:Start(-delay)

end

function mod:SPELL_DAMAGE(_, _, _, _, destName, _, spellId, _, _, amount)
	if (spellId == 28308 or spellId == 59192) and self.Options.WarningHateful and DBM:GetRaidRank() >= 1 then
		announceStrike(destName, amount or 0)
	end
end

function mod:SPELL_MISSED(_, _, _, _, destName, _, spellId, _, _, missType)
	if (spellId == 28308 or spellId == 59192) and self.Options.WarningHateful and DBM:GetRaidRank() >= 1 then
		announceStrike(destName, getglobal("ACTION_SPELL_MISSED_"..(missType)) or "")
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373318 then
		warnRot:Show()
		timerPlague:Start()
	elseif args.spellId == 373319 then
		warnPlague:Show()
		timerRot:Start()
	elseif args.spellId == 373322 then
		warnBile:Show()
	end
end
