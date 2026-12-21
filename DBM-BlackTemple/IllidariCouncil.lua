local _, BT = ...
local mod, L = BT.New("Council", 22949, 22950, 22951, 22952)
mod:SetUsedIcons(1)
mod:SetBossHealthInfo(22949, L.Gathios, 22950, L.Zerevor, 22951, L.Malande, 22952, L.Veras)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 41455",
	"SPELL_CAST_SUCCESS 41455",
	"SPELL_AURA_APPLIED 376223 41485 41482 41541 41476 41475 41452 41453 41450 41451",
	"SPELL_AURA_REMOVED 41479 41485 376223",
	"SPELL_HEAL 376235",
	"SPELL_PERIODIC_HEAL 376235"
)

local warnPoison = mod:NewTargetNoFilterAnnounce(41485, 3, nil, "Healer", 3)
local warnVanish = mod:NewTargetNoFilterAnnounce(41476, 3)
local warnVanishEnd = mod:NewEndAnnounce(41476, 3)
local warnDevotion = mod:NewSpellAnnounce(41452, 3, nil, "Physical", 2)
local warnResistance = mod:NewSpellAnnounce(41453, 3, nil, "-Physical", 2)
local warnShield = mod:NewSpecialWarningReflect(41475, "Dps", nil, nil, 1, 2)
local warnFlame = mod:NewSpecialWarningMove(376223, nil, nil, nil, 1, 2)
local yellFlame = mod:NewYell(376223)
local yellFades = mod:NewShortFadesYell(376223)
local warnBlizzard = mod:NewSpecialWarningMove(41482, nil, nil, nil, 1, 2)
local warnConsecration = mod:NewSpecialWarningMove(41541, nil, nil, nil, 1, 2)
local warnKick = mod:NewSpecialWarningInterrupt(41455, "HasInterrupt", nil, 2, 1, 2)
local warnImmune = mod:NewSpecialWarning("Immune", false)
local vanish = mod:NewBuffActiveTimer(31, 41476, nil, nil, nil, 6)
local flame = mod:NewBuffActiveTimer(14, 376223, nil, nil, nil, 6)
local shield = mod:NewBuffActiveTimer(20, 41475, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON .. DBM_COMMON_L.DAMAGE_ICON)
local meleeImmune = mod:NewTargetTimer(15, 41450, nil, "Physical", 2, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local spellImmune = mod:NewTargetTimer(15, 41451, nil, "-Physical", 2, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local devotion = mod:NewBuffActiveTimer(30, 41452, nil, "Physical", 2, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local resistance = mod:NewBuffActiveTimer(30, 41453, nil, "-Physical", 2, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local heal = mod:NewCDTimer(14, 41455, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
local berserk = mod:NewBerserkTimer(900)
mod:AddSetIconOption("PoisonIcon", 41485, true, 0, {1})
BT.TrackHealing(mod)

local function resetState(self)
	BT.ResetHealing(self, 172125000)
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart(delay)
	resetState(self)
	BT.Open(berserk, 900, delay)
	BT.Open(flame, 16, delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 22949, "Council", wipe)
	BT.EndHealing(self)
end

function mod:SPELL_AURA_APPLIED(args)
	local id = args.spellId
	if id == 376223 then
		if self:AntiSpam(1, 376223) then flame:Start() end
		if args:IsPlayer() and self:AntiSpam(3, "bomb") then
			yellFlame:Yell()
			yellFades:Countdown(id)
			warnFlame:Show()
			warnFlame:Play("runaway")
		end
	elseif id == 41485 then
		warnPoison:Show(args.destName)
		if self.Options.PoisonIcon then self:SetIcon(args.destName, 1) end
	elseif (id == 41482 or id == 41541) and args:IsPlayer() and self:AntiSpam(3, id) and not self:IsTrivial() then
		local warning = id == 41482 and warnBlizzard or warnConsecration
		warning:Show()
		warning:Play("runaway")
	elseif id == 41476 then
		warnVanish:Show(args.destName)
		vanish:Start()
	elseif id == 41475 and not self:IsTrivial() then
		warnShield:Show(args.destName)
		warnShield:Play("stopattack")
		shield:Start()
	elseif id == 41452 and args:GetDestCreatureID() == 22949 then
		warnDevotion:Show()
		devotion:Start()
	elseif id == 41453 and args:GetDestCreatureID() == 22949 then
		warnResistance:Show()
		resistance:Start()
	elseif id == 41450 and args:GetDestCreatureID() == 22951 then
		meleeImmune:Start(args.destName)
		warnImmune:Show(L.Melee)
	elseif id == 41451 and args:GetDestCreatureID() == 22951 then
		spellImmune:Start(args.destName)
		warnImmune:Show(L.Spell)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 41479 then
		vanish:Stop()
		warnVanishEnd:Show()
	elseif args.spellId == 41485 and self.Options.PoisonIcon then
		self:RemoveIcon(args.destName)
	elseif args.spellId == 376223 and args:IsPlayer() then
		yellFades:Cancel()
	end
end

function mod:SPELL_CAST_START(args)
	if self:CheckInterruptFilter(args.sourceGUID) then
		warnKick:Show(args.sourceName)
		warnKick:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS()
	heal:Start(13.3)
end
