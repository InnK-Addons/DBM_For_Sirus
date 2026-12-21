local addon = ...
local mod 	= 	DBM:NewMod("Maulgar", addon);
local L		= 	mod:GetLocalizedStrings()

mod:SetRevision("20261221000000")
mod:SetCreatureID(18831)
mod:SetUsedIcons(8,7,6,5,4)

mod:RegisterCombat("combat", 18831)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305221 305231",
	"SPELL_CAST_SUCCESS 16508",
	"SPELL_AURA_APPLIED 305216 305247 305248 33238 33054 305236",
	"SPELL_AURA_REMOVED 305216 305215",
	"UNIT_DIED"
)

local isDispeller = select(2, UnitClass("player")) == "PRIEST" or select(2, UnitClass("player")) == "SHAMAN" or select(2, UnitClass("player")) == "MAGE"

mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)

local specWarnMelee                  = mod:NewSpecialWarningMove(33238, "Melee")

local timerWhirlCD                   = mod:NewCDTimer(55, 33238)
local timerWhirl                     = mod:NewTimer(15, "TimerWhirl", 33238)
local timerIntimidateCD              = mod:NewCDTimer(16, 16508)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)

local warnMight                      = mod:NewAnnounce("WarnMight", 2)

local specWarnShield                 = mod:NewSpecialWarningDispel(33054, isDispeller)
local specWarnKickCleanse            = mod:NewSpecialWarning("KickNow", "-Melee")

local timerMight                     = mod:NewTargetTimer(60, 305216, "timerActive")
local timerMightCD                   = mod:NewCDTimer(60, 305216)

mod:AddBoolOption("WarnMight",true)
mod:AddBoolOption("AnnounceToChat",false)

local warnHeroicShield = mod:NewSpecialWarningDispel(305247, isDispeller)
local warnGreaterShield = mod:NewTargetAnnounce(305248, 3)
local warnSacrifice = mod:NewSpellAnnounce(305231, 3)

local warnBomb = mod:NewTargetAnnounce(305236, 4)
local bombOnYou = mod:NewSpecialWarningYou(305236)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 18831, "High King Maulgar")
	if self:IsHeroic() and delay < 5 then
		timerMightCD:Start(5 - delay)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 18831, "High King Maulgar", wipe)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 305231 then
		warnSacrifice:Show()
	elseif args:IsSpellID(305221) then
		specWarnKickCleanse:Show(args.spellName)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(16508) then
		timerIntimidateCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305236 then
		warnBomb:CombinedShow(0.3, args.destName)
		if args:IsPlayer() then bombOnYou:Show() end
	elseif args:IsSpellID(305216) then
		timerMightCD:Start()
		warnMight:Show(args.destName)
		timerMight:Start(args.destName)
		if self.Options.AnnounceToChat and IsInRaid() then
			local unit = DBM:GetUnitIdFromGUID(args.destGUID)
			local activeIcon = unit and GetRaidTargetIndex(unit)
			SendChatMessage((activeIcon and ("{rt" .. activeIcon .. "} ") or "") .. self.localization.warnings.WarnMight:format(args.destName), "RAID")
		end
	elseif args.spellId == 305248 then
		warnGreaterShield:Show(args.destName)
	elseif args:IsSpellID(305247) then
		warnHeroicShield:Show(args.destName)
	elseif args:IsSpellID(33054) then
		specWarnShield:Show(args.destName)
	elseif args:IsSpellID(33238) then
		timerWhirlCD:Start()
		timerWhirl:Start()
		specWarnMelee:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 305216 then
		timerMight:Stop(args.destName)
	elseif args.spellId == 305215 and args:GetDestCreatureID() == 18831 then
		timerMightCD:Stop()
	end
end

function mod:UNIT_DIED(args)
	local cid = args:GetDestCreatureID()
	if (cid == 18832 or cid == 18834 or cid == 18835 or cid == 18836) and self:IsHeroic() then
		timerMightCD:Start(5)
	end
end
