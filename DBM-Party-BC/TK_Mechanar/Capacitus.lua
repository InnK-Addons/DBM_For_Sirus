local _, BC = ...
local mod = BC.New("563", 13, 19219)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 35158 35159",
	"SPELL_CAST_START 39096"
)

local warnPolarity = mod:NewCastAnnounce(39096, 4)
local warnMagicShield = mod:NewSpellAnnounce(35158, 3)
local warnDamageShield = mod:NewSpellAnnounce(35159, 3)

local timerMagicShield = mod:NewBuffActiveTimer(10, 35158, nil, nil, nil, 5)
local timerDamageShield = mod:NewBuffActiveTimer(10, 35159, nil, nil, nil, 5)

local enrageTimer = mod:NewBerserkTimer(180)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		BC.Open(enrageTimer, 180, delay)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 39096 then
		warnPolarity:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 35158 then
		warnMagicShield:Show(args.destName)
		timerMagicShield:Start()
	elseif args.spellId == 35159 then
		warnDamageShield:Show(args.destName)
		timerDamageShield:Start()
	end
end
