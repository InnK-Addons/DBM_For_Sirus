local _, P = ...
local mod = P.New("Keristrasza", 8, 26723)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 50997 8599 48179",
	"SPELL_CAST_START 48096",
	"SPELL_AURA_APPLIED 50997",
	"SPELL_AURA_REMOVED 50997"
)

local warningChains = mod:NewTargetAnnounce(50997, 4)
local warningNova = mod:NewSpellAnnounce(48179, 3)
local warningEnrage = mod:NewSpellAnnounce(8599, 3, nil, "Tank|Healer", 2)

local timerChains = mod:NewTargetTimer(10, 50997, nil, "Healer", 2, 5, nil, DBM_COMMON_L.MAGIC_ICON)
local timerChainsCD = mod:NewCDTimer(25, 50997, nil, nil, nil, 3)
local timerNova = mod:NewBuffActiveTimer(10, 48179)
local timerNovaCD = mod:NewCDTimer(25, 48179, nil, nil, nil, 2)

local warnBreath = mod:NewSpellAnnounce(48096, 3, nil, "Tank|Healer")
local warnChainsYou = mod:NewSpecialWarningYou(50997, nil, nil, nil, 1, 2)

function mod:SPELL_CAST_START()
	warnBreath:Show()
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsPlayer() then
		warnChainsYou:Show()
		warnChainsYou:Play("targetyou")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 50997 then
		warningChains:Show(args.destName)
		timerChains:Start(args.destName)
		timerChainsCD:Start()
	elseif args.spellId == 8599 and args:GetSrcCreatureID() == 26723 then
		warningEnrage:Show()
	elseif args.spellId == 48179 then
		warningNova:Show()
		timerNova:Start()
		timerNovaCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 50997 then
		timerChains:Stop(args.destName)
	end
end
