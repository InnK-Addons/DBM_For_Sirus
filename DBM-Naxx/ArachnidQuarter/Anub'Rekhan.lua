local addon = ...
local mod = DBM:NewMod("Anub'Rekhan", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15956)

mod:RegisterCombat("combat_yell", L.Pull1, L.Pull2)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 372027 372028 372029 372030",
	"SPELL_CAST_START 28785 54021 372023 373617 28783",
	"SPELL_AURA_REMOVED 28785 54021 372027 372028 372029 372030"
)

local warningLocustSoon		= mod:NewSoonAnnounce(28785, 2)
local warningLocustFaded	= mod:NewFadesAnnounce(28785, 1)

local specialWarningLocust	= mod:NewSpecialWarningSpell(28785, nil, nil, nil, 2, 2)

local timerLocustIn			= mod:NewCDTimer(90, 28785, nil, nil, nil, 6)
local timerLocustFade		= mod:NewBuffActiveTimer(23, 28785, nil, nil, nil, 6)

mod:AddBoolOption("ArachnophobiaTimer", true, "timer", nil, nil, nil, "at1859")

local warnDig = mod:NewSpellAnnounce(372023, 2)
local warnSwarm = mod:NewTargetAnnounce(372027, 3)
local specWarnSwarm = mod:NewSpecialWarningMoveAway(372027, nil, nil, nil, 1, 2)
local yellSwarm = mod:NewYell(372027)
local timerDigCD = mod:NewCDTimer(20, 372023)
local timerSwarmCD = mod:NewCDTimer(21, 372027)
local timerSwarm = mod:NewTargetTimer(18, 372027)
local timerImpaleCD = mod:NewCDTimer(17, 28783)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerLocustIn:Start(68 - delay)
		warningLocustSoon:Schedule(58 - delay)
		timerDigCD:Start(20 - delay)
		timerSwarmCD:Start(21 - delay)
		timerImpaleCD:Start(15 - delay)
		return
	end
	if self:IsDifficulty("normal25", "heroic25") then
		timerLocustIn:Start(100)
		warningLocustSoon:Schedule(90)
	else
		timerLocustIn:Start(91)
		warningLocustSoon:Schedule(76)
	end
end

function mod:OnCombatEnd(wipe)
	if not wipe and self.Options.ArachnophobiaTimer then
		DBT:CreateBar(1200, L.ArachnophobiaTimer)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(372023, 373617) then
		warnDig:Show()
		timerDigCD:Start()
	elseif args.spellId == 28783 and self:IsHeroic() then
		timerImpaleCD:Start()
	end
	if args:IsSpellID(28785, 54021) then
		specialWarningLocust:Show()
		specialWarningLocust:Play("aesoon")
		timerLocustIn:Stop()
		if self:IsDifficulty("normal25", "heroic25") then
			timerLocustFade:Start(23)
		else
			timerLocustFade:Start(19)
		end

	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(372027, 372028, 372029, 372030) then
		timerSwarm:Stop(args.destName)
		return
	end
	if args:IsSpellID(28785, 54021)
	and args.auraType == "BUFF" then
		warningLocustFaded:Show()
		timerLocustIn:Start()
		warningLocustSoon:Schedule(62)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(372027, 372028, 372029, 372030) then
		warnSwarm:CombinedShow(0.3, args.destName)
		timerSwarm:Start(args.destName)
		if self:AntiSpam(2, "swarm") then timerSwarmCD:Start() end
		if args:IsPlayer() then
			specWarnSwarm:Show()
			specWarnSwarm:Play("runout")
			yellSwarm:Yell()
		end
	end
end
