local _, Keys = ...
local mod = Keys.New("570", 6, 17941)
mod:SetModelOffset(-0.4, 0, -0.3)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199056 199481",
	"SPELL_CAST_SUCCESS 199057",
	"SPELL_SUMMON 199710 199711 199713 199481"
)

local chainCD = mod:NewCDTimer("v6-12.5", 199056, nil, "HasInterrupt", nil, 4)
local stormCD = mod:NewCDTimer(10, 199057, nil, "Tank|Healer", nil, 5)
local earthCD = mod:NewCDTimer(60, 199710, nil, nil, nil, 1)
local fireCD = mod:NewCDTimer(60, 199481, nil, nil, nil, 1)
local healCD = mod:NewCDTimer(60, 199713, nil, nil, nil, 1)
local nova = mod:NewTimer("v3.2-4.1", "TimerFireNova", 199861, nil, nil, 2)
local interrupt = mod:NewSpecialWarningInterrupt(199056, "HasInterrupt", nil, nil, 1, 2)
local earth = mod:NewSpellAnnounce(199710, 2)
local stone = mod:NewSpellAnnounce(199711, 2)
local heal = mod:NewSpecialWarningSwitch(199713, "-Healer", nil, nil, 1, 2)
local fire = mod:NewSpecialWarningRun(199481, nil, nil, nil, 4, 2)

function mod:OnCombatStart(delay)
	Keys.Open(chainCD, 5, delay)
	Keys.Open(stormCD, 10.5, delay)
	Keys.Open(earthCD, 6.5, delay)
	Keys.Open(fireCD, 21.5, delay)
	Keys.Open(healCD, 51.5, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17941 then return end
	if args.spellId == 199056 then
		chainCD:Start()
		Keys.Interrupt(self, args, interrupt)
	elseif args.spellId == 199481 then
		fireCD:Start()
		fire:Show()
		fire:Play("runout")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() == 17941 then stormCD:Start() end
end

function mod:SPELL_SUMMON(args)
	if args:GetSrcCreatureID() ~= 17941 then return end
	local id = args.spellId
	if id == 199710 then
		earthCD:Start()
		earth:Show()
	elseif id == 199481 then
		nova:Start()
	elseif id == 199711 then
		stone:Show()
	elseif id == 199713 then
		healCD:Start()
		heal:Show()
		heal:Play("killmob")
	end
end
