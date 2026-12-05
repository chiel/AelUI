local lib = LibStub('AelTrackers-1.0')

local CheckUsable = {}
CheckUsable.__index = CheckUsable

lib.effects.createCheckUsable = function(source, value)
	assert(type(source.IsUsable) == 'function', 'CheckUsable requires a source with IsUsable()')
	assert(type(value) == 'boolean', 'CheckUsable requires an expected boolean')

	if source.RequireUsable then
		source:RequireUsable()
	end

	return setmetatable({
		source = source,
		value = value,
	}, CheckUsable)
end

function CheckUsable:Matches()
	return self.source:IsUsable() == self.value
end
