local _, P = ...
local mod, L = P.New("StratWaves", 3)
mod:SetModelID(28249)
mod:RegisterEvents(
	"UPDATE_WORLD_STATES",
	"UNIT_DIED",
	"CHAT_MSG_MONSTER_SAY"
)

local warningWaveNow = mod:NewAnnounce("WarningWaveNow", 3)

local timerWaveIn = mod:NewTimer(20, "TimerWaveIn", 57687, nil, nil, 1)
local timerRoleplay = mod:NewTimer(162, "TimerRoleplay")

local wavesNormal = {
	{2, L.Devouring},
	{2, L.Devouring},
	{2, L.Devouring},
	{2, L.Devouring},
	{L.Meathook},
	{2, L.Devouring},
	{2, L.Devouring},
	{2, L.Devouring},
	{2, L.Devouring},
	{L.Salramm},
}

local wavesHeroic = {
	{3, L.Devouring},
	{1, L.Devouring, 1, L.Enraged, 1, L.Necro},
	{1, L.Devouring, 1, L.Enraged, 1, L.Necro, 1, L.Fiend},
	{1, L.Necro, 4, L.Acolyte, 1, L.Fiend},
	{L.Meathook},
	{1, L.Devouring, 1, L.Necro, 1, L.Fiend, 1, L.Stalker},
	{1, L.Devouring, 2, L.Enraged, 1, L.Abom},
	{1, L.Devouring, 1, L.Enraged, 1, L.Necro, 1, L.Abom},
	{1, L.Devouring, 1, L.Necro, 1, L.Fiend, 1, L.Abom},
	{L.Salramm},
}

local formats = { [1] = L.WaveBoss, [2] = L.Wave1, [4] = L.Wave2, [6] = L.Wave3, [8] = L.Wave4 }

function mod:UPDATE_WORLD_STATES()
	local wave = P.Wave(L.WaveCheck, 10)
	if not wave or wave == self.vb.wave then return end
	self.vb.wave = wave
	if wave == 0 then return end
	local info = self:IsDifficulty("normal5") and wavesNormal[wave] or wavesHeroic[wave]
	timerWaveIn:Stop()
	warningWaveNow:Show(wave, formats[#info]:format(unpack(info)))
end

function mod:UNIT_DIED(args)
	if args:GetDestCreatureID() == 26529 then timerWaveIn:Start() end
end

function mod:CHAT_MSG_MONSTER_SAY(msg)
	if msg:find(L.Roleplay, 1, true) then
		self.vb.wave = 0
		timerRoleplay:Start()
	elseif msg:find(L.Roleplay2, 1, true) then
		timerRoleplay:Start(106)
	end
end
