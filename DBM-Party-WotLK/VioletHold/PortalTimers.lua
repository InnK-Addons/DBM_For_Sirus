local _, P = ...
local mod, L = P.New("PortalTimers", 12)
mod:SetModelID(30660)
mod:RegisterEvents(
	"UPDATE_WORLD_STATES",
	"UNIT_DIED",
	"CHAT_MSG_MONSTER_YELL"
)

local warningPortalNow = mod:NewAnnounce("WarningPortalNow", 2, 57687)
local warningPortalSoon = mod:NewAnnounce("WarningPortalSoon", 1, 57687)
local warningBossNow = mod:NewAnnounce("WarningBossNow", 4, 33341)

local timerPortalIn = mod:NewTimer(122, "TimerPortalIn", 57687, nil, nil, 1)

local timerTrash = mod:NewTimer(15, "TimerTrashIn", 10696)
mod:AddBoolOption("ShowAllPortalTimers", false, "timer")

local bosses = {
	[29266] = true, [29312] = true, [29313] = true, [29314] = true, [29315] = true, [29316] = true,
	[32226] = true, [32230] = true, [32231] = true, [32234] = true, [32235] = true, [32237] = true
}

local function clearTimers()
	warningPortalSoon:Cancel()
	timerPortalIn:Stop()
	timerTrash:Stop()
end

function mod:UPDATE_WORLD_STATES()
	local wave = P.Wave(L.WavePortal, 18)
	if not wave or wave == self.vb.wave then return end
	self.vb.wave = wave
	clearTimers()
	if wave == 0 then return end
	if wave % 6 == 0 then
		warningBossNow:Show()
	else
		warningPortalNow:Show(wave)
		timerTrash:Start()
		if self.Options.ShowAllPortalTimers then
			timerPortalIn:Start(122, wave + 1)
			warningPortalSoon:Schedule(112)
		end
	end
end

function mod:UNIT_DIED(args)
	if not bosses[args:GetDestCreatureID()] then return end
	local wave = self.vb.wave or P.Wave(L.WavePortal, 18)
	if wave == 6 or wave == 12 then
		clearTimers()
		timerPortalIn:Start(45, wave + 1)
		warningPortalSoon:Schedule(40)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.Sealbroken, 1, true) then self:SendSync("Wipe") end
end

function mod:OnSync(msg)
	if msg == "Wipe" then
		self.vb.wave = 0
		clearTimers()
	end
end
