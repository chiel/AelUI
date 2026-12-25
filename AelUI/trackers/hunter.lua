local _, ns = ...

local AelTrackers = LibStub('AelTrackers-1.0')

local h = ns.trackers.helpers

local _, playerClass = UnitClass('player')

if playerClass ~= 'HUNTER' then
	return
end

local primary = AelTrackers.createGroup(function(g)
	g:Tracker(function(t)
		local icon = t.display:Icon(64)
		icon:Color({ 1, 1, 1, 0.75 })
		icon:Desaturate(true)

		local border = t.display:Border()
		border:Color({ 0, 0, 0 })

		local spell = t.sources:Spell(75, { icon = icon })

		local effect = t.effects:Add()
		effect:CheckInRange(spell, false)
		effect:ChangeColor(border, { 1, 0, 0, 1 })

		local effect = t.effects:Add()
		effect:CheckAutoRepeating(spell, true)
		effect:ChangeColor(icon, { 1, 1, 1, 1 })
		effect:ChangeDesaturate(icon, false)
	end)

	g:Tracker(h.createSpellIcon(3045)) -- Rapid Fire
	g:Tracker(h.createSpellIcon(1293241)) -- Summon Hawk
	g:Tracker(h.createSpellIcon(19434)) -- Aimed Shot
	g:Tracker(h.createSpellIcon(1978)) -- Serpent Sting
	g:Tracker(h.createSpellIcon(3044)) -- Arcane Shot
	g:Tracker(h.createSpellIcon(2643)) -- Multi-Shot
end)

primary:SetPoint('TOP', AelUIPrimaryAnchor, 'TOP', 0, 0)
primary:Watch(function(width, height)
	ns.anchors.primary:UpdateWidth(width)
end)

local secondary = AelTrackers.createGroup(function(g)
	g:Tracker(h.createSpellIcon(19577, 44)) -- Intimidation
	g:Tracker(h.createSpellIcon(5116, 44)) -- Concussive Shot
	g:Tracker(h.createSpellIcon(2973, 44)) -- Raptor Strike
	g:Tracker(h.createSpellIcon(1259799, 44)) -- Elune's Light
	g:Tracker(h.createSpellIcon(1259686, 44)) -- Skysight
	g:Tracker(h.createSpellIcon(1259416, 44)) -- Walk on Air
end)

secondary:SetPoint('TOP', AelUISecondaryAnchor, 'TOP', 0, 0)
secondary:Watch(function(width, height)
	ns.anchors.secondary:UpdateWidth(width)
end)

local reminders = AelTrackers.createGroup(function(g)
	g:Layout('horizontal', 'start', 2)

	g:Tracker(function(t)
		local icon = t.display:AuraIcon(64, 48)
		icon:Cooldown({ reverse = true })

		local border = t.display:Border(2)
		border:Color({ 0, 0, 0 })

		t.sources:Aura('player', 'buff', { 5118, 13165, 14318, 14319, 13163 }, {
			elements = { icon },
		})
	end)
end)

reminders:SetPoint('BOTTOM', AelUIPrimaryAnchor, 'TOP', 0, 100)
