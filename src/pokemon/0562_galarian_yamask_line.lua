local E = pokermon.energy

local galarian_yamask = {
	name = "galarian_yamask",
	pos = {x = 4, y = 8},
	 config = {extra = {rounds = 6}},
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.rounds}}
  end,
	rarity = 2, --Uncommon
	cost = 7,
	stage = "Basic",
	ptype = "Earth",
	gen = 9,
	designer = "Thor's Girdle",
	atlas = "AtlasJokersBasicGen05",
	blueprint_compat = false,
	eternal_compat = false,
	calculate = function(self, card, context)
		if context.selling_self and not context.blueprint then
			local adjacent = pokermon.get_adjacent_jokers(card)
      local left, right = adjacent[1], adjacent[2]
			if left and right then
				if left.edition then
					right:set_edition(left.edition, true, true)
					left:set_edition()
				end
        local remainder = E.get_card_maximum(right) - E.get_count(right)
        local ecount, ccount = E.get_count(left, true)
        -- Energize right joker (but not over cap)
        E.energize(right, math.min(remainder, ecount + ccount))
        -- De-energize left joker (counts separated)
        E.energize(left, -ecount, { silent = true })
        E.energize(left, -ccount, { silent = true, force_c_penalty = true, skip_count = true })
        left.ability.poke_c_energy_count = 0
			end
		end
		return pokermon.level_evo(self, card, context, "j_stall_runerigus")
	end,
}	
	
local runerigus = {
	name = "runerigus",
	--pos = {x = 0, y = 0},
	 config = {extra = {}},
  loc_vars = function(self, info_queue, card)
    return {vars = {}}
  end,
	rarity = "poke_safari",
	cost = 8,
	stage = "One",
	ptype = "Psychic",
	gen = 9,
	designer = "Thor's Girdle",
	--atlas = "AtlasJokersBasicGen05",
	blueprint_compat = false,
	eternal_compat = false,
	calculate = function(self, card, context)
		if context.selling_self and not context.blueprint then
			local adjacent = pokermon.get_adjacent_jokers(card)
			local left, right = adjacent[1], adjacent[2]
			if left and right then
				if left.edition then
					right:set_edition(left.edition, true, true)
				end
        local remainder = E.get_card_maximum(right) - E.get_count(right)
        local count = E.get_count(left)
        -- Energize right joker (but not over cap)
        E.energize(right, math.min(remainder, count))
			end
		end
	end,
}		
	
		
return {
	name = "Galarian Yamask Line",
	enabled = stall_config.Galarian_Yamask or false,
	list = { galarian_yamask, runerigus }
}