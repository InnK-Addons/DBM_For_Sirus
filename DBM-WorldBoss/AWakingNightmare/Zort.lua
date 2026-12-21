local addon = ...
local mod = DBM:NewMod("Zort", addon, 2)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(50702)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat", 50702)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 307829 307820 307818 307817 308520 307852 308512 307845 307844",
	"SPELL_CAST_SUCCESS 308520 307834 318956",
	"SPELL_AURA_APPLIED 307815 307839 307842 308512 307861 308517 308620 308515 307834 307833",
	"SPELL_AURA_APPLIED_DOSE 307815 307839 307842 308512 308517 307861 308620 308515 307834 307833",
	"SPELL_AURA_REMOVED 307839 308516 308517 318956 307861",
	"SPELL_INTERRUPT 307829",
	"CHAT_MSG_SAY",
	"UNIT_HEALTH"
)

mod:AddTimerLine(L.name)

local warnFlame               = mod:NewTargetAnnounce(307839, 2)
local warnFlame2              = mod:NewTargetAnnounce(307861, 2)
local warnSveaz               = mod:NewTargetAnnounce(308620, 3)

local warnInternalbleeding    = mod:NewStackAnnounce(307833, 2, nil, "Tank|Healer")

local specWarnBreathNightmare = mod:NewSpecialWarningDispel(308512, "RemoveDisease", nil, nil, 1, 6)

local specWarnRazrsveaz       = mod:NewSpecialWarning("KnopSv", 3)
local specCowardice           = mod:NewSpecialWarning(
	"Cowardice"
	, 3)

local specWarnshkval          = mod:NewSpecialWarningGTFO(307821, nil, nil, nil, 1, 2)
local specWarnTraitor         = mod:NewSpecialWarningStack(307814, nil, 2, nil, nil, 1, 6)
local specWarnReturnInterrupt = mod:NewSpecialWarningInterrupt(307829, "HasInterrupt", nil, 2, 1, 2)

local specWarnFlame           = mod:NewSpecialWarningMoveAway(307839, nil, nil, nil, 3, 2)
local specWarnFlame2          = mod:NewSpecialWarningMoveAway(307861, nil, nil, nil, 3, 2)
local specWarnSveaz           = mod:NewSpecialWarningYou(308620, nil, nil, nil, 3, 2)
local yellFlame               = mod:NewYell(307839)
local yellFlameFade           = mod:NewShortFadesYell(307839)
local yellFlame2              = mod:NewYell(307861)
local yellFlameFade2          = mod:NewShortFadesYell(307861)
local yellCastsvFade          = mod:NewShortFadesYell(308520)

local timerInternalbleeding   = mod:NewCDTimer(26, 307833)
local timerSveazi             = mod:NewCDTimer(28, 308620, nil, nil, nil, 2)
local timerkik                = mod:NewCDTimer(15, 307829, nil, nil, nil, 3)
local timerShkval             = mod:NewCDTimer(20, 307821, nil, nil, nil, 3)
local timerCowardice          = mod:NewCDTimer(33, 307834)

local timerBreathNightmare    = mod:NewCDTimer(42, 308512, nil, nil, nil, 1, nil, nil, nil, 1)
local timerAmonstrousblow     = mod:NewCDTimer(15, 307845)
local timerCDChep             = mod:NewCDTimer(6, 308520)

mod:AddTimerLine(DBM_COMMON_L.ADDS)
local warnNightmare			  	= mod:NewCastAnnounce(307844, 2, 1, nil,"Tank")
local warnPriziv  				= mod:NewCastAnnounce(307852, 3)

local timerNightmare		  	= mod:NewCDTimer(10, 307844, nil, "Tank")
local timerPriziv 				= mod:NewCDTimer(120, 307852, nil, nil, nil, 4)

mod:AddSetIconOption("SetIconOnSveazTarget", 314606, true, true, { 5, 6, 7 })
mod:AddSetIconOption("SetIconOnFlameTarget", 307839, true, true, { 1, 2 })
mod:AddBoolOption("AnnounceSveaz", false)
mod:AddBoolOption("AnnounceFlame", false)
mod:AddBoolOption("AnnounceKnopk", false)
mod:AddBoolOption("Testicepi", true)
mod:AddBoolOption("AnnounceOFF", false)
mod:AddBoolOption("RangeFrame", true)

mod:AddNamePlateOption("Nameplate1", 307839, true)

local SveazTargets = {}
local FlameTargets = {}
mod.vb.FlameIcons = 2
mod.vb.SveazIcons = 7

local function warnSveazTargets(self)
	warnSveaz:Show(table.concat(SveazTargets, "<, >"))
	table.wipe(SveazTargets)
	self.vb.SveazIcons = 7
end

local function warnFlameTargets(self)
	warnFlame:Show(table.concat(FlameTargets, "<, >"))
	table.wipe(FlameTargets)
end
local function warnFlameTargets2(self)
	warnFlame2:Show(table.concat(FlameTargets, "<, >"))
	table.wipe(FlameTargets)
end

function mod:OnCombatStart(delay)

	DBM:FireCustomEvent("DBM_EncounterStart", 50702, "Zort")
	self:SetStage(1)

	self.vb.SveazIcons = 7
	timerkik:Start(-delay)
	timerShkval:Start(-delay)

	self.AllThreeDead = 0
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 50702, "Zort", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
	DBM.BossHealth:Clear()

end

function mod:SPELL_CAST_START(args)
	local stage = mod:GetStage()
	if args:IsSpellID(307829) then

		timerkik:Start()
		specWarnReturnInterrupt:Show()
	elseif args:IsSpellID(307820, 307818, 307817) then

		timerShkval:Start()
		specWarnshkval:Show(args.spellName)
	elseif args:IsSpellID(308520) then
		yellCastsvFade:Countdown(308520)
	elseif args:IsSpellID(307852) and self:AntiSpam(2) then
		warnPriziv:Show()
		timerPriziv:Start()
	elseif args:IsSpellID(308512) then
		specWarnBreathNightmare:Show(args.destName)
		timerBreathNightmare:Start(stage == 5 and 30 or 42)
	elseif args:IsSpellID(307845) then
		timerAmonstrousblow:Start()
		elseif args:IsSpellID(307844) and self:AntiSpam(2) then
			warnNightmare:Show()
            timerNightmare:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(308520) then
		timerCDChep:Start()
		if mod.Options.AnnounceKnopk then
			SendChatMessage(L.Razr, "SAY")
		end
	elseif args:IsSpellID(307834) then
		timerCowardice:Start()
	elseif args:IsSpellID(318956) then
		mod:SetStage(3)
		self:NewPhaseAnnounce(3)
		timerCowardice:Cancel()
		timerPriziv:Start(10)
		timerSveazi:Start(20)
		timerAmonstrousblow:Start(24)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local amount = args.amount or 1
	if args:IsSpellID(307815) and amount >= 2 then
		if args:IsPlayer() then
			specWarnTraitor:Show(args.amount)
			specWarnTraitor:Play("stackhigh")
		end
	elseif args:IsSpellID(307839, 307842) then
		FlameTargets[#FlameTargets + 1] = args.destName
		if self.Options.SetIconOnFlameTarget and self.vb.FlameIcons > 0 then
			self:SetIcon(args.destName, self.vb.FlameIcons, 10)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 307839)
		end
		self.vb.FlameIcons = self.vb.FlameIcons - 1
		self:Unschedule(warnFlameTargets)
		self:Schedule(0.3, warnFlameTargets, self)
		if args:IsPlayer() then
			specWarnFlame:Show()
			yellFlame:Yell()
			yellFlameFade:Countdown(307839)
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(12)
			end
		end
	elseif args:IsSpellID(308512) and self:AntiSpam(3) then
		specWarnBreathNightmare:Show()
	elseif args:IsSpellID(307861) then
		FlameTargets[#FlameTargets + 1] = args.destName
		if self.Options.SetIconOnFlameTarget and self.vb.FlameIcons > 0 then
			self:SetIcon(args.destName, self.vb.FlameIcons, 10)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 307839)
		end
		self.vb.FlameIcons = self.vb.FlameIcons - 1
		self:Unschedule(warnFlameTargets2)
		self:Schedule(0.3, warnFlameTargets2, self)
		if args:IsPlayer() then
			specWarnFlame2:Show()
			yellFlame2:Yell()
			yellFlameFade2:Countdown(307861)
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(20)
			end
		end
	elseif args:IsSpellID(308517, 308620, 308515) then
		SveazTargets[#SveazTargets + 1] = args.destName
		if self.Options.SetIconOnSveazTarget and self.vb.SveazIcons > 0 then
			self:SetIcon(args.destName, self.vb.SveazIcons, 10)
		end
		self.vb.SveazIcons = self.vb.SveazIcons - 1
		self:Unschedule(warnSveazTargets)
		self:Schedule(0.3, warnSveazTargets, self)
		timerSveazi:Start()
		if args:IsPlayer() then
			specWarnSveaz:Show()
		end
	elseif args:IsSpellID(307834) then
		if args:IsPlayer() then
			specCowardice:Show()
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(6)
			end
		end
	elseif args:IsSpellID(307833) then
		timerInternalbleeding:Start()
		warnInternalbleeding:Show(args.destName, amount)
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(307839, 307861) then
		self.vb.FlameIcons = 2
		if self.Options.SetIconOnFlameTarget then
			self:SetSortedIcon("roster", args.destName, 7, 8)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 307839)
		end
	elseif args:IsSpellID(308516, 308517) then
		if self.Options.SetIconOnSveazTarget then
			self:SetSortedIcon("roster", args.destName, 6, 8)
		end
	end
end

function mod:CHAT_MSG_SAY(msg)
	if strmatch(msg, L.Razr) and mod.Options.AnnounceOFF then
		specWarnRazrsveaz:Show()
	end
end

function mod:SPELL_INTERRUPT(args)
	if args:IsSpellID(307829) then
		timerkik:Start()
		specWarnReturnInterrupt:Show()
	end
end

function mod:UNIT_HEALTH()
	local stage = mod:GetStage()
	if stage == 0 then
		mod:SetStage(1)
	elseif stage and stage ~= 0 and UnitAffectingCombat("player") then
		if stage == 1 then
			local hp = DBM:GetBossHPByUnitID("boss3")
			if hp and hp <= 1 then
				self:NextStage()
			end
		elseif stage == 2 then
			local hp = DBM:GetBossHPByUnitID("boss2")
			if hp and hp <= 1 then
				self:NextStage()
			end
		elseif stage == 3 then
			local hp = DBM:GetBossHPByUnitID("boss4")
			if hp and hp <= 1 then
				self:NextStage()
			end
		elseif stage == 4 then
			if UnitExists("boss2") then
				if DBM:GetBossHPByUnitID("boss2") < 1 and DBM:GetBossHPByUnitID("boss3") < 1 and DBM:GetBossHPByUnitID("boss4") < 1 then
					self:NextStage()
				end
			end
		end

	end
end
