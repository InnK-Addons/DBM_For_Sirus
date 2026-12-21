local _, BC = ...
local mod = BC.New("The Black Stalker", 5, 17882)
mod:SetModelOffset(-0.4, 1.5, -0.3)
mod:SetUsedIcons(8, 7)
mod:AddSetIconOption("SetIconOnCharge", 31715, true, 0, {8, 7})
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 31717",
	"SPELL_CAST_SUCCESS 31715 38755",
	"SPELL_SUMMON 38755",
	"SPELL_AURA_APPLIED 31704 31715",
	"SPELL_AURA_REMOVED 31715"
)

local levitate = mod:NewTargetNoFilterAnnounce(31704, 2, nil, "RemoveMagic|Healer")
local charge = mod:NewTargetAnnounce(31715, 3)
local move = mod:NewSpecialWarningMoveAway(31715, nil, nil, nil, 1, 2)
local summon = mod:NewCDTimer(58.8, 38755, nil, nil, nil, 1)
local lightning = mod:NewCDTimer(14, 31717, nil, nil, nil, 3)
local static = mod:NewCDTimer(10, 31715, nil, nil, nil, 3)
local charged = mod:NewTargetTimer(12, 31715, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17882, "The Black Stalker")
	self.vb.icon = 8
	BC.Open(summon, 58.8, delay)
	BC.Open(lightning, 14, delay)
	BC.Open(static, 10, delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 17882, "The Black Stalker", wipe)
end

function mod:SPELL_CAST_START()
	lightning:Start()
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 38755 then
		if self:AntiSpam(2, 1) then summon:Start() end
	elseif self:AntiSpam(1, 2) then
		static:Start()
	end
end
mod.SPELL_SUMMON = mod.SPELL_CAST_SUCCESS

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31704 then
		levitate:Show(args.destName)
		return
	end
	if self:AntiSpam(1, 2) then static:Start() end
	charged:Start(nil, args.destName)
	if self.Options.SetIconOnCharge then
		local icon = self.vb.icon or 8
		self:SetIcon(args.destName, icon, 12)
		self.vb.icon = icon == 8 and 7 or 8
	end
	if args:IsPlayer() then
		move:Show()
		move:Play("runout")
	else
		charge:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	charged:Stop(args.destName)
	if self.Options.SetIconOnCharge then self:RemoveIcon(args.destName) end
end
