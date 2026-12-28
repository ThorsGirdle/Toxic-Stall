local E = pokermon.energy

local druddigon = {
	name = "druddigon",
	--pos = {x = 0, y = 0},
	config = {extra = {targets = {{type = "Grass"}}, gems = 0}},
	loc_vars = function(self, info_queue, card)
		local abbr = card.ability.extra
		local highlight_colour = abbr.targets[1].type ~= "Lightning" and G.C.WHITE or G.C.BLACK
		local color = abbr.targets[1].type or "Grass"
		--print(abbr.targets[1].type)
		info_queue[#info_queue+1] = G.P_CENTERS.m_stall_gem
		return {
			vars = {(abbr.targets[1].type or "Grass"), colours = {pokermon.colours[string.lower(color)], highlight_colour}}
		}
	end,
	rarity = 2, --Uncommon
	cost = 7,
	stage = "Basic",
	ptype = "Dragon",
	gen = 5,
	--atlas = "AtlasJokersBasicNatdex",
	designer = "Thor's Girdle",
	perishable_compat = true,
	blueprint_compat = true,
	eternal_compat = true,
	enhancement_gate = 'm_stall_gem',
	calculate = function(self, card, context)
    local extra = card.ability.extra
    -- Energize before
    if context.before and pokermon.has(context.scoring_hand, card) then
      extra.gems = #pokermon.filter(context.scoring_hand, function(c) return SMODS.has_enhancement(c, "m_stall_gem") end)
      local findFunc = function(joker) return pokermon.is_type(joker, extra.targets[1].type) and E.is_energizable(joker) end
      for _, joker in pairs(pokermon.filter(G.jokers.cards, findFunc)) do
        E.energize(joker, extra.gems)
        -- We only want the energized message *once*
        if not joker.stall_gem_flag then
          joker.stall_gem_flag = true
          SMODS.calculate_effect({
            message = localize("poke_energized_ex"),
            colour = pokermon.colours.pink
          }, joker)
        end
      end
    end
		-- De-Energize after
		if context.after and extra.gems > 0 then
			extra.gems = #pokermon.filter(context.scoring_hand, function(c) return SMODS.has_enhancement(c, "m_stall_gem") end)
      local findFunc = function(joker) return pokermon.is_type(joker, extra.targets[1].type) and E.is_energizable(joker) end
      G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.1,
        func = function()
          for _, joker in pairs(pokermon.filter(G.jokers.cards, findFunc)) do
            E.energize(joker, -extra.gems, {silent = true})
            joker.stall_gem_flag = nil
          end
          extra.gems = 0
          return true
        end
      }))
		end
	end,
	set_nature = function(self, card)
		local pool = {}
		for _, t in ipairs(POKE_TYPES) do
			table.insert(pool, t)
		end
		pseudoshuffle(pool, 'druddigon')
		card.ability.extra.targets[1].type = table.remove(pool)
  end,
	set_ability = function(self, card, initial, delay_sprites)
	  if initial then
			self:set_nature(card)
		end
	end,
	
}

return {
	name = "Druddigon",
	enabled = stall_config.Druddigon or false,
	list = {druddigon}
}