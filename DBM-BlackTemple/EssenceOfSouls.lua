local _, BT = ...
local mod, L = BT.New("EssenceOfSouls", 22856)
mod:SetBossHealthInfo(23420, L.Anger, 23419, L.Desire, 23418, L.Suffering)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 371985 371999 371989 371997",
	"SPELL_AURA_APPLIED_DOSE 371989 371997",
	"SPELL_CAST_START 371993 371992",
	"SPELL_CAST_SUCCESS 371984 371999 371994 371986 371980",
	"UNIT_DIED"
)

local warnPhase = mod:NewSpecialWarning("StageSoon", nil, nil, nil, 1, 2)
local nextEssence = mod:NewTimer(11, "NextEssence", 371997, nil, nil, 4)
local phase = mod:NewTimer(101, "StageDuration", 371989, nil, nil, 3)
local warnRage = mod:NewTargetAnnounce(371999, 3)
local warnGrip = mod:NewStackAnnounce(371997, 2, nil, "Tank")
local warnDispel = mod:NewSpecialWarningDispel(371999, "RemoveCurse", nil, nil, 1, 2)
local warnKick = mod:NewSpecialWarningInterrupt(371993, "HasInterrupt", nil, nil, 1, 2)
local warnThirst = mod:NewSpecialWarningMoveAway(371992, "Melee", nil, nil, 4, 2)
local warnDeceit = mod:NewSpecialWarningStack(371989, nil, 10, nil, nil, 1, 6)
local warnFever = mod:NewTargetAnnounce(371985, 3)
local warnMove = mod:NewSpecialWarningGTFO(371984, nil, nil, nil, 1, 2)
local rage = mod:NewCDTimer(20, 371999, nil, nil, nil, 5)
local thirst = mod:NewCDTimer(18, 371992, nil, nil, nil, 5, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)
local kick = mod:NewCDTimer(10, 371993, nil, nil, nil, 5)
local move = mod:NewCDTimer(9, 371984, nil, nil, nil, 3)
local deceit = DBM:GetSpellInfo(371989)
local stages = {L.Anger, L.Desire, L.Suffering}
local spirits = {}
mod:AddInfoFrameOption(371989, true)
mod:AddRangeFrameOption(9, nil, true)

local function resetSpirits(self)
	table.wipe(spirits)
	self.vb.spirits = 0
end

mod.OnTimerRecovery = resetSpirits

function mod:OnCombatStart()
	resetSpirits(self)
	self:SetStage(1)
	if self.Options.RangeFrame then DBM.RangeCheck:Show(9) end
end

function mod:OnCombatEnd()
	if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
	table.wipe(spirits)
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if id == 371985 then
		warnFever:CombinedShow(0.1, args.destName)
	elseif id == 371999 then
		warnRage:CombinedShow(0.1, args.destName)
		warnDispel:Show(args.destName)
	elseif id == 371997 then
		warnGrip:Show(args.destName, args.amount or 1)
	elseif id == 371989 then
		if args:IsPlayer() and (args.amount or 1) >= 10 and self:AntiSpam(4, 371989) then
			warnDeceit:Show(args.amount)
		end
		if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
			DBM.InfoFrame:SetHeader(deceit)
			DBM.InfoFrame:Show(30, "playerdebuffstacks", deceit, 2)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_START(args)
	if args.spellId == 371992 then
		warnThirst:Cancel()
		warnThirst:Schedule(17)
		thirst:Start()
	elseif args.spellId == 371993 and self:AntiSpam(3, 371993) then
		kick:Start()
		warnKick:Show(args.sourceName)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local id = args.spellId
	if id == 371980 or id == 371984 then
		move:Start()
		if id == 371984 then warnMove:Show(args.spellName) end
	elseif id == 371994 or (id == 371999 and self:AntiSpam(3, 371999)) then
		rage:Start()
	elseif id == 371986 then
		warnThirst:Cancel()
		warnThirst:Schedule(14)
		thirst:Start(15)
	end
end

function mod:UNIT_DIED(args)
	if args:GetDestCreatureID() ~= 23469 or spirits[args.destGUID] or self.vb.spirits >= 8 then return end
	spirits[args.destGUID] = true
	self.vb.spirits = self.vb.spirits + 1
	if self.vb.spirits == 8 then
		self:SetStage((self.vb.phase or 1) % 3 + 1)
		local name = stages[self.vb.phase]
		nextEssence:Start(nil, name)
		phase:Start()
		warnPhase:Show(name)
		self:Schedule(2, resetSpirits, self)
	end
end
