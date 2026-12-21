local _, BC = ...
local mod = BC.New("Gyrokill", 13, 19218)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 39193 35322",
	"SPELL_AURA_REMOVED 39193 35322"
)

local warnShadowpower = mod:NewTargetNoFilterAnnounce(35322, 3)

local specWarnShadowpower = mod:NewSpecialWarningDispel(35322, "MagicDispeller", nil, nil, 1, 2)

local timerShadowpower = mod:NewBuffActiveTimer(15, 35322, nil, "Tank|MagicDispeller", nil, 5, nil, DBM_COMMON_L.TANK_ICON)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39193, 35322) and not args:IsDestTypePlayer() then
		timerShadowpower:Start(nil, args.destName)
		if self.Options[specWarnShadowpower.option] then
			specWarnShadowpower:Show(args.destName)
			specWarnShadowpower:Play("dispelboss")
		else
			warnShadowpower:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39193, 35322) and not args:IsDestTypePlayer() then
		timerShadowpower:Stop(args.destName)
	end
end
