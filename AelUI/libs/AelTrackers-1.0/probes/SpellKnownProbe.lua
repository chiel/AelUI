local AelEvents = LibStub('AelEvents-1.0')
local lib = LibStub('AelTrackers-1.0')

local SpellKnownProbe = {}
SpellKnownProbe.__index = SpellKnownProbe
setmetatable(SpellKnownProbe, { __index = lib.utils.Watchable })

lib.probes.createSpellKnownProbe = function(spellIds, options)
	local probe = setmetatable({
		anyRank = options and options.anyRank,
		spellIds = type(spellIds) == 'table' and spellIds or { spellIds },
	}, SpellKnownProbe)

	probe:Update()
	return probe
end

function SpellKnownProbe:IsKnown()
	return self.isKnown
end

function SpellKnownProbe:OnWatch()
	AelEvents.on('SPELLS_CHANGED', function()
		self:Update()
	end)

	self:Update()
end

function SpellKnownProbe:Update()
	local isKnown = false
	for _, spellId in ipairs(self.spellIds) do
		if C_SpellBook.IsSpellKnown(spellId) or (self.anyRank and lib.utils.getHighestKnownSpellRank(spellId)) then
			isKnown = true
			break
		end
	end

	if isKnown == self.isKnown then
		return
	end

	self.isKnown = isKnown
	self:Notify(self.isKnown)
end
