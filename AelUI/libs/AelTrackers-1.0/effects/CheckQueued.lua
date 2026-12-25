local lib = LibStub('AelTrackers-1.0')

local CheckQueued = {}
CheckQueued.__index = CheckQueued

lib.effects.createCheckQueued = function(source, value)
	assert(type(source.IsQueued) == 'function', 'CheckQueued requires a source with IsQueued()')
	assert(type(value) == 'boolean', 'CheckQueued requires an expected boolean')

	if source.RequireQueued then
		source:RequireQueued()
	end

	return setmetatable({
		source = source,
		value = value,
	}, CheckQueued)
end

function CheckQueued:Matches()
	return self.source:IsQueued() == self.value
end
