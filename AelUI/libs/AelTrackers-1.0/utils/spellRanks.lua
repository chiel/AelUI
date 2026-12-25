local lib = LibStub('AelTrackers-1.0')

lib.utils.getHighestKnownSpellRank = function(spellId)
	local name = C_Spell.GetSpellName(spellId)
	local info = name and C_Spell.GetSpellInfo(name)
	local rankId = info and info.spellID
	if not rankId then
		return
	end

	-- Some replacement ranks are displayed under a distinct spell ID but are
	-- known by their base spell ID in the spellbook (for example Charge rank 2).
	local baseSpellId = C_Spell.GetBaseSpell(rankId) or rankId
	if C_SpellBook.IsSpellKnown(rankId) or C_SpellBook.IsSpellKnown(baseSpellId) then
		return rankId
	end
end
