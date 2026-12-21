local _, BC = ...
local mod = BC.New("558", 14, 17976)
local warnReinforcementsNow = mod:NewSpellAnnounce(34803, 1)
local warnReinforcementsSoon = mod:NewSoonAnnounce(34803, 3)

local timerReinforcements = mod:NewCDTimer(60, 34803, nil, nil, nil, 2)

function mod:OnCombatStart(delay)
	if self:IsNormal() then
		self:RegisterShortTermEvents("UNIT_HEALTH boss1 target focus")
	else
		self:RegisterShortTermEvents("UNIT_SPELLCAST_SUCCEEDED boss1 target focus")
		BC.Open(timerReinforcements, 60, delay)
		if delay < 55 then warnReinforcementsSoon:Schedule(55 - delay) end
	end
end

function mod:OnCombatEnd()
	self:UnregisterShortTermEvents()
end

do
	local UnitHealth, UnitHealthMax = UnitHealth, UnitHealthMax

	function mod:UNIT_HEALTH(uId)
		if self:GetUnitCreatureId(uId) == 17976 and UnitHealthMax(uId) > 0 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.60 then
			warnReinforcementsSoon:Show()
			self:UnregisterShortTermEvents()
		end
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName)
	if self:GetUnitCreatureId(unit) == 17976 and spellName == GetSpellInfo(34803) and self:AntiSpam(3, 1) then
		timerReinforcements:Start()
		warnReinforcementsSoon:Schedule(55)
		warnReinforcementsNow:Show()
	end
end
