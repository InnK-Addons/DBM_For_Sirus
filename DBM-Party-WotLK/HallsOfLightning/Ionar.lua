local _, P = ...
local mod = P.New("Ionar", 6, 28546)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8, 7)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 52658 59795",
	"SPELL_AURA_REFRESH 52658 59795",
	"SPELL_AURA_REMOVED 52658 59795",
	"SPELL_CAST_START 52770 59800",
	"UNIT_HEALTH boss1 target focus"
)

local warningDisperseSoon = mod:NewSoonAnnounce(52770, 2)
local warningDisperse = mod:NewSpellAnnounce(52770, 3)
local warningOverload = mod:NewTargetAnnounce(52658, 2)
local specWarnOverload = mod:NewSpecialWarningMoveAway(52658, nil, nil, nil, 1, 2)
local timerOverload = mod:NewTargetTimer(10, 52658, nil, nil, nil, 3)

mod:AddRangeFrameOption(10, 52658)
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
	if not self:IsDifficulty("normal5") then P.Open(timerBall, 10.5, delay) end
end

function mod:OnCombatEnd()
	table.wipe(overloadIcons)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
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
	local name = args.destName
	if not name or not args:IsDestTypePlayer() then return end
	if args:IsPlayer() then
		specWarnOverload:Show()
		specWarnOverload:Play("runout")
		if self.Options.RangeFrame then DBM.RangeCheck:Show(10) end
	else
		warningOverload:Show(name)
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

function mod:SPELL_AURA_REMOVED(args)
	local name = args.destName
	if not name then return end
	timerOverload:Stop(name)
	self:UnscheduleMethod("ClearOverloadIcon", name)
	self:ClearOverloadIcon(name)
	if args:IsPlayer() and self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28546 then return end
	if args.spellId == 52770 then
		warningDisperse:Show()
		if not self:IsDifficulty("normal5") then timerBall:Start(33) end
	elseif args.spellId == 59800 then
		timerBall:Start()
		self:BossTargetScanner(args.sourceGUID, "BallTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warnedDisperse and P.Below(uId, 28546, 0.54) then
		self.vb.warnedDisperse = true
		warningDisperseSoon:Show()
	end
end
