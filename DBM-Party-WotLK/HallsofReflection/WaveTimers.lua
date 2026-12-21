local _, P = ...
local mod, L = P.New("HoRWaveTimer", 16)
mod:SetModelID(38172)
mod:RegisterEvents(
	"UPDATE_WORLD_STATES",
	"UNIT_DIED"
)

local warnNewWaveSoon = mod:NewAnnounce("WarnNewWaveSoon", 2)
local warnNewWave = mod:NewAnnounce("WarnNewWave", 3)

local timerNextWave = mod:NewTimer(150, "TimerNextWave")

mod:AddBoolOption("ShowAllWaveWarnings", true, "announce")
mod:AddBoolOption("ShowAllWaveTimers", false, "timer")

function mod:UPDATE_WORLD_STATES()
	local wave = P.Wave(L.WaveCheck, 10)
	if not wave or wave == self.vb.wave then return end
	self.vb.wave = wave
	warnNewWaveSoon:Cancel()
	timerNextWave:Stop()
	if wave == 0 then return end
	if wave == 5 or wave == 10 then
		warnNewWave:Show(L.Boss)
	else
		if self.Options.ShowAllWaveWarnings then warnNewWave:Show(L.Wave) end
		if self.Options.ShowAllWaveTimers then
			timerNextWave:Start()
			warnNewWaveSoon:Schedule(140)
		end
	end
end

function mod:UNIT_DIED(args)
	if args:GetDestCreatureID() == 38112 then
		warnNewWaveSoon:Cancel()
		timerNextWave:Start(60)
		warnNewWaveSoon:Schedule(50)
	end
end
