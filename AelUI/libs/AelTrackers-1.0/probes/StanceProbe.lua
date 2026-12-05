local AelEvents = LibStub('AelEvents-1.0')
local lib = LibStub('AelTrackers-1.0')

local StanceProbe = {}
StanceProbe.__index = StanceProbe
setmetatable(StanceProbe, { __index = lib.utils.Watchable })

lib.probes.createStanceProbe = function()
	local probe = setmetatable({}, StanceProbe)
	probe:Update()
	return probe
end

function StanceProbe:OnWatch()
	local function update()
		self:Update()
	end

	AelEvents.on('PLAYER_ENTERING_WORLD', update)
	AelEvents.on('UPDATE_SHAPESHIFT_FORM', update)
	AelEvents.on('UPDATE_SHAPESHIFT_FORMS', update)
	self:Update()
end

function StanceProbe:Texture()
	return self.texture
end

function StanceProbe:Update()
	local form = GetShapeshiftForm()
	local texture = form > 0 and GetShapeshiftFormInfo(form) or nil
	if texture == self.texture then
		return
	end

	self.texture = texture
	self:Notify(texture)
end
