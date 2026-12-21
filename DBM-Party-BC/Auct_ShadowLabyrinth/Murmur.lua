local _, BC = ...
local mod = BC.New("547", 10, 18708)
mod:SetModelScale(0.05)
mod:SetModelOffset(10, -2, 0)
mod:SetUsedIcons(8)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 33711 38794",
	"SPELL_AURA_REMOVED 33711 38794",
	"SPELL_CAST_START 33923 38796"
)

local warnTouch = mod:NewTargetAnnounce(33711, 3)

local specWarnBoom = mod:NewSpecialWarningRun(33923, nil, nil, nil, 4, 2)
local specWarnTouch = mod:NewSpecialWarningMoveAway(33711, nil, nil, nil, 1, 2)

local timerBoomCast = mod:NewCastTimer(5, 33923, nil, nil, nil, 2)
local timerTouch = mod:NewTargetTimer(14, 33711, nil, nil, nil, 3)

mod:AddSetIconOption("SetIconOnTouchTarget", 33711, true, 0, {8})

function mod:SPELL_CAST_START(args)
	if args.spellId == 33923 or args.spellId == 38796 then
		specWarnBoom:Show()
		specWarnBoom:Play("justrun")
		timerBoomCast:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(33711, 38794) then
		timerTouch:Start(nil, args.destName)
		if self.Options.SetIconOnTouchTarget then
			self:SetIcon(args.destName, 8, 14)
		end
		if args:IsPlayer() then
			specWarnTouch:Show()
			specWarnTouch:Play("runout")
		else
			warnTouch:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(33711, 38794) then
		timerTouch:Stop(args.destName)
		if self.Options.SetIconOnTouchTarget then
			self:RemoveIcon(args.destName)
		end
	end
end
