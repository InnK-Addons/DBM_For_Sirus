local addon = ...
local mod = DBM:NewMod("Snowman", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetZone(932)
mod:SetCreatureID(15866, 15869, 15837)
mod:SetModelID(15710)

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"CHAT_MSG_MONSTER_SAY",
	"CHAT_MSG_BG_SYSTEM_NEUTRAL"
)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 311798",
	"SPELL_AURA_REMOVED 311798",
	"SPELL_CAST_SUCCESS 311800",
	"UNIT_DIED",
	"UNIT_HEALTH"
)
local warnBall        = mod:NewTargetAnnounce(311877, 3)
local warnShield       = mod:NewStackAnnounce(311798, 3)
local warnOrbDied     = mod:NewAnnounce("OrbDiedCount", 3)
local warnOrbSoon     = mod:NewAnnounce("OrbSoon", 2)

local specWarnGuardSw = mod:NewSpecialWarningSwitch(302946, nil, nil, nil, 1, 2)
local specWarnOrbSw   = mod:NewSpecialWarningSwitch(52954, nil, nil, nil, 1, 2)
local specWarnBallYou = mod:NewSpecialWarningYou(311877, nil, nil, nil, 4, 2)
local yellBall        = mod:NewYell(311877)

local timerBallCD     = mod:NewCDTimer(60, 311877, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)

mod:AddBoolOption("PartySay", false)
local currentWave = 0
local History = false
local Hard = false
local shieldActive = false
local shieldStacks = 5
local Orbs = 0
local OrbsStack = 0

local warnedBalls = {
    Soon = false,
    [1] = false,
    [2] = false,
    [3] = false,
    [4] = false,
    [5] = false,
    [6] = false,
}

local SnowConfig = {
    Normal = {
        [18] = { 93, 90 },
        [19] = { 93, 90, 73, 70, 43, 40 },
        [20] = { 93, 90, 73, 70, 43, 40 },
        [21] = { 93, 90, 73, 70, 43, 40 },
        [22] = { 93, 90, 73, 70, 43, 40 },
        [23] = { 93, 90, 73, 70, 43, 40 },
        [24] = { 93, 90, 73, 70, 43, 40 },
        [25] = { 93, 90, 73, 70, 43, 40, 23, 20, 13, 10 },
    },
    Hard = {
        [1] = { 63, 60, 23, 20 },
        [2] = { 93, 90, 63, 60, 23, 20 },
        [3] = { 93, 90, 63, 60, 23, 20 },
        [4] = { 93, 90, 63, 60, 53, 50, 23, 20, 13, 10 },
        [5] = { 93, 90, 73, 70, 63, 60, 53, 50, 23, 20, 13, 10 },
        [6] = { 93, 90, 73, 70, 63, 60, 53, 50, 23, 20, 13, 10 },
    }
}

mod.vb.activeBoss = 0

local function Stages()
    if not Hard and (currentWave >= 20 or (currentWave > 6 and currentWave < 9)) then
        timerBallCD:Start(30)
    elseif Hard then
        timerBallCD:Start(30)
    end
end

function mod:SPELL_AURA_APPLIED(args)
    if args:IsSpellID(311798) then
        shieldActive = true
        shieldStacks = (History or Hard) and 25 or (currentWave >= 20 and 10 or 5)
        warnShield:Show(L.name, shieldStacks)
    end
end

function mod:SPELL_AURA_REMOVED(args)
    if args:IsSpellID(311798) then
        shieldActive = false
    end
end

function mod:CHAT_MSG_BG_SYSTEM_NEUTRAL(msg)
    if msg == L.End or msg:find(L.End) then
        self:Unschedule(Stages)
        timerBallCD:Stop()
        if self.inCombat then DBM:EndCombat(self) end
    end
end

function mod:SPELL_CAST_SUCCESS(args)
    if args:IsSpellID(311800) then
        if shieldActive and shieldStacks > 0 then
            shieldStacks = shieldStacks - 1
            warnShield:Show(L.name, shieldStacks)
        end
    end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, _, _, _, target)
    local name = msg:match(L.Ball)
    if name then
        target = (target and target ~= "" and target) or name
        if target == UnitName("player") then
            specWarnBallYou:Show()
            yellBall:Yell()
        else
            warnBall:Show(target)
        end
        if Hard then
            local Timer = 61 - currentWave
            timerBallCD:Start(Timer)
        else
            timerBallCD:Start()
        end
    elseif msg == L.Guard or msg:find(L.Guard) then
        specWarnGuardSw:Show()
    end
end

function mod:OnCombatEnd()
    Hard, History, shieldActive = false, false, false
    currentWave, Orbs, OrbsStack = 0, 0, 0
    table.wipe(warnedBalls)
end

function mod:CHAT_MSG_MONSTER_SAY(msg)
    if msg == L.Pull or msg:find(L.Pull) or msg == L.Pull2 then
        local text = select(3, GetWorldStateUIInfo(4))
        if not text then return end
        timerBallCD:Stop()
        Orbs = 0
        OrbsStack = 0
        for i in pairs(warnedBalls) do
            warnedBalls[i] = false
        end
        currentWave = tonumber(text:match(L.WaveLight)) or 0
        self:Unschedule(Stages)
        self:Schedule(0.1, Stages)
    end
end

function mod:UNIT_DIED(args)
    if self:GetCIDFromGUID(args.destGUID) == 15846 then
        if not History and Orbs > 0 then
            Orbs = Orbs - 1
            warnOrbDied:Show(Orbs)
            OrbsStack = Orbs
        end
    end
end

function mod:UNIT_HEALTH(uId)
    local id = self:GetUnitCreatureId(uId)
    if id ~= 15866 and id ~= 15869 and id ~= 15837 then return end
    if not self.combatInfo.killMobs[id] or self.vb.activeBoss ~= id then
        self.vb.activeBoss = id
        self:RegisterKill("kill", id)
    end
    Hard = id == 15869
    History = id == 15837

    local Mode = Hard and SnowConfig.Hard[currentWave] or SnowConfig.Normal[currentWave]
    if not Mode then return end

    local bossHP = DBM:GetBossHPByUnitID(uId)
    if not bossHP then return end

    for i, v in ipairs(Mode) do
        if not warnedBalls[i] and bossHP <= v then
            warnedBalls[i] = true
            if i % 2 == 1 then
                warnedBalls.Soon = true
                warnOrbSoon:Show()
            else
                if self.Options.PartySay and IsInGroup() then
                    SendChatMessage(L.KillSpirits, "PARTY")
                end
                Orbs = 5 + OrbsStack
                warnedBalls.Soon = false
                specWarnOrbSw:Show()
            end
            break
        end
    end
end
