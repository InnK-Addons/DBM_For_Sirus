local addon = ...
local mod = DBM:NewMod("Heigan", addon, 3)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15936)

mod:RegisterCombat("combat_yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 373551",
	"SPELL_AURA_APPLIED 373551",
	"SPELL_CAST_START 373551 373558"
)

local warnTeleportSoon			= mod:NewAnnounce("WarningTeleportSoon", 2, 46573)
local warnTeleportNow			= mod:NewAnnounce("WarningTeleportNow", 3, 46573)
local warnPlagueCloudEnd		= mod:NewEndAnnounce(30122, 1)

local timerTeleport				= mod:NewTimer(90, "TimerTeleport", 46573, nil, nil, 6)
local timerPlagueCloud			= mod:NewBuffActiveTimer(45, 30122, nil, nil, nil, 6)

local timerMark = mod:NewCDTimer(30, 373551)
local timerExplosion = mod:NewTargetTimer(10, 373552)
local timerFlash = mod:NewCDTimer(17, 373558)
local warnMark = mod:NewTargetAnnounce(373551, 3)
local specWarnMark = mod:NewSpecialWarningMoveAway(373551, nil, nil, nil, 1, 2)
local specWarnFlash = mod:NewSpecialWarningInterrupt(373558, "HasInterrupt", nil, nil, 1, 2)
local yellMark = mod:NewYell(373551)

function mod:DancePhase()
	timerMark:Stop()
	timerFlash:Stop()
	timerPlagueCloud:Start()
	warnTeleportSoon:Schedule(35, 10)
	warnPlagueCloudEnd:Schedule(45)
	self:ScheduleMethod(45, "BackInRoom", 88)
	self:SetStage(2)
end

function mod:BackInRoom(time, delay)
	if self:IsHeroic() then
		timerMark:Start(30 - (delay or 0))
		timerFlash:Start(17 - (delay or 0))
	end
	timerTeleport:Show(time)
	warnTeleportSoon:Schedule(time - 15, 15)
	warnTeleportNow:Schedule(time)
	self:ScheduleMethod(time, "DancePhase")
	self:SetStage(1)
end

function mod:OnCombatStart(delay)
	self:SetStage(1)
	self:BackInRoom(90 - delay, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373551 then
		timerMark:Start()
	elseif args.spellId == 373558 then
		timerFlash:Start()
		specWarnFlash:Show(args.sourceName)
		specWarnFlash:Play("kickcast")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373551 then
		warnMark:CombinedShow(0.3, args.destName)
		timerExplosion:Start(args.destName)
		if args:IsPlayer() then
			specWarnMark:Show()
			specWarnMark:Play("runout")
			yellMark:Yell()
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 373551 then timerExplosion:Stop(args.destName) end
end
