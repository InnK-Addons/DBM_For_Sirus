local addon = ...
local mod = DBM:NewMod("Noth", addon, 3)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15954)

mod:RegisterCombat("combat_yell", L.Pull)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 372059 372060 372061 373607",
	"SPELL_CAST_SUCCESS 29213 54835 29212 29208",
	"SPELL_AURA_APPLIED 29208 29209 29210 29211 372059 372060 372061 373607 372056 300623",
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"UNIT_SPELLCAST_SUCCEEDED boss1"
)

local warnTeleportNow	= mod:NewAnnounce("WarningTeleportNow", 3, 46573)
local warnTeleportSoon	= mod:NewAnnounce("WarningTeleportSoon", 1, 46573)
local warnCurse			= mod:NewSpellAnnounce(29213, 2)
local warnBlinkSoon		= mod:NewSoonAnnounce(29208, 1)
local warnBlink			= mod:NewSpellAnnounce(29208, 3)

local specWarnAdds		= mod:NewSpecialWarningAdds(29212, "-Healer", nil, nil, 1, 2)

local timerTeleport		= mod:NewTimer(90, "TimerTeleport", 46573, nil, nil, 6)
local timerTeleportBack	= mod:NewTimer(70, "TimerTeleportBack", 46573, nil, nil, 6)
local timerCurseCD		= mod:NewCDTimer(53.3, 29213, nil, nil, nil, 5, nil, DBM_COMMON_L.CURSE_ICON)
local timerAddsCD		= mod:NewAddsTimer(30, 29212, nil, "-Healer")
local timerBlink		= mod:NewNextTimer(25, 29208)

mod.vb.teleCount = 0
mod.vb.addsCount = 0
mod.vb.curseCount = 0

local timerImpale = mod:NewCDTimer(14, 372059)
local warnImpale = mod:NewTargetAnnounce(372059, 3)

function mod:Balcony()
	self:SetStage(2)
	if self:IsHeroic() then timerImpale:Start(4) end
	self.vb.teleCount = self.vb.teleCount + 1
	self.vb.addsCount = 0
	timerCurseCD:Stop()
	timerAddsCD:Stop()
	timerBlink:Stop()
	local timer
	if self.vb.teleCount == 1 then
		timer = 70
		timerAddsCD:Start(5)
	elseif self.vb.teleCount == 2 then
		timer = 97
		timerAddsCD:Start(5)
	elseif self.vb.teleCount == 3 then
		timer = 126
		timerAddsCD:Start(5)
	else
		timer = 55
	end
	timerTeleportBack:Start(timer)
	warnTeleportSoon:Schedule(timer - 20)
	warnTeleportNow:Schedule(timer)

end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerImpale:Start(16 - delay)
	end
	self:SetStage(1)
	self.vb.teleCount = 0
	self.vb.addsCount = 0
	self.vb.curseCount = 0
	timerAddsCD:Start(7-delay)
	timerCurseCD:Start((self:IsHeroic() and 22 or 9.5) - delay)
	timerTeleport:Start(90.8-delay)
	warnTeleportSoon:Schedule(70.8-delay)
	self:ScheduleMethod(90.8-delay, "Balcony")
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(29213, 54835) then
		self.vb.curseCount = self.vb.curseCount + 1
		warnCurse:Show()
		if self.vb.teleCount == 2 and self.vb.curseCount == 2 or self.vb.teleCount == 3 and self.vb.curseCount == 1 then
			timerCurseCD:Start(67)
		elseif self.vb.curseCount < 2 then
			timerCurseCD:Start()
		end

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(372059, 372060, 372061, 373607) then
		warnImpale:CombinedShow(0.4, args.destName)
	elseif args:IsSpellID(372056, 300623) and self:AntiSpam(2, "curse") then
		warnCurse:Show()
		timerCurseCD:Start(30)
	end
	if args:IsSpellID(29208, 29209, 29210, 29211) then
		warnBlink:Show()
		timerBlink:Start()
		warnBlinkSoon:Schedule(26)
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg == L.Adds or msg:find(L.Adds) then
		self:SendSync("Adds")
	elseif msg == L.AddsTwo or msg:find(L.AddsTwo) then
		self:SendSync("AddsTwo")
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(_, spellName)
	if spellName == GetSpellInfo(29231) then
		self:SetStage(1)
		if self:IsHeroic() then timerImpale:Start(15) end
		self.vb.addsCount = 0
		self.vb.curseCount = 0
		timerAddsCD:Stop()
		local timer
		if self.vb.teleCount == 1 then
			timer = 109
			timerAddsCD:Start(10)
		elseif self.vb.teleCount == 2 then
			timer = 173
			timerAddsCD:Start(17)
		elseif self.vb.teleCount == 3 then
			timer = 93
		else
			timer = 35
		end
		timerTeleport:Start(timer)
		warnTeleportSoon:Schedule(timer - 20)
		warnTeleportNow:Show()
		if self:IsHeroic() then
			timerCurseCD:Start(24)
		elseif self.vb.teleCount == 4 then
			timerCurseCD:Start(17)
		else
			timerCurseCD:Start(11)
		end
		self:ScheduleMethod(timer, "Balcony")
	end
end

function mod:OnSync(msg)
	if not self:IsInCombat() then return end
	if msg == "Adds" then
		self.vb.addsCount = self.vb.addsCount + 1
		specWarnAdds:Show()
		specWarnAdds:Play("killmob")
		if self.vb.teleCount < 4 then
			if self.vb.teleCount == 0 and self.vb.addsCount < 3 then
				timerAddsCD:Start(30)
			elseif self.vb.teleCount == 1 then
				if self.vb.addsCount == 1 then
					timerAddsCD:Start(33.9)
				elseif self.vb.addsCount == 1 then
					timerAddsCD:Start(47.3)
				end
			elseif self.vb.teleCount == 2 then
				if self.vb.addsCount == 1 or self.vb.addsCount == 4 then
					timerAddsCD:Start(30)
				elseif self.vb.addsCount == 2 or self.vb.addsCount == 3 then
					timerAddsCD:Start(32)
				end
			end
		end
	elseif msg == "AddsTwo" then
		self.vb.addsCount = self.vb.addsCount + 1
		specWarnAdds:Show()
		specWarnAdds:Play("killmob")

		if self.vb.teleCount < 4 and self.vb.addsCount == 1 then
			if self.vb.teleCount == 3 then
				timerAddsCD:Start(60)
			elseif self.vb.teleCount == 2 then
				timerAddsCD:Start(46)
			else
				timerAddsCD:Start(30)
			end
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(372059, 372060, 372061, 373607) and self:AntiSpam(2, "impale") then
		timerImpale:Start(self.vb.phase == 2 and 9 or 14)
	end
end
