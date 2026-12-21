local _, P = ...
local mod = P.New("Ick", 15, 36476)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68987 68989 70434 69012",
	"SPELL_AURA_APPLIED 69029 70850",
	"SPELL_AURA_REMOVED 69029 70850",
	"SPELL_PERIODIC_DAMAGE 69024 70436",
	"SPELL_PERIODIC_MISSED 69024 70436",
	"UNIT_AURA player party1 party2 party3 party4"
)

local warnPursuitCast = mod:NewCastAnnounce(68987, 3)
local warnPursuit = mod:NewTargetNoFilterAnnounce(68987, 4)

local specWarnToxic = mod:NewSpecialWarningMove(69024, nil, nil, nil, 1, 2)
local specWarnMines = mod:NewSpecialWarningSpell(69015, nil, nil, nil, 2, 2)
local specWarnPursuit = mod:NewSpecialWarningRun(68987, nil, nil, 2, 4, 2)
local specWarnPoisonNova = mod:NewSpecialWarningRun(68989, "Melee", nil, 2, 4, 2)

local timerSpecialCD = mod:NewCDSpecialTimer(20)
local timerPursuitCast = mod:NewCastTimer(5, 68987)
local timerPursuitConfusion = mod:NewBuffActiveTimer(12, 69029)
local timerPoisonNova = mod:NewCastTimer(5, 68989, nil, "Melee", 2, 2)

mod:AddSetIconOption("SetIconOnPursuitTarget", 68987, true, 0, {8})

local pursuitTable = {}

function mod:OnCombatStart(delay)
	table.wipe(pursuitTable)
	P.Open(timerSpecialCD, 20, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 68987 then
		warnPursuitCast:Show()
		timerPursuitCast:Start()
		timerSpecialCD:Start()
	elseif args:IsSpellID(68989, 70434) then
		timerPoisonNova:Start()
		specWarnPoisonNova:Show()
		specWarnPoisonNova:Play("runout")
		timerSpecialCD:Start()
	elseif args.spellId == 69012 then
		specWarnMines:Show()
		specWarnMines:Play("watchstep")
		timerSpecialCD:Start(22)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(69029, 70850) then
		timerPursuitConfusion:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(69029, 70850) then
		timerPursuitConfusion:Stop()
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 69024 or spellId == 70436) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnToxic:Show()
		specWarnToxic:Play("runaway")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE

function mod:UNIT_AURA(uId)
	local name = DBM:GetUnitFullName(uId)
	if not name then return end
	local isPursuitDebuff = DBM:UnitDebuff(uId, 68987)
	if not isPursuitDebuff and pursuitTable[name] then
		pursuitTable[name] = nil
		if self.Options.SetIconOnPursuitTarget then
			self:RemoveIcon(name)
		end
	elseif isPursuitDebuff and not pursuitTable[name] then
		pursuitTable[name] = true
		if UnitIsUnit(uId, "player") then
			specWarnPursuit:Show()
			specWarnPursuit:Play("justrun")
		else
			warnPursuit:Show(name)
		end
		if self.Options.SetIconOnPursuitTarget then
			self:SetIcon(name, 8)
		end
	end
end
