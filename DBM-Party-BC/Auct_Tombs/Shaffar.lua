local _, BC = ...
local mod = BC.New("Shaffar", 8, 18344)
mod:SetModelScale(0.5)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 32363 32364",
	"SPELL_CAST_SUCCESS 32365 34605 33548 32371",
	"UNIT_SPELLCAST_SUCCEEDED boss1 target focus"
)

local adds = mod:NewSpecialWarningAdds(32371, "-Healer", nil, nil, 1, 2)
local fire = mod:NewCDTimer(5, 32363, nil, nil, nil, 3)
local frost = mod:NewCDTimer(5, 32364, nil, nil, nil, 3)
local nova = mod:NewCDTimer(24, 32365, nil, nil, nil, 2)
local blink = mod:NewCDTimer(24, 34605, nil, nil, nil, 3)
local beacon = mod:NewTimer(10, "TimerEtherealOrb", 32371, nil, nil, 1)
local apprentice = mod:NewTimer(10, "TimerEtherealSpawn", 32369, nil, nil, 1)

local function nextAdds(self)
	if not self:IsInCombat() then return end
	beacon:Start()
	apprentice:Start()
	self:Schedule(10, nextAdds, self)
end

function mod:OnCombatStart(delay)
	BC.Open(fire, 5, delay)
	BC.Open(frost, 5, delay)
	BC.Open(nova, 15, delay)
	BC.Open(blink, 16, delay)
	local remaining = 10 - delay % 10
	beacon:Start(remaining)
	apprentice:Start(remaining)
	self:Schedule(remaining, nextAdds, self)
end

function mod:SPELL_CAST_START(args)
	if self:GetCIDFromGUID(args.sourceGUID) ~= 18344 then return end
	if args.spellId == 32363 then fire:Start() else frost:Start() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 32365 then
		nova:Start()
	elseif args.spellId == 32371 then
		self:OnSync("Adds")
	else
		blink:Start()
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName)
	if self:GetUnitCreatureId(unit) == 18344 and spellName == GetSpellInfo(32371) then
		self:SendSync("Adds")
	end
end

function mod:OnSync(msg)
	if msg ~= "Adds" or not self:IsInCombat() or not self:AntiSpam(5, 1) then return end
	self:Unschedule(nextAdds)
	nextAdds(self)
	adds:Show()
	adds:Play("killmob")
end
