local _, BT = ...
local mod, L = BT.New("Akama", 22841)
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)
mod:RegisterKill("yell", L.YellKill)
mod:SetBossHealthInfo(22841, L.name, 23421, L.Sorcerer, 23524, L.Spiritbinder, 23523, L.Elementalist, 23318, L.Rogue, 23216, L.Defender)
mod:RegisterEvents("SPELL_AURA_REMOVED 34189")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 322728 322748 322747 322746 322745 322749 371509 322732 322734 322739 374653",
	"SPELL_AURA_REMOVED 371509 322732",
	"SPELL_CAST_START 322727 322728 322737 371519 322739",
	"SPELL_HEAL 322750",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_HEALTH boss1 boss2 target focus",
	"UNIT_DIED"
)

DBM.MindControl:Register(mod, 322728, 322739, 322740, 322741)
local warnPhase = mod:NewPhaseAnnounce(2)
local warnMind = mod:NewTargetAnnounce(322728, 3)
local warnDom = mod:NewCastAnnounce(322739, 3, 1)
local warnDomTarget = mod:NewSpecialWarningTarget(322739, nil, nil, nil, 1, 1)
local warnCleanse = mod:NewSpecialWarningInterrupt(322727, "HasInterrupt", nil, nil, 1, 2)
local warnDevastation = mod:NewSpecialWarningInterrupt(371519, "HasInterrupt", nil, nil, 1, 2)
local warnControl = mod:NewSpecialWarningSpell(322728, nil, nil, nil, 1, 3)
local warnShade = mod:NewSpecialWarning("AttackShade", nil, nil, nil, 1, 3, nil, 374653)
local warnSorcerer = mod:NewSpecialWarning("AttackSorcerer", nil, nil, nil, 3, 2, nil, 322743)
local warnReflect = mod:NewSpecialWarningReflect(371509, nil, nil, nil, 2, 3)
local warnInferno = mod:NewSpecialWarningCast(322737, nil, nil, nil, 1, 2)
local warnHeal = mod:NewSpecialWarning("MissedHeal", nil, nil, nil, 2, 2, nil, 322750)
local warnDefenders = mod:NewSpecialWarningSoon(40474, "-Healer", nil, nil, 1, 2)
local warnAdds = mod:NewSpecialWarningSoon(42035, "-Healer", nil, nil, 1, 2)
local intro = mod:NewCombatTimer(12)
local defenders = mod:NewAddsCustomTimer(70, 40474, "Defenders", nil, nil, 5)
local adds = mod:NewAddsCustomTimer(40, 42035, "Adds", nil, nil, 5)
local infernoCast = mod:NewCastTimer(3.5, 322737, nil, nil, nil, 2)
local control = mod:NewCDTimer(48, 322728, nil, nil, nil, 3)
local cleanse = mod:NewCDTimer(13.5, 322727, nil, nil, nil, 4)
local release = mod:NewNextCountTimer(50, 322743, nil, nil, nil, 1)
local reflect = mod:NewCDTimer(12, 371509, nil, "SpellCaster", nil, 3)
local inferno = mod:NewCDTimer(18, 322737, nil, nil, nil, 3)
local reflectBuff = mod:NewBuffActiveTimer(3, 371509, nil, nil, nil, 3)
local vulnerability = mod:NewBuffActiveTimer(10, 374653, nil, nil, nil, 5)
local phase = mod:NewPhaseTimer(360, nil, "Stage", nil, nil, 4)
local domination = mod:NewCDTimer(27, 322739, nil, nil, nil, 4)
local berserk = mod:NewBerserkTimer(360)
local icons = {[322748] = 5, [322747] = 6, [322746] = 4, [322745] = 7, [322749] = 3, [322739] = 8}
mod:AddNamePlateOption("Nameplate2", 322732, true, true)
mod:AddBoolOption("RaidSay", false)
mod:AddSetIconOption("SetIconOnBeacon", 322748, true, 5, {3, 4, 5, 6, 7, 8})

local function addsLoop(self)
	self.vb.wave = self.vb.wave + 1
	reflect:Start()
	warnDefenders:Schedule(65)
	defenders:Start(70, self.vb.wave)
	warnAdds:Schedule(35)
	adds:Start(40, self.vb.wave)
	self:Schedule(70, addsLoop, self)
end

local function resetState(self)
	self.vb.wave = 1
	self.vb.release = 1
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart(delay)
	resetState(self)
	DBM:FireCustomEvent("DBM_EncounterStart", 22841, "Shade of Akama")
	intro:Stop()
	self:SetStage(1)
	BT.Open(phase, 360, delay, 2)
	BT.Open(release, 30, delay, 1)
	BT.Open(control, 30, delay)
	self:Schedule(math.max(0, 10 - delay), addsLoop, self)
	BT.Open(adds, 10, delay, 1)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 22841, "Shade of Akama", wipe)
end

function mod:SPELL_CAST_START(args)
	local id = args.spellId
	if id == 322728 then
		warnControl:Show()
		control:Start()
	elseif id == 322727 then
		if self:CheckInterruptFilter(args.sourceGUID, false, true) then warnCleanse:Show(args.sourceName) end
		cleanse:Start()
	elseif id == 371519 then
		if self:CheckInterruptFilter(args.sourceGUID, false, true) then warnDevastation:Show(args.sourceName) end
	elseif id == 322737 then
		infernoCast:Start()
		warnInferno:Schedule(3)
		inferno:Start()
	elseif id == 322739 then
		warnDom:Show()
		domination:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if icons[id] and self.Options.SetIconOnBeacon and args.destGUID then
		self:ScanForMobs(args.destGUID, 1, icons[id], 1, nil, 20, "SetIconOnBeacon")
	end
	if id == 322728 then
		warnMind:CombinedShow(0.1, args.destName)
	elseif id == 371509 and self:AntiSpam(8, 371509) then
		warnReflect:Show(args.destName)
		reflectBuff:Start()
	elseif id == 322732 and self.Options.Nameplate2 and args.destGUID then
		DBM.Nameplate:Show(args.destGUID, 322732)
	elseif id == 322734 and self:IsStage(1) then
		self:SetStage(2)
		self:Unschedule(addsLoop)
		warnDefenders:Cancel()
		warnAdds:Cancel()
		defenders:Stop()
		adds:Stop()
		release:Stop()
		phase:Stop()
		control:Stop()
		warnPhase:Show()
		inferno:Start(15)
		domination:Start(31)
		berserk:Start()
	elseif id == 322739 then
		warnDomTarget:Show(args.destName)
	elseif id == 374653 then
		warnShade:Show()
		vulnerability:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 34189 and args:GetDestCreatureID() == 23191 and not self:IsInCombat() then
		intro:Start()
	elseif args.spellId == 371509 and self:IsInCombat() then
		reflect:Start()
	elseif args.spellId == 322732 then
		DBM.Nameplate:Hide(args.destGUID, 322732)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if self:IsStage(1) and msg:find(L.SummonPepel, 1, true) and self:AntiSpam(2, 322743) then
		self.vb.release = self.vb.release + 1
		release:Start(nil, self.vb.release)
		warnSorcerer:Show()
	end
end

function mod:SPELL_HEAL()
	warnHeal:Show()
	if self.Options.RaidSay and IsInRaid() then SendChatMessage(L.HealMessage, "RAID") end
end

function mod:UNIT_DIED(args)
	DBM.Nameplate:Hide(args.destGUID, 322732)
end

function mod:UNIT_HEALTH(unit)
	if self:GetUnitCreatureId(unit) ~= 23191 then return end
	local maximum = UnitHealthMax(unit)
	if maximum > 0 and UnitHealth(unit) * 100 <= maximum then DBM:EndCombat(self) end
end
