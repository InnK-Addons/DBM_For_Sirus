local _, BT = ...
local mod = BT.New("Bloodboil", 22948)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 373745 373748",
	"SPELL_AURA_APPLIED 373749",
	"SPELL_AURA_APPLIED_DOSE 373749"
)

local warnWave = mod:NewSpecialWarningCast(373748, nil, nil, nil, 3)
local warnBlood = mod:NewSpecialWarningStack(373749, nil, 2, nil, nil, 1, 2)
local waveCast = mod:NewCastTimer(3, 373748, nil, nil, nil, 3, nil, DBM_COMMON_L.IMPORTANT_ICON)
local strikeCast = mod:NewCastTimer(1.5, 373745, nil, "Tank", nil, 2)
local strike = mod:NewCDTimer(7.5, 373745, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)
local filth = DBM:GetSpellInfo(373742)
mod:AddInfoFrameOption(373742)
mod:AddRangeFrameOption(8, nil, true)
mod:AddBoolOption("RemoveHealthBuffs", true)

function mod:OnCombatStart(delay)
	if self.Options.InfoFrame then
		DBM.InfoFrame:SetHeader(filth)
		DBM.InfoFrame:Show(30, "playerdebuffstacks", filth, 2)
	end
	if self.Options.RangeFrame then DBM.RangeCheck:Show(8) end
	if self.Options.RemoveHealthBuffs then
		self:Schedule(0.1, BT.RemoveBuffs, self, 47440, 48161, 48162, 72590)
	end
	BT.Open(strike, 15.5, delay)
end

function mod:OnCombatEnd()
	if self.Options.InfoFrame then DBM.InfoFrame:Hide() end
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373745 then
		strikeCast:Start()
		strike:Start()
	elseif args.spellId == 373748 then
		warnWave:Show()
		waveCast:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if (args.amount or 1) >= 2 and args:IsPlayer() and self:AntiSpam(2, 373749) then
		warnBlood:Show(args.amount)
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
