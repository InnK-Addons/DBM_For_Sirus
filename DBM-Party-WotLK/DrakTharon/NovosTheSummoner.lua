local _, P = ...
local mod, L = P.New("NovosTheSummoner", 4, 26631)
mod:RegisterCombat("yell", L.YellPull)
mod:RegisterKill("yell", L.YellKill)
mod:SetWipeTime(25)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 59856 59854",
	"SPELL_AURA_APPLIED 59856 59854",
	"SPELL_DAMAGE 49034 49198",
	"SPELL_AURA_REMOVED 47346",
	"CHAT_MSG_MONSTER_YELL"
)

local WarnCrystalHandler = mod:NewAnnounce("WarnCrystalHandler", 2, 59910)
local warnPhase2 = mod:NewPhaseAnnounce(2)
local warnCurseTarget = mod:NewTargetAnnounce(59856)

local specwarnCurse = mod:NewSpecialWarningDispel(59856, "RemoveCurse")
local specwarnSnow = mod:NewSpecialWarningMove(59854)

local timerCrystalHandler = mod:NewTimer(20, "timerCrystalHandler", 59910, nil, nil, 1, DBM_COMMON_L.DAMAGE_ICON)
local timerNextCurse = mod:NewCDTimer(20, 59856)

mod.vb.CrystalHandlers = 4

function mod:OnCombatStart(delay)
	self:SetStage(1)
	P.Open(timerCrystalHandler, 25.5, delay)
	self.vb.CrystalHandlers = 4
end

function mod:PhaseTwo()
	if self:GetStage(2) then return end
	self:SetStage(2)
	timerCrystalHandler:Stop()
	warnPhase2:Show()
end

function mod:SPELL_AURA_REMOVED(args)
	if args:GetDestCreatureID() == 26631 then self:PhaseTwo() end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID)
	if destGUID == UnitGUID("player") and self:AntiSpam(3, 2) then
		specwarnSnow:Show()
		specwarnSnow:Play("watchfeet")
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.HandlerYell and self.vb.CrystalHandlers > 0 and self:GetStage(1) then
		self.vb.CrystalHandlers = self.vb.CrystalHandlers - 1
		WarnCrystalHandler:Show(self.vb.CrystalHandlers)
		if self.vb.CrystalHandlers > 0 then
			timerCrystalHandler:Start()
		end
	elseif msg == L.Phase2 then
		self:PhaseTwo()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 59856 and args.destName and self:AntiSpam(1, args.destGUID) then
		warnCurseTarget:Show(args.destName)
		if self:CheckDispelFilter("curse") then
			specwarnCurse:Show(args.destName)
			specwarnCurse:Play("helpdispel")
		end
		timerNextCurse:Start()
	elseif args.spellId == 59854 and args:IsPlayer() and self:AntiSpam(3, 2) then
		specwarnSnow:Show()
	end
end
mod.SPELL_AURA_APPLIED = mod.SPELL_CAST_SUCCESS
