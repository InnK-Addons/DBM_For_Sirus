local L
local LDB = DBM_CORE_L

L = DBM:GetModLocalization("Attumen")

L:SetGeneralLocalization{
	name = "Attumen the Huntsman"
}

L:SetMiscLocalization{
	DBM_ATH_YELL_1		= "Come Midnight, let's disperse this petty rabble!",
	KillAttumen			= "Always knew... someday I would become... the hunted."
}

L = DBM:GetModLocalization("Moroes")

L:SetGeneralLocalization{
	name = "Moroes"
}

L:SetWarningLocalization{
	DBM_MOROES_VANISH_FADED	= "Vanish faded"
}

L:SetOptionLocalization{
	DBM_MOROES_VANISH_FADED	= "Show vanish fade warning"
}

L:SetMiscLocalization{
	DBM_MOROES_YELL_START	= "Hm, unannounced visitors. Preparations must be made..."
}

L = DBM:GetModLocalization("Maiden")

L:SetGeneralLocalization{
	name = "Maiden of Virtue"
}

L:SetOptionLocalization{
	RangeFrame			= "Show range frame (10)"
}

L = DBM:GetModLocalization("RomuloAndJulianne")

L:SetGeneralLocalization{
	name = "Romulo and Julianne"
}

L:SetWarningLocalization{
	warningPosion	= "%s on >%s< (%d)",
}

L:SetTimerLocalization{
	TimerCombatStart	= "Combat starts"
}

L:SetOptionLocalization{
	TimerCombatStart	= "Show time for start of combat",
	warningPosion	= LDB.AUTO_ANNOUNCE_OPTIONS.spell:format(30830, GetSpellInfo(30830) or "unknown")
}

L:SetMiscLocalization{
	Event				= "Tonight... we explore a tale of forbidden love!",
	RJ_Pull				= "What devil art thou, that dost torment me thus?",
	DBM_RJ_PHASE2_YELL	= "Come, gentle night; and give me back my Romulo!",
	Romulo				= "Romulo",
	Julianne			= "Julianne"
}

L = DBM:GetModLocalization("BigBadWolf")

L:SetGeneralLocalization{
	name = "The Big Bad Wolf"
}

L:SetOptionLocalization{
	RRHIcon		= LDB.AUTO_ICONS_OPTION_TARGETS:format(30753)
}

L:SetMiscLocalization{
	DBM_BBW_YELL_1			= "The better to own you with!"
}

L = DBM:GetModLocalization("Curator")

L:SetGeneralLocalization{
	name = "The Curator"
}

L:SetOptionLocalization{
	RangeFrame			= "Show range frame (10)"
}

L:SetMiscLocalization{
	DBM_CURA_YELL_PULL		= "The Menagerie is for guests only.",
	DBM_CURA_YELL_OOM		= "Your request cannot be processed."
}

L = DBM:GetModLocalization("TerestianIllhoof")

L:SetGeneralLocalization{
	name = "Terestian Illhoof"
}

L:SetMiscLocalization{
	DBM_TI_YELL_PULL		= "Ah, you're just in time. The rituals are about to begin!",
	Kilrek					= "Kil'rek",
	DChains					= "Demon Chains"
}

L = DBM:GetModLocalization("Aran")

L:SetGeneralLocalization{
	name = "Shade of Aran"
}

L:SetWarningLocalization{
	DBM_ARAN_DO_NOT_MOVE	= "Flame Wreath - Do not move!"
}

L:SetTimerLocalization{
	timerSpecial			= "Special ability CD"
}

L:SetOptionLocalization{
	timerSpecial			= "Show timer for special ability cooldown",
	DBM_ARAN_DO_NOT_MOVE	= "Show special warning for $spell:30004",
	ElementalIcons			= "Set icons on $spell:37053",
	WreathIcons				= LDB.AUTO_ICONS_OPTION_TARGETS:format(29946)
}

L = DBM:GetModLocalization("Netherspite")

L:SetGeneralLocalization{
	name = "Netherspite"
}

L:SetWarningLocalization{
	DBM_NS_WARN_PORTAL_SOON	= "Portal Phase in 5",
	DBM_NS_WARN_BANISH_SOON	= "Banish Phase in 5",
	warningPortal			= "Portal Phase",
	warningBanish			= "Banish Phase"
}

L:SetTimerLocalization{
	timerPortalPhase	= "Portal Phase",
	timerBanishPhase	= "Banish Phase"
}

L:SetOptionLocalization{
	DBM_NS_WARN_PORTAL_SOON	= "Show pre-warning for Portal phase",
	DBM_NS_WARN_BANISH_SOON	= "Show pre-warning for Banish phase",
	warningPortal			= "Show warning for Portal phase",
	warningBanish			= "Show warning for Banish phase",
	timerPortalPhase		= "Show timer for Portal Phase duration",
	timerBanishPhase		= "Show timer for Banish Phase duration"
}

L:SetMiscLocalization{
	DBM_NS_EMOTE_PHASE_2	= "%s goes into a nether-fed rage!",
	DBM_NS_EMOTE_PHASE_1	= "%s cries out in withdrawal, opening gates to the nether."
}

L = DBM:GetModLocalization("Prince")

L:SetGeneralLocalization{
	name = "Prince Malchezaar"
}

L:SetMiscLocalization{
	DBM_PRINCE_YELL_PULL	= "Madness has brought you here to me. I shall be your undoing!",
	DBM_PRINCE_YELL_P2		= "Simple fools! Time is the fire in which you'll burn!",
	DBM_PRINCE_YELL_P3		= "How can you hope to stand against such overwhelming power?",
	DBM_PRINCE_YELL_INF1	= "All realities, all dimensions are open to me!",
	DBM_PRINCE_YELL_INF2	= "You face not Malchezaar alone, but the legions I command!"
}

L = DBM:GetModLocalization("Nightbane")

L:SetGeneralLocalization{
	name = "Nightbane"
}

L:SetWarningLocalization{
	DBM_NB_DOWN_WARN 		= "Ground Phase in 15 sec",
	DBM_NB_DOWN_WARN2 		= "Ground Phase in 5 sec",
	DBM_NB_AIR_WARN			= "Air Phase"
}

L:SetTimerLocalization{
	timerNightbane			= "Nightbane incoming",
	timerAirPhase			= "Air Phase"
}

L:SetOptionLocalization{
	SetIconOnPyromancer     = "Set icons on Pyromancers",
	AnnouncePyromancerIcons = "Announce Pyromancers",
	DBM_NB_AIR_WARN			= "Show warning for Air Phase",
	PrewarnGroundPhase		= "Show pre-warnings for Ground Phase",
	timerNightbane			= "Show timer for Nightbane summon",
	timerAirPhase			= "Show timer for Air Phase duration"
}

L:SetMiscLocalization{
	PyromancerIconSet       = "Pyromancer icon {rt%d} set on %s",
	DBM_NB_EMOTE_PULL		= "An ancient being awakens in the distance...",
	DBM_NB_YELL_PULL		= "What fools! I shall bring a quick end to your suffering!",
	DBM_NB_YELL_AIR			= "Miserable vermin. I shall exterminate you from the air!",
	DBM_NB_YELL_GROUND		= "Enough! I shall land and crush you myself!",
	DBM_NB_YELL_GROUND2		= "Insects! Let me show you my strength up close!"
}

L = DBM:GetModLocalization("Oz")

L:SetGeneralLocalization{
	name = "Wizard of Oz"
}

L:SetOptionLocalization{
	AnnounceBosses			= "Show warnings for boss spawns",
	ShowBossTimers			= "Show timers for boss spawns",
	DBM_OZ_OPTION_1			= "Show range check frame in phase 2"
}

local actors = {
	DBM_OZ_WARN_TITO		= "Tito",
	DBM_OZ_WARN_ROAR		= "Roar",
	DBM_OZ_WARN_STRAWMAN	= "Strawman",
	DBM_OZ_WARN_TINHEAD		= "Tinhead",
	DBM_OZ_WARN_CRONE		= "The Crone",
}
L:SetWarningLocalization(actors)
L:SetTimerLocalization(actors)

L:SetMiscLocalization{
	DBM_OZ_YELL_DOROTHEE	= "Oh Tito, we simply must find a way home! The old wizard could be our only hope! Strawman, Roar, Tinhead, will you - wait... oh golly, look we have visitors!",
	DBM_OZ_YELL_ROAR		= "I'm not afraid a' you! Do you wanna' fight? Huh, do ya'? C'mon! I'll fight ya' with both paws behind my back!",
	DBM_OZ_YELL_STRAWMAN	= "Now what should I do with you? I simply can't make up my mind.",
	DBM_OZ_YELL_TINHEAD		= "I could really use a heart. Say, can I have yours?",
	DBM_OZ_YELL_CRONE		= "Woe to each and every one of you, my pretties!"
}

L = DBM:GetModLocalization("Shadikith")

L:SetGeneralLocalization{
	name = "Shadikith the Glider"
}

L = DBM:GetModLocalization("Hyakiss")

L:SetGeneralLocalization{
	name = "Hyakiss the Lurker"
}

L = DBM:GetModLocalization("Rokad")

L:SetGeneralLocalization{
	name = "Rokad the Ravager"
}

L = DBM:GetModLocalization("Attumen")

L:SetOptionLocalization({
	InvIcons = "Mark $spell:305252 targets"
})

L = DBM:GetModLocalization("Moroes")

L:SetTimerLocalization({
	Phase2 = "Phase 2"
})

L:SetOptionLocalization({
	Phase2 = "Show timer for Phase 2",
	MarkIcon = "Mark $spell:305470 targets"
})

L = DBM:GetModLocalization("Maiden")

L:SetOptionLocalization({
	HealthFrame = "Show boss health and remaining shield"
})

L:SetMiscLocalization({
	Heroic = "Heroic",
	Normal = "Normal"
})

L = DBM:GetModLocalization("Curator")

L:SetWarningLocalization({
	WarnUnstableTar = "Unstable Energy on >%s<"
})

L:SetTimerLocalization({
	TimerRunesBam = "Rune explosion"
})

L:SetOptionLocalization({
	WarnUnstableTar = "Show warning for Unstable Energy on >target<",
	TimerRunesBam = "Show timer for Rune explosion"
})

L = DBM:GetModLocalization("Aran")

L:SetWarningLocalization({
	SpecWarnFreeze = "You are about to freeze!",
	WarnFreeze = "%s is frozen!"
})

L:SetTimerLocalization({
	TimerSpecialHeroic = "Next special ability"
})

L:SetOptionLocalization({
	TimerSpecialHeroic = "Show timer for Next special ability",
	SpecWarnFreeze = "Show warning for You are about to freeze!",
	WarnFreeze = "Show warning for target is frozen!"
})

L:SetMiscLocalization({
	Familliar = "Familiar"
})

L = DBM:GetModLocalization("Netherspite")

L:SetTimerLocalization({
	TimerGates = "Green beams",
	TimerGhostPhase = "Ghost phase",
	TimerRepentance = "Repentance",
	TimerPortals = "Portals",
	TimerNormalPhase = "Normal phase",
	TimerNextVoid = "Next void zone"
})

L:SetOptionLocalization({
	TimerNextVoid = "Show timer for Next void zone",
	TimerGates = "Show timer for Green beams",
	TimerGhostPhase = "Show timer for Ghost phase",
	TimerRepentance = "Show timer for Repentance",
	TimerPortals = "Show timer for Portals",
	TimerNormalPhase = "Show timer for Normal phase",
	specWarnVoid = "Special warning for $spell:28865"
})

L = DBM:GetModLocalization("Prince")

L:SetWarningLocalization({
	WarnNextPhaseSoon = "Phase %s"
})

L:SetOptionLocalization({
	WarnNextPhaseSoon = "Show warning for Phase target",
	AnnouncePorch = "Announce $spell:305429 targets to the raid"
})

L:SetMiscLocalization({
	FlameWorld = "Firelands",
	IceWorld = "Frozen wasteland",
	BlackForest = "Black Forest",
	Porch = "Vengeful Corruption {rt%d} on %s",
	LastPhase = "Final phase"
})

L = DBM:GetModLocalization("Zluker")

L:SetGeneralLocalization({
	name = "Zluker"
})

L:SetMiscLocalization({
	YellZluker = "Together we are unstoppable!",
	YellPull = "Our play... Zluker!"
})

L = DBM:GetModLocalization("Chess")

L:SetGeneralLocalization({
	name = "Chess Event"
})

L = DBM:GetModLocalization("Chess")
L:SetMiscLocalization({EchoCheats = "Echo of Medivh cheats"})
L:SetTimerLocalization({timerCheat = "Next cheat"})
L:SetOptionLocalization({timerCheat = "Next cheat"})
