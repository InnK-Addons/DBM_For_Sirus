local addon = ...
local mod = DBM:NewMod("Kel'Thuzad", addon, 5)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15990)
mod:SetMinCombatTime(60)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat_yell", L.Yell)

mod:RegisterEventsInCombat(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"SPELL_CAST_START 373567 373568 373559 373564 373569 373578 373581",
	"SPELL_AURA_APPLIED_DOSE 373588",
	"SPELL_AURA_APPLIED 27808 27819 28410 373739 373650 373565 373569 373578 373581",
	"SPELL_AURA_REMOVED 28410 373739",
	"SPELL_CAST_SUCCESS 27810 27819 27808 28410",
	"UNIT_HEALTH boss1"
)

local warnAddsSoon			= mod:NewAnnounce("warnAddsSoon", 1, "Interface\\Icons\\INV_Misc_MonsterSpiderCarapace_01")
local warnPhase2			= mod:NewPhaseAnnounce(2, 3)
local warnBlastTargets		= mod:NewTargetAnnounce(27808, 2)
local warnFissure			= mod:NewTargetNoFilterAnnounce(27810, 4)
local warnMana				= mod:NewTargetAnnounce(27819, 2)
local warnChainsTargets		= mod:NewTargetNoFilterAnnounce(28410, 4)
local warnMindControlSoon 	= mod:NewSoonAnnounce(28410, 4)

local specwarnP2Soon		= mod:NewSpecialWarning("specwarnP2Soon")
local specWarnManaBomb		= mod:NewSpecialWarningMoveAway(27819, nil, nil, nil, 1, 2)
local specWarnManaBombNear	= mod:NewSpecialWarningClose(27819, nil, nil, nil, 1, 2)
local yellManaBomb			= mod:NewShortYell(27819)
local specWarnBlast			= mod:NewSpecialWarningTarget(27808, "Healer", nil, nil, 1, 2)
local specWarnFissureYou	= mod:NewSpecialWarningYou(27810, nil, nil, nil, 3, 2)
local specWarnFissureClose	= mod:NewSpecialWarningClose(27810, nil, nil, nil, 2, 2)
local yellFissure			= mod:NewYellMe(27810)

local blastTimer			= mod:NewBuffActiveTimer(4, 27808, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerManaBomb			= mod:NewCDTimer(20, 27819, nil, nil, nil, 3)
local timerFrostBlast		= mod:NewCDTimer(30, 27808, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local timerFissure			= mod:NewTargetTimer(5, 27810, nil, nil, 2, 3)
local timerFissureCD  		= mod:NewCDTimer(14, 27810)
local timerMC				= mod:NewBuffActiveTimer(20, 28410, nil, nil, nil, 3)
local timerMCCD				= mod:NewCDTimer(90, 28410, nil, nil, nil, 3)
local timerPhase2			= mod:NewTimer(227, "TimerPhase2", nil, nil, nil, 6)

DBM.MindControl:Register(mod, 28410)
mod:AddBoolOption("EqUneqTimer", false, nil, nil, nil, nil, 28410)
mod:AddSetIconOption("SetIconOnMC", 28410, true, false, {1, 2, 3})
mod:AddSetIconOption("SetIconOnManaBomb", 27819, false, false, {8})
mod:AddSetIconOption("SetIconOnFrostTomb", 28169, true, false, {1, 2, 3, 4, 5, 6, 7, 8})
mod:AddRangeFrameOption(12, 27819)

mod.vb.warnedAdds = false
mod.vb.MCIcon = 1
local frostBlastTargets = {}
local chainsTargets = {}
local timerTomb = mod:NewTargetTimer(5, 373739)
local timerTombCD = mod:NewCDTimer(35, 373739)
local timerSticky = mod:NewBuffActiveTimer(6, 373588)
local timerBlow = mod:NewCDTimer(20, 373568)
local timerSpirit = mod:NewCDTimer(16, 373559)
local timerHorror = mod:NewCDTimer(50, 373564)
local timerSpecial = mod:NewTimer(50, "TimerSpecial", 373567)
local timerSpores = mod:NewCastTimer(10, 373570)
local timerRecoil = mod:NewCastTimer(5, 373580)
local timerFlurry = mod:NewCastTimer(12, 373585)
local warnSpirits = mod:NewTargetAnnounce(373559, 3)
local warnHorror = mod:NewTargetAnnounce(373564, 3)
local warnSpores = mod:NewTargetAnnounce(373569, 3)
local warnRecoil = mod:NewSpellAnnounce(373578, 2)
local warnFlurry = mod:NewSpellAnnounce(373581, 2)
local specWarnSpirit = mod:NewSpecialWarningYou(373559, nil, nil, nil, 1, 2)
local specWarnSpore = mod:NewSpecialWarningYou(373569, nil, nil, nil, 1, 2)
local specWarnSticky = mod:NewSpecialWarningStack(373588, nil, 12, nil, nil, 1, 2)
local yellSpore = mod:NewYell(373569)
local yellTomb = mod:NewYell(373739)

mod.vb.spiritCount = 0

local function AnnounceChainsTargets(self)
	warnChainsTargets:Show(table.concat(chainsTargets, "< >"))
	table.wipe(chainsTargets)
	self.vb.MCIcon = 1
end

local function AnnounceBlastTargets(self)
	if self.Options.SpecWarn27808target then
		specWarnBlast:Show(table.concat(frostBlastTargets, "< >"))
		specWarnBlast:Play("healall")
	else
		warnBlastTargets:Show(table.concat(frostBlastTargets, "< >"))
	end
	if not self:IsHeroic() then blastTimer:Start(3.5) end
	if self.Options.SetIconOnFrostTomb then
		for i = 1, math.min(8, #frostBlastTargets) do
			self:SetIcon(frostBlastTargets[i], 9 - i, 4.5)
		end
	end
	table.wipe(frostBlastTargets)
end

local function scheduleChains(self, duration, lead)
	timerMCCD:Start(duration)
	warnMindControlSoon:Cancel()
	warnMindControlSoon:Schedule(duration - 5)
	DBM.MindControl:Prepare(self, duration - lead)
end

local function chainsCast(self)
	if self:AntiSpam(2, 28410) then
		timerMC:Start()
		scheduleChains(self, 60, 2)
	end
end

local function StartPhase2(self)
	if self.vb.phase == 1 then
		self:SetStage(2)
		warnPhase2:Show()
		warnPhase2:Play("ptwo")
		timerPhase2:Stop()
		specwarnP2Soon:Cancel()
		if self:IsHeroic() then
			timerFissureCD:Start(10)
			timerTombCD:Start(40)
			timerManaBomb:Start()
			scheduleChains(self, 90, 1)
		elseif self:IsDifficulty("normal25") then
			scheduleChains(self, 61, 1)
		end
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(12)
		end
	end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		self.vb.spiritCount = 0
	end
	self:SetStage(1)
	table.wipe(chainsTargets)
	table.wipe(frostBlastTargets)
	self.vb.warnedAdds = false
	self.vb.MCIcon = 1
	local phaseTime = (self:IsHeroic() and 110 or 227) - delay
	specwarnP2Soon:Schedule(phaseTime - 10)
	timerPhase2:Start(phaseTime)
	self:Schedule(phaseTime, StartPhase2, self)
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 27810 then
		timerFissure:Start(args.destName)
		timerFissureCD:Start()
		if args:IsPlayer() then
			specWarnFissureYou:Show()
			specWarnFissureYou:Play("targetyou")
			yellFissure:Yell()
		elseif self:CheckNearby(8, args.destName) then
			specWarnFissureClose:Show(args.destName)
			specWarnFissureClose:Play("watchfeet")
		else
			warnFissure:Show(args.destName)
		end
	elseif spellId == 28410 then
		chainsCast(self)
	elseif spellId == 27819 then
		timerManaBomb:Start()
	elseif spellId == 27808 then
		timerFrostBlast:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373739 then
		timerTomb:Start(args.destName)
		if self:AntiSpam(3, "tomb") then timerTombCD:Start() end
		if args:IsPlayer() then yellTomb:Yell() end
	elseif args.spellId == 373650 then
		warnSpirits:CombinedShow(0.3, args.destName)
		if args:IsPlayer() then specWarnSpirit:Show() end
	elseif args.spellId == 373565 then
		warnHorror:CombinedShow(0.3, args.destName)
	elseif args.spellId == 373569 then
		warnSpores:CombinedShow(0.3, args.destName)
		if self:AntiSpam(2, "spores") then timerSpores:Start() end
		if args:IsPlayer() then
			specWarnSpore:Show()
			yellSpore:Yell()
		end
	elseif args.spellId == 373578 and self:AntiSpam(2, "recoil") then
		warnRecoil:Show()
		timerRecoil:Start()
	elseif args.spellId == 373581 and self:AntiSpam(2, "flurry") then
		warnFlurry:Show()
		timerFlurry:Start()
	end
	local spellId = args.spellId
	if args:IsSpellID(27808, 373739) then
		table.insert(frostBlastTargets, args.destName)
		self:Unschedule(AnnounceBlastTargets)
		self:Schedule(0.5, AnnounceBlastTargets, self)
	elseif spellId == 27819 then
		if self.Options.SetIconOnManaBomb then
			self:SetIcon(args.destName, 8, 5.5)
		end
		if args:IsPlayer() then
			specWarnManaBomb:Show()
			specWarnManaBomb:Play("bombrun")
			yellManaBomb:Yell()
		elseif self:CheckNearby(12, args.destName) then
			specWarnManaBombNear:Show(args.destName)
			specWarnManaBombNear:Play("scatter")
		else
			warnMana:Show(args.destName)
		end
	elseif spellId == 28410 then
		chainsCast(self)
		if not args.destName or tContains(chainsTargets, args.destName) then return end
		chainsTargets[#chainsTargets + 1] = args.destName
		if self.Options.SetIconOnMC then
			self:SetIcon(args.destName, self.vb.MCIcon)
		end
		self.vb.MCIcon = self.vb.MCIcon + 1
		self:Unschedule(AnnounceChainsTargets)
		if #chainsTargets >= 3 then
			AnnounceChainsTargets(self)
		else
			self:Schedule(1.0, AnnounceChainsTargets, self)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 373739 then timerTomb:Stop(args.destName) end
	if args.spellId == 28410 then
		if self.Options.SetIconOnMC then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warnedAdds and self:GetUnitCreatureId(uId) == 15990 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.48 then
		self.vb.warnedAdds = true
		warnAddsSoon:Show()
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373567 then
		timerBlow:Start()
		timerSpirit:Start()
		timerHorror:Start(68)
		timerSpecial:Start(48)
		self.vb.spiritCount = 0
	elseif args.spellId == 373568 then
		timerBlow:Start()
	elseif args.spellId == 373559 then
		self.vb.spiritCount = self.vb.spiritCount + 1
		timerSpirit:Start(self.vb.spiritCount % 2 == 0 and 32 or 16)
	elseif args.spellId == 373564 then
		timerHorror:Start()
	elseif args:IsSpellID(373569, 373578, 373581) then
		timerSpecial:Start()
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args.spellId == 373588 and args:IsPlayer() then
		timerSticky:Start()
		if (args.amount or 0) >= 12 then specWarnSticky:Show(args.amount) end
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.Engage, 1, true) then StartPhase2(self) end
end
