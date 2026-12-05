local lib = LibStub('AelTrackers-1.0')

lib.utils.getHighestKnownSpellRank = function(spellId)
	local name = C_Spell.GetSpellName(spellId)
	local info = name and C_Spell.GetSpellInfo(name)
	local rankId = info and info.spellID
	if rankId and C_SpellBook.IsSpellKnown(rankId) then
		return rankId
	end
end
