local addon = ...
local mod = DBM:NewMod("Champions", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(34458, 34451, 34459, 34448, 34449, 34445, 34456, 34447, 34441, 34454, 34444, 34455, 34450, 34453, 34461, 34460, 34469, 34467, 34468, 34471, 34465, 34466, 34473, 34472, 34470, 34463, 34474, 34475)

mod:RegisterCombat("combat")
mod:RegisterKill("yell", L.AllianceVictory, L.HordeVictory)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 66017 68753 68754 68755 66020 68758 68757 68756 66115 66009 66008 66613 66007 66011 65793 65790 65816 68145 68146 68147 65820 68141 68139 68140 65947 65932 65931 66063 65983 65980 65544 65543 65545 65542 65860 66086 67974 67975 67976 66178 68759 68760 68761 65960 65961 66207 65880 65869",
	"SPELL_AURA_APPLIED 66010 65802 65801 65809 65927 65929 66054 65859 65857 65871 65878 65877",
	"SPELL_DAMAGE 65817 68142 68143 68144",
	"SPELL_MISSED 65817 68142 68143 68144",
	"UNIT_DIED"
)

if UnitFactionGroup("player") == "Alliance" then

	mod:SetBossHealthInfo(

		34458, L.Gorgrim,
		34451, L.Birana,
		34459, L.Erin,
		34448, L.Rujkah,
		34449, L.Ginselle,
		34445, L.Liandra,
		34456, L.Malithas,
		34447, L.Caiphus,
		34441, L.Vivienne,
		34454, L.Mazdinah,
		34444, L.Thrakgar,
		34455, L.Broln,
		34450, L.Harkzog,
		34453, L.Narrhok
	)
else

	mod:SetBossHealthInfo(

		34461, L.Tyrius,
		34460, L.Kavina,
		34469, L.Melador,
		34467, L.Alyssia,
		34468, L.Noozle,
		34471, L.Baelnor,
		34465, L.Velanaa,
		34466, L.Anthar,
		34473, L.Brienna,
		34472, L.Irieth,
		34470, L.Saamul,
		34463, L.Shaabad,
		34474, L.Serissa,
		34475, L.Shocuul
	)
end

local FACTION_ALLIANCE, FACTION_HORDE = FACTION_ALLIANCE, FACTION_HORDE

local warnChainsofIce		= mod:NewTargetNoFilterAnnounce(66020, 2)
local warnDeathgrip			= mod:NewTargetNoFilterAnnounce(66017, 2)

local warnHandofFreedom		= mod:NewTargetNoFilterAnnounce(66115, 2)
local warnHandofProt		= mod:NewTargetNoFilterAnnounce(66009, 3)
local warnHoJ				= mod:NewTargetNoFilterAnnounce(66613, 1)
local warnRepentance		= mod:NewTargetNoFilterAnnounce(66008, 1)
local warnDivineShield		= mod:NewSpellAnnounce(66010, 3)
local warnAvengingWrath		= mod:NewSpellAnnounce(66011, 3)

local warnIceBlock			= mod:NewSpellAnnounce(65802, 3)
local warnSheep				= mod:NewTargetNoFilterAnnounce(65801, 1, nil, false)
local warnBlink				= mod:NewSpellAnnounce(65793, 3)
local warnCounterspell		= mod:NewTargetNoFilterAnnounce(65790, 1)

local warnHellfire			= mod:NewSpellAnnounce(65816, 4)
local warnFear				= mod:NewTargetNoFilterAnnounce(65809, 1)
local warnDeathCoil			= mod:NewTargetNoFilterAnnounce(65820, 1)

local preWarnBladestorm 	= mod:NewSoonAnnounce(65947, 3)
local warnBladestorm		= mod:NewSpellAnnounce(65947, 4)
local warnCharge			= mod:NewTargetNoFilterAnnounce(65927, 2)
local warnRetaliation		= mod:NewSpellAnnounce(65932, 3)
local warnIntimidatingShout	= mod:NewSpellAnnounce(65931, 1)

local warnHeroism			= mod:NewSpellAnnounce(65983, 3)
local warnBloodlust			= mod:NewSpellAnnounce(65980, 3)
local warnEarthShield		= mod:NewTargetNoFilterAnnounce(66063, 3)
local warnHex				= mod:NewTargetNoFilterAnnounce(66054, 1)

local warnDispersion		= mod:NewSpellAnnounce(65544, 3)
local warnPsychicScream		= mod:NewSpellAnnounce(65543, 1)
local warnPsychicHorror		= mod:NewTargetNoFilterAnnounce(65545, 1)
local warnSilence			= mod:NewTargetNoFilterAnnounce(65542, 1)

local warnBarkskin			= mod:NewSpellAnnounce(65860, 3)
local warnTranquility		= mod:NewSpellAnnounce(66086, 4)
local warnEntanglingRoots	= mod:NewTargetNoFilterAnnounce(65857, 1)
local warnCyclone			= mod:NewTargetNoFilterAnnounce(65859, 1, nil, false)

local warnShadowstep		= mod:NewSpellAnnounce(66178, 2)
local warnBlind				= mod:NewTargetNoFilterAnnounce(65960, 1)
local warnCloakOfShadows	= mod:NewSpellAnnounce(65961, 3)

local warnDeterrence		= mod:NewSpellAnnounce(65871, 3)
local warnWingClip			= mod:NewTargetNoFilterAnnounce(66207, 1)
local warnWyvernSting		= mod:NewTargetNoFilterAnnounce(65878, 1)
local warnFrostTrap			= mod:NewSpellAnnounce(65880, 3)
local warnDisengage			= mod:NewSpellAnnounce(65869, 3)

local specWarnHellfire		= mod:NewSpecialWarningMove(65816, nil, nil, nil, 1, 2)
local specWarnHandofProt	= mod:NewSpecialWarningDispel(66009, "RemoveInvulnerabilities", nil, nil, 1, 2)
local specWarnDivineShield	= mod:NewSpecialWarningDispel(66010, "RemoveInvulnerabilities", nil, nil, 1, 2)
local specWarnIceBlock		= mod:NewSpecialWarningDispel(65802, "RemoveInvulnerabilities", nil, nil, 1, 2)
local specWarnHandofFreedom	= mod:NewSpecialWarningDispel(68758, "MagicDispeller", nil, nil, 1, 2)
local specWarnTranquility 	= mod:NewSpecialWarningInterrupt(66086)
local specWarnEarthShield	= mod:NewSpecialWarningDispel(66063, "MagicDispeller")
local specWarnAvengingWrath = mod:NewSpecialWarningDispel(66011, "MagicDispeller")
local specWarnBloodlust 	= mod:NewSpecialWarningDispel(65980, "MagicDispeller", nil, nil, 1, 2)
local specWarnHeroism 		= mod:NewSpecialWarningDispel(65983, "MagicDispeller", nil, nil, 1, 2)

local timerBladestorm		= mod:NewBuffActiveTimer(8, 65947, nil, nil, nil, 2)
local timerShadowstepCD		= mod:NewCDTimer(30, 66178, nil, nil, nil, 3)
local timerBlindCD			= mod:NewCDTimer(120, 65960)
local timerDeathgripCD		= mod:NewCDTimer(35, 66017, nil, nil, nil, 3)
local timerBladestormCD		= mod:NewCDTimer(90, 65947, nil, nil, nil, 2)
local timerFrostTrapCD		= mod:NewCDTimer(30, 65880)
local timerDisengageCD		= mod:NewCDTimer(30, 65869)
local timerPsychicScreamCD	= mod:NewCDTimer(30, 65543)
local timerBlinkCD			= mod:NewCDTimer(15, 65793)
local timerHoJCD			= mod:NewCDTimer(40, 66613)
local timerRepentanceCD		= mod:NewCDTimer(60, 66008)
local timerHoPCD 			= mod:NewCDTimer(300, 66009)
local timerSilenceCD		= mod:NewCDTimer(45, 65542)
local timerHeroismCD		= mod:NewCDTimer(300, 65983)
local timerBloodlustCD		= mod:NewCDTimer(300, 65980)

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId

	if args:IsSpellID(66017, 68753, 68754, 68755) and args:IsDestTypePlayer() then
		warnDeathgrip:Show(args.destName)
		if self:IsDifficulty("heroic25") then
			timerShadowstepCD:Start(20)
		else
			timerShadowstepCD:Start()
		end
	elseif spellId == 66020 and args:IsDestTypePlayer() then
		warnChainsofIce:Show(args.destName)

	elseif args:IsSpellID(68758, 68757, 68756, 66115) and not args:IsDestTypePlayer() then
		warnHandofFreedom:Show(args.destName)
		specWarnHandofFreedom:Show(args.destName)
		specWarnHandofFreedom:Play("dispelboss")
	elseif spellId == 66009 then
		warnHandofProt:Show(args.destName)
		specWarnHandofProt:Show(args.destName)
		specWarnHandofProt:Play("dispelboss")
		timerHoPCD:Start()
	elseif spellId == 66008 then
		warnRepentance:Show(args.destName)
		timerRepentanceCD:Start()
	elseif args:IsSpellID(66613, 66007) then
		warnHoJ:Show(args.destName)
		timerHoJCD:Start()
	elseif spellId == 66011 then
		warnAvengingWrath:Show()
		specWarnAvengingWrath:Show(args.sourceName)

	elseif spellId == 65793 then
		warnBlink:Show()
		timerBlinkCD:Start()
	elseif spellId == 65790 then
		warnCounterspell:Show(args.destName)

	elseif args:IsSpellID(65816, 68145, 68146, 68147) then
		warnHellfire:Show()
	elseif args:IsSpellID(65820, 68141, 68139, 68140) then
		warnDeathCoil:Show(args.destName)

	elseif spellId == 65947 then
		warnBladestorm:Show()
		timerBladestorm:Start()
		timerBladestormCD:Start()
		preWarnBladestorm:Schedule(85)
		elseif spellId == 65932 then
		warnRetaliation:Show()
	elseif spellId == 65931 then
		warnIntimidatingShout:Show()

	elseif spellId == 66063 then
		warnEarthShield:Show(args.destName)
		specWarnEarthShield:Show(args.destName)
	elseif spellId == 65983 then
		warnHeroism:Show()
		specWarnHeroism:Show(FACTION_ALLIANCE)
		specWarnHeroism:Play("dispelboss")
		timerHeroismCD:Start()
	elseif spellId == 65980 then
		warnBloodlust:Show()
		specWarnBloodlust:Show(FACTION_HORDE)
		specWarnBloodlust:Play("dispelboss")
		timerBloodlustCD:Start()

	elseif spellId == 65544 then
		warnDispersion:Show()
	elseif spellId == 65543 then
		warnPsychicScream:Show()
	elseif spellId == 65545 then
		warnPsychicHorror:Show(args.destName)
	elseif spellId == 65542 then
		warnSilence:Show(args.destName)
		timerSilenceCD:Start()

	elseif spellId == 65860 then
		warnBarkskin:Show()
	elseif args:IsSpellID(66086, 67974, 67975, 67976) then
		warnTranquility:Show()
		specWarnTranquility:Show(args.sourceName)

	elseif args:IsSpellID(66178, 68759, 68760, 68761) then
		warnShadowstep:Show()
		if self:IsDifficulty("heroic25") then
			timerShadowstepCD:Start(20)
		else
			timerShadowstepCD:Start()
		end
	elseif spellId == 65960 then
		warnBlind:Show(args.destName)
		timerBlindCD:Start()
	elseif spellId == 65961 then
		warnCloakOfShadows:Show()

	elseif spellId == 66207 then
		warnWingClip:Show(args.destName)
	elseif spellId == 65880 then
		warnFrostTrap:Show()
		timerFrostTrapCD:Start()
	elseif spellId == 65869 then
		warnDisengage:Show()
		timerDisengageCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId

	if spellId == 66010 then
		warnDivineShield:Show()
		specWarnDivineShield:Show(args.destName)
		specWarnDivineShield:Play("dispelboss")

	elseif spellId == 65802 then
		warnIceBlock:Show()
		specWarnIceBlock:Show(args.sourceName)
	elseif spellId == 65801 and args:IsDestTypePlayer() then
		warnSheep:Show(args.destName)

	elseif spellId == 65809 then
		warnFear:Show(args.destName)

	elseif args:IsSpellID(65927, 65929) then
		warnCharge:Show(args.destName)

	elseif spellId == 66054 then
		warnHex:Show(args.destName)

	elseif spellId == 65859 and args:IsDestTypePlayer() then
		warnCyclone:Show(args.destName)
	elseif spellId == 65857 then
		warnEntanglingRoots:Show(args.destName)

	elseif spellId == 65871 then
		warnDeterrence:Show()
	elseif args:IsSpellID(65878, 65877) then
		warnWyvernSting:Show(args.destName)
	end
end

function mod:SPELL_DAMAGE(_, sourceName, _, destGUID, _, _, spellId)
	if (spellId == 65817 or spellId ==  68142 or spellId == 68143 or spellId == 68144) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnHellfire:Show(sourceName)
		specWarnHellfire:Play("runaway")
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 34472 or cid == 34454 then
		timerShadowstepCD:Cancel()
		timerBlindCD:Cancel()
		DBM.BossHealth:RemoveBoss(34472)
		DBM.BossHealth:RemoveBoss(34454)
	elseif cid == 34458 or cid == 34461 then
		timerDeathgripCD:Cancel()
		DBM.BossHealth:RemoveBoss(34458)
		DBM.BossHealth:RemoveBoss(34461)
	elseif cid == 34475 or cid == 34453 then
		timerBladestormCD:Cancel()
		preWarnBladestorm:Cancel()
		DBM.BossHealth:RemoveBoss(34475)
		DBM.BossHealth:RemoveBoss(34453)
	elseif cid == 34460 or cid == 34451 then
		DBM.BossHealth:RemoveBoss(34460)
		DBM.BossHealth:RemoveBoss(34451)
	elseif cid == 34469 or cid == 34459 then
		DBM.BossHealth:RemoveBoss(34469)
		DBM.BossHealth:RemoveBoss(34459)
	elseif cid == 34467 or cid == 34448 then
		timerFrostTrapCD:Cancel()
		timerDisengageCD:Cancel()
		DBM.BossHealth:RemoveBoss(34467)
		DBM.BossHealth:RemoveBoss(34448)
	elseif cid == 34468 or cid == 34449 then
		timerBlinkCD:Cancel()
		DBM.BossHealth:RemoveBoss(34468)
		DBM.BossHealth:RemoveBoss(34449)
	elseif cid == 34465 or cid == 34445 then
		timerHoJCD:Cancel()
		timerHoPCD:Cancel()
		DBM.BossHealth:RemoveBoss(34465)
		DBM.BossHealth:RemoveBoss(34445)
	elseif cid == 34471 or cid == 34456 then
		timerHoJCD:Cancel()
		timerRepentanceCD:Cancel()
		timerHoPCD:Cancel()
		DBM.BossHealth:RemoveBoss(34471)
		DBM.BossHealth:RemoveBoss(34456)
	elseif cid == 34466 or cid == 34447 then
		timerPsychicScreamCD:Cancel()
		DBM.BossHealth:RemoveBoss(34466)
		DBM.BossHealth:RemoveBoss(34447)
	elseif cid == 34473 or cid == 34441 then
		timerPsychicScreamCD:Cancel()
		timerSilenceCD:Cancel()
		DBM.BossHealth:RemoveBoss(34473)
		DBM.BossHealth:RemoveBoss(34441)
	elseif cid == 34463 or cid == 34455 then
		if cid == 34463 then
			timerHeroismCD:Cancel()
		else
			timerBloodlustCD:Cancel()
		end
		DBM.BossHealth:RemoveBoss(34463)
		DBM.BossHealth:RemoveBoss(34455)
	elseif cid == 34470 or cid == 34444 then
		if cid == 34470 then
			timerHeroismCD:Cancel()
		else
			timerBloodlustCD:Cancel()
		end
		DBM.BossHealth:RemoveBoss(34470)
		DBM.BossHealth:RemoveBoss(34444)
	elseif cid == 34474 or cid == 34450 then
		DBM.BossHealth:RemoveBoss(34474)
		DBM.BossHealth:RemoveBoss(34450)
	end
end
