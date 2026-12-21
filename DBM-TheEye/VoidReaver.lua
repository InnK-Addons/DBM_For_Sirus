local addon = ...
local mod = DBM:NewMod("VoidReaver", addon)
local L   = mod:GetLocalizedStrings()

local CL  = DBM_COMMON_L
mod:SetRevision("20261220000000")

mod:SetCreatureID(19516)
mod:RegisterCombat("combat")
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)
mod:RegisterCombat("yell", L.YellPull)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED_DOSE 308469",
	"SPELL_CAST_SUCCESS 25778 34162",
	"SPELL_AURA_REMOVED 308471",
	"SPELL_AURA_APPLIED 308465 308473 308471 308467 308469 308479",

	"SPELL_AURA_REFRESH 308465 308473 308471 308467",
	"UNIT_HEALTH"

)

local timerNextPounding  = mod:NewCDTimer(14, 34162, nil, nil, nil, 1)
local timerNextKnockback = mod:NewCDTimer(20, 25778, nil, "Healer", nil, 5, CL.HEALER_ICON)

local warnPhase1         = mod:NewAnnounce("Phase1", 2)
local warnPhase2         = mod:NewAnnounce("Phase2", 2)

local warnMagnet         = mod:NewTargetAnnounce(308467, 4)
local warnSign           = mod:NewTargetAnnounce(308471, 4)

local specWarnSign       = mod:NewSpecialWarningRun(308471, nil, nil, nil, 3, 4)
local specWarnMagnet     = mod:NewSpecialWarningRun(308467, nil, nil, nil, 1, 4)
local yellSign           = mod:NewYell(308471)
local yellSignFades      = mod:NewShortFadesYell(308471)

local timerOrbCD    = mod:NewCDTimer(30, 308466, nil, nil, nil, 3, nil, CL.DEADLY_ICON)
local timerLoadCD   = mod:NewCDTimer(60, 308465, nil, nil, nil, 1, nil, CL.ENRAGE_ICON)
local timerReloadCD = mod:NewCDTimer(60, 308474, nil, nil, nil, 2, nil, CL.DAMAGE_ICON)
local timerSignCD   = mod:NewCDTimer(16, 308471, nil, nil, nil, 7)

local berserkTimer = mod:NewBerserkTimer(360)

mod:AddSetIconOption("SetIconOnSignTargets", 308471, true, true, { 3, 4, 5, 6, 7, 8 })
mod:AddBoolOption("AnnounceSign", false)
mod:AddRangeFrameOption(15)
mod:AddInfoFrameOption(308471, true)
mod:AddNamePlateOption("Nameplate1", 308471, true)
local beaconIconTargets = {}
local MagnetTargets = {}
local SignTargets = {}
local SignIcons = 8

mod.vb.phase = 0

do

	function mod:SetSignIcons()
		table.sort(SignTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
		if #SignTargets <= 6 then
			for _, v in ipairs(SignTargets) do
				if mod.Options.AnnounceSign then
					if DBM:GetRaidRank() > 0 then
						SendChatMessage(L.SignIcon:format(SignIcons, UnitName(v)), "RAID_WARNING")
					else
						SendChatMessage(L.SignIcon:format(SignIcons, UnitName(v)), "RAID")
					end
				end
				if self.Options.SetIconOnSignTargets then
					self:SetIcon(UnitName(v), SignIcons, 8)
				end
				SignIcons = SignIcons - 1
			end
		end
		warnSign:Show(table.concat(SignTargets, "<, >"))
		table.wipe(SignTargets)
		SignIcons = 8
	end
end

local timerSensitivity = mod:NewBuffActiveTimer(10, 308469)

function mod:OnCombatStart(delay)
	table.wipe(beaconIconTargets)
	self:SetStage(1)
	DBM:FireCustomEvent("DBM_EncounterStart", 19516, "Void Reaver")
	if mod:IsDifficulty("heroic25") then
		timerLoadCD:Start()
		timerOrbCD:Start(28)

		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(15)
		end
	else
		berserkTimer:Start()
		timerNextPounding:Start()
		timerNextKnockback:Start()
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 19516, "Void Reaver", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(25778) then
		timerNextKnockback:Start()
	elseif args:IsSpellID(34162) then
		timerNextPounding:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 308469 then
		timerSensitivity:Start()
	elseif args:IsSpellID(308465) then
		self:SetStage(1)
		timerLoadCD:Start()
		warnPhase1:Schedule(0)
		timerOrbCD:Start(60)
	elseif args:IsSpellID(308473, 308479) and self:GetStage() ~= 2 then
		self:SetStage(2)
		timerReloadCD:Start()
		warnPhase2:Schedule(0)
	elseif args:IsSpellID(308471) then
		if args:IsPlayer() then
			specWarnSign:Show()
			yellSign:Yell()
			yellSignFades:Countdown(308471)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 308471)
		end
		if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
			DBM.InfoFrame:SetHeader(args.spellName)
			DBM.InfoFrame:Show(8, "playerdebuffremaining", 308471)
		end
		SignTargets[#SignTargets + 1] = args.destName

		if self.Options.SetIconOnSignTargets then

			self:SetSortedIcon("roster", args.destName, 4, 8)
		end
		timerSignCD:Start()
	elseif args:IsSpellID(308467) then
		MagnetTargets[#MagnetTargets + 1] = args.destName
		if args:IsPlayer() then
			specWarnMagnet:Show()
		end
		timerOrbCD:Start()
		self:UnscheduleMethod("Magnet")
		self:ScheduleMethod(0.1, "Magnet")
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args.spellId == 308469 then timerSensitivity:Start() end
end

function mod:SPELL_AURA_REFRESH(args)
	if args:IsSpellID(308471) and args:IsPlayer() then
		specWarnSign:Show()
		yellSign:Yell()
		yellSignFades:Countdown(308471)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(308471) then
		if self.Options.SetIconOnSignTargets then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 308471)
		end
	end
end

function mod:Magnet()
	warnMagnet:Show(table.concat(MagnetTargets, "<, >"))
	table.wipe(MagnetTargets)
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) == 19516 and DBM:GetBossHPByUnitID(uId) <= 50 and self:IsDifficulty("heroic25") then

		self:SetStage(3)

	end
end
