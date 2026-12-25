local lib = LibStub('AelTrackers-1.0')

local ChangeTexture = {}
ChangeTexture.__index = ChangeTexture

lib.effects.createChangeTexture = function(target, source)
	assert(type(target.Texture) == 'function', 'ChangeTexture requires a target with Texture()')
	assert(type(source.Texture) == 'function', 'ChangeTexture requires a source with Texture()')

	return setmetatable({
		target = target,
		source = source,
	}, ChangeTexture)
end

function ChangeTexture:Apply()
	self.target:Texture(self.source:Texture(), true)
end
