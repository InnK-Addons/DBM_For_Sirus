local _, BC = ...
local mod = BC.New("569", 3, 16808)
mod:SetModelOffset(-0.4, 0.1, -0.4)

mod:RegisterEventsInCombat(
	"UNIT_SPELLCAST_START boss1 target focus",
	"SPELL_CAST_START 30738"
)

local warnHeathenGuard = mod:NewAnnounce("warnHeathen", 2, "Interface\\Icons\\Ability_Warrior_RallyingCry")
local warnReaverGuard = mod:NewAnnounce("warnReaver", 2, "Interface\\Icons\\Ability_Warrior_RallyingCry")
local warnSharpShooterGuard = mod:NewAnnounce("warnSharpShooter", 2, "Interface\\Icons\\Ability_Warrior_RallyingCry")

local specWarnBladeDance = mod:NewSpecialWarningSpell(30739, nil, nil, nil, 2, 2)

local timerHeathenCD = mod:NewTimer(21, "timerHeathen", "Interface\\Icons\\Ability_Warrior_RallyingCry", nil, nil, 1)
local timerReaverCD = mod:NewTimer(21, "timerReaver", "Interface\\Icons\\Ability_Warrior_RallyingCry", nil, nil, 1)
local timerSharpShooterCD = mod:NewTimer(21, "timerSharpShooter", "Interface\\Icons\\Ability_Warrior_RallyingCry", nil, nil, 1)
local timerBladeDanceCD = mod:NewCDTimer(35, 30739, nil, nil, nil, 2)

local guards = {timerHeathenCD, timerReaverCD, timerSharpShooterCD}
local warnings = {warnHeathenGuard, warnReaverGuard, warnSharpShooterGuard}

local function Adds(self)
	if not self:IsInCombat() then return end
	local index = self.vb.addSet % 3 + 1
	self.vb.addSet = self.vb.addSet + 1
	warnings[index]:Show(self.vb.addSet.."-"..index)
	guards[index % 3 + 1]:Start()
	self:Schedule(21, Adds, self)
end

function mod:OnCombatStart(delay)
	local elapsed = delay < 27.5 and 0 or math.floor((delay - 27.5) / 21) + 1
	local remaining = 27.5 + elapsed * 21 - delay
	self.vb.addSet = elapsed
	guards[elapsed % 3 + 1]:Start(remaining)
	self:Schedule(remaining, Adds, self)
	BC.Open(timerBladeDanceCD, 72, delay)
end

function mod:SPELL_CAST_START()
	self:OnSync("BladeDance")
end

function mod:UNIT_SPELLCAST_START(unit, spellName)
	if self:GetUnitCreatureId(unit) == 16808 and spellName == GetSpellInfo(30738) then
		self:SendSync("BladeDance")
	end
end

function mod:OnSync(msg)
	if msg == "BladeDance" and self:IsInCombat() and self:AntiSpam(3, 1) then
		specWarnBladeDance:Show()
		timerBladeDanceCD:Start()
		specWarnBladeDance:Play("aesoon")
	end
end
