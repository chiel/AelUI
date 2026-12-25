local AelEvents = LibStub('AelEvents-1.0')
local lib = LibStub('AelTrackers-1.0')

local QueuedSpellProbe = {}
QueuedSpellProbe.__index = QueuedSpellProbe
setmetatable(QueuedSpellProbe, { __index = lib.utils.Watchable })

lib.probes.createQueuedSpellProbe = function(spellId)
	local probe = setmetatable({
		isQueued = nil,
		spellId = spellId,
	}, QueuedSpellProbe)

	probe:Update()
	return probe
end

function QueuedSpellProbe:IsQueued()
	return self.isQueued
end

function QueuedSpellProbe:OnWatch()
	AelEvents.on('CURRENT_SPELL_CAST_CHANGED', function()
		self:Update()
	end)

	self:Update()
end

function QueuedSpellProbe:SpellId(spellId)
	self.spellId = spellId
	self:Update()
end

function QueuedSpellProbe:Update()
	local isQueued = C_Spell.IsCurrentSpell(self.spellId) == true
	if isQueued == self.isQueued then
		return
	end

	self.isQueued = isQueued
	self:Notify(isQueued)
end
