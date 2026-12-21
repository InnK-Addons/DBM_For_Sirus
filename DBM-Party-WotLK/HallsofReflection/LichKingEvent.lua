local _, P = ...
local mod, L = P.New("LichKingEvent", 16)
mod:SetModelID(36954)
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

local WarnWave = mod:NewAnnounce("WarnWave", 2)

local addWaves = {
	[1] = { "6 "..L.Ghoul, "1 "..L.WitchDoctor },
	[2] = { "6 "..L.Ghoul, "2 "..L.WitchDoctor, "1 "..L.Abom },
	[3] = { "6 "..L.Ghoul, "2 "..L.WitchDoctor, "2 "..L.Abom },
	[4] = { "12 "..L.Ghoul, "3 "..L.WitchDoctor, "3 "..L.Abom },
}

local triggers = { L.Wave1, L.Wave2, L.Wave3, L.Wave4 }

function mod:CHAT_MSG_MONSTER_YELL(msg)
	for wave, trigger in ipairs(triggers) do
		if msg:find(trigger, 1, true) then
			WarnWave:Show(table.concat(addWaves[wave], ", "))
			return
		end
	end
end
