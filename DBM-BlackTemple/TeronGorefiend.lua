local _, BT = ...
local mod, L = BT.New("TeronGorefiend", 22871)
mod:RegisterEvents("CHAT_MSG_MONSTER_YELL")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 373799 373807 373795",
	"SPELL_AURA_APPLIED 373795 373811 373792 373793 373801 373804",
	"SPELL_AURA_APPLIED_DOSE 373795 373811 373792 373793",
	"SPELL_CAST_SUCCESS 373803 373796 373804 373791",
	"SPELL_DAMAGE 373793 373792"
)

local frost, suffering, darkness = DBM:GetSpellInfo(373791), DBM:GetSpellInfo(373799), DBM:GetSpellInfo(373807)
local freezing, repose = DBM:GetSpellInfo(373795), DBM:GetSpellInfo(373811)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1) .. " - " .. frost)
local warnFreezing = mod:NewStackAnnounce(373795, 2, nil, "Tank")
local warnCold = mod:NewSpecialWarningGTFO(373796, "SpellCaster", nil, nil, 4, 2)
local warnMove = mod:NewSpecialWarningMove(373793, nil, nil, nil, 1, 6)
local intro = mod:NewCombatTimer(20)
local nextFreeze = mod:NewCDTimer(6, 373795, nil, "Tank", nil, 3)
local coldCast = mod:NewCastTimer(7, 373798, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local cold = mod:NewCDTimer(10, 373796, nil, "SpellCaster", nil, 4, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)
local phase = mod:NewPhaseTimer(120, nil, "NextStage", nil, nil, 4)
local warnPhase = mod:NewSpecialWarning("StageSoon", nil, nil, nil, 1, 2)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2) .. " - " .. suffering)
local warnDisease = mod:NewTargetAnnounce(373801, 3)
local warnBlood = mod:NewTargetAnnounce(373804, 3)
local warnBloodYou = mod:NewSpecialWarningYou(373804, nil, nil, nil, 4, 2)
local warnDodge = mod:NewSpecialWarningDodge(373803, nil, nil, nil, 4, 2)
local blood = mod:NewCDTimer(15, 373804, nil, "SpellCaster", nil, 3)
local disease = mod:NewCDTimer(10, 373801, nil, "RemoveDisease")
local decapitate = mod:NewCDTimer(12, 373803, nil, "Melee", nil, 5, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(3) .. " - " .. darkness)
local warnRepose = mod:NewStackAnnounce(373811, 2, nil, "Tank")
local nextRepose = mod:NewCDTimer(6, 373811, nil, "Tank", nil, 3)
local berserk = mod:NewBerserkTimer(90)
mod:AddRangeFrameOption(9, nil, true)
mod:AddBoolOption("RaidTimer", false)
mod:AddInfoFrameOption(373795, true)

local function nextStage(self, name, delay)
	phase:Stop()
	warnPhase:Cancel()
	if delay < 110 then warnPhase:Schedule(110 - delay, name) end
	BT.Open(phase, 120, delay, name)
	if self.Options.RaidTimer and delay < 120 then DBM:CreatePizzaTimer(120 - delay, L.StageChange) end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if not self:IsInCombat() and msg:find(L.CamStart, 1, true) and self:AntiSpam(10, "intro") then
		intro:Start()
		if self.Options.RaidTimer then DBM:CreatePizzaTimer(20, L.Pull) end
	end
end

function mod:OnCombatStart(delay)
	intro:Stop()
	self:SetStage(1)
	if self.Options.RangeFrame then DBM.RangeCheck:Show(9) end
	BT.Open(cold, 10, delay)
	nextStage(self, suffering, delay)
end

function mod:OnCombatEnd(_, cleanup)
	if cleanup then return end
	if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
	if self.Options.RaidTimer then DBT:CancelBar(L.StageChange) end
end

function mod:SPELL_CAST_START(args)
	local id = args.spellId
	if id == 373799 and self:IsStage(1) then
		self:SetStage(2)
		cold:Stop()
		coldCast:Stop()
		nextFreeze:Stop()
		warnDodge:Schedule(10)
		disease:Start(13)
		blood:Start()
		decapitate:Start()
		nextStage(self, darkness, 0)
		if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
	elseif id == 373795 then
		nextFreeze:Start()
	elseif id == 373807 and not self:IsStage(3) then
		self:SetStage(3)
		phase:Stop()
		warnPhase:Cancel()
		blood:Stop()
		disease:Stop()
		decapitate:Stop()
		warnDodge:Cancel()
		nextRepose:Start()
		berserk:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if id == 373811 or id == 373795 then
		local stacks = id == 373811 and warnRepose or warnFreezing
		stacks:Show(args.destName, args.amount or 1)
		if self.Options.InfoFrame then
			local name = id == 373811 and repose or freezing
			DBM.InfoFrame:SetHeader(name)
			DBM.InfoFrame:Show(30, "playerdebuffstacks", name, 2)
		end
	elseif id == 373793 or id == 373792 then
		if args:IsPlayer() and self:AntiSpam(2, "cold") then warnMove:Show() end
	elseif id == 373801 then
		if self:AntiSpam(1, 373801) then disease:Start() end
		warnDisease:CombinedShow(0.1, args.destName)
	elseif id == 373804 then
		warnBlood:CombinedShow(0.1, args.destName)
		if args:IsPlayer() then warnBloodYou:Show() end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_SUCCESS(args)
	local id = args.spellId
	if id == 373803 then
		warnDodge:Cancel()
		warnDodge:Schedule(10)
		decapitate:Start()
	elseif id == 373796 then
		cold:Start()
		coldCast:Start()
		warnCold:Show(args.spellName)
	elseif id == 373804 then
		blood:Start()
	elseif id == 373791 and self:IsStage(1) and self:AntiSpam(3, 373791) then
		cold:Stop()
		cold:Start()
		nextStage(self, suffering, 0)
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID)
	if destGUID == UnitGUID("player") and GetUnitSpeed("player") == 0 and self:AntiSpam(2, "cold") then
		warnMove:Show()
	end
end
