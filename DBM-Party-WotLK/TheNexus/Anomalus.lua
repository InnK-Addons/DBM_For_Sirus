local _, P = ...
local mod = P.New("Anomalus", 8, 26763)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_SUMMON 47743",
	"UNIT_HEALTH boss1 target focus"
)

local warningRiftSoon = mod:NewSoonAnnounce(47743, 2)
local warningRiftNow = mod:NewSpellAnnounce(47743, 3)

function mod:OnCombatStart()
	self.vb.rift = 0
end

function mod:SPELL_SUMMON()
	warningRiftNow:Show()
end

function mod:UNIT_HEALTH(unit)
	if DBM:GetUnitCreatureId(unit) ~= 26763 then return end
	local maximum = UnitHealthMax(unit)
	if maximum <= 0 then return end
	local hp = UnitHealth(unit) / maximum
	local index = (hp < 0.80 and hp > 0.77 and 1) or (hp < 0.55 and hp > 0.52 and 2) or (hp < 0.30 and hp > 0.27 and 3)
	if index and index > self.vb.rift then
		self.vb.rift = index
		warningRiftSoon:Show()
	end
end
