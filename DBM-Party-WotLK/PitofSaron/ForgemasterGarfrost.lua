local _, P = ...
local mod, L = P.New("ForgemasterGarfrost", 15, 36494)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68788",
	"SPELL_CREATE 68789 70851",
	"SPELL_AURA_APPLIED 70381 72930 68785 70335",
	"SPELL_AURA_APPLIED_DOSE 68786 70336",
	"CHAT_MSG_RAID_BOSS_WHISPER"
)

local warnForgeWeapon = mod:NewSpellAnnounce(68785, 2)
local warnDeepFreeze = mod:NewTargetAnnounce(70381, 2)
local warnSaroniteRock = mod:NewTargetAnnounce(68789, 3)

local specWarnSaroniteRock = mod:NewSpecialWarningYou(68789, nil, nil, nil, 1, 2)
local yellRock = mod:NewYellMe(68789)
local specWarnSaroniteRockNear = mod:NewSpecialWarningClose(68789, nil, nil, nil, 1, 2)
local specWarnPermafrost = mod:NewSpecialWarningStack(68786, nil, 9, nil, nil, 1, 2)

local timerSaroniteRockCD = mod:NewCDTimer(15.5, 68789, nil, nil, nil, 3)
local timerDeepFreezeCD = mod:NewCDTimer(19, 70381, nil, "Healer", 2, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerDeepFreeze = mod:NewTargetTimer(14, 70381, nil, false, 3, 5)

mod:AddSetIconOption("SetIconOnSaroniteRockTarget", 68789, true, 0, {8})
mod:AddBoolOption("AchievementCheck", false, "announce")

mod.vb.warnedfailed = false

function mod:OnCombatStart()
	self.vb.warnedfailed = false
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 68788 and self:AntiSpam(3, "rockTimer") then
		timerSaroniteRockCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(70381, 72930) then
		warnDeepFreeze:Show(args.destName)
		timerDeepFreeze:Start(args.destName)
		timerDeepFreezeCD:Start()
	elseif args:IsSpellID(68785, 70335) then
		warnForgeWeapon:Show()
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(68786, 70336) then
		local amount = args.amount or 1
		if amount >= 9 and args:IsPlayer() and self:AntiSpam(5) then
			specWarnPermafrost:Show(amount)
			specWarnPermafrost:Play("stackhigh")
		end
		if self.Options.AchievementCheck and not self.vb.warnedfailed then
			if amount == 9 or amount == 10 then
				SendChatMessage(L.AchievementWarning:format(args.destName, amount), "PARTY")
			elseif amount >= 11 then
				SendChatMessage(L.AchievementFailed:format(args.destName, amount), "PARTY")
				self.vb.warnedfailed = true
			end
		end
	end
end

function mod:SPELL_CREATE(args)
	if args:IsDestTypePlayer() and args.destName then
		self:OnSync("SaroniteRock", args.destName)
	elseif self:AntiSpam(3, "rockTimer") then
		timerSaroniteRockCD:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_WHISPER(msg)
	if msg:find(L.SaroniteRockThrow, 1, true) then
		self:SendSync("SaroniteRock", UnitName("player"))
	end
end

function mod:OnSync(msg, targetName)
	if msg ~= "SaroniteRock" or not self.inCombat or not targetName or targetName == "" then return end
	if not self:AntiSpam(3, "rockTarget") then return end
	if targetName == UnitName("player") then
		specWarnSaroniteRock:Show()
		specWarnSaroniteRock:Play("watchstep")
		yellRock:Yell()
	elseif self:CheckNearby(10, targetName) then
		specWarnSaroniteRockNear:Show(targetName)
		specWarnSaroniteRockNear:Play("watchstep")
	else
		warnSaroniteRock:Show(targetName)
	end
	if self.Options.SetIconOnSaroniteRockTarget then
		self:SetIcon(targetName, 8, 5)
	end
end
