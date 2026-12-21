local _, BC = ...
local mod = BC.New("543", 9, 18473)
mod:SetModelScale(0.85)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 38197 40425 43309 38245",
	"SPELL_CAST_SUCCESS 35059 40424 38194",
	"SPELL_AURA_APPLIED 38245 43309 35032",
	"SPELL_AURA_REMOVED 38245 43309"
)

local sheep = mod:NewTargetAnnounce(38245, 3)
local slow = mod:NewSpecialWarningYou(35032, nil, nil, nil, 1, 2)
local hide = mod:NewSpecialWarningSpell(38197, nil, nil, nil, 3, 2)
local explosion = mod:NewCastTimer(5, 38197, nil, nil, nil, 2)
local volley = mod:NewCDTimer(11, 40424, nil, nil, nil, 2)
local polymorph = mod:NewCDTimer(20, 43309, nil, nil, nil, 3)
local duration = mod:NewTargetTimer(6, 43309, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(volley, 4, delay)
	BC.Open(polymorph, 7, delay)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(38197, 40425) then
		hide:Show()
		hide:Play("findshelter")
		explosion:Start()
	else
		polymorph:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 38194 then
		explosion:Start(6)
	else
		volley:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId ~= 35032 then
		sheep:Show(args.destName)
		duration:Start(nil, args.destName)
	elseif args:IsPlayer() then
		slow:Show()
		slow:Play("targetyou")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	duration:Stop(args.destName)
end
