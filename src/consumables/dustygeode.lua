local dustygeode = {
	name = "dustygeode",
	key = "dustygeode",
	set = "poke_item",
	pos = { x = 1, y = 0 },
  cost = 4,
	--artist =
  unlocked = true,
  discovered = false,
	hidden = false,
  atlas = 'PlaceholderStallItems2',
	weight = 7,
	config = { mod_conv = 'm_stall_gem', max_highlighted = 1, min_highlighted = 1, ptype = "Grass" },
	loc_vars = function(self, info_queue, card)
		local abbr = card.ability or self.config
		local highlight_colour = abbr.ptype ~= "Lightning" and G.C.WHITE or G.C.BLACK
		info_queue[#info_queue+1] = {
      set = 'Other',
      key = "stall_gem",
      vars = {
        1, (abbr.ptype or "Grass"),
        colours = {
          pokermon.colours[string.lower(abbr.ptype or "Grass")],
          (highlight_colour or G.C.BLACK)
        }
      }
    }
    return {
      vars = {
        abbr.max_highlighted, abbr.ptype,
        colours = {
          pokermon.colours[string.lower(abbr.ptype)],
          highlight_colour
        }
      }
    }
  end,
  use = function(self, card, area, copier)
    pokermon.set_spoon_item(card)
		if #G.hand.highlighted == 1 then
      local target = G.hand.highlighted[1]
			pokermon.juice_flip(target)
			G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_stall_gem)
				  target.ability.extra.type = card.ability.ptype
          return true
        end
      }))
			pokermon.juice_flip(target)
			pokermon.unhighlight_cards()
		end
  end,
	set_ability = function(self, card, initial, delay_sprites)
		card.ability.ptype = self:get_next_type()
	end,
	in_pool = function(self) return stall_config.DustyGeode end,
	get_next_type = function()
		local allTypes = copy_table(POKE_TYPES)
    pseudoshuffle(allTypes, 'gem')
    return table.remove(allTypes)
  end,
}

return {
	name = "Items",
	list = {dustygeode, }
}