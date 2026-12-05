local _, ns = ...

ns.trackers.helpers.createAuraIcon = function(unit, auraType, spellIds, width, height, options)
	spellIds = type(spellIds) == 'table' and spellIds or { spellIds }
	options = options or {}

	return function(t)
		t.needs:SpellKnown(spellIds[1], true)

		local icon = t.display:Icon(width or 64, height)
		icon:Color({ 1, 1, 1, 0.75 })
		icon:Desaturate(true)

		local auraIcon = t.display:AuraIcon(width or 64, height)
		auraIcon:Cooldown({ reverse = true })

		local border = t.display:Border()
		border:Color({ 0, 0, 0 })

		local progress = t.display:AuraProgressText()
		progress:Point('BOTTOM', 0, -2)

		local stacks = t.display:AuraStacksText()
		stacks:Point('TOPRIGHT', 0, -2)

		local spell = t.sources:Spell(spellIds[1], { icon = icon })
		t.sources:Aura(unit, auraType, spellIds, {
			elements = { auraIcon, progress, stacks },
			ownOnly = options.ownOnly ~= false,
		})

		local effect = t.effects:Add()
		effect:CheckInRange(spell, false)
		effect:ChangeColor(border, { 1, 0, 0, 1 })
	end
end
