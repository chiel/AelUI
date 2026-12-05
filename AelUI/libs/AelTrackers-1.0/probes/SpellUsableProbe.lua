local AelEvents = LibStub('AelEvents-1.0')
local lib = LibStub('AelTrackers-1.0')

local SpellUsableProbe = {}
SpellUsableProbe.__index = SpellUsableProbe
setmetatable(SpellUsableProbe, { __index = lib.utils.Watchable })

lib.probes.createSpellUsableProbe = function(spellId)
	local probe = setmetatable({
		isUsable = nil,
		spellId = spellId,
	}, SpellUsableProbe)

	probe:Update()
	return probe
end

function SpellUsableProbe:IsUsable()
	return self.isUsable
end

function SpellUsableProbe:OnWatch()
	AelEvents.on('SPELL_UPDATE_USABLE', function()
		self:Update()
	end)

	self:Update()
end

function SpellUsableProbe:SpellId(spellId)
	self.spellId = spellId
	self:Update()
end

function SpellUsableProbe:Update()
	local isUsable = C_Spell.IsSpellUsable(self.spellId) == true
	if isUsable == self.isUsable then
		return
	end

	self.isUsable = isUsable
	self:Notify(isUsable)
end
