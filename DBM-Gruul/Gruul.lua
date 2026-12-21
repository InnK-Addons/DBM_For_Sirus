local addon = ...
local mod = DBM:NewMod("Gruul", addon);

mod:SetRevision("20261221000000")
mod:SetCreatureID(19044)

mod:RegisterCombat("combat", 19044)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 33525 305183 305185",
	"SPELL_DAMAGE 305197",
	"SPELL_MISSED 305197",
	"SPELL_CAST_SUCCESS 305188 36240 305180",
	"SPELL_AURA_APPLIED 305201 305204 36297 36240 305182 305191",
	"SPELL_AURA_REMOVED 305201 305204"
)
mod:AddTimerLine(DBM_CORE_L.NORMAL_MODE)

local specWarnRock                  = mod:NewSpecialWarningMove(36240)

local timerEarthStrikeCD            = mod:NewCDTimer(133, 33525)
local timerEchoCD                   = mod:NewCDTimer(15, 36297)
local timerRockCD                   = mod:NewCDTimer(30, 36240)

mod:AddTimerLine(DBM_CORE_L.HEROIC_MODE)

local timerHandCD                   = mod:NewCDTimer(32, 305188)
local timerHateStrike               = mod:NewCDTimer(6, 305197)
local timerStunningBlow             = mod:NewCDTimer(16, 305183)
local timerInfernalStrike           = mod:NewCastTimer(2, 305185)
local timerShatter                  = mod:NewCDTimer(6, 305194)
local timerHandStrike               = mod:NewTimer(7,"Strike", 305188)
local timerFurnaceActive            = mod:NewTimer(8,"TimerFurnaceActive", 305201)
local timerFurnaceInactive          = mod:NewTimer("v44-60", "TimerFurnaceInactive", 305201)
local timerBurnedFlesh              = mod:NewTimer(20,"TimerBurnedFlesh", 305204)

local rockCounter = 1

local timerShardCD = mod:NewCDTimer(80, 305181)
local timerBurn = mod:NewBuffActiveTimer(40, 305182)

local moveFromFire = mod:NewSpecialWarningMove(305182)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 19044, "Gruul the Dragonkiller")
	if self:IsHeroic() then
		self.vb.stoneCalls = 0
		self.lastStunningBlow = nil
		if delay < 24 then timerHandCD:Start(24 - delay) end
		if delay < 21 then timerHateStrike:Start(21 - delay) end
		if delay < 15 then timerStunningBlow:Start(15 - delay) end
	elseif self:IsNormal() then
		if delay < 35 then timerEarthStrikeCD:Start(35 - delay) end
		if delay < 28 then timerRockCD:Start(28 - delay) end
		rockCounter = 1
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 19044, "Gruul the Dragonkiller", wipe)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 33525 then
		timerEarthStrikeCD:Start()
		timerEchoCD:Start(25)
		timerRockCD:Start(34 - rockCounter * 2)
		rockCounter = math.min(12, rockCounter + 1)
	elseif args.spellId == 305183 then
		timerStunningBlow:Start()
		timerHandCD:DelayUntilCastEnds(4)
		timerHateStrike:Start(self.lastStunningBlow and 5 or 6)
		self.lastStunningBlow = GetTime()
	elseif args.spellId == 305185 then
		timerInfernalStrike:Start()
		timerStunningBlow:DelayUntilCastEnds(2)
		timerHateStrike:DelayUntilCastEnds(2)
	end
end

function mod:SPELL_DAMAGE(sourceGUID, _, _, _, _, _, spellId)
	if spellId ~= 305197 or DBM:GetCIDFromGUID(sourceGUID) ~= 19044 or not self:AntiSpam(1, "hate") then return end
	local elapsed = self.lastStunningBlow and GetTime() - self.lastStunningBlow
	if not elapsed or elapsed < 9 then
		timerHateStrike:Start()
	elseif elapsed < 21 then
		timerHateStrike:Start(21 - elapsed)
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 305180 then
		timerShardCD:Start()
		timerBurn:Start()
	elseif args:IsSpellID(305188) then
		self.vb.stoneCalls = (self.vb.stoneCalls or 2) + 1
		timerHandCD:Start(self.vb.stoneCalls == 1 and 29 or self.vb.stoneCalls == 2 and 30 or 32)
		timerHandStrike:Start()
	elseif args:IsSpellID(36240) then
		timerRockCD:Start(30 - rockCounter*2)
		if rockCounter <= 11 then rockCounter = rockCounter + 1 end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305182 and args:IsPlayer() and self:AntiSpam(5, "burn") then
		moveFromFire:Show()
	elseif args.spellId == 305191 and self:AntiSpam(1, "shatter") then
		timerHandStrike:Stop()
		timerShatter:Start()
	elseif args:IsSpellID(305201) then
		timerFurnaceInactive:Stop()
		timerFurnaceActive:Start()
	elseif args:IsSpellID(305204) then
		timerBurnedFlesh:Start()
	elseif args:IsSpellID(36297) then
		timerEchoCD:Start()
	elseif args:IsSpellID(36240) and args:IsPlayer() then
		specWarnRock:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(305201) then
		timerFurnaceActive:Stop()
		timerFurnaceInactive:Start()
	elseif args.spellId == 305204 then
		timerBurnedFlesh:Stop()
	end
end
