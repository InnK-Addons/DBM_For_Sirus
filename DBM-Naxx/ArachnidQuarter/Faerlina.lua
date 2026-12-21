local addon = ...
local mod = DBM:NewMod("Faerlina", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15953)

mod:RegisterCombat("combat_yell", L.Pull)

mod:RegisterEventsInCombat(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"SPELL_CAST_START 372042",
	"SPELL_AURA_APPLIED 28798 54100 28732 54097 28794 54099 372035 372036",
	"SPELL_CAST_SUCCESS 28796 54098 372034 28732 54097 373615",
	"UNIT_DIED"
)

local warnEmbraceActive		= mod:NewSpellAnnounce(28732, 1)
local warnEmbraceExpire		= mod:NewAnnounce("WarningEmbraceExpire", 2, 28732, nil, nil, nil, 28732)
local warnEmbraceExpired	= mod:NewFadesAnnounce(28732, 3)
local warnEnrageSoon		= mod:NewSoonAnnounce(28131, 3)
local warnEnrageNow			= mod:NewSpellAnnounce(28131, 4)

local specWarnEnrage		= mod:NewSpecialWarningDefensive(28131, nil, nil, nil, 3, 2)
local specWarnGTFO			= mod:NewSpecialWarningGTFO(28794, nil, nil, nil, 1, 8)

local timerEmbrace			= mod:NewBuffActiveTimer(30, 28732, nil, nil, nil, 6)
local timerEnrage			= mod:NewCDTimer(60, 28131, nil, nil, nil, 6)
local timerPoisonVolley		= mod:NewNextTimer(12, 54098, nil, nil, nil, 5)

mod.vb.enraged = false

local timerPoisonHail = mod:NewCDTimer(25, 372034)
local timerSplash = mod:NewCDTimer(9, 372042)
local timerAbsorb = mod:NewCDTimer(90, 372041)
local warnPoisonHail = mod:NewSpellAnnounce(372034, 2)
local warnSplash = mod:NewTargetAnnounce(372042, 3)
local warnAbsorb = mod:NewSpellAnnounce(372041, 3)
local specWarnSplash = mod:NewSpecialWarningMoveAway(372042, nil, nil, nil, 1, 2)
local specWarnInstant = mod:NewSpecialWarningYou(372035, nil, nil, nil, 1, 2)
local specWarnFire = mod:NewSpecialWarningYou(372036, nil, nil, nil, 1, 2)
local yellSplash = mod:NewYell(372042)

function mod:SplashTarget(target)
	if not target then return end
	warnSplash:Show(target)
	if target == UnitName("player") then
		specWarnSplash:Show()
		specWarnSplash:Play("runout")
		yellSplash:Yell()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if self:IsHeroic() and msg:find(L.AbsorbSlime, 1, true) then
		warnAbsorb:Show()
		timerAbsorb:Start()
	end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		self.vb.enraged = false
		timerEnrage:Start(70 - delay)
		warnEnrageSoon:Schedule(65 - delay)
		timerPoisonHail:Start(11 - delay)
		timerSplash:Start(8 - delay)
		timerAbsorb:Start(90 - delay)
		return
	end
	timerEnrage:Start(60)
	warnEnrageSoon:Schedule(55 - delay)
	timerPoisonVolley:Start(-delay)
	self.vb.enraged = false
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 372035 and args:IsPlayer() then
		specWarnInstant:Show()
	elseif args.spellId == 372036 and args:IsPlayer() then
		specWarnFire:Show()
	end
	if args:IsSpellID(28798, 54100) then
		self.vb.enraged = true
		if self:IsTanking("player", "boss1", nil, true) then
			specWarnEnrage:Show()
			specWarnEnrage:Play("defensive")
		else
			warnEnrageNow:Show()
		end
	elseif args:IsSpellID(28732, 54097)	and args:GetDestCreatureID() == 15953 then
		self:Embrace()
	elseif args:IsSpellID(28794, 54099) and args:IsPlayer() then
		specWarnGTFO:Show(args.spellName)
		specWarnGTFO:Play("watchfeet")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 372034 then
		warnPoisonHail:Show()
		timerPoisonHail:Start()
	elseif self:IsHeroic() and args:IsSpellID(28732, 54097, 373615) then
		self:Embrace()
	end
	if args:IsSpellID(28796, 54098) then
		timerPoisonVolley:Start(10)
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 15953 then
		warnEnrageSoon:Cancel()
		warnEmbraceExpire:Cancel()
		warnEmbraceExpired:Cancel()
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 372042 then
		timerSplash:Start()
		self:BossTargetScanner(args.sourceGUID, "SplashTarget", 0.1, 10)
	end
end

function mod:Embrace()
	if not self:AntiSpam(5, "embrace") then return end
	warnEmbraceExpire:Cancel()
	warnEmbraceExpired:Cancel()
	warnEnrageSoon:Cancel()
	timerEnrage:Stop()
	if self.vb.enraged or self:IsHeroic() then
		timerEnrage:Start(self:IsHeroic() and 70 or 60)
		warnEnrageSoon:Schedule(self:IsHeroic() and 65 or 45)
	end
	timerEmbrace:Start()
	warnEmbraceActive:Show()
	warnEmbraceExpire:Schedule(25)
	warnEmbraceExpired:Schedule(30)
	self.vb.enraged = false
end
