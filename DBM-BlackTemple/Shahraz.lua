local _, BT = ...
local mod, L = BT.New("Shahraz", 22947)
mod:RegisterEventsInCombat(
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_CAST_START 374696 374699 374706",
	"SPELL_AURA_APPLIED 374701 374707 374690 374691",
	"SPELL_AURA_APPLIED_DOSE 374690 374691",
	"SPELL_AURA_REMOVED 374701 374707",
	"SPELL_CAST_SUCCESS 374693 374698 382835",
	"UNIT_DIED"
)

local warnBond = mod:NewTargetNoFilterAnnounce(374706, 4)
local warnAttraction = mod:NewSpecialWarningMoveAway(374699, nil, nil, nil, 1, 2)
local warnMove = mod:NewSpecialWarningGTFO(374706, nil, nil, nil, 1, 2)
local warnPassion = mod:NewSpecialWarningStack(374690, nil, 30, nil, nil, 1, 6)
local warnPunishment = mod:NewSpecialWarningSoon(374696, nil, nil, nil, 1, 2)
local punishment = mod:NewCDTimer(40, 374696, nil, nil, nil, 3)
local phase = mod:NewPhaseTimer(125, nil, "Stage", nil, nil, 4)
local attraction = mod:NewCDTimer(40, 374699, nil, nil, nil, 4)
local bond = mod:NewCDTimer(40, 374706, nil, nil, nil, 3)
local desire = mod:NewCDTimer(40, 374693, nil, nil, nil, 3)
local passion = DBM:GetSpellInfo(374691)
mod:SetUsedIcons(3, 4, 5, 6, 7, 8)
mod:AddSetIconOption("SetIconOnFatalAttraction", 374699, true, 0, {6, 7, 8})
mod:AddSetIconOption("SetIconOnDustructiveBond", 374706, true, 0, {3, 4, 5})
DBM.MindControl:Register(mod, 374693, 374692, 374694, 374695)
mod:AddBoolOption("RemoveHealthBuffs", true)
mod:AddInfoFrameOption(374691, true)

local function startPhase(self)
	if not self:IsStage(1) then return end
	self:SetStage(2)
	attraction:Start(10)
	desire:Start(16)
	punishment:Start(20)
	bond:Start(34)
	phase:Start(nil, 1)
end

local function endPhase(self)
	if not self:IsStage(2) then return end
	self:SetStage(1)
	attraction:Stop()
	desire:Stop()
	punishment:Stop()
	bond:Stop()
	phase:Stop()
end

local function resetState(self)
	self.vb.bondIcon = 5
	self.vb.attractionIcon = 8
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart()
	resetState(self)
	self:SetStage(1)
	if self.Options.RemoveHealthBuffs then self:Schedule(0.1, BT.RemoveBuffs, self, 48169) end
end

function mod:OnCombatEnd()
	if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if id == 374701 then
		if args:IsPlayer() then warnAttraction:Show() end
		if self.Options.SetIconOnFatalAttraction and self.vb.attractionIcon >= 6 then
			self:SetIcon(args.destName, self.vb.attractionIcon)
			self.vb.attractionIcon = self.vb.attractionIcon - 1
		end
	elseif id == 374707 then
		if args:IsPlayer() then warnMove:Show(args.spellName) end
		warnBond:CombinedShow(0.1, args.destName)
		if self.Options.SetIconOnDustructiveBond and self.vb.bondIcon >= 3 then
			self:SetIcon(args.destName, self.vb.bondIcon)
			self.vb.bondIcon = self.vb.bondIcon - 1
		end
	elseif id == 374690 or id == 374691 then
		if args:IsPlayer() and (args.amount or 1) >= 30 and self:AntiSpam(4, "passion") and not self:IsTank() then
			warnPassion:Show(args.amount)
			local remaining = punishment:GetRemaining()
			if remaining > 0 and remaining < 5 then
				warnPunishment:Show()
				warnPunishment:Play("aesoon")
			end
		end
		if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
			DBM.InfoFrame:SetHeader(passion)
			DBM.InfoFrame:Show(30, "playerdebuffstacks", passion, 2)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if (args.spellId == 374707 and self.Options.SetIconOnDustructiveBond) or
		(args.spellId == 374701 and self.Options.SetIconOnFatalAttraction) then
		self:RemoveIcon(args.destName)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 374693 and self:AntiSpam(1, 374693) then
		desire:Start()
	elseif args.spellId == 374698 then
		startPhase(self)
	elseif args.spellId == 382835 then
		endPhase(self)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 374696 then
		punishment:Start()
	elseif args.spellId == 374699 then
		self.vb.attractionIcon = 8
		attraction:Start()
	elseif args.spellId == 374706 then
		self.vb.bondIcon = 5
		bond:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.PhaseM, 1, true) then startPhase(self) end
end

function mod:UNIT_DIED(args)
	local cid = args:GetDestCreatureID()
	if cid == 24504 or cid == 90040 then endPhase(self) end
end
