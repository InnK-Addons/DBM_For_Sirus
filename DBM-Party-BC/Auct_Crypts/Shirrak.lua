local _, BC = ...
local mod, L = BC.New("Shirrak", 7, 18371)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 32264",
	"SPELL_CAST_SUCCESS 39382 36383 32265",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local target = mod:NewTargetAnnounce(32300, 3)
local dodge = mod:NewSpecialWarningDodge(32300, nil, nil, nil, 1, 2)
local suppression = mod:NewCDTimer(3.3, 32264, nil, nil, nil, 1)
local bite = mod:NewCDTimer(10, 39382, nil, nil, nil, 1)
local focus = mod:NewCDTimer(15, 32300, nil, nil, nil, 3)
local attraction = mod:NewCDTimer(30, 32265, nil, nil, nil, 1)

function mod:OnCombatStart(delay)
	BC.Open(suppression, 3.3, delay)
	BC.Open(bite, 10, delay)
	BC.Open(focus, 15, delay)
	BC.Open(attraction, 30, delay)
end

function mod:SPELL_AURA_APPLIED()
	if self:AntiSpam(1, 1) then suppression:Start() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 32265 then
		attraction:Start()
	else
		bite:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, sender, _, _, name)
	if sender ~= L.name and not msg:find(L.Focus, 1, true) then return end
	if not name or name == "" then name = msg:match(L.FocusTarget) end
	if not name or not self:AntiSpam(2, 2) then return end
	focus:Start()
	if name == UnitName("player") then
		dodge:Show()
		dodge:Play("watchstep")
	else
		target:Show(name)
	end
end
