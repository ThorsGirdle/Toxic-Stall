local tynamo = {
	name = "tynamo",
	--pos = {x = 0, y = 0},
	config = {extra = {rounds = 5}},
	loc_vars = function(self, info_queue, card)
		local abbr = card.ability.extra
		return {vars = {abbr.rounds}}
	end,
	rarity = 2,
	cost = 6,
	stage = "Basic",
	ptype = "Lightning",
	gen = 5,
	--atlas = "AtlasJokersBasicNatdex",
	designer = "Thor's Girdle",
	perishable_compat = true,
	blueprint_compat = false,
	eternal_compat = true,
	
	calculate = function(self, card, context)
		if context.first_hand_drawn and not context.blueprint then
			local eval = function() return G.GAME.current_round.hands_played == 0 and not G.RESET_JIGGLES end
			juice_card_until(card, eval, true)
		end
		if context.before and G.GAME.current_round.hands_played == 0 and #context.full_hand == 1 and not SMODS.has_no_rank(context.scoring_hand[1]) then
			assert(SMODS.modify_rank(context.scoring_hand[1], -1))
		end
		return pokermon.level_evo(self, card, context, "j_stall_eelektrik")
	end,
}

local eelektrik = {
	name = "eelektrik",
	--pos = {x = 0, y = 0},
	config = {extra = {rounds = 5}},
	loc_vars = function(self, info_queue, card)
		local abbr = card.ability.extra
		return {vars = {abbr.rounds}}
	end,
	rarity = "poke_safari",
	cost = 7,
	stage = "One",
	ptype = "Lightning",
	gen = 5,
	--atlas = "AtlasJokersBasicNatdex",
	designer = "Thor's Girdle",
	perishable_compat = true,
	blueprint_compat = false,
	eternal_compat = true,
	item_req = "thunderstone",
	
	calculate = function(self, card, context)
		if context.first_hand_drawn and not context.blueprint then
			local eval = function() return G.GAME.current_round.hands_played == 0 and not G.RESET_JIGGLES end
			juice_card_until(card, eval, true)
		end
		if context.before and G.GAME.current_round.hands_played == 0 and #context.full_hand == 1 and not SMODS.has_no_rank(context.scoring_hand[1]) then
			assert(SMODS.modify_rank(context.scoring_hand[1], -1))
			local earned = pokermon.ease_poke_dollars(card, "eelektrik", math.floor(context.scoring_hand[1].base.nominal/2))
			return {
				message = '$'..earned,
				colour = G.C.MONEY
			}
		end
		return pokermon.item_evo(self, card, context, "j_stall_eelektross")
	end,
}

local eelektross = {
	name = "eelektross",
	--pos = {x = 0, y = 0},
	config = {extra = {}},
	loc_vars = function(self, info_queue, card)
		local abbr = card.ability.extra
		return {vars = {}}
	end,
	rarity = "poke_safari",
	cost = 8,
	stage = "Two",
	ptype = "Lightning",
	gen = 5,
	--atlas = "AtlasJokersBasicNatdex",
	designer = "Thor's Girdle",
	perishable_compat = true,
	blueprint_compat = false,
	eternal_compat = true,
	
	calculate = function(self, card, context)
		if context.first_hand_drawn and not context.blueprint then
			local eval = function() return G.GAME.current_round.hands_played == 0 and not G.RESET_JIGGLES end
			juice_card_until(card, eval, true)
		end
		if context.before and G.GAME.current_round.hands_played == 0 and #context.full_hand == 1 and not SMODS.has_no_rank(context.scoring_hand[1]) then
			assert(SMODS.modify_rank(context.scoring_hand[1], -1))
			local earned = pokermon.ease_poke_dollars(card, "eelektross", context.scoring_hand[1].base.nominal)
			return {
				message = '$'..earned,
				colour = G.C.MONEY
			}
		end
	end,
	megas = { "mega_eelektross" },
}

local mega_eelektross = {
	name = "mega_eelektross",
	--pos = {x = 0, y = 0},
	config = {extra = {}},
	loc_vars = function(self, info_queue, card)
		local abbr = card.ability.extra
		return {vars = {}}
	end,
	rarity = "poke_mega",
	cost = 12,
	stage = "Mega",
	ptype = "Lightning",
	gen = 5,
	--atlas = "AtlasJokersBasicNatdex",
	designer = "Thor's Girdle",
	perishable_compat = true,
	blueprint_compat = false,
	eternal_compat = true,
	
	calculate = function(self, card, context)
		if context.before then
			local highRank = 1
			for i,v in ipairs(context.scoring_hand) do
				if not SMODS.has_no_rank(v) and v:get_id() > highRank then
					highRank = v:get_id()
				end
			end
			for j,k in ipairs(context.scoring_hand) do
				if not SMODS.has_no_rank(k) and k:get_id() == highRank then
					assert(SMODS.modify_rank(k, 1))
				end
			end
		end
		
		if context.individual and context.cardarea == G.play then
			local highRank = 1
			local base
			for i,v in ipairs(context.scoring_hand) do
				if not SMODS.has_no_rank(v) and v:get_id() > highRank then
					highRank = v:get_id()
					base = v.base.nominal
				end
			end

			if context.other_card:get_id() == highRank then
				return {
					xmult = base/2
				}
			end
		end
	end,
	megas = { "mega_eelektross" },
}

return {
	name = "Tynamo Line",
	enabled = stall_config.Tynamo or false,
	list = {tynamo, eelektrik, eelektross, mega_eelektross}
}