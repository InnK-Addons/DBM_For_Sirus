local addon = ...
local mod = DBM:NewMod("Vashj", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")

mod:SetCreatureID(21212)
mod:RegisterCombat("combat", 21212)
mod:SetUsedIcons(7, 8)

mod:RegisterEventsInCombat(
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_AURA_APPLIED 310636 310659 38132 38281",
	"UNIT_DIED",
	"UNIT_TARGET",
	"UNIT_HEALTH",
	"SPELL_CAST_SUCCESS 38280 38509 38316",
	"SPELL_AURA_REMOVED 310636 310659 38281",
	"SWING_DAMAGE",
	"SPELL_SUMMON 310635 310657"
)

mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)

local warnCore      = mod:NewAnnounce("WarnCore", 3, 38132)
local warnCharge    = mod:NewTargetAnnounce(38280, 4)
local warnShock	    = mod:NewTargetAnnounce(38509, 4)
local warnPhase     = mod:NewAnnounce("WarnPhase", 1)
local warnElemental = mod:NewAnnounce("WarnElemental", 4)

local specWarnCore   = mod:NewSpecialWarningYou(38132)
local specWarnCharge = mod:NewSpecialWarningRun(38280)

local timerShockNext = mod:NewNextTimer(10, 38509, nil, nil, nil, 5)
local timerTangling	 = mod:NewNextTimer(32, 38316, nil, nil, nil, 2)
local timerElemFade	 = mod:NewBuffFadesTimer(15, 24991)
local timerStrider   = mod:NewTimer(45, "Strider", "Interface\\Icons\\INV_Misc_Fish_13", nil, nil, 1)
local timerElemental = mod:NewTimer(45, "TaintedElemental", "Interface\\Icons\\Spell_Nature_ElementalShields", nil, nil, 1)
local timerNaga      = mod:NewTimer(30, "Naga", "Interface\\Icons\\INV_Misc_MonsterHead_02", nil, nil, 1)
local timerCharge    = mod:NewTargetTimer(20, 38280, nil, nil, nil, 4)

local berserkTimer   = mod:NewBerserkTimer(600)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)

local warnStaticAnger = mod:NewTargetAnnounce(310636, 3)
local warnElemAnonce  = mod:NewSoonAnnounce(310635, 1)
local warnStartElem   = mod:NewSpellAnnounce(310635, 1)
local warnScat        = mod:NewSpellAnnounce(310657, 1)
local warnPhase2Soon  = mod:NewPrePhaseAnnounce(2)
local warnPhase3Soon  = mod:NewPrePhaseAnnounce(3)
local warnPhase2      = mod:NewPhaseAnnounce(2)
local warnPhase3      = mod:NewPhaseAnnounce(3)

local specWarnStaticAnger       = mod:NewSpecialWarningMove(310636, nil, nil, nil, 4, 5)
local specWarnStaticAngerNear   = mod:NewSpecialWarning("SpecWarnStaticAngerNear", 310636, nil, nil, 1, 2)
local yellStaticAnger           = mod:NewYell(310636)
local yellStaticAngerFade       = mod:NewShortFadesYell(310636)
local yellStaticAngerPhase2     = mod:NewYell(310659)
local yellStaticAngerPhase2Fade = mod:NewShortFadesYell(310659)
local timerStaticAngerCD        = mod:NewCDTimer(15, 310636, nil, nil, nil, 3)
local timerStaticAnger          = mod:NewTargetTimer(8, 310636, nil, nil, nil, 3)
local timerElemCD               = mod:NewCDTimer(60, 310635, nil, nil, nil, 1)

mod:AddNamePlateOption("Nameplate1", 310636, true)
mod:AddNamePlateOption("Nameplate2", 310659, true)
mod:AddNamePlateOption("Nameplate3", 38281, true)

mod:AddBoolOption("Elem")
mod:AddSetIconOption("SetIconOnStaticTargets", 310636, true, true, { 7, 8 })
mod:AddBoolOption("AnnounceStatic", false)

local ti = true
local warned_elem = false
local warned_preP1 = false
local warned_preP2 = false
local warned_preP3 = false
local warned_preP4 = false
local StaticTargets = {}
local StaticIcons = 8

do
	function mod:StaticAngerIcons()
		if DBM:GetRaidRank() >= 0 then
			table.sort(StaticTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
			for _, v in ipairs(StaticTargets) do
				if mod.Options.AnnounceStatic then
					if DBM:GetRaidRank() > 0 then
						SendChatMessage(L.StaticIcon:format(StaticIcons, UnitName(v)), "RAID_WARNING")
					else
						SendChatMessage(L.StaticIcon:format(StaticIcons, UnitName(v)), "RAID")
					end
				end
				if self.Options.SetIconOnStaticTargets then
					self:SetIcon(UnitName(v), StaticIcons, 8)
				end
				StaticIcons = StaticIcons - 1
			end
			warnStaticAnger:Show(table.concat(StaticTargets, "<, >"))
			if self.vb.phase == 3 then
				timerStaticAngerCD:Start(30)
			else
				timerStaticAngerCD:Start()
			end
			table.wipe(StaticTargets)
			StaticIcons = 8
		end
	end
end

function mod:NextStrider()
	timerStrider:Start()
	self:UnscheduleMethod("NextStrider")
	self:ScheduleMethod(45, "NextStrider")
end

function mod:NextNaga()
	timerNaga:Start()
	self:UnscheduleMethod("NextNaga")
	self:ScheduleMethod(30, "NextNaga")
end

function mod:NextElem()
	timerElemCD:Start()
	self:ScheduleMethod(45, "NextElemAnonce")
end

function mod:NextElemental()
	timerElemental:Start()
	timerElemFade:Start()
	self:UnscheduleMethod("NextElemental")
	self:ScheduleMethod(45, "NextElemental")

end

function mod:NextElemAnonce()
	warnElemAnonce:Show()
	warned_elem = false
end

function mod:ElementalSoon()
	ti = true
	warnElemental:Show()
end

function mod:UNIT_TARGET()
	if ti then
		self:TaintedIcon()
	end
end

function mod:SWING_DAMAGE(_, sourceName, sourceFlags, destGUID)
	if not self.Options.Elem or not sourceName or sourceName == UnitName("player") then return end
	if self:GetCIDFromGUID(destGUID) == 36899 and bit.band(sourceFlags or 0, COMBATLOG_OBJECT_TYPE_PLAYER) ~= 0 then
		DBM.Arrow:ShowRunTo(sourceName, 0, 0)
	end
end

function mod:TaintedIcon()
	if DBM:GetRaidRank() >= 1 then
		for i = 1, GetNumRaidMembers() do
			if UnitName("raid" .. i .. "target") == L.TaintedElemental then
				ti = false
				SetRaidTarget("raid" .. i .. "target", 8)
				break
			end
		end
	end
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 21212, "Lady Vashj")
	ti = true
	self:SetStage(1)
	if mod:IsDifficulty("heroic25") then
		DBM.RangeCheck:Show(20)
		timerElemCD:Start(10)
		timerStaticAngerCD:Start(-delay)
	else
		berserkTimer:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 38132 then
		warnCore:Show(args.destName)
		if args:IsPlayer() then
			specWarnCore:Show()
		end
	elseif args:IsSpellID(38281) then
		if self.Options.Nameplate3 then
			DBM.Nameplate:Show(args.destGUID, 38281)
		end
	elseif spellId == 310636 then
		if args:IsPlayer() then
			specWarnStaticAnger:Show()
			yellStaticAnger:Yell()
			yellStaticAngerFade:Countdown(spellId)
		else
			local uId = DBM:GetRaidUnitId(args.destName)
			if uId and self.vb.phase == 1 then
				if CheckInteractDistance(uId, 3) then
					specWarnStaticAngerNear:Show()
				end
			end
		end
		timerStaticAnger:Start(args.destName)
		StaticTargets[#StaticTargets + 1] = args.destName
		self:UnscheduleMethod("StaticAngerIcons")
		self:ScheduleMethod(0.1, "StaticAngerIcons")
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 310636)
		end
	elseif spellId == 310659 then
		if args:IsPlayer() then
			specWarnStaticAnger:Show()
			yellStaticAngerPhase2:Yell()
			yellStaticAngerPhase2Fade:Countdown(spellId)
		else
			local uId = DBM:GetRaidUnitId(args.destName)
			if uId and self.vb.phase == 1 then
				if CheckInteractDistance(uId, 3) then
					specWarnStaticAngerNear:Show()
				end
			end
			if self.Options.Nameplate2 then
				DBM.Nameplate:Show(args.destGUID, 310659)
			end
		end
		timerStaticAnger:Start(args.destName)
		StaticTargets[#StaticTargets + 1] = args.destName

		if self.Options.SetIconOnStaticTargets then

			self:SetSortedIcon("roster", args.destName, 7, 8)
		end
	end
end

function mod:SPELL_SUMMON(args)
	local spellId = args.spellId
	if spellId == 310635 and warned_elem == false then
		warnStartElem:Show()
		self:ScheduleMethod(0, "NextElem")
		warned_elem = true
	elseif spellId == 310657 then
		warnScat:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)

	if args:IsSpellID(310659, 310636) then
		if self.Options.SetIconOnStaticTargets then
			self:RemoveIcon(args.destName)
		end
		if (self.Options.Nameplate1 or self.Options.Nameplate2) then
			DBM.Nameplate:Hide(args.destGUID, args.spellId)
		end
	elseif args:IsSpellID(38281) then
		if self.Options.Nameplate3 then
			DBM.Nameplate:Hide(args.destGUID, 38281)
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 38280 then
		warnCharge:Show(args.destName)
		timerCharge:Start(args.destName)
		if args:IsPlayer() then
			specWarnCharge:Show()
		end
	elseif spellId == 38509 then
		warnShock:Show(args.destName)
		timerShockNext:Start()
	elseif spellId == 38316 then
		timerTangling:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellPhase2 then
		warnPhase:Show(2)
		timerStrider:Start()
		timerElemental:Start()
		timerNaga:Start()
		self:ScheduleMethod(45, "NextElemental")
		self:ScheduleMethod(45, "NextStrider")
		self:ScheduleMethod(30, "NextNaga")
		self:ScheduleMethod(42, "ElementalSoon")
	elseif msg == L.YellPhase3 then
		warnPhase:Show(3)
		timerStrider:Cancel()
		timerElemental:Cancel()
		timerNaga:Cancel()
		self:UnscheduleMethod("NextElemental")
		self:UnscheduleMethod("NextStrider")
		self:UnscheduleMethod("NextNaga")
	end
end

function mod:UNIT_DIED(args)
if args.destName == L.TaintedElemental then
		timerElemFade:Cancel()

end
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) == 21212 then
		if not DBM:GetBossHPByUnitID(uId) then return end
		local stage = self:GetStage()
		if stage == 1 then
			if not warned_preP1 and DBM:GetBossHPByUnitID(uId) <= 72 then
				warned_preP1 = true
				warnPhase2Soon:Show()
			end
			if not warned_preP2 and DBM:GetBossHPByUnitID(uId) <= 70 then
				warned_preP2 = true
				self:SetStage(2)
				warnPhase2:Show()
			end
		end
		if mod:IsDifficulty("heroic25") then
			if stage == 2 and not warned_preP3 and DBM:GetBossHPByUnitID(uId) <= 42 then
				warned_preP3 = true
				warnPhase3Soon:Show()
			end
			if stage == 2 and not warned_preP4 and DBM:GetBossHPByUnitID(uId) <= 40 then
				warned_preP4 = true
				self:SetStage(3)
				warnPhase3:Show()
				timerElemCD:Cancel()
			end
		else
			if stage == 2 and not warned_preP4 and DBM:GetBossHPByUnitID(uId) <= 50 then
				warned_preP4 = true
				self:SetStage(3)
				warnPhase3:Show()
			end
		end
	end

end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 21212, "Lady Vashj", wipe)
	self:UnscheduleMethod("NextStrider")
	self:UnscheduleMethod("NextNaga")
	self:UnscheduleMethod("ElementalSoon")
	self:UnscheduleMethod("NextElemental")
	DBM.RangeCheck:Hide()
end
