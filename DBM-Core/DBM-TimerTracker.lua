local _, private = ...
local tracker = CreateFrame("Frame", "DBMSirusPullTracker")
tracker.timerList = {}

function private.StopPullCountdown()
	local timer = tracker.timerList[1]
	if timer and not timer.isFree then
		TimerTracker_OnEvent(tracker, "STOP_TIMER_OF_TYPE", TIMER_TYPE_PLAYER_COUNTDOWN)
	end
end

function private.StartPullCountdown(seconds)
	for _, timer in pairs(TimerTracker.timerList) do
		if not timer.isFree then return end
	end
	TimerTracker_OnEvent(tracker, "START_TIMER", TIMER_TYPE_PLAYER_COUNTDOWN, seconds, seconds)
	local timer = tracker.timerList[1]
	if seconds > 10 then timer.bar:Hide() end
end

tracker:RegisterCustomEvent("START_TIMER")
tracker:RegisterCustomEvent("STOP_TIMERS")
tracker:RegisterEvent("PLAYER_ENTERING_WORLD")
tracker:SetScript("OnEvent", private.StopPullCountdown)
