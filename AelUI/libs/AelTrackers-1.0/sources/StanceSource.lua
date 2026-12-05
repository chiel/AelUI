local lib = LibStub('AelTrackers-1.0')

local StanceSource = {}
StanceSource.__index = StanceSource
setmetatable(StanceSource, { __index = lib.utils.Watchable })

lib.sources.createStance = function(options)
	return setmetatable({
		icon = options.icon,
	}, StanceSource)
end

function StanceSource:Apply()
	self.icon:Texture(self.probe:Texture() or 134400)
end

function StanceSource:Build()
	self.probe = lib.probes.createStanceProbe()
	self.probe:Watch(function()
		self:Notify()
	end)
end
