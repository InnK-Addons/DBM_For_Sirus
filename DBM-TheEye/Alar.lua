local addon = ...
local mod = DBM:NewMod("Alar", addon)

local CL = DBM_COMMON_L
mod:SetRevision("20261220000000")

mod:SetCreatureID(19514)
mod:RegisterCombat("combat", 19514)
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 34229 35181 308640",
	"SPELL_CAST_START 34342 46599 308638 308987 308633 308671 308663 308664 308665 308666",
	"SPELL_HEAL 34342",
	"UNIT_HEALTH"
)

local warnPlatSoon    = mod:NewAnnounce("WarnPlatSoon", 3, 46599)
local warnFeatherSoon = mod:NewSoonAnnounce(34229, 4)
local warnBombSoon    = mod:NewSoonAnnounce(35181, 3)
local warnBomb        = mod:NewTargetAnnounce(35181, 3)

local specWarnBomb = mod:NewSpecialWarningYou(35181)

local timerNextPlat    = mod:NewTimer(43, "TimerNextPlat", 46599)
local timerFeather     = mod:NewCastTimer(10, 34229)
local timerNextFeather = mod:NewCDTimer(180, 34229)
local timerNextCharge  = mod:NewCDTimer(20, 35412)
local timerNextBomb    = mod:NewCDTimer(46, 35181)

local berserkTimer = mod:NewBerserkTimer(360)

local specWarnPhase2Soon    = mod:NewSpecialWarning("WarnPhase2Soon", 1)
local specWarnPhase2        = mod:NewSpecialWarning("WarnPhase2", 1)
local specWarnFlamefall     = mod:NewSpecialWarningSpell(308987, nil, nil, nil, 1, 2)
local specWarnAnimated      = mod:NewSpecialWarningSpell(308633, nil, nil, nil, 1, 2)
local specWarnFireSign      = mod:NewSpecialWarningSpell(308638, nil, nil, nil, 1, 2)
local specWarnPhoenixScream = mod:NewSpecialWarningSpell(308671, nil, nil, nil, 1, 2)

local timerAnimatedCD      = mod:NewCDTimer(70, 308633, nil, "Healer", nil, 5, nil, CL.HEALER_ICON)
local timerFireSignCD      = mod:NewCDTimer(39, 308638, nil, "Healer", nil, 5, nil, CL.HEALER_ICON)
local timerFlamefallCD     = mod:NewCDTimer(31, 308987, nil, nil, nil, 1, nil, CL.DEADLY_ICON)
local timerPhoenixScreamCD = mod:NewCDTimer(20, 308671, nil, nil, nil, 1, nil, CL.HEROIC_ICON)

local timerAnimatedCast      = mod:NewCastTimer(2, 308633, nil, nil, nil, 2)
local timerFireSignCast      = mod:NewCastTimer(1, 308638, nil, nil, nil, 2)
local timerFlamefallCast     = mod:NewCastTimer(5, 308987, nil, nil, nil, 2, nil, CL.DEADLY_ICON, nil, 1, 5)
local timerPhase2Cast        = mod:NewCastTimer(20, 308640, nil, nil, nil, 1, nil, CL.DEADLY_ICON)

local timerPhoenixScreamCast = mod:NewCastTimer(2, 308671, nil, nil, nil, 6, nil, CL.HEROIC_ICON)
local timerScatteringCast    = mod:NewCastTimer(20, 308663)
local timerWeaknessCast      = mod:NewCastTimer(20, 308664)
local timerFuryCast          = mod:NewCastTimer(20, 308665)
local timerFatigueCast       = mod:NewCastTimer(20, 308666)

mod:AddSetIconOption("SetIconOnAlar", 308663, true, true, { 2, 6, 7, 8 })
mod:AddBoolOption("FeatherIcon")
mod:AddBoolOption("YellOnFeather", true, "announce")
mod:AddBoolOption("FeatherArrow")

mod.vb.phase = 0

local warned_preP1 = false

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 19514, "Al'ar")

	self:SetStage(1)
	if mod:IsDifficulty("heroic25") then
		timerAnimatedCD:Start()
		timerFireSignCD:Start()
		timerFlamefallCD:Start()
		berserkTimer:Start(444)
		warned_preP1 = false
	else
		berserkTimer:Start()
		timerNextPlat:Start(39)
		timerNextFeather:Start()
		warnPlatSoon:Schedule(36)
		warnFeatherSoon:Schedule(169)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 19514, "Al'ar", wipe)
end

function mod:Platform()
	timerNextPlat:Start()
	warnPlatSoon:Schedule(33)
	self:UnscheduleMethod("Platform")
	self:ScheduleMethod(36, "Platform")
end

function mod:SPELL_HEAL(_, _, _, _, _, _, spellId)
	if spellId == 34342 then
		self:SetStage(2)
		specWarnPhase2:Show()
		berserkTimer:Cancel()
		berserkTimer:Start(480)
		timerNextBomb:Start(30)
		timerNextPlat:Cancel()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 34229 then
		timerFeather:Start()
		timerNextFeather:Start()
		timerNextPlat:Cancel()
		timerNextPlat:Schedule(10)
		self:UnscheduleMethod("Platform")
		self:ScheduleMethod(46, "Platform")
	elseif spellId == 35181 then
		warnBomb:Show(args.destName)
		timerNextBomb:Start()
		if args:IsPlayer() then
			specWarnBomb:Show()
		end
	elseif spellId == 308640 then
		timerPhase2Cast:Start()
		specWarnPhase2:Show()
		berserkTimer:Cancel()
		berserkTimer:Start(500)
		self:SetStage(2)
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 34342 then
		timerFeather:Cancel()
		timerNextFeather:Cancel()
		timerNextPlat:Cancel()
		self:UnscheduleMethod("Platform")
		warnPlatSoon:Cancel()
		warnFeatherSoon:Cancel()
		timerNextCharge:Start()
		timerNextBomb:Start()
		warnBombSoon:Schedule(43)
	elseif spellId == 46599 then
		timerNextPlat:Start(33)
	elseif spellId == 308638 then
		specWarnFireSign:Show()
		timerFireSignCD:Start()
		timerFireSignCast:Start()
	elseif spellId == 308987 then
		specWarnFlamefall:Show()
		timerFlamefallCD:Start()
		timerFlamefallCast:Start()
	elseif spellId == 308633 then
		specWarnAnimated:Show()
		timerAnimatedCD:Start()
		timerAnimatedCast:Start()

	elseif spellId == 308671 then
		timerPhoenixScreamCast:Start()
		timerPhoenixScreamCD:Start()
		specWarnPhoenixScream:Show()
	elseif spellId == 308663 then
		timerScatteringCast:Start()
		if self.Options.SetIconOnAlar then
			self:ScanForMobs(args.destGUID, 1, 7, 1, 0.1, 20, "SetIconOnAlar")
		end
	elseif spellId == 308664 then
		timerWeaknessCast:Start()
		if self.Options.SetIconOnAlar then
			self:ScanForMobs(args.destGUID, 1, 6, 1, 0.1, 20, "SetIconOnAlar")
		end
	elseif spellId == 308665 then
		timerFuryCast:Start()
		if self.Options.SetIconOnAlar then
			self:ScanForMobs(args.destGUID, 1, 2, 1, 0.1, 20, "SetIconOnAlar")
		end
	elseif spellId == 308666 then
		timerFatigueCast:Start()
		if self.Options.SetIconOnAlar then
			self:ScanForMobs(args.destGUID, 1, 8, 1, 0.1, 20, "SetIconOnAlar")
		end
	end
end

function mod:UNIT_HEALTH(uId)
		if not warned_preP1 and self:GetUnitCreatureId(uId) == 19514 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.07 then
		warned_preP1 = true
		specWarnPhase2Soon:Show()
		end
end
