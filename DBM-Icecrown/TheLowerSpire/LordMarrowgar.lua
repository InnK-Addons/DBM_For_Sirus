local addon = ...
local mod = DBM:NewMod("LordMarrowgar", addon, 1)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(36612)
mod:SetUsedIcons(1, 2, 3, 4, 5, 6, 7, 8)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 69076",
	"SPELL_AURA_REMOVED 69065 69076",
	"SPELL_CAST_START 69057 70826 72088 72089 69076",
	"SPELL_PERIODIC_DAMAGE",
	"SPELL_PERIODIC_MISSED",
	"SPELL_SUMMON 69062 72669 72670"
)

local preWarnWhirlwind		= mod:NewSoonAnnounce(69076, 3)
local warnBoneSpike			= mod:NewCastAnnounce(69057, 2)
local warnImpale			= mod:NewTargetAnnounce(72669, 3)

local specWarnColdflame		= mod:NewSpecialWarningMove(69146, nil, nil, nil, 1, 2)
local specWarnWhirlwind		= mod:NewSpecialWarningRun(69076, nil, nil, nil, 4, 2)

local timerBoneSpike		= mod:NewCDTimer(18, 69057, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerWhirlwindCD		= mod:NewCDTimer(90, 69076, nil, nil, nil, 2, nil, DBM_COMMON_L.MYTHIC_ICON)
local timerWhirlwind		= mod:NewBuffActiveTimer(20, 69076, nil, nil, nil, 6)

local timerBoneSpikeUp		= mod:NewCastTimer(69057)
local timerWhirlwindStart	= mod:NewCastTimer(3, 69076)

local soundBoneSpike		= mod:NewSound(69057)
local soundBoneStorm		= mod:NewSound(69076)

local berserkTimer			= mod:NewBerserkTimer(600)

mod:AddSetIconOption("SetIconOnImpale", 72669, true, false, {1, 2, 3, 4, 5, 6, 7, 8})

mod.vb.impaleIcon	= 8

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36612, "Lord Marrowgar")
	preWarnWhirlwind:Schedule(40-delay)
	timerWhirlwindCD:Start(45-delay)
	timerBoneSpike:Start(15-delay)
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 36612, "Lord Marrowgar",wipe)
	DBM.BossHealth:Clear()
end
function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 69076 then
		timerWhirlwindStart:Stop()
		specWarnWhirlwind:Show()
		specWarnWhirlwind:Play("justrun")
		timerWhirlwindCD:Start()
		preWarnWhirlwind:Schedule(85)
		if mod:IsDifficulty("heroic10", "heroic25") then
            timerWhirlwind:Start(30)
        elseif mod:IsDifficulty("normal25") then
            timerWhirlwind:Start(30)
            timerBoneSpike:Cancel()
        else
            timerWhirlwind:Start()
            timerBoneSpike:Cancel()
        end

	end
end

function mod:SPELL_AURA_REMOVED(args)
	local spellId = args.spellId
	if spellId == 69065 then
		if self.Options.SetIconOnImpale then
			self:RemoveIcon(args.destName)
		end
	elseif spellId == 69076 then
		timerWhirlwind:Cancel()

		if self:IsNormal() then
			timerBoneSpike:Start(15)
		end
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(69057, 70826, 72088, 72089) then
		warnBoneSpike:Show()
		timerBoneSpike:Start()
		timerBoneSpikeUp:Start()
		soundBoneSpike:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\Bone_Spike_cast.mp3")
	elseif args.spellId == 69076 then
		timerWhirlwindCD:Stop()
		local unit = self:GetUnitIdFromGUID(args.sourceGUID)
		local remaining
		if unit then
			local name, _, _, _, _, endTime = UnitCastingInfo(unit)
			if name == args.spellName and endTime then
				remaining = endTime / 1000 - GetTime()
			end
		end
		if not remaining or remaining > 0 then timerWhirlwindStart:Start(remaining) end
		soundBoneStorm:Play("Interface\\AddOns\\DBM-Core\\sounds\\RaidAbilities\\Bone_Storm_cast.mp3")
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 69146 or spellId == 70823 or spellId == 70824 or spellId == 70825) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnColdflame:Show()
		specWarnColdflame:Play("runaway")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(69062, 72669, 72670) then
		warnImpale:CombinedShow(0.3, args.sourceName)

		if self.Options.SetIconOnImpale then
			self:SetIcon(args.sourceName, self.vb.impaleIcon)
		end
		if self.vb.impaleIcon < 1 then
			self.vb.impaleIcon = 8
		end
		self.vb.impaleIcon = self.vb.impaleIcon - 1
	end
end
