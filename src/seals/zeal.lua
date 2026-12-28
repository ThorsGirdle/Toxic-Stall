local zeal_calculate = {
  ["m_bonus"] = function(self, card, context) 
    if context.main_scoring and context.cardarea == G.play then
      card.ability.xchips = 2
      return {
        x_chips = card.ability.seal.bonusXChips
      }
    end
  end,
  ["m_mult"] = function(self, card, context)
    if context.main_scoring and context.cardarea == G.play then
      local pokerHand = G.FUNCS.get_poker_hand_info(context.full_hand)
      return {mult = G.GAME.hands[pokerHand].mult}
    end
  end,
  ["m_wild"] = function(self, card, context)
    if context.main_scoring and context.cardarea == G.play 
        and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
      G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
      return { extra = {
        focus = card,
        message = localize('poke_plus_pokeitem'),
        colour = pokermon.colours.pink,
        func = function()
          G.E_MANAGER:add_event(Event({
            trigger = 'before',
            func = function()
              SMODS.create_card({set = 'poke_item', area = G.consumeables, key = pokermon.generate_pickup_item_key('buginium')})
              G.GAME.consumeable_buffer = 0
              return true
            end
          }))
        end
      }}
    end
  end,
  ["m_glass"] = function(self, card, context)
    if context.mod_probability and context.trigger_obj == card and context.identifier == "glass" then
      return { denominator = context.denominator * 3 }
    end
    if context.main_scoring and context.cardarea == G.play then
      return { x_mult = card.ability.seal.glassXMult }
    end
    if context.remove_playing_cards then
      if pokermon.has(context.removed, card) and card.shattered
          and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
        G.E_MANAGER:add_event(Event({
          func = (function()
              SMODS.add_card { set = 'spectral', key = "c_aura" }
              G.GAME.consumeable_buffer = 0
              return true
          end)
        }))
      end
    end
  end,
  ["m_steel"] = function(self, card, context)
    if context.main_scoring and context.cardarea == G.hand then
      return { x_mult = card.ability.seal.steelXMult + (card.ability.seal.steelMoneyXMult * (G.GAME.current_round.amount_gained or 0)) }
    end
  end,
  ["m_stone"] = function(self, card, context)
    if context.after and G.GAME.current_round.rockium_selection and G.GAME.current_round.rockium_selection > 0 then
      rockium_hand_limit(-1)
    end
  end,
  ["m_gold"] = function(self, card, context)
		--needed in case the Electrium card is played or discarded
	if context.hand_drawn and SMODS.drawn_cards then
		for i, drawnCard in ipairs(SMODS.drawn_cards) do
			if drawnCard == card then
				card.ability.seal.goldTurns = 0
				break
			end
		end
	end
		
    if context.before and card.area == G.hand then
      card.ability.seal.goldTurns = (card.ability.seal.goldTurns or 0) + 1
    end
		
    if context.playing_card_end_of_round and context.cardarea == G.hand and not context.game_over then
      local turns = card.ability.seal.goldTurns
      card.ability.seal.goldTurns = 0
      if turns > 0 then
        return { dollars = card.ability.seal.goldHold * turns }
      end
    end
  end,
  ["m_lucky"] = function(self, card, context)
    if context.mod_probability and pokermon.has(context.scoring_hand or {}, card) then
      return { numerator = context.numerator + card.ability.seal.luckyOdds }
    end
  end,
  ["m_poke_hazard"] = function(self, card, context)
    if context.fix_probability and context.identifier == "hazard" and context.trigger_obj == card then
      return { numerator = 0 }
    end
  end,
  ["m_poke_seed"] = function(self, card, context)
    -- if context.main_scoring and context.cardarea == G.play then
    --   if card.ability.extra.level >= 4 and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
    --     G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
    --     G.E_MANAGER:add_event(Event({
    --       func = (function()
    --         SMODS.add_card { set = 'Planet' }
    --         G.GAME.consumeable_buffer = 0
    --         return true
    --       end)
    --     }))
    --   end
    --   return { dollars = card.ability.extra.level * card.ability.seal.seedMoolah }
    -- end
  end,
  ["m_poke_flower"] = function(self, card, context)
    if context.main_scoring and context.cardarea == G.play then
      local rank, count = {}, 0
      for i = 1, #context.scoring_hand do
        local c = context.scoring_hand[i]
        if not SMODS.has_no_rank(c) and not rank[c:get_id()] then
          rank[c:get_id()] = true
          count = count + 1
        end
      end
      if count >= 1 then
        return { x_mult = 1 + (card.ability.seal.flowerXMult * count) }
      end
    end
  end,
  ["m_stall_toxic"] = function(self, card, context)
    if context.before and pokermon.has(context.scoring_hand, card) then
      card.ability.seal.toxicScoring = true
      G.GAME.toxic_triggered = true
      G.GAME.current_round.toxic.toxicMult_mod = G.GAME.current_round.toxic.toxicMult_mod + card.ability.seal.toxicScaling
    end

    if context.after and card.ability.seal.toxicScoring == true then
      card.ability.seal.toxicScoring = false
      G.GAME.current_round.toxic.toxicMult_mod = G.GAME.current_round.toxic.toxicMult_mod - card.ability.seal.toxicScaling
    end
  end,
  ["m_stall_focused"] = function(self, card, context)
    if context.main_scoring and context.cardarea == G.play and card.ability.extra.combo == true then
      card.ability.perma_mult = card.ability.perma_mult + card.ability.seal.focusedMult
      card.ability.perma_bonus = card.ability.perma_bonus + card.ability.seal.focusedChips
    end
  end,
  ["m_stall_gem"] = function(self, card, context)
    if context.pre_discard and pokermon.has(context.full_hand, card) then
      local findFunc = function(j) return pokermon.energy.is_energizable(j) and not pokermon.energy.can_increase(j) end
      local eligible = pokermon.filter(pokermon.find_pokemon_type(card.ability.extra.type), findFunc)
      if #eligible >= 1 then
        pseudoshuffle(eligible, pseudoseed('dragonium'))
        eligible[1].ability.poke_e_limit_up = (eligible[1].ability.poke_e_limit_up or 0) + 1
        return {
          message = localize('k_upgrade_ex'),
          card = eligible[1]
        }
      end
    end
  end,
  ["m_stall_vestige"] = function(self, card, context)
    if context.before then
      local higherRanks = 0
      for _, v in ipairs(context.scoring_hand) do
        if v:get_id() > card:get_id() then
          higherRanks = higherRanks + 1
        end
      end
      if higherRanks == card.ability.seal.vestigeBigger then
        if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
          G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
          G.E_MANAGER:add_event(Event({
            func = (function()
              SMODS.add_card { set = 'Spectral', key_append = 'stall_ghostium_zeal' }
              G.GAME.consumeable_buffer = 0
              return true
            end)
          }))
        return {
          message = localize('k_plus_spectral'),
          colour = G.C.SECONDARY_SET.Spectral
        }
        end
      end
    end
  end,
  ["m_stall_brave"] = function(self, card, context)
    if context.after and context.cardarea == G.play then
      card.ability.perma_x_mult = card.ability.perma_x_mult + card.ability.seal.braveXMult
      card.ability.seal.bravePlayed = true
      card.ability.seal.braveTriggers = card.ability.seal.braveTriggers + 1
      card.ability.seal.braveShuffle = true
    end

    if context.repetition and context.cardarea == G.play and context.other_card == card and card.ability.seal.bravePlayed == true then
      return {
        repetitions = card.ability.seal.braveRetriggers
      }
    end
  end,
  ["m_stall_sleight"] = function(self, card, context) end,
  ["default"] = function(self, card, context)
    if (context.change_rank or context.change_suit) and context.other_card == card then
      local random = pseudorandom('Normalium Zeal')
      if random < (1/3) then
        card.ability.perma_bonus = card.ability.perma_bonus + card.ability.seal.baseChips
      elseif random < (2/3) then
        card.ability.perma_mult = card.ability.perma_mult + card.ability.seal.baseMult
      else
        card.ability.perma_x_mult = card.ability.perma_x_mult + card.ability.seal.baseXMult
      end
      return {
        message = localize('k_upgrade_ex'),
        colour = G.C.ATTENTION
      }
    end
  end,
}

local zeal = {
	name = "zeal",
	key = "zeal",
	badge_colour = HEX("24BD7A"), --green placeholder
	atlas = "PlaceholderStallSeals",
  pos = {x = 0, y = 0},
	weight = 1,
  config = {cardType = '', typeVars = {}, bonusXChips = 2, wildXMult = 0.25, glassXMult = 2, 
		steelXMult = 1.2, steelMoneyXMult = 0.05, steelMoney = 1, goldHold = 3, goldTurns = 0, luckyOdds = 1, luckyScoring = false,
		hazardScoring = false, hazardRepetitions = 1, seedMoolah = 1, flowerXMult = 0.5,
		toxicScaling = 0.02, toxicScoring = false, focusedMult = 1, focusedChips = 5, baseChips = 5, baseMult = 1, baseXMult = 0.05,
		gemMax = 1, vestigeBigger = 2, braveXMult = 0.25, braveRetriggers = 1, bravePlayed = false, braveTriggers = 0, braveShuffle = false},
	loc_vars = function(self, info_queue, center)
		if center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_bonus" then
			info_queue[#info_queue+1] = {set = 'Other', key = "waterium_zeal", vars = {center.ability.seal.bonusXChips}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_mult" then
			info_queue[#info_queue+1] = {set = 'Other', key = "firium_zeal", vars = {}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_wild" then
			info_queue[#info_queue+1] = {set = 'Other', key = "buginium_zeal", vars = {center.ability.seal.wildXMult}}		
			info_queue[#info_queue+1] = {set = 'Other', key = 'pickup'}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_glass" then
			info_queue[#info_queue+1] = {set = 'Other', key = "icium_zeal", vars = {center.ability.seal.glassXMult}}			
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_steel" then
			info_queue[#info_queue+1] = {set = 'Other', key = "steelium_zeal", vars = {(center.ability.seal.steelXMult + (center.ability.seal.steelMoneyXMult * (G.GAME.current_round.amount_gained or 0))),
			center.ability.seal.steelMoneyXMult, center.ability.seal.steelMoney}}			
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_stone" then
			info_queue[#info_queue+1] = {set = 'Other', key = "rockium_zeal", vars = {}}			
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_gold" then
			info_queue[#info_queue+1] = {set = 'Other', key = "electrium_zeal", vars = {center.ability.seal.goldHold, (center.ability.seal.goldHold * (1 + center.ability.seal.goldTurns))}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_lucky" then
			info_queue[#info_queue+1] = {set = 'Other', key = "psychium_zeal", vars = {center.ability.seal.luckyOdds}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_poke_hazard" then
			info_queue[#info_queue+1] = {set = 'Other', key = "groundium_zeal", vars = {center.ability.seal.hazardRepetitions}}			
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_poke_seed" then
			info_queue[#info_queue+1] = {set = 'Other', key = "grassium_zeal", vars = {center.ability.seal.seedMoolah}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_poke_flower" then
			info_queue[#info_queue+1] = {set = 'Other', key = "fairium_zeal", vars = {center.ability.seal.flowerXMult}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_stall_toxic" then
			info_queue[#info_queue+1] = {set = 'Other', key = "poisonium_zeal", vars = {center.ability.seal.toxicScaling}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_stall_focused" then
			info_queue[#info_queue+1] = {set = 'Other', key = "fightinium_zeal", vars = {center.ability.seal.focusedMult, center.ability.seal.focusedChips}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_stall_gem" then
			local highlight_colour = center.ability.extra.currentType ~= "Lightning" and G.C.WHITE or G.C.BLACK
			info_queue[#info_queue+1] = {set = 'Other', key = "dragonium_zeal", vars = {center.ability.extra.type, colours = {pokermon.colours[string.lower(center.ability.extra.type)], highlight_colour}}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_stall_vestige" then
			info_queue[#info_queue+1] = {set = 'Other', key = "ghostium_zeal", vars = {center.ability.seal.vestigeBigger}}
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_stall_brave" then
			local braveActive = center.ability.seal.bravePlayed == true and "Active!" or "Inactive"
			info_queue[#info_queue+1] = {set = 'Other', key = "flyinium_zeal", vars = {center.ability.seal.braveXMult, center.ability.seal.braveRetriggers, braveActive}}	
		elseif center and center.config and center.config.center and center.config.center.key and center.config.center.key == "m_stall_sleight" then
			info_queue[#info_queue+1] = {set = 'Other', key = "darkinium_zeal", vars = {}}
		elseif center and center.config and center.config.center then
			info_queue[#info_queue+1] = {set = 'Other', key = "normalium_zeal", vars = {center.ability.seal.baseChips, center.ability.seal.baseMult, center.ability.seal.baseXMult}}			
		end

    return { vars = { } }
	end,
	unlocked = true,
	discovered = true,
	no_collection = false,
	calculate = function(self, card, context)
    if zeal_calculate[card.config.center_key] then return zeal_calculate[card.config.center_key](self, card, context)
    else return zeal_calculate["default"](self, card, context) end
	end,
	in_pool = function(self)
    return stall_config.ZCrystal
	end,
}

return {
	name = "Seals",
	list = { zeal }
}

