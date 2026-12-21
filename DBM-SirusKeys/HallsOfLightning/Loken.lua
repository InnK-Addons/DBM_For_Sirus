local _, Keys = ...
local mod = Keys.New("Loken", 9, 28923)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 52960 59835 52921 199075",
	"SPELL_DAMAGE 199565",
	"SPELL_AURA_APPLIED 199075",
	"SPELL_AURA_REMOVED 199075"
)

local warningNova = mod:NewSpellAnnounce(52960, 3)
local warningArc = mod:NewTargetAnnounce(52921, 2)
local warningRend = mod:NewCountAnnounce(199075, 4, nil, "Tank|Healer")
local warnNovaOut = mod:NewSpecialWarning("WarnNovaOut", nil, nil, nil, 4, 2, nil, 59835, 59835)
local warnNovaBack = mod:NewSpecialWarning("WarnNovaBack", nil, nil, nil, 1, 2, nil, 199565, 199565)
local warnShock = mod:NewSpecialWarning("WarnShock", nil, nil, nil, 1, 2, nil, 199565, 199565)
local defensiveArc = mod:NewSpecialWarningDefensive(52921, nil, nil, nil, 1, 2)
local interruptRend = mod:NewSpecialWarningInterruptCount(199075, "HasInterrupt", nil, nil, 1, 2)
local defensiveRend = mod:NewSpecialWarningDefensive(199075, nil, nil, nil, 1, 2)

local timerNovaCD = mod:NewCDTimer(24, 52960, nil, nil, nil, 2)
local timerNovaCast = mod:NewCastTimer(4, 59835, nil, nil, nil, 2, nil, nil, nil, 1, 3)
local timerArc = mod:NewCDTimer(11.5, 52921)
local timerRend = mod:NewCDCountTimer(7.5, 199075, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
local timerVulnerable = mod:NewTargetTimer(15, 199075, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	self.vb.nextNova = GetTime() + 20 - delay
	Keys.Open(timerNovaCD, 20, delay)
	Keys.Open(timerArc, 5, delay)
	self.vb.nextRend = 1
	Keys.Open(timerRend, 6, delay, 1)
end

function mod:ArcTarget(name)
	if name == UnitName("player") and self.Options.SpecWarn52921defensive then
		defensiveArc:Show()
		defensiveArc:Play("defensive")
	elseif name then
		warningArc:Show(name)
	end
end

function mod:ReturnToLoken()
	if UnitIsDeadOrGhost("player") then return end
	warnNovaBack:Show()
	warnNovaBack:Play("gather")
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28923 then return end
	if args:IsSpellID(52960, 59835) then
		if self.Options.WarnNovaOut then
			warnNovaOut:Show()
			warnNovaOut:Play("runout")
		else
			warningNova:Show()
		end
		self.vb.nextNova = GetTime() + 24
		timerNovaCast:Start()
		timerNovaCD:Start()
		self.vb.nextRend = 1
		timerRend:Restart(10, 1)
		self:UnscheduleMethod("ReturnToLoken")
		self:ScheduleMethod(4.1, "ReturnToLoken")
	elseif args.spellId == 199075 then
		local untilNova = self.vb.nextNova - GetTime()
		local count = untilNova > 0 and untilNova <= 9 and 2 or 1
		self.vb.nextRend = count == 1 and 2 or 1
		timerRend:Restart(count == 1 and 7.5 or untilNova + 10, self.vb.nextRend)
		if self.Options.SpecWarn199075interruptcount and self:CheckInterruptFilter(args.sourceGUID, false, true) then
			interruptRend:Show(args.sourceName, count)
			interruptRend:Play("kick" .. count .. "r")
		else
			warningRend:Show(count)
		end
	elseif args.spellId == 52921 then
		timerArc:Start()
		local remaining = timerRend:GetRemaining(self.vb.nextRend)
		if remaining > 0 and remaining < 1.5 then timerRend:Restart(1.5, self.vb.nextRend) end
		self:BossTargetScanner(args.sourceGUID, "ArcTarget", 0.05, 20, nil, nil, nil, nil, true, true)
	end
end

function mod:SPELL_DAMAGE(sourceGUID, _, _, destGUID, _, _, _, _, _, amount)
	if destGUID ~= UnitGUID("player") or DBM:GetCIDFromGUID(sourceGUID) ~= 28923 then return end
	local untilNova = self.vb.nextNova - GetTime()
	if untilNova <= 3 or untilNova > 16 or UnitIsDeadOrGhost("player") then return end
	if amount >= UnitHealthMax("player") * 0.1 and self:AntiSpam(10, 199565) then
		warnShock:Show()
		warnShock:Play("gather")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() ~= 28923 or not args:IsDestTypePlayer() then return end
	timerVulnerable:Start(args.destName)
	if args:IsPlayer() then
		defensiveRend:Show()
		defensiveRend:Play("defensive")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.destName then timerVulnerable:Stop(args.destName) end
end
