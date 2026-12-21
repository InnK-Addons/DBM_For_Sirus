local _, Keys = ...
local mod = Keys.New("Ionar", 9, 28546)
mod:SetUsedIcons(8, 7)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 52658 59795 52671",
	"SPELL_AURA_REFRESH 52658 59795",
	"SPELL_AURA_APPLIED_DOSE 52671 199057",
	"SPELL_AURA_REMOVED 52658 59795",
	"SPELL_CAST_START 52770 59800 199073 199074",
	"SPELL_CAST_SUCCESS 199057",
	"UNIT_HEALTH boss1 target focus"
)

local warningDisperseSoon = mod:NewSoonAnnounce(52770, 2)
local warningDisperse = mod:NewSpellAnnounce(52770, 3)
local warningOverload = mod:NewTargetAnnounce(52658, 2)
local warningStrike = mod:NewStackAnnounce(199057, 2, nil, "Tank|Healer")
local specWarnOverload = mod:NewSpecialWarningMoveAway(52658, nil, nil, nil, 1, 2)
local specWarnNearby = mod:NewSpecialWarningClose(59795, nil, nil, nil, 1, 2)
local specWarnSpark = mod:NewSpecialWarningMove(52671, nil, nil, nil, 1, 2)
local timerOverload = mod:NewTargetTimer(10, 52658, nil, nil, nil, 3)
local timerDisperse = mod:NewBuffActiveTimer("v26-32", 52770, nil, nil, nil, 6)
local timerKeyBall = mod:NewCDTimer("v5-5.7", 199073)
local timerChain = mod:NewCDTimer("v7.5-8.2", 199074, nil, "Healer", nil, 2)

mod:AddRangeFrameOption(8, 52658)
mod:AddSetIconOption("SetIconOnOverloadTarget", 59795, true, 0, {8, 7})

local warningBall = mod:NewTargetAnnounce(59800, 4)
local warningBallYou = mod:NewSpecialWarningYou(59800, nil, nil, nil, 1, 2)
local yellBall = mod:NewYell(59800)
local timerBall = mod:NewCDTimer(10.5, 59800)
local overloadIcons = {}

function mod:BallTarget(name)
	if name == UnitName("player") then
		warningBallYou:Show()
		warningBallYou:Play("targetyou")
		yellBall:Yell()
	elseif name then
		warningBall:Show(name)
	end
end

function mod:OnCombatStart(delay)
	table.wipe(overloadIcons)
	self.vb.warnedDisperse = false
	self.vb.nextDisperse = 75
	self.vb.dispersed = false
	Keys.Open(timerKeyBall, 5, delay)
	Keys.Open(timerChain, 6.5, delay)
end

function mod:OnCombatEnd()
	table.wipe(overloadIcons)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:CheckOverload(name)
	if self:CheckNearby(8, name) then
		specWarnNearby:Show(name)
		specWarnNearby:Play("watchstep")
	end
end

function mod:ClearOverloadIcon(name)
	for icon = 8, 7, -1 do
		if overloadIcons[icon] == name then
			overloadIcons[icon] = nil
			if self:GetIcon(name) == icon then self:RemoveIcon(name) end
			return
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 52671 then
		if args:IsPlayer() and args:GetSrcCreatureID() == 28926 and self:AntiSpam(4, 52671) then
			specWarnSpark:Show()
			specWarnSpark:Play("watchfeet")
		end
		return
	end
	local name = args.destName
	if not name or not args:IsDestTypePlayer() then return end
	if args:IsPlayer() then
		specWarnOverload:Show()
		specWarnOverload:Play("runout")
		if self.Options.RangeFrame then DBM.RangeCheck:Show(8) end
	else
		warningOverload:Show(name)
		self:UnscheduleMethod("CheckOverload", name)
		self:ScheduleMethod(8, "CheckOverload", name)
	end
	timerOverload:Start(name)
	if self.Options.SetIconOnOverloadTarget then
		local icon
		for i = 8, 7, -1 do
			if overloadIcons[i] == name then
				icon = i
				break
			elseif not overloadIcons[i] and not icon then
				icon = i
			end
		end
		if icon then
			overloadIcons[icon] = name
			self:SetIcon(name, icon)
			self:UnscheduleMethod("ClearOverloadIcon", name)
			self:ScheduleMethod(10, "ClearOverloadIcon", name)
		end
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args.spellId == 52671 then
		self:SPELL_AURA_APPLIED(args)
	elseif args:IsDestTypePlayer() and args:GetSrcCreatureID() == 28546 and args.amount and args.amount % 4 == 0 then
		warningStrike:Show(args.destName, args.amount)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local name = args.destName
	if not name then return end
	timerOverload:Stop(name)
	self:UnscheduleMethod("CheckOverload", name)
	self:UnscheduleMethod("ClearOverloadIcon", name)
	self:ClearOverloadIcon(name)
	if args:IsPlayer() and self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28546 then return end
	if args.spellId == 52770 then
		warningDisperse:Show()
		self.vb.nextDisperse = self.vb.nextDisperse - 25
		self.vb.warnedDisperse = false
		self.vb.dispersed = true
		timerKeyBall:Stop()
		timerChain:Stop()
		timerDisperse:Start()
	elseif args.spellId == 59800 then
		timerBall:Start()
		self:BossTargetScanner(args.sourceGUID, "BallTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	elseif args.spellId == 199073 then
		timerKeyBall:Start()
	elseif args.spellId == 199074 then
		timerChain:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if self.vb.dispersed and args:GetSrcCreatureID() == 28546 then
		self.vb.dispersed = false
		timerDisperse:Stop()
		timerKeyBall:Start(2)
		timerChain:Start(3.5)
	end
end

function mod:UNIT_HEALTH(uId)
	if self.vb.warnedDisperse or self.vb.nextDisperse <= 0 then return end
	local threshold = (self.vb.nextDisperse + 3) / 100
	if Keys.Below(uId, 28546, threshold) then
		self.vb.warnedDisperse = true
		warningDisperseSoon:Show()
	end
end
