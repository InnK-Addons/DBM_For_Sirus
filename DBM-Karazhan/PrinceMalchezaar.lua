local addon = ...
local mod = DBM:NewMod("Prince", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(15690)
mod:RegisterCombat("combat", 15690)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305425 305443 305447 30852",
	"SPELL_AURA_APPLIED 305433 305434 305435 305429",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_HEALTH"
)

local warningInfernal    = mod:NewSpellAnnounce(37277, 2)
local timerInfernal      = mod:NewCDTimer(45, 37277)
local timerNova          = mod:NewCDTimer(30, 30852)

local warningNovaCast    = mod:NewCastAnnounce(305425, 3)
local timerNovaCD        = mod:NewCDTimer(12, 305425)
local timerFlameCD       = mod:NewCDTimer(30, 305433)
local specWarnFlame      = mod:NewSpecialWarningYou(305433)
local warnFlame          = mod:NewTargetAnnounce(305433, 3)
local timerCurseCD       = mod:NewCDTimer(30, 305435)

local timerIceSpikeCD    = mod:NewCDTimer(10, 305443)

local timerCallofDeadCD  = mod:NewCDTimer(10, 305447)
local warnCallofDead     = mod:NewTargetAnnounce(305447, 3)
local specWarnCallofDead = mod:NewSpecialWarningYou(305447)

local warnNextPhaseSoon  = mod:NewAnnounce("WarnNextPhaseSoon", 1)

local warnPorch          = mod:NewTargetAnnounce(305429, 3)
local yellPorch          = mod:NewYell(305429, nil, nil, nil, "YELL")
local yellPorchFades     = mod:NewShortFadesYell(305429)

local PorchTargets       = {}
mod.vb.flameCount        = 0
DBM.MindControl:Register(mod, 305447)
mod:SetUsedIcons(7, 8)
mod:AddSetIconOption("SetIconOnPorchTargets", 305429, false, false, {7, 8})
mod:AddBoolOption("AnnouncePorch", false)

function mod:OnCombatStart(delay)
	self.vb.flameCount = 0
	self:SetStage(1)
	DBM:FireCustomEvent("DBM_EncounterStart", 15690, "Prince Malchezaar")
	if self:IsDifficulty("normal10") then
		timerInfernal:Start()
		timerNova:Start(35)
	elseif self:IsDifficulty("heroic10") then
		table.wipe(PorchTargets)
		timerCurseCD:Start(20 - delay)
		timerNovaCD:Start()
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 15690, "Prince Malchezaar", wipe)
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self:GetStage() == 1 and (msg == L.DBM_PRINCE_YELL_INF1 or msg == L.DBM_PRINCE_YELL_INF2) then
		warningInfernal:Show()
		timerInfernal:Start()
	elseif self:GetStage() == 2 and msg == L.DBM_PRINCE_YELL_P3 then
		self:SetStage(3)
		warnNextPhaseSoon:Show("3")
		warningInfernal:Show()
		timerInfernal:Start(15)
		timerNova:Start()
	elseif self:GetStage() == 1 and msg == L.DBM_PRINCE_YELL_P2 then
		self:SetStage(2)
		warnNextPhaseSoon:Show("2")
	elseif self:GetStage() == 3 and (msg == L.DBM_PRINCE_YELL_INF1 or msg == L.DBM_PRINCE_YELL_INF2) then
		timerInfernal:Start(17)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305425) then
		warningNovaCast:Show()
		timerNovaCD:Start()
	elseif args:IsSpellID(305443) then
		timerIceSpikeCD:Start()
	elseif args:IsSpellID(305447) then
		timerCallofDeadCD:Start()
		warnCallofDead:Show(args.destName)
		if args:IsPlayer() then
			specWarnCallofDead:Show()
		end
	elseif args:IsSpellID(30852) then
		timerNova:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if args:IsSpellID(305433, 305434) then
		local early = self:GetStage() < 3
		if self:AntiSpam(1, 305433) then
			self.vb.flameCount = self.vb.flameCount + 1
			timerFlameCD:Start(early and (self.vb.flameCount % 4 == 0 and 48 or 36) or 10)
		end
		if early then
			warnFlame:CombinedShow(0.3, args.destName)
		else
			warnFlame:Show(args.destName)
		end
		if args:IsPlayer() then
			specWarnFlame:Show()
		end
	elseif args:IsSpellID(305435) then
		timerCurseCD:Start(self:GetStage() == 2 and 30 or 20)
	elseif args:IsSpellID(305429) then
		if not args.destName or tContains(PorchTargets, args.destName) then return end
		if #PorchTargets == 0 then self:ScheduleMethod(0.1, "SetPorchIcons") end
		PorchTargets[#PorchTargets + 1] = args.destName
		if args:IsPlayer() then
			yellPorch:Yell()
			yellPorchFades:Countdown(spellId)
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) == 15690 then
		local stage = self:GetStage()
		if stage and stage ~= 0 then
			local hp = DBM:GetBossHPByUnitID(uId)
			if self:IsDifficulty("heroic10") then
				if hp then
					if (stage == 1 and hp <= 80) then
						self:SetStage(2)
						warnNextPhaseSoon:Show("2")
						timerFlameCD:Start(20)
						timerCurseCD:Start(20)
					elseif (stage == 2 and hp <= 40) then
						self:SetStage(3)
						warnNextPhaseSoon:Show(L.FlameWorld)
						timerCurseCD:Cancel()
						timerNovaCD:Cancel()
						timerFlameCD:Start(10)
					elseif (stage == 3 and hp <= 30) then
						self:SetStage(4)
						warnNextPhaseSoon:Show(L.IceWorld)
						timerFlameCD:Cancel()
						timerIceSpikeCD:Start()
						timerCurseCD:Start(20)
					elseif (stage == 4 and hp <= 20) then
						self:SetStage(5)
						warnNextPhaseSoon:Show(L.BlackForest)
						timerCurseCD:Cancel()
						timerIceSpikeCD:Cancel()
						timerCallofDeadCD:Start()
					elseif (stage == 5 and hp <= 10) then
						self:SetStage(6)
						warnNextPhaseSoon:Show(L.LastPhase)
						timerCallofDeadCD:Cancel()
						timerFlameCD:Start()
					end
				end
			elseif self:IsDifficulty("normal10") then
				if hp then
					if (stage == 1 and hp <= 60) then
						self:SetStage(2)
					elseif (stage == 2 and hp <= 30) then
						self:SetStage(3)
					end
				end
			end
		elseif stage == 0 then
			self:SetStage(1)
		end
	end
end

function mod:SetPorchIcons()
	table.sort(PorchTargets, function(a, b) return DBM:GetRaidSubgroup(a) < DBM:GetRaidSubgroup(b) end)
	for i, name in ipairs(PorchTargets) do
		if self.Options.AnnouncePorch and IsInRaid() then
			SendChatMessage(L.Porch:format(9 - i, name), DBM:GetRaidRank() > 0 and "RAID_WARNING" or "RAID")
		end
		if self.Options.SetIconOnPorchTargets then self:SetIcon(name, 9 - i, 10) end
	end
	warnPorch:Show(table.concat(PorchTargets, "<, >"))
	table.wipe(PorchTargets)
end
