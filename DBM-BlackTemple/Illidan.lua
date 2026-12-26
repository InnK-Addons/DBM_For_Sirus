local _, BT = ...
local mod, L = BT.New("Illidan", 22917)
mod:SetUsedIcons(7, 8)
mod:RegisterEvents("CHAT_MSG_MONSTER_YELL", "CHAT_MSG_MONSTER_EMOTE")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 376251 376250 376285",
	"SPELL_AURA_APPLIED_DOSE 376251",
	"SPELL_AURA_REMOVED 376250 376285 376251",
	"SPELL_CAST_START 376249 41117 39849",
	"SPELL_CAST_SUCCESS 376250 376279 376276 41126 40647",
	"SPELL_DAMAGE 40841",
	"SPELL_MISSED 40841",
	"UNIT_DIED",
	"UNIT_HEALTH boss1 target focus",
	"SPELL_HEAL 376249",
	"SPELL_PERIODIC_HEAL 376249"
)

local warnParasite = mod:NewTargetAnnounce(376250, 3)
local warnFlightSoon = mod:NewPrePhaseAnnounce(2, 3)
local warnFlight = mod:NewPhaseAnnounce(2)
local warnEye = mod:NewSpellAnnounce(40018, 3)
local warnSoul = mod:NewTargetAnnounce(376249, 3)
local warnLanding = mod:NewPhaseAnnounce(3)
local warnDemon = mod:NewAnnounce("WarnDemon", 3, 376285)
local warnHuman = mod:NewAnnounce("WarnHuman", 3, 376249)
local warnBurst = mod:NewSpellAnnounce(41131, 3)
local warnFinalSoon = mod:NewPrePhaseAnnounce(4, 3)
local warnFinal = mod:NewPhaseAnnounce(4)
local parasiteYou = mod:NewSpecialWarningYou(376250, nil, nil, nil, 1, 2)
local yellParasite = mod:NewYell(376250)
local yellFades = mod:NewShortFadesYell(376250)
local warnShadowDemon = mod:NewSpecialWarningSwitch(41117, "Dps", nil, nil, 3, 2)
local warnMove = mod:NewSpecialWarningGTFO(40841, nil, nil, nil, 1, 2)
local soulYou = mod:NewSpecialWarningYou(376249, nil, nil, nil, 1, 2)

local nextParasite = mod:NewCDTimer(70, 376250, nil, nil, nil, 5)
local parasite = mod:NewTargetTimer(10, 376250, nil, false, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
local nextSoul = mod:NewCDTimer(23, 376249, nil, nil, nil, 3)
local nextBurst = mod:NewCDTimer(20, 41131, nil, nil, nil, 3)
local shadowDemon = mod:NewCDTimer(34, 41117, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
local nextHuman = mod:NewTimer(86, "TimerNextHuman", 376285, nil, nil, 6)
local nextDemon = mod:NewTimer(82, "TimerNextDemon", 40506, nil, nil, 6)
local changeForm = mod:NewTimer(10, "TimerChangeForm", 376249, nil, nil, 6)
local finalPhase = mod:NewPhaseTimer(30)
local intro = mod:NewCombatTimer(25)
local berserk = mod:NewBerserkTimer(720)
mod:AddRangeFrameOption(6, 40932)
mod:AddSetIconOption("SetIconOnSoul", 376249, true, 0, {7})
mod:AddSetIconOption("SetIconOnSoulAdds", 376250, true, 0, {8})
BT.TrackHealing(mod)

local function flight(self)
	if not self:IsStage(1) then return end
	self:SetStage(2)
	self.vb.firstFlame = nil
	self.vb.warnedFlight = true
	nextSoul:Stop()
	nextParasite:Stop()
	warnFlight:Show()
end

local function demonForm(self, fromAura)
	if self.vb.demon then return end
	if not self:IsStage(3) and not self:IsStage(4) then self:SetStage(3) end
	self.vb.demon = true
	self.vb.formCycle = true
	self.vb.seenDemon = true
	self.vb.soulDraws = 0
	self.vb.flameBursts = 0
	warnDemon:Show()
	nextDemon:Stop()
	changeForm:Cancel()
	if not fromAura then changeForm:Start(6) end
	nextSoul:Restart(fromAura and 27 or 33)
	nextParasite:Restart(fromAura and 37 or 43)
end

local function final(self)
	if self:IsStage(4) then return end
	self:SetStage(4)
	self.vb.warnedFinal = true
	self.vb.formCycle = false
	self.vb.demon = false
	self.vb.soulDraws = 0
	nextSoul:Stop()
	nextParasite:Stop()
	parasite:Cancel()
	nextBurst:Stop()
	shadowDemon:Stop()
	nextHuman:Stop()
	nextDemon:Stop()
	changeForm:Cancel()
	finalPhase:Start()
	changeForm:Schedule(76)
	warnFinal:Schedule(30)
	nextDemon:Start(92)
end

local function resetState(self)
	self.vb.firstFlame = nil
	self.vb.flameBursts = 0
	self.vb.warnedFlight = false
	self.vb.warnedFinal = false
	self.vb.seenDemon = false
	self.vb.formCycle = false
	self.vb.demon = false
	self.vb.soulDraws = 0
	BT.ResetHealing(self, 583200640)
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart(delay)
	intro:Stop()
	resetState(self)
	self:SetStage(1)
	BT.Open(nextParasite, 60, delay)
	BT.Open(nextSoul, 20, delay)
	BT.Open(berserk, 720, delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 22917, "Illidan", wipe)
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
	BT.EndHealing(self)
end

function mod:FingerTarget(name)
	if not name or not self:IsInCombat() then return end
	if name == UnitName("player") then
		soulYou:Show()
		soulYou:Play("runout")
	end
	if self.Options.SetIconOnSoul then self:SetIcon(name, 7, 2) end
	warnSoul:Show(name)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 376285 then
		demonForm(self, true)
		changeForm:Cancel()
		nextHuman:Start(76)
	else
		warnParasite:Show(args.destName)
		parasite:Start(args.destName)
		if args:IsPlayer() then
			yellParasite:Yell()
			parasiteYou:Show()
			parasiteYou:Play("targetyou")
			yellFades:Countdown(args.spellId)
		end
		if self.Options.SetIconOnSoulAdds then self:SetIcon(args.destName, 8) end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 376285 then
		if not self:IsInCombat() or not self.vb.demon then return end
		self.vb.demon = false
		self.vb.soulDraws = 0
		nextHuman:Stop()
		nextBurst:Stop()
		shadowDemon:Stop()
		warnHuman:Show()
		if self:IsStage(3) or self:IsStage(4) then
			nextSoul:Restart(29.5)
			nextParasite:Restart(67)
			nextDemon:Start(69.5)
		end
	else
		parasite:Stop(args.destName)
		if args:IsPlayer() then yellFades:Cancel() end
		if self.Options.SetIconOnSoulAdds then self:RemoveIcon(args.destName) end
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 376249 then
		self:BossTargetScanner(args.sourceGUID, "FingerTarget", 0.1, 12, true, nil, nil, nil, true, true)
		if self:IsStage(3) or (self:IsStage(4) and self.vb.formCycle) then
			self.vb.soulDraws = self.vb.soulDraws + 1
			if self.vb.soulDraws == 1 then
				nextSoul:Start(self.vb.demon and 23 or 21.3)
			else
				-- The next draw follows the form change, even if its own bar is disabled.
				local demon = self.vb.demon
				local remaining = (demon and nextHuman or nextDemon):GetRemaining()
				if remaining <= 0 then remaining = demon and (76 - 27 - 23) or (69.5 - 29.5 - 21.3) end
				nextSoul:Start(remaining + (demon and 29.5 or 33))
			end
		elseif not self:IsStage(2) then
			nextSoul:Start()
		end
	elseif args.spellId == 41117 then
		warnShadowDemon:Show()
		warnShadowDemon:Play("killmob")
	elseif args.spellId == 39849 then
		flight(self)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local id = args.spellId
	if id == 376250 and self:AntiSpam(1, 376250) then
		if self:IsStage(1) then
			nextParasite:Start(60)
		elseif self:IsStage(4) then
			nextParasite:Start()
		else
			nextParasite:Stop()
		end
	elseif id == 376279 or id == 376276 then
		flight(self)
	elseif id == 41126 then
		warnBurst:Show()
		self.vb.flameBursts = self.vb.flameBursts + 1
		if self.vb.flameBursts < 3 then nextBurst:Start() end
	elseif id == 40647 then
		final(self)
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID)
	if destGUID == UnitGUID("player") and self:AntiSpam(4, 40841) then
		warnMove:Show((GetSpellInfo(40841)))
		warnMove:Play("runaway")
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:UNIT_DIED(args)
	if not self:IsStage(2) then return end
	local cid = args:GetDestCreatureID()
	if cid ~= 22997 and cid ~= 4519 then return end
	if not self.vb.firstFlame then
		self.vb.firstFlame = args.destGUID
	elseif self.vb.firstFlame ~= args.destGUID then
		self:SetStage(3)
		self.vb.soulDraws = 0
		if self.Options.RangeFrame then DBM.RangeCheck:Show(6) end
		nextSoul:Start(32)
		nextParasite:Start(69.5)
		nextDemon:Start(72)
		warnLanding:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if not self:IsInCombat() then
		local first = msg:find(L.Pull, 1, true)
		if (first or msg:find(L.Pullf, 1, true)) and self:AntiSpam(20, "intro") then
			intro:Start(first and 38 or 25)
		end
	elseif msg:find(L.Flight, 1, true) or msg:find(L.Flames, 1, true) then
		flight(self)
	elseif msg:find(L.Eyebeam, 1, true) then
		warnEye:Show()
	elseif msg:find(L.Demon, 1, true) then
		demonForm(self)
	elseif msg:find(L.Phase4, 1, true) then
		final(self)
	elseif self.vb.seenDemon and msg:find(L.End, 1, true) then
		DBM:EndCombat(self)
	end
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	self:CHAT_MSG_MONSTER_YELL(msg)
	if self:IsInCombat() and msg:find(L.Demon, 1, true) and self:AntiSpam(5, "burst") then
		nextBurst:Start()
		shadowDemon:Start()
	end
end

function mod:UNIT_HEALTH(unit)
	if self:GetUnitCreatureId(unit) ~= 22917 then return end
	local maximum = UnitHealthMax(unit)
	if maximum <= 0 then return end
	local health = UnitHealth(unit) / maximum
	self.vb.bossMaxHealth = maximum
	if self:IsStage(1) and not self.vb.warnedFlight and health <= 0.69 then
		self.vb.warnedFlight = true
		warnFlightSoon:Show()
	elseif self:IsStage(3) and not self.vb.warnedFinal and health <= 0.35 then
		self.vb.warnedFinal = true
		warnFinalSoon:Show()
	end
end
