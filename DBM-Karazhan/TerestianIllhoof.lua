local addon = ...
local mod = DBM:NewMod("TerestianIllhoof", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(15688)

mod:SetBossHealthInfo(
	15688, L.name
)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 305354",
	"SPELL_AURA_APPLIED 305351 30115 305367 305360 305354",
	"SPELL_CAST_START 305345"
)

local warningHandCast = mod:NewCastAnnounce(305345, 3)

local timerHandCD    = mod:NewCDTimer(15, 305345)
local timerMarkCD    = mod:NewCDTimer(33, 305351)
local timerSacrifice = mod:NewCDTimer(42, 30115)

local WarnMark     = mod:NewTargetAnnounce(305351, 3)
local specWarnMark = mod:NewSpecialWarningYou(305351)
local specWarnSeed = mod:NewSpecialWarningSpell(305360, "Tank")
local specWarnDart = mod:NewSpecialWarningStack(305367, nil, 7)

mod.vb.tolik = true

function mod:resetTolik()
	self.vb.tolik = true
end

local timerMeditation = mod:NewTargetTimer(25, 305354)
local warnMeditation = mod:NewYouAnnounce(305354, 3)

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 15688, "Terestian Illhoof")
	if self:IsDifficulty("normal10") then
		timerSacrifice:Start(28)
	elseif self:IsDifficulty("heroic10") then
		self.vb.tolik = true
		timerHandCD:Start()
		timerMarkCD:Start()
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 15688, "Terestian Illhoof", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305345) then
		warningHandCast:Show()
		timerHandCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305354 then
		timerMeditation:Start(args.destName)
		if args:IsPlayer() then warnMeditation:Show() end
	elseif args:IsSpellID(305351) then
		if args.sourceName == L.name then
			timerMarkCD:Start()
			WarnMark:Show(args.destName)
		elseif self.vb.tolik then
			self.vb.tolik = false
			self:ScheduleMethod(2, "resetTolik")
		end
		if args:IsPlayer() then
			specWarnMark:Show()
		end
	elseif args:IsSpellID(30115) then
		timerSacrifice:Start()
	elseif args:IsSpellID(305367) and args:IsPlayer() and ((args.amount or 1) >= 7) then
		specWarnDart:Show(args.amount)
	elseif args:IsSpellID(305360) and args:IsPlayer() then
		specWarnSeed:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 305354 then timerMeditation:Cancel(args.destName) end
end
