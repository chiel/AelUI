local lib = LibStub('AelTrackers-1.0')

local ChangeShown = {}
ChangeShown.__index = ChangeShown

lib.effects.createChangeShown = function(target, value)
	assert(type(target.Shown) == 'function', 'ChangeShown requires a target with Shown()')

	return setmetatable({
		target = target,
		value = value,
	}, ChangeShown)
end

function ChangeShown:Apply()
	self.target:Shown(self.value, true)
end
