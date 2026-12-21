local _, Keys = ...
local mod = Keys.New("Bjarngrin", 9, 28586)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 52027 52028",
	"SPELL_CAST_SUCCESS 52027 52029",
	"SPELL_AURA_APPLIED 16856 36096 52027 53790 53791 53792",
	"SPELL_AURA_REMOVED 16856 36096 52027"
)

local warningWhirlwind = mod:NewSpellAnnounce(52027, 3)
local warningReflect = mod:NewSpellAnnounce(36096, 3)
local specWarnWhirlwind = mod:NewSpecialWarningRun(52027, "Melee", nil, nil, 4, 2)
local specWarnReflect = mod:NewSpecialWarningReflect(36096, "CasterDps", nil, nil, 1, 2)

local timerStance = mod:NewTimer(30, "TimerStance", 53791, nil, nil, 6)
local timerWhirlwind = mod:NewBuffActiveTimer(8, 52027, nil, nil, nil, 2)
local timerWhirlwindCD = mod:NewCDTimer(18.3, 52027, nil, nil, nil, 2)
local timerReflect = mod:NewCDTimer(9, 36096)
local timerReflectActive = mod:NewBuffActiveTimer(6, 36096, nil, nil, nil, 5)
local timerMortal = mod:NewTargetTimer(5, 16856, nil, "Tank|Healer", nil, 5)
local timerKnockback = mod:NewCDTimer(10, 52029, nil, "Melee", nil, 2)

function mod:OnCombatStart(delay)
	self.vb.stanceEnd = GetTime() + 30 - delay
	Keys.Open(timerStance, 30, delay)
end

local function whirlwind()
	if not mod:AntiSpam(3, 52027) then return end
	if mod.Options.SpecWarn52027run then
		specWarnWhirlwind:Show()
		specWarnWhirlwind:Play("runout")
	else
		warningWhirlwind:Show()
	end
	timerWhirlwind:Start()
	timerWhirlwindCD:Stop()
	if mod.vb.stanceEnd - GetTime() > 18.3 then timerWhirlwindCD:Start() end
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() == 28586 then whirlwind() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() ~= 28586 then return end
	if args.spellId == 52027 then
		whirlwind()
	elseif self.vb.stanceEnd - GetTime() > 10 then
		timerKnockback:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spell = args.spellId
	if spell == 16856 then
		if args:GetSrcCreatureID() == 28586 and args:IsDestTypePlayer() then
			timerMortal:Start(args.destName)
		end
		return
	end
	if args:GetDestCreatureID() ~= 28586 then return end
	if spell == 36096 then
		if self.Options.SpecWarn36096reflect then
			specWarnReflect:Show(args.destName)
			specWarnReflect:Play("stopattack")
		else
			warningReflect:Show()
		end
		timerReflectActive:Start()
		if self.vb.stanceEnd - GetTime() > 9.5 then timerReflect:Start(9.5) end
	else
		if spell == 52027 then
			whirlwind()
			return
		end
		self.vb.stanceEnd = GetTime() + 30
		timerStance:Start()
		timerWhirlwindCD:Stop()
		timerKnockback:Stop()
		timerReflect:Stop()
		if spell == 53791 then
			timerWhirlwindCD:Start(2)
		elseif spell == 53790 then
			timerKnockback:Start(5)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 16856 then
		if args:GetSrcCreatureID() == 28586 and args.destName then timerMortal:Stop(args.destName) end
		return
	end
	if args:GetDestCreatureID() ~= 28586 then return end
	if args.spellId == 52027 then
		timerWhirlwind:Stop()
	else
		timerReflectActive:Stop()
	end
end
