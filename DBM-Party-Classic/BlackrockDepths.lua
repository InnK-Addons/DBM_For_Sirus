local _, Classic = ...

Classic.Track(369, 2, 228, 9018)

Classic.Track(370, 2, 228, 9025)

Classic.Track(371, 2, 228, 9319)

do
	local mod = Classic.New(372, 2, 228)

	mod:SetCreatureID(9028, 9031, 9029, 9030, 9032, 9027)

	mod:SetBossHPInfoToHighest()

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"UNIT_DIED"
	)

	function mod:OnCombatStart()
		self.vb.bossLeft = 1
		self.numBoss = 1
	end

	function mod:UNIT_DIED(args)
		local cid = self:GetCIDFromGUID(args.destGUID)

		if cid == 9028 or cid == 9031 or cid == 9029 or cid == 9030 or cid == 9032 or cid == 9027 then

				DBM:EndCombat(self)

		end
	end
end

Classic.Track(373, 2, 228, 9024)

Classic.Track(374, 2, 228, 9017)

Classic.Track(375, 2, 228, 9041)

Classic.Track(376, 2, 228, 9056)

Classic.Track(377, 2, 228, 9016)

Classic.Track(378, 2, 228, 9033)

Classic.Track(379, 2, 228, 8983)

Classic.Track(380, 2, 228, 9537)

Classic.Track(381, 2, 228, 9502)

Classic.Track(383, 2, 228, 9499)

Classic.Track(384, 2, 228, 9156)

Classic.Track(385, 2, 228, 9035, 9039, 9040, 9037, 9034, 9038, 9036)

Classic.Track(386, 2, 228, 9938)

Classic.Track(387, 2, 228, 9019)
