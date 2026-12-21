local _, BC = ...
local mod = BC.New("544", 10, 18731)
mod:SetModelScale(0.7)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 33547"
)

local warnFear = mod:NewSpellAnnounce(33547, 3)

local timerFear = mod:NewNextTimer(25, 33547, nil, nil, nil, 2)

local enrageTimer = mod:NewBerserkTimer(180)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		BC.Open(enrageTimer, 180, delay)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 33547 then
		warnFear:Show()
		timerFear:Start()
	end
end
