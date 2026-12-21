local addon = ...
local mod = DBM:NewMod("Gothik", addon, 4)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16060)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"SPELL_AURA_APPLIED 372086",
	"SPELL_CAST_START 372084 373299 372088 372089",
	"SPELL_SUMMON 372091",
	"UNIT_DIED"
)

local warnWaveNow		= mod:NewAnnounce("WarningWaveSpawned", 3, nil, false)
local warnWaveSoon		= mod:NewAnnounce("WarningWaveSoon", 2)
local warnRiderDown		= mod:NewAnnounce("WarningRiderDown", 4)
local warnKnightDown	= mod:NewAnnounce("WarningKnightDown", 2)
local warnPhase2		= mod:NewPhaseAnnounce(2, 3)

local timerPhase2		= mod:NewTimer(277, "TimerPhase2", 27082, nil, nil, 6)
local timerWave			= mod:NewTimer(20, "TimerWave", 5502, nil, nil, 1)
local timerGate			= mod:NewTimer(155, "TimerGate", 9484)

mod.vb.wave = 0
local wavesNormal = {
	{2, L.Trainee, timer = 20},
	{2, L.Trainee, timer = 20},
	{2, L.Trainee, timer = 10},
	{1, L.Knight, timer = 10},
	{2, L.Trainee, timer = 15},
	{1, L.Knight, timer = 5},
	{2, L.Trainee, timer = 20},
	{1, L.Knight, 2, L.Trainee, timer = 10},
	{1, L.Rider, timer = 10},
	{2, L.Trainee, timer = 5},
	{1, L.Knight, timer = 15},
	{2, L.Trainee, 1, L.Rider, timer = 10},
	{2, L.Knight, timer = 10},
	{2, L.Trainee, timer = 10},
	{1, L.Rider, timer = 5},
	{1, L.Knight, timer = 5},
	{2, L.Trainee, timer = 20},
	{1, L.Rider, 1, L.Knight, 2, L.Trainee, timer = 15},
	{2, L.Trainee},
}

local wavesHeroic = {
	{3, L.Trainee, timer = 20},
	{3, L.Trainee, timer = 20},
	{3, L.Trainee, timer = 10},
	{2, L.Knight, timer = 10},
	{3, L.Trainee, timer = 15},
	{2, L.Knight, timer = 5},
	{3, L.Trainee, timer = 20},
	{3, L.Trainee, 2, L.Knight, timer = 10},
	{3, L.Trainee, timer = 10},
	{1, L.Rider, timer = 5},
	{3, L.Trainee, timer = 15},
	{1, L.Rider, timer = 10},
	{2, L.Knight, timer = 10},
	{1, L.Rider, timer = 10},
	{1, L.Rider, 3, L.Trainee, timer = 5},
	{1, L.Knight, 3, L.Trainee, timer = 5},
	{1, L.Rider, 3, L.Trainee, timer = 20},
	{1, L.Rider, 2, L.Knight, 3, L.Trainee},
}

local waves = wavesNormal

local timerObelisk = mod:NewCDTimer(25, 372091)
local timerVolley = mod:NewCDTimer(30, 373299)
local timerStorm = mod:NewCDTimer(42, 372084)
local timerShield = mod:NewCDTimer(16, 372088)
local timerSpikes = mod:NewCDTimer(28, 372089)
local warnObelisk = mod:NewSpellAnnounce(372091, 3)
local warnVolley = mod:NewSpellAnnounce(373299, 2)
local warnStorm = mod:NewSpellAnnounce(372084, 2)
local warnShield = mod:NewSpellAnnounce(372088, 2)
local specWarnSpikes = mod:NewSpecialWarningDodge(372089, nil, nil, nil, 1, 2)
local specWarnStorm = mod:NewSpecialWarningMove(372086, nil, nil, nil, 1, 2)

local function getWaveString(wave)
	local waveInfo = waves[wave]
	if #waveInfo == 2 then
		return L.WarningWave1:format(unpack(waveInfo))
	elseif #waveInfo == 4 then
		return L.WarningWave2:format(unpack(waveInfo))
	elseif #waveInfo == 6 then
		return L.WarningWave3:format(unpack(waveInfo))
	end
end

local function NextWave(self)
	self.vb.wave = self.vb.wave + 1
	warnWaveNow:Show(self.vb.wave, getWaveString(self.vb.wave))
	local timer = waves[self.vb.wave].timer
	if timer then
		timerWave:Start(timer, self.vb.wave + 1)
		warnWaveSoon:Schedule(timer - 3, self.vb.wave + 1, getWaveString(self.vb.wave + 1))
		self:Schedule(timer, NextWave, self)
	end
end

local function StartPhase2(self)
	if self.vb.phase ~= 1 then return end
	self:SetStage(2)
	self:Unschedule(NextWave)
	timerPhase2:Stop()
	timerGate:Stop()
	timerWave:Stop()
	warnWaveSoon:Cancel()
	warnPhase2:Show()
	if self:IsHeroic() then
		timerVolley:Start(20)
		timerObelisk:Start(42)
		timerShield:Start(12)
		timerSpikes:Start(17)
		timerStorm:Start(60)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.Ground, 1, true) then StartPhase2(self) end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerStorm:Start(42 - delay)
		timerObelisk:Start(25 - delay)
	end
	self:SetStage(1)
	if self:IsDifficulty("normal25", "heroic25") then
		waves = wavesHeroic
	else
		waves = wavesNormal
	end
	self.vb.wave = 0
	timerGate:Start()
	timerPhase2:Start(277 - delay)
	timerWave:Start(25, self.vb.wave + 1)
	warnWaveSoon:Schedule(22, self.vb.wave + 1, getWaveString(self.vb.wave + 1))
	self:Schedule(25, NextWave, self)
	self:Schedule(277 - delay, StartPhase2, self)
end

function mod:OnTimerRecovery()
	if self:IsDifficulty("normal25", "heroic25") then
		waves = wavesHeroic
	else
		waves = wavesNormal
	end
end

function mod:UNIT_DIED(args)
	if C_GUID.IsCreature(args.destGUID) then
		local cid = self:GetCIDFromGUID(args.destGUID)
		if cid == 16126 then
			warnRiderDown:Show()
		elseif cid == 16125 then
			warnKnightDown:Show()
		end
	end
end

function mod:SPELL_SUMMON(args)
	if args.spellId == 372091 and self:AntiSpam(2, "obelisk") then
		warnObelisk:Show()
		timerObelisk:Start(self.vb.phase == 2 and 42 or 25)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373299 then
		if self.vb.phase == 1 then StartPhase2(self) end
		warnVolley:Show()
		timerVolley:Start()
	elseif args.spellId == 372084 then
		warnStorm:Show()
		timerStorm:Start()
	elseif args.spellId == 372088 then
		warnShield:Show()
		timerShield:Start()
	elseif args.spellId == 372089 then
		timerSpikes:Start()
		specWarnSpikes:Show()
		specWarnSpikes:Play("watchstep")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 372086 and args:IsPlayer() and self:AntiSpam(2, "storm") then
		specWarnStorm:Show()
		specWarnStorm:Play("watchfeet")
	end
end
