local addon = ...
local mod = DBM:NewMod("Horsemen", addon, 4)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16063, 16064, 16065, 30549)

mod:RegisterCombat("combat", 16063, 16064, 16065, 30549)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 28884 57467 373308 373311 373317",
	"SPELL_CAST_SUCCESS 28832 28833 28834 28835 28883 53638 57466 32455 28863",
	"SPELL_AURA_APPLIED 29061 373307",
	"SPELL_AURA_REMOVED 29061",
	"SPELL_AURA_APPLIED_DOSE 28832 28833 28834 28835",
	"UNIT_DIED"
)

local warnMarkSoon				= mod:NewAnnounce("WarningMarkSoon", 1, 28835, false, nil, nil, 28835)
local warnMeteor				= mod:NewSpellAnnounce(57467, 4)
local warnVoidZone				= mod:NewTargetNoFilterAnnounce(28863, 3)
local warnHolyWrath				= mod:NewTargetNoFilterAnnounce(28883, 3, nil, false)
local warnBoneBarrier			= mod:NewTargetNoFilterAnnounce(29061, 2)

local specWarnMarkOnPlayer		= mod:NewSpecialWarning("SpecialWarningMarkOnPlayer", nil, nil, nil, 1, 6, nil, nil, 28835)
local specWarnVoidZone			= mod:NewSpecialWarningYou(28863, nil, nil, nil, 1, 2)
local yellVoidZone				= mod:NewYell(28863)

local timerLadyMark				= mod:NewNextTimer(16, 28833, nil, nil, nil, 3)
local timerZeliekMark			= mod:NewNextTimer(16, 28835, nil, nil, nil, 3)
local timerBaronMark			= mod:NewNextTimer(15, 28834, nil, nil, nil, 3)
local timerThaneMark			= mod:NewNextTimer(15, 28832, nil, nil, nil, 3)
local timerMeteorCD				= mod:NewCDTimer(15, 57467, nil, nil, nil, 3)

local timerHolyWrathCD			= mod:NewCDTimer(13, 28883, nil, nil, nil, 3)
local timerBoneBarrier			= mod:NewTargetTimer(20, 29061, nil, nil, nil, 5)

mod:AddRangeFrameOption("12")

mod:SetBossHealthInfo(
	16064, L.Korthazz,
	30549, L.Rivendare,
	16065, L.Blaumeux,
	16063, L.Zeliek
)

mod.vb.markCount = 0

local warnChains = mod:NewTargetAnnounce(373307, 3)
local timerChains = mod:NewCDTimer(50, 373307)
local timerSkull = mod:NewCastTimer(15, 373308)
local timerFlurry = mod:NewCastTimer(15, 373311)
local timerFlurryCD = mod:NewCDTimer(50, 373311)
local specWarnFlurry = mod:NewSpecialWarningSpell(373311, nil, nil, nil, 2, 2)

local function MeteorCast(self)
	self:Unschedule(MeteorCast)
	timerMeteorCD:Start()
	self:Schedule(15, MeteorCast, self)
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerChains:Start(35 - delay)
		timerFlurryCD:Start(67 - delay)
	end
	self.vb.markCount = 0
	local firstMark = self:IsHeroic() and 33 or 15
	timerLadyMark:Start((self:IsHeroic() and 33 or 16) - delay)
	timerZeliekMark:Start((self:IsHeroic() and 33 or 16) - delay)
	timerBaronMark:Start(firstMark - delay)
	timerThaneMark:Start(firstMark - delay)
	warnMarkSoon:Schedule(firstMark - delay - 3)
	timerMeteorCD:Start((self:IsHeroic() and 20 or 15) - delay)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(12)
	end
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373308 then
		timerSkull:Start()
	elseif args.spellId == 373311 then
		timerFlurry:Start()
		timerFlurryCD:Start()
		specWarnFlurry:Show()
	end
	if args:IsSpellID(28884, 57467, 373317) then
		warnMeteor:Show()
		MeteorCast(self)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if args:IsSpellID(28832, 28833, 28834, 28835) and self:AntiSpam(5, spellId) then
		self.vb.markCount = self.vb.markCount + 1
		if spellId == 28833 then
			timerLadyMark:Start(15)
		elseif spellId == 28835 then
			timerZeliekMark:Start(15)
		elseif spellId == 28834 then
			timerBaronMark:Start()
		elseif spellId == 28832 then
			timerThaneMark:Start()
		end
		warnMarkSoon:Schedule(12)
	elseif args.spellId == 28863 then

		if args:IsPlayer() then
			specWarnVoidZone:Show()
			specWarnVoidZone:Play("targetyou")
			yellVoidZone:Yell()
		elseif self:CheckNearby(12, args.destName) then
			warnVoidZone:Show(args.destName)
		end
	elseif args:IsSpellID(28883, 53638, 57466, 32455) then
		warnHolyWrath:Show(args.destName)
		timerHolyWrathCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373307 then
		warnChains:CombinedShow(0.3, args.destName)
		if self:AntiSpam(3, "chains") then timerChains:Start() end
	end
	if args.spellId == 29061 then
		warnBoneBarrier:Show(args.destName)
		timerBoneBarrier:Start(20, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 29061 then
		timerBoneBarrier:Stop(args.destName)
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(28832, 28833, 28834, 28835) and args:IsPlayer() then
		local amount = args.amount or 1
		if amount >= 4 then
			specWarnMarkOnPlayer:Show(args.spellName, amount)
			specWarnMarkOnPlayer:Play("stackhigh")
		end
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 16064 then
		timerThaneMark:Cancel()
		timerMeteorCD:Cancel()
		self:Unschedule(MeteorCast)
	elseif cid == 30549 then
		timerBaronMark:Cancel()
	elseif cid == 16065 then
		timerLadyMark:Cancel()
	elseif cid == 16063 then
		timerZeliekMark:Cancel()
	end
end
