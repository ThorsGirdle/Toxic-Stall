local E = pokermon.energy

local gem = {
	key = "gem",
  atlas = "PlaceholderStallEnhancements",
	--artist = 
  pos = { x = 1, y = 0 },
	config = { extra = { e_amount = 1, type = "Grass", typelist = {} } },
  unlocked = true,
  discovered = true,
  no_collection = false,
	weight = 6,
  loc_vars = function(self, info_queue, card)
		local extra = card.ability.extra
		local highlight_colour = extra.type ~= "Lightning" and G.C.WHITE or G.C.BLACK
		return {
			vars = {
        extra.e_amount,
        extra.type,
        colours = { pokermon.colours[string.lower(extra.type)], highlight_colour }
      }
		}
	end,
	get_next_type = function(self, card)
    if not card.ability.extra.typelist or #card.ability.extra.typelist < 1 then
      card.ability.extra.typelist = copy_table(POKE_TYPES)
      pseudoshuffle(card.ability.extra.typelist, 'gem')
    end
    return table.remove(card.ability.extra.typelist)
  end,
	calculate = function(self, card, context)
    local extra = card.ability.extra
    -- Energize before
    if context.before and pokermon.has(context.scoring_hand, card) then
      local findFunc = function(joker) return pokermon.is_type(joker, extra.type) and E.is_energizable(joker) end
      for _, joker in pairs(pokermon.filter(G.jokers.cards, findFunc)) do
        E.energize(joker, extra.e_amount, {silent = true})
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
		if context.after and pokermon.has(context.scoring_hand, card) then
      local findFunc = function(joker) return pokermon.is_type(joker, extra.type) and E.is_energizable(joker) end
      G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.1,
        func = function()
          for _, joker in pairs(pokermon.filter(G.jokers.cards, findFunc)) do
            E.energize(joker, -extra.e_amount, {silent = true})
            joker.stall_gem_flag = nil
          end
          return true
        end
      }))
		end
    -- Change target type on discard
		if context.discard and context.other_card == card then
			extra.type = self:get_next_type(card)
			return {
				message = extra.type,
				colour = pokermon.colours[string.lower(extra.type)],
			}
		end
	end,
	set_ability = function(self, card, initial, delay_sprites)
    if initial then card.ability.extra.type = self:get_next_type(card) end
	end,
	in_pool = function(self) return stall_config.DustyGeode end,
}

return {
	name = "Enhancements",
	list = { gem },
}