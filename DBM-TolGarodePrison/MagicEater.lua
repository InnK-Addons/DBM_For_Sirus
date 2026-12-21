local addon = ...
local mod = DBM:NewMod("MagicEater", addon)

mod:SetRevision("20261219000000")
mod:SetCreatureID(84017)
mod:SetUsedIcons(6, 7, 8)

mod:RegisterCombat("combat", 84017)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 317673 317674 317743 317657 317660 317741 317742 317685",
	"SPELL_AURA_APPLIED 317641 317645 317681 317683 317662 317666 317650 317653",
	"SPELL_AURA_REMOVED 317662 317666",
	"SPELL_SUMMON 317685"
)

local warnActivationDark   = mod:NewSpellAnnounce(317650, 3)
local warnShelling         = mod:NewSpellAnnounce(317685, 3)
local warnActivationFel    = mod:NewSpellAnnounce(317653, 3)
local warnOverloadDark     = mod:NewTargetAnnounce(317662, 2)
local warnOverloadFel      = mod:NewTargetAnnounce(317666, 2)
local warnShocking         = mod:NewSpellAnnounce(317673, 3)
local warnMagic            = mod:NewTargetAnnounce(317675, 1)
local warnFlashDark        = mod:NewSpellAnnounce(317657, 2)
local warnFlashFel         = mod:NewSpellAnnounce(317660, 2)

local specShockingMoveAway = mod:NewSpecialWarningMoveAway(317673, "Melee", nil, nil, 4, 1)
local specWarnFelYou       = mod:NewSpecialWarningYou(317666, nil, nil, nil, 4, 1)
local specWarnFelMoveTo    = mod:NewSpecialWarningMoveTo(317666, nil, nil, nil, 3, 1)
local specWarnDarkYou      = mod:NewSpecialWarningYou(317662, nil, nil, nil, 4, 1)
local specWarnDarkMoveTo   = mod:NewSpecialWarningMoveTo(317662, nil, nil, nil, 3, 1)
local specWarnEnveloping   = mod:NewSpecialWarningKeepMove(317641, nil, nil, nil, 1, 1)
local specWarnSpilling     = mod:NewSpecialWarningStopMove(317645, nil, nil, nil, 1, 1)
local specWarnShadow       = mod:NewSpecialWarningCast(317674, nil, nil, nil, 2, 2)
local specWarnShelling     = mod:NewSpecialWarningDodge(317685, nil, nil, nil, 1, 1)

local timerShockingCD      = mod:NewCDTimer(35, 317673, nil, nil, nil, 3)
local timerDarkCD          = mod:NewCDTimer(20, 317650, nil, nil, nil, 4)
local timerFelCD           = mod:NewCDTimer(20, 317653, nil, nil, nil, 4)
local timerShadowCD        = mod:NewCDTimer(39, 317674, nil, nil, nil, 2)
local timerMagicCD         = mod:NewCDTimer(50, 317675, nil, "Tank", nil, 5)
local timerOverloadDark    = mod:NewBuffActiveTimer(8, 317650, nil, nil, nil, 7)
local timerOverloadFel     = mod:NewBuffActiveTimer(8, 317653, nil, nil, nil, 7)
local timerShellingCast    = mod:NewCastTimer(2, 317685, nil, nil, nil, 7)
local timerShellingCD      = mod:NewCDTimer(83, 317685, nil, nil, nil, 7)
local timerDarkFlashCD     = mod:NewCDTimer(32, 317657, nil, nil, nil, 7)
local timerFelFlashCD      = mod:NewCDTimer(32, 317660, nil, nil, nil, 7)

local DarkTargets          = {}
local FelTargets           = {}
local DarkIcons            = 8
local FelIcons             = 8

mod:AddSetIconOption("SetIconOnDarkTargets", 317662, true, true, { 6, 7, 8 })
mod:AddSetIconOption("SetIconOnFelTargets", 317666, true, true, { 6, 7, 8 })

mod:AddRangeFrameOption(8, nil, true)
mod:AddNamePlateOption("Nameplate1", 317662, true)
mod:AddNamePlateOption("Nameplate2", 317666, true)

local function DarkWarnIcons(self)
	warnOverloadDark:Show(table.concat(DarkTargets, "<, >"))
	table.wipe(DarkTargets)
	DarkIcons = 8
end

local function FelWarnIcons(self)
	warnOverloadFel:Show(table.concat(FelTargets, "<, >"))
	table.wipe(FelTargets)
	FelIcons = 8
end

mod:SetStage(0)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 84017, "MagicEater")
	table.wipe(DarkTargets)
	table.wipe(FelTargets)
	DarkIcons, FelIcons = 8, 8
	timerShockingCD:Start(34 - delay)
	timerShadowCD:Start(39 - delay)
	timerShellingCD:Start(60 - delay)
	timerMagicCD:Start(49 - delay)
	timerDarkCD:Start(20 - delay)
	timerDarkFlashCD:Start(32 - delay)
	timerFelFlashCD:Start(32 - delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 84017, "MagicEater", wipe)
	timerShockingCD:Stop()
	timerShadowCD:Stop()
	timerMagicCD:Stop()
    timerDarkFlashCD:Stop()
    timerFelFlashCD:Stop()
	DBM.RangeCheck:Hide()
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(317673, 317743) then
		specShockingMoveAway:Show()
		warnShocking:Show()
		timerShockingCD:Start()
	elseif args:IsSpellID(317674) then
		specWarnShadow:Show()
		timerShadowCD:Start()
	elseif args:IsSpellID(317685) then
		warnShelling:Show()
		timerShellingCast:Start()
    elseif args:IsSpellID(317657, 317741) then
        warnFlashDark:Show()
        timerFelFlashCD:Start()
    elseif args:IsSpellID(317660, 317742) then
        warnFlashFel:Show()
        timerDarkFlashCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)

	if args:IsSpellID(317641) then
		if args:IsPlayer() then
			specWarnEnveloping:Show()
		end
	elseif args:IsSpellID(317645) then
		if args:IsPlayer() then
			specWarnSpilling:Show()
		end
	elseif args:IsSpellID(317681, 317683) then
		warnMagic:Show(args.destName)
		timerMagicCD:Start(args.destName)
	elseif args:IsSpellID(317662) then
		DarkTargets[#DarkTargets + 1] = args.destName
		if self.Options.SetIconOnDarkTargets and DarkIcons > 0 then
			self:SetIcon(args.destName, DarkIcons)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 317662)
		end
		if args:IsPlayer() then
			specWarnDarkYou:Show()
		elseif self:CheckNearby(20, args.destName) then
			specWarnDarkMoveTo:Show(args.destName)
		end
		timerOverloadDark:Start(args.destName)
		warnOverloadDark:Show(args.destName)
		DarkIcons = DarkIcons - 1
		self:Unschedule(DarkWarnIcons)
		self:Schedule(0.1, DarkWarnIcons, self)
	elseif args:IsSpellID(317666) then
		FelTargets[#FelTargets + 1] = args.destName
		if self.Options.SetIconOnFelTargets and FelIcons > 0 then
			self:SetIcon(args.destName, FelIcons)
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Show(args.destGUID, 317666)
		end
		timerOverloadFel:Start(args.destName)
		if args:IsPlayer() then
			specWarnFelYou:Show()
		elseif self:CheckNearby(20, args.destName) then
			specWarnFelMoveTo:Show(args.destName)
		end
		warnOverloadFel:Show(args.destName)
		FelIcons = FelIcons - 1
		self:Unschedule(FelWarnIcons)
		self:Schedule(0.1, FelWarnIcons, self)
	elseif args:IsSpellID(317650) and self:AntiSpam(3) then
		warnActivationDark:Show()
		timerFelCD:Start()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(8)
		end
	elseif args:IsSpellID(317653) and self:AntiSpam(3) then
		warnActivationFel:Show()
		timerDarkCD:Start()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(8)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(317662) then
		if self.Options.SetIconOnDarkTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 317662)
		end
	elseif args:IsSpellID(317666) then
		if self.Options.SetIconOnFelTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate2 then
			DBM.Nameplate:Hide(args.destGUID, 317666)
		end
	end
end

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(317685) then
		specWarnShelling:Show()
		specWarnShelling:Play("watchstep")
		timerShellingCD:Start()
	end
end
