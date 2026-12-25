local _, ns = ...

local AelTrackers = LibStub('AelTrackers-1.0')

local h = ns.trackers.helpers

local _, playerClass = UnitClass('player')

if playerClass ~= 'WARRIOR' then
	return
end

local battleShout = { 5242, 6192 }
local thunderClap = { 6343, 8198, 8204, 8205, 11580, 11581 }
local demoralizingShout = { 1160, 6190, 11554, 11555, 11556 }
local sunderArmor = { 7386, 7405, 8380, 11596, 11597 }

local primary = AelTrackers.createGroup(function(g)
	g:Tracker(h.createSpellIcon(2687)) -- Bloodrage
	g:Tracker(h.createSpellIcon(2565)) -- Shield Block
	g:Tracker(h.createSpellIcon(6343)) -- Thunder Clap

	g:Tracker(function(t)
		t.needs:SpellKnown(6572, true, { anyRank = true })

		local icon = t.display:Icon(64)
		icon:Color({ 1, 1, 1, 0.75 })
		icon:Cooldown()
		icon:Desaturate(true)

		local border = t.display:Border()
		border:Color({ 0, 0, 0 })

		local progress = t.display:Text()
		progress:Point('BOTTOM', 0, -2)

		local spell = t.sources:Spell(6572, {
			durations = { icon, progress },
			icon = icon,
		})

		local effect = t.effects:Add()
		effect:CheckUsable(spell, true)
		effect:ChangeColor(icon, { 1, 1, 1, 1 })
		effect:ChangeDesaturate(icon, false)
	end)

	g:Tracker(function(t)
		local icon = t.display:Icon(64)
		icon:Color({ 1, 1, 1, 0.75 })
		icon:Cooldown()
		icon:Desaturate(true)

		local border = t.display:Border()
		border:Color({ 0, 0, 0 })

		local heroicStrike = t.sources:Spell(78, {
			icon = icon,
		})
		local cleave = t.sources:Spell(845)

		local effect = t.effects:Add()
		effect:CheckQueued(heroicStrike, true)
		effect:ChangeColor(icon, { 1, 1, 1, 1 })
		effect:ChangeDesaturate(icon, false)

		local effect = t.effects:Add()
		effect:CheckQueued(cleave, true)
		effect:ChangeColor(icon, { 1, 1, 1, 1 })
		effect:ChangeDesaturate(icon, false)
		effect:ChangeTexture(icon, cleave)
	end)

	g:Tracker(function(t)
		t.needs:SpellKnown(402927, true, { anyRank = true })

		local icon = t.display:Icon(64)
		icon:Color({ 1, 1, 1, 0.75 })
		icon:Cooldown()
		icon:Desaturate(true)

		local border = t.display:Border()
		border:Color({ 0, 0, 0 })

		local progress = t.display:Text()
		progress:Point('BOTTOM', 0, -2)

		local spell = t.sources:Spell(402927, {
			durations = { icon, progress },
			icon = icon,
		})

		local effect = t.effects:Add()
		effect:CheckUsable(spell, true)
		effect:ChangeColor(icon, { 1, 1, 1, 1 })
		effect:ChangeDesaturate(icon, false)
	end)

	g:Tracker(h.createSpellIcon(100)) -- Charge
end)

primary:SetPoint('TOP', AelUIPrimaryAnchor, 'TOP', 0, 0)
primary:Watch(function(width, height)
	ns.anchors.primary:UpdateWidth(width)
end)

local stanceAndAuras = AelTrackers.createGroup(function(g)
	local width, height = 48, 36
	g:Tracker(function(t)
		local icon = t.display:Icon(width, height)
		t.display:Border():Color({ 0, 0, 0 })
		t.sources:Stance({ icon = icon })
	end)
	g:Tracker(h.createAuraIcon('player', 'buff', battleShout, width, height, { ownOnly = false }))
	g:Tracker(h.createAuraIcon('target', 'debuff', thunderClap, width, height))
	g:Tracker(h.createAuraIcon('target', 'debuff', demoralizingShout, width, height))
	g:Tracker(h.createAuraIcon('target', 'debuff', sunderArmor, width, height, { ownOnly = false }))
end)

stanceAndAuras:SetPoint('BOTTOM', AelUIPrimaryAnchor, 'TOP', 0, 20)

local secondary = AelTrackers.createGroup(function(g)
	g:Tracker(h.createSpellIcon(871, 44)) -- Shield Wall
	g:Tracker(h.createSpellIcon(20230, 44)) -- Retaliation
	g:Tracker(h.createSpellIcon(12975, 44)) -- Last Stand
	g:Tracker(h.createSpellIcon(355, 44)) -- Taunt
	g:Tracker(h.createSpellIcon(72, 44)) -- Shield Bash
	g:Tracker(h.createSpellIcon(1259686, 44)) -- Skysight
	g:Tracker(h.createSpellIcon(1259416, 44)) -- Walk on Air
end)

secondary:SetPoint('TOP', AelUISecondaryAnchor, 'TOP', 0, 0)
secondary:Watch(function(width, height)
	ns.anchors.secondary:UpdateWidth(width)
end)
