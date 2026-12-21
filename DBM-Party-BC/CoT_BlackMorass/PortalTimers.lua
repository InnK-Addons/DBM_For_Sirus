local _, BC = ...
local mod, L = BC.New("PT", 12)
mod:SetModelID(17839)
mod.isTrashMod = false
mod:RegisterEvents("UPDATE_WORLD_STATES", "UNIT_DIED", "CHAT_MSG_MONSTER_YELL", "PLAYER_LEAVING_WORLD")
mod:AddBoolOption("ShowAllPortalTimers", false, "timer")

local soon = mod:NewAnnounce("WarnWavePortalSoon", 2, 33404)
local wave = mod:NewAnnounce("WarnWavePortal", 3, 33404)
local boss = mod:NewAnnounce("WarnBossPortal", 4, 33341)
local portal = mod:NewTimer(65, "TimerNextPortal", 33404, nil, nil, 6)
local current = 0

local function cancel()
	soon:Cancel()
	portal:Cancel()
end

local function nextPortal()
	cancel()
	portal:Start(65, current + 1)
	soon:Schedule(60)
end

function mod:UNIT_DIED(args)
	if not self.Options.Enabled then return end
	local id = self:GetCIDFromGUID(args.destGUID)
	if id == 17879 or id == 17880 then
		current = id == 17879 and 6 or 12
		nextPortal()
	end
end

function mod:UPDATE_WORLD_STATES()
	if not self.Options.Enabled then return end
	local text = select(3, GetWorldStateUIInfo(2))
	local number = text and tonumber((text:match("(%d+)%D+18")))
	if not number or number > 18 or number == current then return end
	cancel()
	current = number
	if number == 0 then return end
	if number % 6 == 0 then
		boss:Show()
	else
		wave:Show(number)
		if self.Options.ShowAllPortalTimers then nextPortal() end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self.Options.Enabled and msg:find(L.Shielddown, 1, true) then self:SendSync("Wipe") end
end

function mod:OnSync(msg)
	if msg == "Wipe" then self:PLAYER_LEAVING_WORLD() end
end

function mod:PLAYER_LEAVING_WORLD()
	current = 0
	cancel()
end
