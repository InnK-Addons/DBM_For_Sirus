local mod	= DBM:NewMod("LichKing", "DBM-Icecrown", 5)
local L		= mod:GetLocalizedStrings()

local UnitGUID, UnitName, GetSpellInfo = UnitGUID, UnitName, GetSpellInfo

mod:SetRevision("20261216230358")
mod:SetCreatureID(36597)
mod:SetUsedIcons(2, 3, 4, 5, 6, 7, 8)
mod:SetMinSyncRevision(20220623000000)
mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68981 74270 74271 74272 72259 74273 74274 74275 72143 72146 72147 72148 72262 70372 70358 70498 70541 73779 73780 73781 72762 73539 73650 72350 69242 73800 73801 73802",
	"SPELL_CAST_SUCCESS 71844 70337 73912 73913 73914 69409 73797 73798 73799 69200 68980 74325 74326 74327 73654 74295 74296 74297",
	"SPELL_DISPEL",
	"SPELL_AURA_APPLIED 71844 72143 72146 72147 72148 28747 72754 73708 73709 73710 73650",
	"SPELL_AURA_APPLIED_DOSE 70338 73785 73786 73787",
	"SPELL_AURA_REMOVED 70337 73912 73913 73914 70338 73785 73786 73787",
	"SPELL_SUMMON 69037 70372",
	"SPELL_DAMAGE 68983 73791 73792 73793 73529",
	"SPELL_MISSED 68983 73791 73792 73793 73529",
	"UNIT_HEALTH target focus",
	"UNIT_AURA_UNFILTERED",
	"UNIT_EXITING_VEHICLE",
	"UNIT_DIED"
--	"UNIT_SPELLCAST_SUCCEEDED"
)

local MyRealm = select(4, DBM:GetMyPlayerInfo())

-- General
local timerCombatStart		= mod:NewCombatTimer(55)
local berserkTimer
if MyRealm == 1 then
	berserkTimer			= mod:NewBerserkTimer(900)
else
	berserkTimer			= mod:NewBerserkTimer(1020)
end

mod:AddBoolOption("RemoveImmunes")
mod:AddMiscLine(L.FrameGUIDesc)
mod:AddBoolOption("ShowFrame", true)
mod:AddBoolOption("FrameLocked", false)
mod:AddBoolOption("FrameClassColor", true, nil, function()
	mod:UpdateColors()
end)
mod:AddBoolOption("FrameUpwards", false, nil, function()
	mod:ChangeFrameOrientation()
end)

-- Stage One
mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local warnShamblingSoon		= mod:NewSoonAnnounce(70372, 2) --Phase 1 Add
local warnShamblingHorror	= mod:NewSpellAnnounce(70372, 3) --Phase 1 Add
local warnDrudgeGhouls		= mod:NewSpellAnnounce(70358, 2) --Phase 1 Add
local warnShamblingEnrage	= mod:NewTargetAnnounce(72143, 3, nil, "Tank|Healer|RemoveEnrage") --Phase 1 Add Ability
local warnNecroticPlague	= mod:NewTargetAnnounce(70337, 3) --Phase 1+ Ability
local warnNecroticPlagueJump= mod:NewAnnounce("WarnNecroticPlagueJump", 4, 70337, nil, nil, nil, 70337) --Phase 1+ Ability
local warnInfest			= mod:NewSpellAnnounce(70541, 3, nil, "Healer|RaidCooldown") --Phase 1 & 2 Ability
local warnTrapCast			= mod:NewTargetAnnounce(73539, 4) --Phase 1 Heroic Ability

local specWarnNecroticPlague= mod:NewSpecialWarningMoveAway(70337, nil, nil, nil, 1, 2) --Phase 1+ Ability
local specWarnInfest		= mod:NewSpecialWarningSpell(70541, nil, nil, nil, 1) --Phase 1+ Ability
local specWarnTrap			= mod:NewSpecialWarningYou(73539, nil, nil, nil, 3, 2, 3) --Heroic Ability
local specWarnTrapDodge		= mod:NewSpecialWarningDodge(73539, true, nil, nil, 3, 2)
local specWarnTrapDamage	= mod:NewSpecialWarningMove(73529, nil, nil, nil, 1, 2)
local yellTrap				= mod:NewYellMe(73539)
local specWarnTrapNear		= mod:NewSpecialWarningClose(73539, nil, nil, nil, 3, 2, 3) --Heroic Ability
local specWarnEnrage		= mod:NewSpecialWarningSpell(72143, "Tank")
local specWarnEnrageLow		= mod:NewSpecialWarningSpell(28747, false)

local timerInfestCD			= mod:NewNextTimer(22.5, 70541, nil, "Healer|RaidCooldown", nil, 5, nil, DBM_COMMON_L.HEALER_ICON, nil, nil, 4)
local timerNecroticPlagueCleanse = mod:NewTimer(5, "TimerNecroticPlagueCleanse", 70337, "Healer", nil, 5, DBM_COMMON_L.HEALER_ICON, nil, nil, nil, nil, nil, nil, 70337)
local timerNecroticPlagueCD	= mod:NewNextTimer(30, 70337, nil, nil, nil, 3)
local timerEnrageCD			= mod:NewCDTimer(20, 72143, nil, "Tank|RemoveEnrage", nil, 5, nil, DBM_COMMON_L.ENRAGE_ICON)
local timerShamblingHorror 	= mod:NewNextTimer(60, 70372, nil, nil, nil, 1)
local timerDrudgeGhouls 	= mod:NewNextTimer(30, 70358, nil, nil, nil, 1)
local timerTrapCD		 	= mod:NewNextTimer(15.5, 73539, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON, nil, nil, 4)

local soundInfestSoon		= mod:NewSoundSoon(70541, nil, "Healer|RaidCooldown")
local soundNecroticOnYou	= mod:NewSoundYou(70337)

mod:AddSetIconOption("NecroticPlagueIcon", 70337, true, false, {5})
mod:AddSetIconOption("TrapIcon", 73539, true, false, {8})
mod:AddArrowOption("TrapArrow", 73539, true)
mod:AddBoolOption("AnnouncePlagueStack", false, "announce", nil, nil, nil, 70337)

-- Stage Two
mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))
local warnPhase2			= mod:NewPhaseAnnounce(2, 2, nil, nil, nil, nil, nil, 2)
local valkyrWarning			= mod:NewAnnounce("ValkyrWarning", 3, 71844, nil, nil, nil, 71844)--Phase 2 Ability
local warnDefileSoon		= mod:NewSoonAnnounce(72762, 3)	--Phase 2+ Ability
local warnSoulreaper		= mod:NewSpellAnnounce(69409, 4) --Phase 2+ Ability
local warnDefileCast		= mod:NewTargetAnnounce(72762, 4) --Phase 2+ Ability
local warnSummonValkyr		= mod:NewSpellAnnounce(69037, 3, 71844) --Phase 2 Add

local specWarnYouAreValkd	= mod:NewSpecialWarning("SpecWarnYouAreValkd", nil, nil, nil, 1, 2, nil, 71844, 71844) --Phase 2+ Ability
local specWarnDefileCast	= mod:NewSpecialWarningMoveAway(72762, nil, nil, nil, 3, 2) --Phase 2+ Ability
local yellDefile			= mod:NewYellMe(72762)
local specWarnDefileNear	= mod:NewSpecialWarningClose(72762, nil, nil, nil, 1, 2) --Phase 2+ Ability
local specWarnDefile		= mod:NewSpecialWarningMove(72762, nil, nil, nil, 1, 2) --Phase 2+ Ability
local specWarnSoulreaper	= mod:NewSpecialWarningDefensive(69409, nil, nil, nil, 1, 2) --Phase 2+ Ability
local specwarnSoulreaper	= mod:NewSpecialWarningTarget(69409, true) --phase 2+
local specWarnSoulreaperOtr	= mod:NewSpecialWarningTaunt(69409, false, nil, nil, 1, 2) --phase 2+; disabled by default, not standard tactic
local specWarnValkyrLow		= mod:NewSpecialWarning("SpecWarnValkyrLow", nil, nil, nil, 1, 2, nil, 71844, 71844)

local timerSoulreaper	 	= mod:NewTargetTimer(5.1, 69409, nil, "Tank|Healer|TargetedCooldown")
local timerSoulreaperCD	 	= mod:NewNextTimer(30.5, 69409, nil, "Tank|Healer|TargetedCooldown", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerDefileCD			= mod:NewNextTimer(32.5, 72762, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON, nil, 2, 4)
local timerSummonValkyr 	= mod:NewCDTimer(45, 71844, nil, nil, nil, 1)

local soundDefileOnYou		= mod:NewSoundYou(72762)
local soundSoulReaperSoon	= mod:NewSoundSoon(69409, nil, "Tank|Healer|TargetedCooldown")

mod:AddSetIconOption("DefileIcon", 72762, true, false, {8})
mod:AddSetIconOption("ValkyrIcon", 71844, true, true, {2, 3, 4})
mod:AddBoolOption("AnnounceValkGrabs", false, "announce", nil, nil, nil, 71844)

-- Stage Three
mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(3))
local warnPhase3			= mod:NewPhaseAnnounce(3, 2, nil, nil, nil, nil, nil, 2)
local warnSummonVileSpirit	= mod:NewSpellAnnounce(70498, 2) --Phase 3 Add
local warnHarvestSoul		= mod:NewTargetAnnounce(68980, 3) --Phase 3 Ability
local warnRestoreSoul		= mod:NewCastAnnounce(73650, 2) --Phase 3 Heroic

local specWarnHarvestSoul	= mod:NewSpecialWarningYou(68980, nil, nil, nil, 1, 2) --Phase 3+ Ability
local specWarnHarvestSouls	= mod:NewSpecialWarningSpell(73654, nil, nil, nil, 1, 2, 3) --Heroic Ability

local timerHarvestSoul	 	= mod:NewTargetTimer(6, 68980)
local timerHarvestSoulCD	= mod:NewNextTimer(75, 68980, nil, nil, nil, 6)
local timerVileSpirit 		= mod:NewNextTimer(30.5, 70498, nil, nil, nil, 1)
local timerRestoreSoul 		= mod:NewCastTimer(40, 73650, nil, nil, nil, 6)
local timerRoleplay			= mod:NewTimer(MyRealm == 4 and 97 or 162, "TimerRoleplay", 72350, nil, nil, 6)

mod:AddSetIconOption("HarvestSoulIcon", 68980, false, false, {6})

-- Intermission
mod:AddTimerLine(DBM_COMMON_L.INTERMISSION)
local warnRemorselessWinter = mod:NewSpellAnnounce(68981, 3) --Phase Transition Start Ability
local warnQuake				= mod:NewSpellAnnounce(72262, 4) --Phase Transition End Ability
local warnRagingSpirit		= mod:NewTargetAnnounce(69200, 3) --Transition Add
local warnIceSpheresTarget	= mod:NewTargetAnnounce(69103, 3, 69712, nil, 69090) -- icon: spell_frost_frozencore; shortText "Ice Sphere"
local warnPhase2Soon		= mod:NewPrePhaseAnnounce(2)
local warnPhase3Soon		= mod:NewPrePhaseAnnounce(3)

local specWarnRagingSpirit	= mod:NewSpecialWarningYou(69200, nil, nil, nil, 1, 2) --Transition Add
local specWarnIceSpheresYou	= mod:NewSpecialWarningMoveAway(69103, nil, 69090, nil, 1, 2) -- shortText "Ice Sphere"
local specWarnWinter		= mod:NewSpecialWarningMove(68983, nil, nil, nil, 1, 2) --Transition Ability

local timerPhaseTransition	= mod:NewTimer(62.5, "PhaseTransition", 72262, nil, nil, 6)
local timerRagingSpiritCD	= mod:NewNextCountTimer(20, 69200, nil, nil, nil, 1)
local timerSoulShriekCD		= mod:NewCDTimer(12, 69242, nil, nil, nil, 1)

mod:AddRangeFrameOption(8, 72133)
mod:AddSetIconOption("RagingSpiritIcon", 69200, false, true, {7})
mod:AddBoolOption("DefileArrow")
mod:AddNamePlateOption("Nameplate1", 70337, true)
mod:AddButton(L.FrameGUIMoveMe, function() mod:CreateFrame() end, nil, 130, 20)

local warnedAchievement = false
mod.vb.warned_preP2 = false
mod.vb.warned_preP3 = false
mod.vb.ragingSpiritCount = 0
local iceSpheresGUIDs = {}
local warnedValkyrGUIDs = {}
local valkyrTargets = {}
local valkyrSources = {}
local lastValk
local plagueExpires = {}
local lastPlague
local trapSpell = GetSpellInfo(73539)
local defileSpell = GetSpellInfo(72762)
local enrageCasts = {}
local phaseTwoStart
local transitionEnd

-- local soulshriek = GetSpellInfo(69242)

function mod:RemoveImmunes()
	if mod.Options.RemoveImmunes then -- cancelaura bop bubble iceblock Dintervention
		CancelUnitBuff("player", (GetSpellInfo(10278)))
		CancelUnitBuff("player", (GetSpellInfo(642)))
		CancelUnitBuff("player", (GetSpellInfo(45438)))
		CancelUnitBuff("player", (GetSpellInfo(19752)))
	end
end

local function ShowRunAwayArrow(uId, distance)
	local x, y = GetPlayerMapPosition(uId)
	if x == 0 and y == 0 then
		SetMapToCurrentZone()
		x, y = GetPlayerMapPosition(uId)
	end
	if x and y and (x ~= 0 or y ~= 0) then
		DBM.Arrow:ShowRunAway(x, y, distance, 5)
	end
end

local function StartInfestTimer(seconds)
	soundInfestSoon:Cancel()
	timerInfestCD:Start(seconds)
	if seconds > 2 then
		soundInfestSoon:Schedule(seconds-2, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\infestSoon.mp3")
	end
end

local function SetPhaseTimer(timer, seconds, elapsed)
	if elapsed and timer:IsStarted() then
		timer:Update(elapsed, elapsed + seconds)
	else
		timer:Start(seconds)
	end
end

local function StartReaperTimer(seconds, elapsed)
	soundSoulReaperSoon:Cancel()
	SetPhaseTimer(timerSoulreaperCD, seconds, elapsed)
	soundSoulReaperSoon:Schedule(seconds-2.5, "Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\soulreaperSoon.mp3")
end

local function StartDefileTimer(seconds, lead, elapsed)
	warnDefileSoon:Cancel()
	warnDefileSoon:CancelVoice()
	SetPhaseTimer(timerDefileCD, seconds, elapsed)
	warnDefileSoon:Schedule(seconds-lead)
	warnDefileSoon:ScheduleVoice(seconds-lead, "scatter")
end

local function NextPhase(self, delay)
	self:NextStage()
	local heroic25 = self:IsDifficulty("heroic25")
	phaseTwoStart = heroic25 and self.vb.phase == 2 and GetTime() or nil
	if self.vb.phase == 1 then
		delay = heroic25 and (delay or 0) or 0
		berserkTimer:Start(berserkTimer.timer - delay)
		if delay < 15 then warnShamblingSoon:Schedule(15-delay) end
		if delay < 20 then timerShamblingHorror:Start(20-delay) end
		if delay < 10 then timerDrudgeGhouls:Start(10-delay) end
		if heroic25 and delay < 5 then StartInfestTimer(5-delay) end
		if self:IsHeroic() then
			if delay < 15.5 then timerTrapCD:Start(15.5-delay) end
			if delay < 30 then timerNecroticPlagueCD:Start(30-delay) end
		else
			timerNecroticPlagueCD:Start(27)
		end
	elseif self.vb.phase == 2 then
		warnPhase2:Show()
		warnPhase2:Play("ptwo")
		if self.Options.ShowFrame then
			self:CreateFrame()
		end
		timerSummonValkyr:Start(heroic25 and 23.5 or 18.5)
		StartReaperTimer(heroic25 and 32 or 40)
		StartDefileTimer(heroic25 and 39.5 or 37.5, 4.5)
		StartInfestTimer(heroic25 and 7.5 or 14)
	elseif self.vb.phase == 3 then
		warnPhase3:Show()
		warnPhase3:Play("pthree")
		timerVileSpirit:Start(17)
		StartReaperTimer(37.5)
		StartDefileTimer(33.5, 3.5)
		timerHarvestSoulCD:Start(14)
	end
end

local function RestoreWipeTime(self)
	self:SetWipeTime(5) --Restore it after frostmourn room.
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36597, "The Lich King")
	timerCombatStart:Cancel()
	self:DestroyFrame()
	self.vb.phase = 0
	self.vb.warned_preP2 = false
	self.vb.warned_preP3 = false
	self.vb.ragingSpiritCount = 0
	lastPlague = nil
	transitionEnd = nil
	warnedAchievement = false
	NextPhase(self, delay)
	table.wipe(iceSpheresGUIDs)
	table.wipe(warnedValkyrGUIDs)
	table.wipe(valkyrTargets)
	table.wipe(valkyrSources)
	lastValk = nil
	table.wipe(plagueExpires)
	table.wipe(enrageCasts)
end

function mod:OnCombatEnd(wipe)
	RestoreWipeTime(self)
	lastValk = nil
	phaseTwoStart = nil
	transitionEnd = nil
	DBM:FireCustomEvent("DBM_EncounterEnd", 36597, "The Lich King", wipe)
	self:UnregisterShortTermEvents()
	self:DestroyFrame()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

local function DefileTarget(self, uId)
	local name = DBM:GetUnitFullName(uId)
	if not name then return end
	warnDefileCast:Show(name)
	if self.Options.DefileIcon then
		self:SetIcon(uId, 8, 10)
	end
	if UnitIsUnit(uId, "player") then
		specWarnDefileCast:Show()
		specWarnDefileCast:Play("runout")
		soundDefileOnYou:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\defileOnYou.mp3")
		yellDefile:Yell()
	elseif CheckInteractDistance(uId, 2) then
		specWarnDefileNear:Show(name)
		if self.Options.DefileArrow then
			ShowRunAwayArrow(uId, 15)
		end
	end
end

local function TrapTarget(self, uId)
	local name = DBM:GetUnitFullName(uId)
	if not name then return end
	warnTrapCast:Show(name)
	if self.Options.TrapIcon then
		self:SetIcon(uId, 8, 4)
	end
	if UnitIsUnit(uId, "player") then
		specWarnTrap:Show()
		specWarnTrap:Play("watchstep")
		yellTrap:Yell()
	elseif CheckInteractDistance(uId, 2) then
		specWarnTrapNear:Show(name)
		specWarnTrapNear:Play("watchstep")
	end
	if self.Options.TrapArrow then
		ShowRunAwayArrow(uId, 10)
	end
end

local function ScanCastTarget(self, sourceGUID, deadline, spellId, previousGUID)
	if not self.inCombat or self.vb.ragingSpiritCount > 0 then return end
	local trap = spellId == 73539
	if GetTime() >= deadline then
		if trap then
			specWarnTrapDodge:Show()
			specWarnTrapDodge:Play("watchstep")
		else
			warnDefileCast:Show(DBM_COMMON_L.UNKNOWN)
		end
		return
	end
	local _, target, boss = self:GetBossTarget(sourceGUID)
	local guid
	if target and boss and UnitGUID(boss) == sourceGUID and UnitIsPlayer(target)
			and UnitCastingInfo(boss) == (trap and trapSpell or defileSpell) and not self:IsTanking(target, boss) then
		guid = UnitGUID(target)
		if guid and guid == previousGUID then
			for uId in DBM:GetGroupMembers() do
				if UnitGUID(uId) == guid then
					if trap then return TrapTarget(self, uId) end
					return DefileTarget(self, uId)
				end
			end
		end
	end
	self:Schedule(0.06, ScanCastTarget, self, sourceGUID, deadline, spellId, guid)
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if args:IsSpellID(68981, 74270, 74271, 74272) or args:IsSpellID(72259, 74273, 74274, 74275) then -- Remorseless Winter (phase transition start)
		phaseTwoStart = nil
		transitionEnd = GetTime() + timerPhaseTransition.timer
		lastValk = nil
		self.vb.ragingSpiritCount = 1
		warnRemorselessWinter:Show()
		timerPhaseTransition:Start()
		timerRagingSpiritCD:Start(6, self.vb.ragingSpiritCount)
		warnShamblingSoon:Cancel()
		timerShamblingHorror:Cancel()
		timerDrudgeGhouls:Cancel()
		timerSummonValkyr:Cancel()
		timerInfestCD:Cancel()
		soundInfestSoon:Cancel()
		timerNecroticPlagueCD:Cancel()
		timerTrapCD:Cancel()
		self:Unschedule(ScanCastTarget, self)
		timerDefileCD:Cancel()
		warnDefileSoon:Cancel()
		warnDefileSoon:CancelVoice()
		timerSoulreaperCD:Cancel()
		soundSoulReaperSoon:Cancel()
		self:RegisterShortTermEvents(
			"UPDATE_MOUSEOVER_UNIT",
			"UNIT_TARGET_UNFILTERED"
		)
		self:DestroyFrame()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(8)
		end
	elseif args:IsSpellID(72143, 72146, 72147, 72148) then -- Shambling Horror enrage effect.
		enrageCasts[args.sourceGUID] = GetTime()
		timerEnrageCD:Cancel(args.sourceGUID)
		warnShamblingEnrage:Show(args.sourceName)
		specWarnEnrage:Show()
		timerEnrageCD:Start(args.sourceGUID)
	elseif spellId == 72262 then -- Quake (phase transition end)
		transitionEnd = nil
		self.vb.ragingSpiritCount = 0
		timerPhaseTransition:Cancel()
		warnQuake:Show()
		timerRagingSpiritCD:Cancel()
		NextPhase(self)
		self:UnregisterShortTermEvents()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
	elseif spellId == 70372 then -- Shambling Horror
		warnShamblingSoon:Cancel()
		warnShamblingHorror:Show()
		warnShamblingSoon:Schedule(55)
		timerShamblingHorror:Start()
	elseif spellId == 70358 then -- Drudge Ghouls
		warnDrudgeGhouls:Show()
		timerDrudgeGhouls:Start()
	elseif spellId == 70498 then -- Vile Spirits
		warnSummonVileSpirit:Show()
		timerVileSpirit:Start()
	elseif args:IsSpellID(70541, 73779, 73780, 73781) then -- Infest
		warnInfest:Show()
		specWarnInfest:Show()
		if phaseTwoStart then
			local elapsed = GetTime() - phaseTwoStart
			phaseTwoStart = nil
			if elapsed < 15 then
				SetPhaseTimer(timerSummonValkyr, 15.5, elapsed)
				StartReaperTimer(24.5, elapsed)
				StartDefileTimer(32, 4.5, elapsed)
			end
		end
		StartInfestTimer(22.5)
	elseif spellId == 72762 then -- Defile
		self:Unschedule(ScanCastTarget, self)
		self:Schedule(0.1, ScanCastTarget, self, args.sourceGUID, GetTime()+0.8, spellId)
		StartDefileTimer(self.vb.phase == 2 and self:IsDifficulty("heroic25") and 34.5 or 32.5, 5.5)
	elseif spellId == 73539 then -- Shadow Trap (Heroic)
		self:Unschedule(ScanCastTarget, self)
		self:Schedule(0.08, ScanCastTarget, self, args.sourceGUID, GetTime()+0.42, spellId)
		timerTrapCD:Start()
	elseif spellId == 73650 then -- Restore Soul (Heroic)
		warnRestoreSoul:Show()
		timerRestoreSoul:Start()
		if mod.Options.RemoveImmunes then
			self:ScheduleMethod(39.99, "RemoveImmunes")
		end
	elseif spellId == 72350 then -- Fury of Frostmourne
		self:SetWipeTime(190) --Change min wipe time mid battle to force dbm to keep module loaded for this long out of combat roleplay, hopefully without breaking mod.
		self:Stop()
		self:ClearIcons()
		if mod:IsDifficulty("heroic25") then
			timerRoleplay:Start(162)
		else
			timerRoleplay:Start()
		end
	elseif args:IsSpellID(69242, 73800, 73801, 73802) then -- Soul Shriek Raging spirits
		timerSoulShriekCD:Start(args.sourceGUID)
	end
end

local function RecordValkyr(self, args)
	if lastValk and args.destGUID and self:GetCIDFromGUID(args.sourceGUID) == 36609 then
		valkyrSources[args.destGUID] = args.sourceGUID
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 71844 then
		RecordValkyr(self, args)
	elseif args:IsSpellID(70337, 73912, 73913, 73914) then -- Necrotic Plague (SPELL_AURA_APPLIED is not fired for this spell)
		lastPlague = args.destGUID
		warnNecroticPlague:Show(args.destName)
		timerNecroticPlagueCD:Start(self:IsDifficulty("heroic25") and 31 or 30)
		timerNecroticPlagueCleanse:Start()
		if args:IsPlayer() then
			specWarnNecroticPlague:Show()
			soundNecroticOnYou:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\necroticOnYou.mp3")
		end
		if self.Options.NecroticPlagueIcon then
			self:SetIcon(args.destName, 5, 5)
		end
		if self.Options.Nameplate1 and args.destGUID then
			DBM.Nameplate:Show(args.destGUID, 70337)
		end
	elseif args:IsSpellID(69409, 73797, 73798, 73799) then -- Soul reaper (MT debuff)
		timerSoulreaperCD:Cancel()
		warnSoulreaper:Show(args.destName)
		specwarnSoulreaper:Show(args.destName)
		timerSoulreaper:Start(args.destName)
		StartReaperTimer(self.vb.phase == 2 and self:IsDifficulty("heroic25") and 33.5 or 30.5)
		if args:IsPlayer() then
			specWarnSoulreaper:Show()
			specWarnSoulreaper:Play("defensive")
		else
			specWarnSoulreaperOtr:Show(args.destName)
			specWarnSoulreaperOtr:Play("tauntboss")
		end
	elseif spellId == 69200 then -- Raging Spirit
		self.vb.ragingSpiritCount = self.vb.ragingSpiritCount + 1
		if args.destName then timerSoulShriekCD:Start(self:IsDifficulty("heroic25") and 14 or 20, args.destName) end
		if args:IsPlayer() then
			specWarnRagingSpirit:Show()
			specWarnRagingSpirit:Play("targetyou")
		else
			warnRagingSpirit:Show(args.destName)
		end
		local firstHeroic = self.vb.phase == 1 and self:IsDifficulty("heroic25")
		local interval = self.vb.phase == 1 and (firstHeroic and 22.5 or 20) or 17
		if (firstHeroic and self.vb.ragingSpiritCount > 3) or (transitionEnd and GetTime() + interval >= transitionEnd) then
			timerRagingSpiritCD:Cancel()
		else
			timerRagingSpiritCD:Start(interval, self.vb.ragingSpiritCount)
		end
		if self.Options.RagingSpiritIcon then
			self:SetIcon(args.destName, 7, 5)
		end
	elseif args:IsSpellID(68980, 74325, 74326, 74327) then -- Harvest Soul
		timerHarvestSoul:Start(args.destName)
		timerHarvestSoulCD:Start()
		if args:IsPlayer() then
			specWarnHarvestSoul:Show()
			specWarnHarvestSoul:Play("targetyou")
		else
			warnHarvestSoul:Show(args.destName)
		end
		if self.Options.HarvestSoulIcon then
			self:SetIcon(args.destName, 6, 5)
		end
	elseif args:IsSpellID(73654, 74295, 74296, 74297) then -- Harvest Souls (Heroic)
		specWarnHarvestSouls:Show()
		--specWarnHarvestSouls:Play("phasechange")
		timerHarvestSoulCD:Start(107) -- Custom edit to make Harvest Souls timers work again
		timerVileSpirit:Cancel()
		timerSoulreaperCD:Cancel()
		soundSoulReaperSoon:Cancel()
		timerDefileCD:Cancel()
		warnDefileSoon:Cancel()
		warnDefileSoon:CancelVoice()
		self:SetWipeTime(50)--We set a 45 sec min wipe time to keep mod from ending combat if you die while rest of raid is in frostmourn
		self:Schedule(50, RestoreWipeTime, self)
	end
end

local function ClearPlague(self, args)
	local guid = args.destGUID
	if not guid or (guid ~= lastPlague and not plagueExpires[guid]) then return end
	plagueExpires[guid] = nil
	if guid == lastPlague then lastPlague = nil end
	if self.Options.NecroticPlagueIcon and args.destName then
		self:RemoveIcon(args.destName)
	end
	if self.Options.Nameplate1 then
		DBM.Nameplate:Hide(guid, 70337)
	end
end

function mod:SPELL_DISPEL(args)
	local id = args.extraSpellId
	if id == 70337 or id == 73912 or id == 73913 or id == 73914 or id == 70338 or id == 73785 or id == 73786 or id == 73787 then
		ClearPlague(self, args)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(70337, 73912, 73913, 73914, 70338, 73785, 73786, 73787) then
		ClearPlague(self, args)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 71844 then
		RecordValkyr(self, args)
	elseif args:IsSpellID(72143, 72146, 72147, 72148) then -- Shambling Horror enrage effect.
		if not enrageCasts[args.destGUID] or GetTime() - enrageCasts[args.destGUID] > 3 then
			warnShamblingEnrage:Show(args.destName)
			timerEnrageCD:Start(args.destGUID)
		end
	elseif spellId == 28747 then -- Shambling Horror enrage effect on low hp
		specWarnEnrageLow:Show()
	elseif args:IsSpellID(72754, 73708, 73709, 73710) and args:IsPlayer() and self:AntiSpam(2, 1) then		-- Defile Damage
		specWarnDefile:Show()
		specWarnDefile:Play("runaway")
		soundDefileOnYou:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\defileOnYou.mp3")
	elseif spellId == 73650 and self:AntiSpam(3, 2) then		-- Restore Soul (Heroic)
		timerHarvestSoulCD:Start(60)
		timerVileSpirit:Start(10)--May be wrong too but we'll see, didn't have enough log for this one.
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(70338, 73785, 73786, 73787) then	--Necrotic Plague (hop IDs only since they DO fire for >=2 stacks, since function never announces 1 stacks anyways don't need to monitor LK casts/Boss Whispers here)
		if self.Options.AnnouncePlagueStack and DBM:GetRaidRank() > 0 then
			local amount = args.amount or 1
			if amount >= 30 and not warnedAchievement then
				SendChatMessage(L.AchievementCompleted:format(args.destName, amount), "RAID_WARNING")
				warnedAchievement = true
			elseif amount >= 10 and amount % 5 == 0 then
				SendChatMessage(L.PlagueStackWarning:format(args.destName, amount), "RAID")
			end
		end
	end
end

do
	local function scanValkyrTargets(self)
		if not lastValk or GetTime() - lastValk >= 10 then return end
		for uId, raidIndex in DBM:GetGroupMembers() do
			if UnitInVehicle(uId) then
				local guid = UnitGUID(uId)
				local name = UnitName(uId)
				if guid and name and not valkyrTargets[guid] then
					valkyrTargets[guid] = true
					valkyrWarning:Show(name)
					local source = self.Options.ValkyrIcon and valkyrSources[guid]
					local valkyr = source and DBM:GetUnitIDFromGUID(source)
					local icon = valkyr and GetRaidTargetIndex(valkyr)
					if self.Options.ShowFrame and raidIndex and raidIndex > 0 then
						local _, _, subgroup, _, _, fileName = GetRaidRosterInfo(raidIndex)
						self:AddEntry(name, subgroup or 0, fileName, icon)
					end
					if UnitIsUnit(uId, "player") then
						specWarnYouAreValkd:Show()
						specWarnYouAreValkd:Play("targetyou")
					end
					if self.Options.AnnounceValkGrabs and IsInRaid() and DBM:GetRaidRank() > 0 then
						if icon then
							SendChatMessage(L.ValkGrabbedIcon:format(icon, name), "RAID")
						else
							SendChatMessage(L.ValkGrabbed:format(name), "RAID")
						end
					end
				end
			end
		end
		self:Schedule(0.5, scanValkyrTargets, self)
	end

	function mod:SPELL_SUMMON(args)
		local spellId = args.spellId
		if spellId == 70372 and self:IsDifficulty("heroic25") then
			timerEnrageCD:Start(11.5, args.destGUID)
		elseif spellId == 69037 then -- Summon Val'kyr
			if not lastValk or GetTime() - lastValk > 15 then -- show the warning and timer just once for all three summon events
				table.wipe(valkyrTargets)
				table.wipe(valkyrSources)
				if self.Options.ShowFrame then
					self:CreateFrame()
				end
				warnSummonValkyr:Show()
				timerSummonValkyr:Start()
				lastValk = GetTime()
				scanValkyrTargets(self)
				if self.Options.ValkyrIcon then
					local cid = self:GetCIDFromGUID(args.destGUID)
					if self:IsDifficulty("normal25", "heroic25") then
						self:ScanForMobs(cid, 1, 2, 3, nil, 20, "ValkyrIcon")
					else
						self:ScanForMobs(cid, 1, 2, 1, nil, 20, "ValkyrIcon")
					end
				end
			end
		end
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if destGUID ~= UnitGUID("player") then return end
	if spellId == 73529 and self:AntiSpam(2, 4) then
		specWarnTrapDamage:Show()
		specWarnTrapDamage:Play("watchstep")
	elseif (spellId == 68983 or spellId == 73791 or spellId == 73792 or spellId == 73793) and self:AntiSpam(2, 3) then		-- Remorseless Winter
		specWarnWinter:Show()
		specWarnWinter:Play("runaway")
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:UNIT_HEALTH(uId)
	local cid = self:GetUnitCreatureId(uId)
	if cid ~= 36609 and cid ~= 36597 then return end
	local guid, maximum = UnitGUID(uId), UnitHealthMax(uId)
	if not guid or not maximum or maximum <= 0 then return end
	local health = UnitHealth(uId) / maximum
	if self:IsHeroic() and cid == 36609 and health <= 0.55 and not warnedValkyrGUIDs[guid] then
		warnedValkyrGUIDs[guid] = true
		specWarnValkyrLow:Show()
		specWarnValkyrLow:Play("stopattack")
	end
	if self.vb.phase == 1 and not self.vb.warned_preP2 and cid == 36597 and health <= 0.73 then
		self.vb.warned_preP2 = true
		warnPhase2Soon:Show()
	elseif self.vb.phase == 2 and not self.vb.warned_preP3 and cid == 36597 and health <= 0.43 then
		self.vb.warned_preP3 = true
		warnPhase3Soon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if not self.inCombat and msg:find(L.LKPull, 1, true) then
		self:SendSync("CombatStart")
		if self.Options.ShowFrame then
			self:CreateFrame()
		end
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 37698 then--Shambling Horror
		enrageCasts[args.destGUID] = nil
		timerEnrageCD:Cancel(args.destGUID)
	elseif cid == 36701 then -- Raging Spirit
		timerSoulShriekCD:Cancel(args.destGUID)
	end
end

function mod:UNIT_AURA_UNFILTERED(uId)
	if not UnitIsPlayer(uId) then return end
	local guid = UnitGUID(uId)
	if not guid or guid == lastPlague then return end
	local _, _, _, _, _, _, expires = DBM:UnitDebuff(uId, 70338, 73785, 73786, 73787)
	if expires and expires > 0 and plagueExpires[guid] ~= expires then
		local name = DBM:GetUnitFullName(uId)
		if not name then return end
		plagueExpires[guid] = expires
		warnNecroticPlagueJump:Show(name)
		timerNecroticPlagueCleanse:Start()
		if UnitIsUnit(uId, "player") and not self:IsTank() then
			specWarnNecroticPlague:Show()
			soundNecroticOnYou:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\necroticOnYou.mp3")
		end
		if self.Options.NecroticPlagueIcon then
			self:SetIcon(name, 5, 5)
		end
	end
end

--function mod:UNIT_SPELLCAST_SUCCEEDED(uId, spellName)
--	if spellName == soulshriek and mod:LatencyCheck() then
--		self:SendSync("SoulShriek", UnitGUID(uId))
--	end
--end

function mod:UNIT_EXITING_VEHICLE(uId)
	mod:RemoveEntry(UnitName(uId))
end

local function CheckSphere(self, uId)
	if DBM:GetUnitCreatureId(uId) ~= 36633 then return end
	local guid = UnitGUID(uId)
	if not guid or iceSpheresGUIDs[guid] then return end
	local target = UnitName(uId.."target")
	if target and UnitIsPlayer(uId.."target") then
		self:SendSync("SphereTarget", target, guid)
	end
end

function mod:UPDATE_MOUSEOVER_UNIT()
	CheckSphere(self, "mouseover")
end

function mod:UNIT_TARGET_UNFILTERED(uId)
	CheckSphere(self, uId)
	CheckSphere(self, uId.."target")
end

function mod:OnSync(msg, target, guid)
	if msg == "CombatStart" and not self.inCombat then
		timerCombatStart:Start(self:IsDifficulty("heroic25") and 54 or nil)
	elseif msg == "SphereTarget" and self.inCombat and self.vb.ragingSpiritCount > 0 and target then
		local name, embeddedGUID = strsplit("\t", target)
		guid = embeddedGUID or guid
		if not name or name == "" or not guid or self:GetCIDFromGUID(guid) ~= 36633 or iceSpheresGUIDs[guid] then return end
		iceSpheresGUIDs[guid] = name
		warnIceSpheresTarget:Show(name)
		if name == UnitName("player") then
			specWarnIceSpheresYou:Show()
			specWarnIceSpheresYou:Play("161411")
		end
	end
end
