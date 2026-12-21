local _, BC = ...
local mod = BC.New("546", 10, 18732)
mod:SetModelScale(0.7)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 33563",
	"SPELL_AURA_APPLIED 33563 38791 30231",
	"SPELL_AURA_REMOVED 38791 30231"
)

local draw = mod:NewSpellAnnounce(33563, 3)
local teleport = mod:NewNextTimer(37, 33563, nil, nil, nil, 6)
local banish = mod:NewTargetAnnounce(38791, 3)
local duration = mod:NewTargetTimer(8, 38791, nil, nil, nil, 3)
local cooldown = mod:NewCDTimer(16, 38791, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(teleport, 40, delay)
end

function mod:SPELL_CAST_SUCCESS()
	if not self:AntiSpam(3, 1) then return end
	draw:Show()
	teleport:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 33563 then
		self:SPELL_CAST_SUCCESS()
	else
		banish:Show(args.destName)
		duration:Start(nil, args.destName)
		cooldown:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	duration:Stop(args.destName)
end
