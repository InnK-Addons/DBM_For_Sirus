local addon = ...
local mod = DBM:NewMod("Moroes", addon)
local CL  = DBM_COMMON_L

mod:SetRevision("20261220000000")
mod:SetCreatureID(15687, 19875, 19874, 19872, 17007, 19876, 19873)

mod:RegisterCombat("combat")
mod:RegisterKill("kill", 15687)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305464 305463 305472",
	"SPELL_AURA_APPLIED 305470 305479 305486",
	"SPELL_CAST_SUCCESS 305460"

)

local warnPhase2    = mod:NewPhaseAnnounce(2)
local warnDanceSoon = mod:NewSoonAnnounce(305472, 3)
local warnDeathMark = mod:NewTargetAnnounce(305470, 4)

local specWarnDance = mod:NewSpecialWarningSoak(305472, nil, nil, nil, 1, 2)
local specWarnMark  = mod:NewSpecialWarningRun(305470, nil, nil, nil, 1, 3)

local timerPierceCD    = mod:NewCDTimer(10, 305464, nil, nil, nil, 5, nil, CL.TANK_ICON)
local timerWoundCD     = mod:NewCDTimer(10, 305463, nil, nil, nil, 5, nil, CL.TANK_ICON)
local timerDeathMark   = mod:NewTargetTimer(7, 305470, nil, nil, nil, 5, nil, CL.HEALER_ICON)
local timerDeathMarkCD = mod:NewCDTimer(25, 305470, nil, nil, nil, 3, nil, CL.HEALER_ICON)
local timerPhase2      = mod:NewPhaseTimer(180)
local timerDanceCD     = mod:NewCDTimer(20, 305472, nil, nil, nil, 7)
local timerSpreeCD     = mod:NewCDTimer(85, 305461, nil, nil, 6)

local berserkTimer = mod:NewBerserkTimer(525)

mod:AddSetIconOption("MarkIcon", 305470, true, true, { 8 })

function mod:phase2(delay)
	self:SetStage(2)
	timerDanceCD:Cancel()
	warnDanceSoon:Cancel()
	if delay == 0 then warnPhase2:Show() end
	if delay < 25 then timerDeathMarkCD:Start(25 - delay) end
	if delay < 79 then timerSpreeCD:Start(79 - delay) end
end

local warnFatigue = mod:NewYouAnnounce(305479, 2)
local warnPudding = mod:NewYouAnnounce(305486, 3)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 15687, "Moroes")
	if not self:IsHeroic() then return end
	if delay < 525 then berserkTimer:Start(-delay) end
	if delay >= 180 then
		self:phase2(delay - 180)
		return
	end
	self:SetStage(1)
	if delay < 20 then timerDanceCD:Start(20 - delay) end
	if delay < 17 then warnDanceSoon:Schedule(17 - delay) end
	timerPhase2:Start(180 - delay)
	self:ScheduleMethod(180 - delay, "phase2", 0)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 15687, "Moroes", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305464) and self:GetStage() == 2 then
		timerPierceCD:Start()
	elseif args:IsSpellID(305463) and self:GetStage() == 2 then
		timerWoundCD:Start()
	elseif args:IsSpellID(305472) then
		warnDanceSoon:Schedule(17)
		timerDanceCD:Start()
		specWarnDance:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(305460) then
		timerSpreeCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305479 and args:IsPlayer() then
		warnFatigue:Show()
	elseif args.spellId == 305486 and args:IsPlayer() then
		warnPudding:Show()
	elseif args:IsSpellID(305470) then
		if args:IsPlayer() then
			specWarnMark:Show()
		end
		warnDeathMark:Show(args.destName)
		timerDeathMark:Start(args.destName)
		timerDeathMarkCD:Start()
		if self.Options.MarkIcon then
			self:SetIcon(args.destName, 8, 7)
		end
	end
end
