local _, BC = ...
local mod = BC.New("Maladaar", 7, 18373)
mod:SetModelScale(0.85)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 32421 16856",
	"SPELL_CAST_START 32346",
	"SPELL_SUMMON 32424",
	"SPELL_AURA_APPLIED 16856"
)

local timerScreamCD = mod:NewCDTimer(33, 32421)
local timerSoulCD = mod:NewCDTimer(25, 32346)
local timerMortalCD = mod:NewCDTimer(30, 16856)
local timerMortal = mod:NewTargetTimer(5, 16856, nil, "Tank|Healer")
local specWarnSoul = mod:NewSpecialWarningYou(32346, nil, nil, nil, 1, 2)
local warnSoul = mod:NewTargetAnnounce(32346, 3)

function mod:OnCombatStart(delay)
	self.vb.avatar = nil
	BC.Open(timerScreamCD, 33, delay)
	BC.Open(timerSoulCD, 25, delay)
end

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(32424) then
		self.vb.avatar = args.destGUID
		timerMortalCD:Start(10)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(32346) then
		timerSoulCD:Start()
		if args.destName then warnSoul:Show(args.destName) end
		if args:IsPlayer() then
			specWarnSoul:Show()
			specWarnSoul:Play("targetyou")
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(32421) then
		timerScreamCD:Start()
	elseif args:IsSpellID(16856) and self.vb.avatar and args.sourceGUID == self.vb.avatar then
		timerMortalCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(16856) and self.vb.avatar and args.sourceGUID == self.vb.avatar then
		timerMortal:Start(nil, args.destName)
	end
end
