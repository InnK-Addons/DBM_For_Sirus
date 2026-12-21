local _, BC = ...
local mod = BC.New("Omor", 1, 17308)
mod:SetModelOffset(-2, 0.8, -1)
mod:SetUsedIcons(8, 7, 6)
mod:AddSetIconOption("SetIconOnBaneTarget", 37566, true, 0, {8, 7, 6})
mod:AddRangeFrameOption(15, 37566)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 30637",
	"SPELL_AURA_APPLIED 37566 30695 31901",
	"SPELL_AURA_REMOVED 37566 30695 31901"
)

local bane = mod:NewTargetNoFilterAnnounce(37566, 3)
local move = mod:NewSpecialWarningMoveAway(37566, nil, nil, nil, 1, 2)
local yell = mod:NewYell(37566)
local orbital = mod:NewCDTimer(30.2, 30637, nil, nil, nil, 2)
local debuff = mod:NewTargetTimer(15, 37566, nil, nil, nil, 3)
local shield = mod:NewBuffActiveTimer(10, 31901, nil, nil, nil, 5)

function mod:OnCombatStart(delay)
	self.vb.icon = 8
	BC.Open(orbital, 24.5, delay)
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START()
	orbital:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31901 then
		shield:Start()
		return
	end
	debuff:Start(nil, args.destName)
	if self.Options.SetIconOnBaneTarget then
		local icon = self.vb.icon or 8
		self:SetIcon(args.destName, icon, 15)
		self.vb.icon = icon == 6 and 8 or icon - 1
	end
	if args:IsPlayer() then
		move:Show()
		move:Play("runout")
		yell:Yell()
		if self.Options.RangeFrame then DBM.RangeCheck:Show(15) end
	else
		bane:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 31901 then
		shield:Stop()
		return
	end
	debuff:Stop(args.destName)
	if self.Options.SetIconOnBaneTarget then self:RemoveIcon(args.destName) end
	if args:IsPlayer() and self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end
