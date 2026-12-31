-- GetInstanceInfo() gives the map ID in slot 8 on MoP. The DBM source
-- uses world map area IDs, which do not share that namespace.
local R = BigWigs.Sirus
local instances = {
	["DBM-Party-Classic"] = {48,230,229,229,36,429,90,349,389,129,47,189,289,33,34,329,109,70,43,209},
	["DBM-Party-BC"] = {543,542,540,547,546,545,558,557,556,555,560,269,554,553,552,585},
	["DBM-Party-WotLK"] = {619,601,595,600,604,602,599,576,578,574,575,608,650,632,658,668},
	["DBM-SirusKeys"] = {574,547,600,602,542,557,558},
}
-- Reborn's journal splits Scarlet Monastery into four instance maps.
-- DBM groups all four under the same tab, with distinct creature IDs.
local aliases = {[190]=189, [191]=189, [192]=189, [1007]=289, [1004]=189, [1001]=189}
local seasonal = {ApothecaryTrio=33, Ahune=547, CorenDirebrew=230, HeadlessHorseman=189}
function R:PartyZone(m, instance)
	if not instance or instance == 0 then return end
	instance = aliases[instance] or instance
	local id = instances[m.addon.modId]
	id = id and id[m.tab] or seasonal[m.id]
	if id then return id == instance end
end

function R:ChallengeState()
	if C_ChallengeMode and C_ChallengeMode.IsChallengeModeActive then
		if not C_ChallengeMode.IsChallengeModeActive() then return 0 end
		return C_ChallengeMode.GetActiveChallengeMapID and C_ChallengeMode.GetActiveChallengeMapID() or -1
	end
end

function R:ChallengeID(mod, id)
	if C_ChallengeMode and C_ChallengeMode.GetActiveChallengeMapID then
		local current = C_ChallengeMode.GetActiveChallengeMapID()
		if current and current > 0 then return current end
	end
	-- Without the Sirus extension use the zone and challenge difficulty.
	if mod:IsKeystone() then return id end
end
