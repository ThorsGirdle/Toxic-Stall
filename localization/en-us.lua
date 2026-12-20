return {
	descriptions = {
		Joker = {
			--167
			j_stall_spinarak = {
				name = 'Spinarak',
				text = {
					"Cards held in hand give {C:chips}+#1#{}",
					"Chips if both their adjacent",
					"{C:attention}Ranks{} are also held",
					"{C:inactive,s:0.8}(Evolves after giving {C:chips,s:0.8}#2#{C:inactive,s:0.8} Chips)"
				}
			},
			j_stall_ariados = {
				name = 'Ariados',
				text = {
					"Cards held in hand give {C:chips}+#1#{}",
					"Chips if both their adjacent",
					"{C:attention}Ranks{} are also held",
					"{br:2}ERROR - CONTACT STEAK",
					"{C:green}#2# in #3#{} chance to {C:attention}enhance{} cards",
					"held in hand with {C:attention}Toxic{} if",
					"both adjacent ranks also trigger",
				}
			},
			--194
			j_stall_paldean_wooper = {
				name = '{s:0.6}Paldean{}Wooper',
				text = {
					"Earn {C:money}$#1#{} when a {C:attention}face{} card is destroyed",
					"{C:inactive,s:0.8}(Evolve after giving {C:money,s:0.8}$#2#{C:inactive,s:0.8})",
				}
			},
			j_stall_clodsire = {
				name = 'Clodsire',
				text = {
					"Earn {C:money}$#1#{} and enhance a random card in hand",
					"with {C:attention}Toxic{} when a {C:attention}face{} card is destroyed",
				}
			},
			--403
			j_stall_shinx = {
				name = 'Shinx',
				text = {
					"{C:purple}+#2# Foresight",
					"Played {C:diamonds}#4#{} give {C:mult}+#1#{} Mult",
					"if a {C:diamonds}#3#{} is {C:attention}foreseen",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#5#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_luxio = {
				name = 'Luxio',
				text = {
					"{C:purple}+#2# Foresight",
					"Played {C:diamonds}#5#{} give {C:mult}+#1#{} Mult",
					"if {C:attention}2+ {C:diamonds}#5#{} are {C:attention}foreseen{}",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#4#{C:inactive,s:0.8} {C:diamonds,s:0.8}#5#{C:inactive,s:0.8} are foreseen)",
				}
			},
			j_stall_luxray = {
				name = 'Luxray',
				text = {
					"{C:purple}+#2# Foresight",
					"Played {C:diamonds}#4#{} give {X:mult,C:white}X#1#{} Mult",
					"per {C:attention}foreseen {C:diamonds}#3#{} card",
				}
			},
			--425
			j_stall_drifloon = {
				name = 'Drifloon',
				text = {
					"{C:attention}Unenhanced{} drawn cards",
					"with {C:attention}depleted{} ranks",
					"become {C:attention}Vestige{} cards",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#1#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_drifblim = {
				name = 'Drifblim',
				text = {
					"{C:attention}Unenhanced{} drawn cards",
					"with {C:attention}depleted{} ranks",
					"become {C:attention}Vestige{} cards",
					"{br:2}ERROR - CONTACT STEAK",
					"Played cards with {C:attention}depleted{}",
					"ranks give {X:mult,C:white}X#1#{} Mult when scored",
				}
			},
			--449
			j_stall_hippopotas = {
				name = 'Hippopotas',
				text = {
					"Played {C:spades}#5#{} give {C:mult}+#1#{} Mult",
					"per {C:attention}depleted Rank{} when scored",
					"{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves after scoring {C:attention,s:0.8}#4# {C:spades,s:0.8}#5#{C:inactive,s:0.8})",
				}
			},		
			j_stall_hippowdon = {
				name = 'Hippowdon',
				text = {
					"Played {C:spades}#4#{} give {X:mult,C:white}X#1#{} Mult",
					"per {C:attention}depleted card{} when scored",
					"{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
				}
			},			
			--453
			j_stall_croagunk = {
				name = 'Croagunk',
				text = {
					"If {C:attention}second{} played poker hand is the same",
					"as the {C:attention}first{} played {C:attention}poker hand{}, the",
					"{C:attention}first{} scoring card becomes {C:attention}Focused{}",
					"{C:inactive}First poker hand: {C:attention}#1#{}",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#2#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_toxicroak = {
				name = 'Toxicroak',
				text = {
					"If {C:attention}second{} played poker hand is the same",
					"as the {C:attention}first{} played {C:attention}poker hand{}, the",
					"{C:attention}first{} scoring card becomes {C:attention}Focused{}",
					"{C:inactive}First poker hand: {C:attention}#1#{}",
					"{br:2}ERROR - CONTACT STEAK",
					"Trigger {C:purple}Toxic{} once per upgrading",
					"{C:attention}Focused{} card in poker hand",
				}
			},
			--540
			j_stall_sewaddle = {
				name = 'Sewaddle',
				text = {
					"{C:mult}+#1#{} Mult if played hand is", 
					"your least played {C:attention}poker hand{}",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#2#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_swadloon = {
				name = 'Swadloon',
				text = {
					"{C:mult}+#1#{} Mult if played hand is", 
					"your least played {C:attention}poker hand{}", 
					"{C:inactive,s:0.7}(Evolves after triggering {C:attention,s:0.7}#2#{C:inactive,s:0.7} times)",
				}
			},
			j_stall_leavanny = {
				name = 'Leavanny',
				text = {
					"{C:mult}+#1#{} Mult if played hand is", 
					"your least played {C:attention}poker hand{}", 
					"{br:2}ERROR - CONTACT STEAK",
					"Gain {X:mult,C:white}X#3#{} Mult if your least", 
					"played {C:attention}poker hand{} becomes", 
					"your most played",
					"{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
				}
			},
			--543
			j_stall_venipede = {
				name = 'Venipede',
				text = {
					"{C:green}#1# in #2#{} chance to {C:attention}enhance{} first",
					"scoring card with {C:attention}Toxic{}, increase odds",
					"per played hand with {C:attention}5{} scoring cards",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#3#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_whirlipede = {
				name = 'Whirlipede',
				text = {
					"{C:green}#1# in #2#{} chance to {C:attention}enhance{} first",
					"scoring card with {C:attention}Toxic{}, increase odds",
					"per played hand hand with {C:attention}5{} scoring cards",
					"{br:2}ERROR - CONTACT STEAK",
					"{C:attention}Retrigger{} first scoring card if",
					"extra {C:attention}Toxic{} Mult is at least {X:mult,C:white}X#3#",
					"{C:inactive,s:0.8}(Evolves after giving Toxic cards {C:attention,s:0.8}#4#{C:inactive,s:0.8} retriggers)",
				}
			},
			j_stall_scolipede = {
				name = 'Scolipede',
				text = {
					"{C:green}#1# in #2#{} chance to {C:attention}enhance{} first",
					"scoring card with {C:attention}Toxic{}, increase odds",
					"per played hand hand with {C:attention}5{} scoring cards",
					"{br:2}ERROR - CONTACT STEAK",
					"{C:attention}Retrigger{} first scoring card {C:attention}1{} additional ",
					"time per {X:mult,C:white}X#4#{} extra {C:attention}Toxic{} Mult",
					"{C:inactive,s:0.8} (Max 5 retriggers)"
				}
			},
			--548
			j_stall_petilil = {
				name = 'Petlil',
				text = {
					"Played {C:clubs}#3#{} give {C:mult}+#1#{} Mult",
					"if played hand is your most",
					"played {C:attention}poker hand{}",
					"{C:inactive,s:0.8}(Evolves with a {C:poke_fighting,s:0.8}Fighting{C:inactive,s:0.8} sticker or {C:attention,s:0.8}Sun Stone{C:inactive,s:0.8})",
				}
			},
			j_stall_lilligant = {
				name = 'Lilligant',
				text = {
					"Played {C:clubs}#3#{} give {X:mult,C:white}X#1#{} Mult",
					"per times {C:attention}poker hand{}",
					"has been played this run",
				}
			},
			j_stall_hisuian_lilligant = {
				name = '{s:0.6}Hisuian{}Lilligant',
				text = {
					"Played {C:clubs}#3#{} retrigger if",
					"played hand is {C:attention}not{} your",
					"most played {C:attention}poker hand{}",
				}
			},
			--562
			j_stall_galarian_yamask = {
				name = '{s:0.6}Galarian{}Yamask',
				text = {
					"Sell this card to remove {C:poke_pink}Energy{} and",
					"{C:attention}Edition{} of {C:attention}Joker{} to the left and give",
					"them to the {C:attention}Joker{} to the right",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#1#{{C:inactive,s:0.8} rounds)",
				}
			},	
			j_stall_runerigus = {
				name = 'Runerigus',
				text = {
					"Sell this card to copy {C:poke_pink}Energy{} and",
					"{C:attention}Edition{} of {C:attention}Joker{} to the left and give",
					"them to the {C:attention}Joker{} to the right",
				}
			},			
			--585
			j_stall_deerling = {
				name = 'Deerling',
				text = {
					"{C:attention}Nature:{} {C:inactive}({V:1}#4#{C:inactive})",
					"Gain {C:mult}+#1#{} Mult per {C:attention}consecutive{} played",
					"hand with only scoring {C:attention}Nature{} cards",
					"{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#3#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_sawsbuck = {
				name = 'Sawsbuck',
				text = {
					"{C:attention}Nature:{} {C:inactive}({V:1}#3#{C:inactive})",
					"Gain {C:mult}+#1#{} Mult per {C:attention}consecutive{} played",
					"hand with only scoring {C:attention}Nature{} cards",
					"{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)",
				}
			},
			--590
			j_stall_foongus = {
				name = 'Foongus',
				text = {
					"{C:attention}Holding {C:poke_item}Black Sludge{}",
					"{C:attention}Toxic{} cards gain {X:mult,C:white}X#1#{}",
					"Mult at round start",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#2#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_amoonguss = {
				name = 'Amoonguss',
				text = {
					"{C:attention}Holding {C:poke_item}Black Sludge{}",
					"{C:attention}Toxic{} cards gain {X:mult,C:white}X#1#{}",
					"Mult at round start",
				}
			},
			--595
			j_stall_joltik = {
				name = 'Joltik',
				text = {
					"{C:mult}+#1#{} Mult if {C:attention}sum{} of {C:attention}Ranks{}",
					"in scored hand is less than",
					"the {C:attention}sum{} of previous hand: {C:attention}#2#",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#3#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_galvantula = {
				name = 'Galvantula',
				text = {
					"{C:mult}+#1#{} Mult if {C:attention}sum{} of {C:attention}Ranks{}",
					"in scored hand is less than",
					"the {C:attention}sum{} of previous hand: {C:attention}#2#",
					"{br:2}ERROR - CONTACT STEAK",
					"{X:mult,C:white}X#3#{} Mult if {C:attention}sum{} is less than ",
					"{C:attention}half{} the {C:attention}sum{} of previous hand",
				}
			},
			--602
			j_stall_tynamo = {
				name = 'Tynamo',
				text = {
					"If first hand of round ",
					"has only {C:attention}1{} card, reduce",
					"its rank by {C:attention}1{}",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#1#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_eelektrik = {
				name = 'Eelektrik',
				text = {
					"If first hand of round ",
					"has only {C:attention}1{} card, reduce",
					"its rank by {C:attention}1{} and earn",
					"half its rank as {C:money}${},", 
					"rounded down",
					"{C:inactive,s:0.8}(Evolves with a {C:attention,s:0.8}Thunder Stone{C:inactive,s:0.8})",
				}
			},
			j_stall_eelektross = {
				name = 'Eelektross',
				text = {
					"If first hand of round ",
					"has only {C:attention}1{} card, reduce",
					"its rank by {C:attention}1{} and earn",
					"its rank as {C:money}${}", 
				}
			},
			j_stall_mega_eelektross = {
				name = 'Mega Eelektross',
				text = {
					"Increase rank of highest ranked", 
					"cards in poker hand by {C:attention}1{}",
					"{br:2}ERROR - CONTACT STEAK",
					"Highest ranked cards in {C:attention}poker{}",
					"{C:attention}hand{} give half their rank",
					"in {X:mult,C:white}X{} Mult when scored"
				}
			},
			--619
			j_stall_mienfoo = {
				name = 'Mienfoo',
				text = {
					"After playing {C:attention}#1# {C:attention}unique{} poker", 
					"hands, the {C:attention}first{} scoring",
					"card becomes {C:attention}Focused{}",
					"{C:inactive,s:0.8}(Evolve after enhancing {C:attention,s:0.8}#2#{C:inactive,s:0.8} cards with Focused)",
				}
			},
			j_stall_mienshao = {
				name = 'Mienshao',
				text = {
					"After playing {C:attention}#1# {C:attention}unique{} poker", 
					"hands, the {C:attention}first{} scoring",
					"card becomes {C:attention}Focused{}",
					"{br:2}ERROR - CONTACT STEAK",
					"Gain {C:mult}+#2#{} Mult when a ",
					"{C:attention}Focused{} card upgrades itself",
					"{C:inactive}(Currently {C:mult}+#3#{C:inactive} Mult)",					
				}
			},
			--621
			j_stall_druddigon = {
				name = 'Druddigon',
				text = {
					"{C:attention}Nature:{} {C:inactive}({B:1,V:2}#1#{C:inactive})",
					"{C:attention}Gem{} cards give {C:poke_pink}+1{} Energy to",
					"Jokers with {C:attention}Nature{} {C:poke_pink}Type{}",
					"while in poker hand",
				}
			},
			
			--636
			j_stall_larvesta = {
				name = 'Larvesta',
				text = {
					"Discarded cards permanently gain {C:mult}+#1#",
					"Mult on the {C:attention}first discard{} of round",
					"{C:inactive,s:0.8}(Evolve after scoring a card with {C:mult,s:0.8}#2#+{C:inactive,s:0.8} total Mult)",
				}
			},	
			j_stall_volcarona = {
				name = 'Volcarona',
				text = {
					"Played cards give {X:mult,C:white}X#1#{} Mult per",
					"given {C:mult}+Mult{} when scored",
				}
			},				
			--690
			j_stall_skrelp = {
				name = 'Skrelp',
				text = {
					"Held {C:attention}7{}s permanently gain {C:chips}+#1#{C:attention} Held Chips",
					"{C:inactive,s:0.8}(Evolves when a Held 7 has {C:chips,s:0.8}+#2# {C:inactive,s:0.8}Held Chips)",
				}
			},
			j_stall_dragalge = {
				name = 'Dragalge',
				text = {
					"Held {C:attention}7{}s permanently gain {C:chips}+#1#{C:attention} Held Chips",
					"{br:2}ERROR - CONTACT STEAK",
					"Held cards that have {C:chips}+#2#{}", 
					"or more {C:attention}Held Chips{} gain {C:attention}Toxic",
				}
			},
			j_stall_mega_dragalge = {
				name = 'Mega Dragalge',
				text = {
					"{C:attention}Leftmost{} card held in hand",
					"permanently gains {C:chips}+#1#{} {C:attention}Held Chips{} ",
					"per card held in hand with",
					"at least {C:chips}#2# {C:attention}Held Chips{}",
				}
			},
			--701
			j_stall_hawlucha = {
				name = 'Hawlucha',
				text = {
					"{X:mult,C:white}X#1#{} Mult and disable the",
					"current {C:attention}Boss Blind{} if {C:attention}#2# {C:inactive}[#3#]{} cards",
					"have been drawn this blind",
				}
			},
			j_stall_mega_hawlucha = {
				name = 'Mega Hawlucha',
				text = {
					"Played cards drawn in",
					"most recent {C:attention}draw{} give",
					"{X:mult,C:white}X#1#{} Mult when scored",
				}
			},						
			--721
			j_stall_volcanion = {
				name = 'Volcanion',
				text = {
					"Gain {X:mult,C:white}X#2#{} if total {C:chips}chips{} of scoring hand",
					"is greater than previous total: {C:chips}#3#{}",
					"double {X:mult,C:white}X{} Mult then reset self on failure",
					"{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive})",
				}
			},
			--722
			j_stall_rowlet = {
				name = 'Rowlet',
				text = {
					"{C:attention}+#3#{} hand size",
					"Gain {C:mult}+#2#{} Mult if held hand is a",
					"{C:attention}[#4#]{}, resets each hand",
					"Next target: {C:attention}[#5#]",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#6#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_dartrix = {
				name = 'Dartrix',
				text = {
					"{C:attention}+#3#{} hand size",
					"Gain {C:mult}+#2#{} Mult if held hand is a",
					"{C:attention}[#4#]{}, resets each hand",
					"Next target: {C:attention}[#5#]",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#6#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_decidueye = {
				name = 'Decidueye',
				text = {
					"{C:attention}+#3#{} hand size",
					"Gain {C:mult}+#2#{} Mult if held hand is a",
					"{C:attention}[#4#]{}, resets each hand",
					"Next target: {C:attention}[#5#]",
					"{br:2}ERROR - CONTACT STEAK",
					"Also {C:green}#7# in #8#{} chance to gain a",
					"{C:spectral}Spectral{} card if played {C:attention}poker hand{}",
					"is the previous target: {C:attention}[#6#]",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
				}
			},
			j_stall_rowlet_alt = {
				name = 'Rowlet',
				text = {
					"{C:attention}+#2#{} hand size",
					"Earn {C:money}$#1#{} if held hand is a",
					"{C:attention}[#3#]{}, resets each hand",
					"Next target: {C:attention}[#4#]",
					"{C:inactive,s:0.8}(Evolves after earning {C:money,s:0.8}$#5#{C:inactive,s:0.8})",
				}
			},
			j_stall_dartrix_alt = {
				name = 'Dartrix',
				text = {
					"{C:attention}+#2#{} hand size",
					"Earn {C:money}$#1#{} if held hand is a",
					"{C:attention}[#3#]{}, resets each hand",
					"Next target: {C:attention}[#4#]",
					"{C:inactive,s:0.8}(Evolves after earning {C:money,s:0.8}$#5#{C:inactive,s:0.8})",
				}
			},
			j_stall_decidueye_alt = {
				name = 'Decidueye',
				text = {
					"{C:attention}+#2#{} hand size",
					"Earn {C:money}$#1#{} if held hand is a",
					"{C:attention}[#3#]{}, resets each hand",
					"Next target: {C:attention}[#4#]",
					"{br:2}ERROR - CONTACT STEAK",
					"Also {C:green}#6# in #7#{} chance to gain a",
					"{C:spectral}Spectral{} card if played {C:attention}poker hand{}",
					"is the previous target: {C:attention}[#5#]",
				}
			},
			--725
			j_stall_litten = {
				name = 'Litten',
				text = {
					"{C:red}+#2#{} discard",
					"Earn {C:money}$#1#{} after discarding",
					"your most played {C:attention}poker hand{}",
					"{C:inactive,s:0.8}(Evolves after earning {C:money,s:0.8}$#3#{C:inactive,s:0.8})",
				}
			},
			j_stall_torracat = {
				name = 'Torracat',
				text = {
					"{C:red}+#2#{} discard",
					"Earn {C:money}$#1#{} after discarding",
					"your most played {C:attention}poker hand{}",
					"{C:inactive,s:0.8}(Evolves after earning {C:money,s:0.8}$#3#{C:inactive,s:0.8})",
				}
			},
			j_stall_incineroar = {
				name = 'Incineroar',
				text = {
					"{C:red}+#2#{} discard",
					"Earn {C:money}$#1#{} after discarding",
					"your most played {C:attention}poker hand{}",
					"{br:2}ERROR - CONTACT STEAK",
					"Also gain {C:mult}+#4#{} Mult per card",
					"in discarded {C:attention}poker hand{}",
					"{C:inactive}(Currently {C:mult}+#3#{C:inactive} Mult)",
				}
			},
			j_stall_litten_alt = {
				name = 'Litten',
				text = {
					"{C:red}+#1#{} discard",
					"Gain {C:mult}+#3#{} Mult after discarding",
					"your most played {C:attention}poker hand{}",
					"{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#4#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_torracat_alt = {
				name = 'Torracat',
				text = {
					"{C:red}+#1#{} discard",
					"Gain {C:mult}+#3#{} Mult after discarding",
					"your most played {C:attention}poker hand{}",
					"{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#4#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_incineroar_alt = {
				name = 'Incineroar',
				text = {
					"{C:red}+#2#{} discard",
					"Gain {C:mult}+#4#{} Mult after discarding",
					"your most played {C:attention}poker hand{}",
					"{br:2}ERROR - CONTACT STEAK",
					"Also earn {C:money}$#1#{} per card",
					"in discarded {C:attention}poker hand{}",
					"{C:inactive}(Currently {C:mult}+#3#{C:inactive} Mult)",
				}
			},
			--728
			j_stall_popplio = {
				name = 'Popplio',
				text = {
					"{C:chips}+#3#{} hand",
					"Gain {C:mult}+#2#{} Mult if {C:attention}poker hand{} is a",
					"{C:attention}[#4#]{}, {C:attention}poker hand{} changes",
					"after each hand",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#5#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_brionne = {
				name = 'Brionne',
				text = {
					"{C:chips}+#3#{} hand",
					"Gain {C:mult}+#2#{} Mult if {C:attention}poker hand{} is a",
					"{C:attention}[#4#]{}, {C:attention}poker hand{} changes",
					"after each hand",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#5#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_primarina = {
				name = 'Primarina',
				text = {
					"{C:chips}+#3#{} hand",
					"Gain {C:mult}+#2#{} Mult if {C:attention}poker hand{} is a",
					"{C:attention}[#6#]{}, {C:attention}poker hand{} changes",
					"after each hand",
					"{br:2}ERROR - CONTACT STEAK",
					"Also gain {X:mult,C:white}X#5#{} per consecutive",
					"correct hand, resets on round end",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive}, {X:mult,C:white}X#4#{} Mult)",
				}
			},
			j_stall_popplio_alt = {
				name = 'Popplio',
				text = {
					"{C:chips}+#3#{} hand",
					"Gain {C:chips}+#2#{} Chips if {C:attention}poker hand{} is a",
					"{C:attention}[#4#]{}, {C:attention}poker hand{} changes",
					"after each hand",
					"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
					"{C:inactive,s:0.8}(Evolves at {C:chips,s:0.8}+#5#{C:inactive,s:0.8} Chips)",
				}
			},
			j_stall_brionne_alt = {
				name = 'Brionne',
				text = {
					"{C:chips}+#3#{} hand",
					"Gain {C:chips}+#2#{} Chips if {C:attention}poker hand{} is a",
					"{C:attention}[#4#]{}, {C:attention}poker hand{} changes",
					"after each hand",
					"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
					"{C:inactive,s:0.8}(Evolves at {C:chips,s:0.8}+#5#{C:inactive,s:0.8} Chips)",
				}
			},
			j_stall_primarina_alt = {
				name = 'Primarina',
				text = {
					"{C:chips}+#3#{} hand",
					"Gain {C:chips}+#2#{} Chips if {C:attention}poker hand{} is a",
					"{C:attention}[#6#]{}, {C:attention}poker hand{} changes",
					"after each hand",
					"{br:2}ERROR - CONTACT STEAK",
					"Also gain {X:mult,C:white}X#5#{} per consecutive",
					"correct hand, resets on round end",
					"{C:inactive}(Currently {X:mult,C:white}X#4#{}, {C:chips}+#1#{C:inactive})",
				}
			},
			--734
			j_stall_yungoos = {
				name = 'Yungoos',
				text = {
					"Earn {C:money}$#1#{} after scoring a",
					"{C:attention}#3#{} of {V:1}#4#{}, target",
					"card resets after payout",
					"{C:inactive,s:0.8}(Evolves after earning {C:money,s:0.8}$#2#{C:inactive,s:0.8})",
				}
			},
			j_stall_gumshoos = {
				name = 'Gumshoos',
				text = {
					"Earn {C:money}$#1#{} after scoring a",
					"{V:2}#2#{} of {V:1}#3#{}, target card",
					"resets after payout",  
					"{br:2}ERROR - CONTACT STEAK",
					"Gain a {C:attention}Clue{} {C:poke_item}Item{} and reveal ",
					"target {C:attention}Rank{} or {C:attention}Suit{} once ",
					"it is scored or {C:attention}Foreseen{}",
				}
			},
			--747
			j_stall_mareanie = {
				name = 'Mareanie',
				text = {		
					"{C:poke_hazard}+#1#{} hazard layer",
					"First played card gives {X:mult,C:white}X#2#{} Mult",
					"per {C:attention}Hazard{} and {C:attention}Toxic{} card ", 
					"held in hand when scored",
					"{C:inactive,s:0.8}(Evolve after holding {C:attention,s:0.8}#3#{C:inactive,s:0.8} Hazard or Toxic cards)",
				}
			},
			j_stall_toxapex = {
				name = 'Toxapex',
				text = {
					"{C:poke_hazard}+#1#{} hazard layer",
					"First played card gives {X:mult,C:white}X#2#{} Mult",
					"per {C:attention}Hazard{} and {C:attention}Toxic{} card ", 
					"held in hand when scored",
					"{br:2}ERROR - CONTACT STEAK",
					"First played card also",
					"triggers {C:attention}Toxic{} if {C:purple}Hazard{}",
					"layer is {C:attention}2{} or more"
				}
			},
			--751
			j_stall_dewpider = {
				name = 'Dewpider',
				text = {
					"If sum of {C:attention}Ranks{} in scored hand", 
					"is within {C:attention}[#1#-#2#]{} earn {C:money}$#3#",
					"and gains {C:mult}+#5#{} Mult, required", 
					"sums change at end of round",
					"{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#6#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_araquanid = {
				name = 'Araquanid',
				text = {
					"If sum of {C:attention}Ranks{} in scored hand", 
					"is within {C:attention}[#1#-#2#]{} earn {C:money}$#3#",
					"and gains {C:mult}+#5#{} Mult, required", 
					"sums change at end of round",
					"{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult)",
				}
			},
			--758
			j_stall_salandit = {
				name = 'Salandit',
				text = {
					"When round begins, add a random",
					"{C:attention}Toxic{} card to your hand",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#1#{C:inactive,s:0.8} rounds)",
				}
			},
			j_stall_salazzle = {
				name = 'Salazzle',
				text = {
					"{C:attention}Toxic{} cards always score",
					"{br:2}ERROR - CONTACT STEAK",
					"{C:attention}Steel{} cards are drained by {X:mult,C:white}X0.05{}", 
					"when held, all {C:attention}Toxic{} cards",
					"are given drained {X:mult,C:white}X{} Mult",
					"{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult drained)",
				}
			},
			--769
			j_stall_sandygast = {
				name = 'Sandygast',
				text = {
					"Gains {C:chips}+#1#{} Chips for each",
					"scored {C:spades}Spade{} card",
					"{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)",
					"{C:inactive,s:0.8}(Evolves at {C:chips,s:0.8}+#3#{C:inactive,s:0.8} Chips)",
				}
			},
			j_stall_palossand = {
				name = 'Palossand',
				text = {
					"Gains {C:chips}+#1#{} Chips for each",
					"scored {C:spades}Spade{} card",
					"{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)",
					"{br:2}ERROR - CONTACT STEAK",
					"Played {C:spades}Spade{} cards permanently gain",
					"{C:mult}+1{} Mult when scored, capped", 
					"by number of {X:poke_water,C:white}Water{} Jokers",
				}
			},
			--782
			j_stall_jangmoo = {
				name = 'Jangmo-o',
				text = {
					"Gain {C:mult}+#2#{} Mult if played Hand is a",
					"{C:attention}Two Pair{} and the difference of {C:attention}Ranks{}",
					"is the same as previous {C:attention}Two Pair: #3#{}",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#4#{C:inactive,s:0.8} Mult)",
					
				}
			},
			j_stall_hakamoo = {
				name = 'Hakamo-o',
				text = {
					"Gain {C:mult}+#2#{} Mult if played Hand is a",
					"{C:attention}Two Pair{} and the difference of {C:attention}Ranks{}",
					"is the same as previous hand: {C:attention}#3#{}",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#4#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_kommoo = {
				name = 'Kommo-o',
				text = {
					"Gain {C:mult}+#2#{} Mult if played Hand is a",
					"{C:attention}Two Pair{} and the difference of {C:attention}Ranks{}",
					"is the same as previous hand: {C:attention}#5#{}",
					"{br:2}ERROR - CONTACT STEAK",
					"Gain {X:mult,C:white}X#4#{} if difference is the same",
					"for {C:attention}#6#{} consecutive hands",
					"{C:inactive}(Currently {C:mult}+#1#{C:inactive}, {X:mult,C:white}X#3#{} Mult)",
				}
			},
			--824
			j_stall_blipbug = {
				name = 'Blipbug',
				text = {
					"Earn {C:money}$#1#{} after using a",
					"{C:attention}unique{} {C:tarot}Tarot{} card",
					"{C:inactive,s:0.7}(Evolves after using {C:attention,s:0.7}#2#{C:inactive,s:0.7} unique Tarot cards)",
				}
			},
			j_stall_dottler = {
				name = 'Dottler',
				text = {
					"Earn {C:money}$#1#{} after using a {C:attention}unique{} ",
					"{C:tarot}Tarot{} or {C:planet}Planet{} card",
					"{C:inactive,s:0.7}(Evolves after using {C:attention,s:0.7}#2#{C:inactive,s:0.7} unique Tarot or Planet cards)",
				}
			},
			j_stall_orbeetle = {
				name = 'Orbeetle',
				text = {
					"Earn {C:money}$#1#{} after using a",
					"{C:attention}unique{} {C:attention}consumable{}",
					"{br:2}ERROR - CONTACT STEAK",
					"{C:mult}+#2#{} Mult per {C:attention}unique{}",
					"{C:attention}consumable{} used",
					"{C:inactive}(Currently {C:mult}+#3#{C:inactive} Mult)",
				}
			},
			--837
			j_stall_rolycoly = {
				name = 'Rolycoly',
				text = {
					"{C:mult}+#1#{} Mult if a card",
					"has been destroyed",
					"this {C:attention}ante{}",
					"{C:inactive,s:0.8}(#3#){}",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#2#{C:inactive,s:0.8} rounds)",
				}
			},		
			j_stall_carkol = {
				name = 'Carkol',
				text = {
					"{C:mult}+#1#{} Mult if a card",
					"has been destroyed",
					"this {C:attention}ante{}",
					"{C:inactive,s:0.8}(#3#){}",
					"{br:2}ERROR - CONTACT STEAK",
					"{C:attention}Leftmost{} Joker becomes {C:poke_pink}Type{}",
					"of destroyed {C:attention}Gem{} cards",
					"{C:inactive,s:0.8}(Evolves after {C:attention,s:0.8}#2#{C:inactive,s:0.8} cards are destroyed)",
				}
			},
			j_stall_coalossal = {
				name = 'Coalossal',
				text = {
					"{X:mult,C:white}X#1#{} Mult and {C:red}+#3#{} discard",
					"if a card has been",
					"destroyed this {C:attention}ante{}",
					"{C:inactive,s:0.8}(#2#){}",
					"{br:2}ERROR - CONTACT STEAK",
					"{C:attention}Leftmost{} Joker becomes {C:poke_pink}Type{}",
					"of destroyed {C:attention}Gem{} cards",
				}
			},				
			--852
			j_stall_clobbopus = {
				name = 'Clobbopus',
				text = {
					"Each {C:clubs}#2#{} held in hand gives {C:chips}+#1#{} chips",
					"{C:inactive,s:0.8}(Evolves after triggering {C:attention,s:0.8}#3#{C:inactive,s:0.8} times)",
				}
			},
			j_stall_grapploct = {
				name = 'Grapploct',
				text = {
					"{X:mult,C:white}X#3#{} Mult",
					"{X:mult,C:white}-X#4#{} per non-{C:clubs}Club{} card held in hand",
					"{br:2}ERROR - CONTACT STEAK",
					"Each {C:clubs}#2#{} held in hand gives {C:chips}+#1#{} chips",
				}
			},
			--880
			j_stall_dracozolt = {
				name = 'Dracozolt',
				text = {
					"{C:attention}Ancient{} {B:1,C:white}#1#{C:attention}, {B:2,C:white}#2#{}",
					"{B:1,C:white}2+{} : {X:mult,C:white}X#3#{} Mult per scoring {C:attention}Gold{} card",
					"{B:1,C:white}3+{} : {C:chips}+#4#{} Chips per {C:money}$1{} you have",
					"{B:2,C:white}2+{} : Earn {C:money}$#5#{} per hand played this round",
					"{B:2,C:white}3+{} : First scoring {V:2}Spade{} card becomes {C:attention}Gold{}",
				}
			},
			--881
			j_stall_arctozolt = {
				name = 'Arctozolt',
				text = {
					"{C:attention}Ancient{} {B:1,C:white}#1#{C:attention}, {B:2,C:white}#2#{}",
					"{B:1,C:white}2+{} : Scoring {V:1}Diamond{} cards give",
					"double their Chips",
					"{B:1,C:white}3+{} : Cards with {C:chips}#6#+ {C:attention}total{} Chips",
					"give {X:mult,C:white}X#3#{} when scored",
					"{B:2,C:white}2+{} : Each {C:attention}unenhanced{} card held in hand",
					"permanently gains {C:chips}+#5#{} Chips",
					"{B:2,C:white}3+{} : Each {V:2}Heart{} card held in hand",
					"gives {X:mult,C:white}X#4#{} Mult",
				}
			},	
			--882
			j_stall_dracovish = {
				name = 'Dracovish',
				text = {
					"{C:attention}Ancient{} {B:1,C:white}#1#{C:attention}, {B:2,C:white}#2#{}",
					"{B:1,C:white}2+{} : {C:mult}+#5#{} Mult per {C:attention}consumable{} held this round {C:inactive}[{C:mult}+#7#{C:inactive}]{}",
					"{B:1,C:white}3+{} : Create a {C:tarot}Tarot{} card if {C:money}$#6#{}",
					"has been earned this round",
					"{C:inactive,s:0.8}(Must have room)",
					"{B:2,C:white}2+{} : {X:mult,C:white}X#3#{} Mult per {C:attention}consumable{}",
					"used this round: {X:mult,C:white}X#8#{}",
					"{B:2,C:white}3+{} : Earn {C:money}$#4#{} per {C:tarot}Tarot{} card used this round {C:inactive}[{C:money}$#9#{C:inactive}]{}",
				}
			},	
			--883
			j_stall_arctovish = {
				name = 'Arctovish',
				text = {
					"{C:attention}Ancient{} {B:1,C:white}#1#{C:attention}, {B:2,C:white}#2#{}",
					"{B:1,C:white}2+{} : Held {C:planet}Planet{} cards give {X:mult,C:white}X#3#{}",
					"{B:1,C:white}3+{} : Destroy leftmost {C:planet}Planet{} card to",
					"gain {C:attention}#6#{} corresponding hand levels",
					"{B:2,C:white}2+{} : Create {C:attention}1 {C:planet}Planet{} card per {C:attention}#5#{}",
					"{V:2}Heart{} cards held in hand",
					"{C:inactive,s:0.8}(Must have room)",
					"{B:2,C:white}3+{} : Retrigger {C:attention}2{} leftmost cards",
					"held in hand {C:attention}#4#{} additional time",
				}
			},				
			--965
			j_stall_varoom = {
				name = 'Varoom',      
				text = {
					"Gain {C:mult}+#1#{} Mult per {C:attention}Reroll{} and scored {C:attention}Stone",
					"card, {C:mult}-1{} Mult per hand played",
					"{C:inactive}(Currently {C:mult}+#2#{{C:inactive} Mult)",
					"{C:inactive,s:0.8}(Evolves at {C:mult,s:0.8}+#3#{C:inactive,s:0.8} Mult)",
				}
			},
			j_stall_revavroom = {
				name = 'Revavroom',      
				text = {
					"Gain {C:mult}+#1#{} Mult per {C:attention}Reroll{} and scored {C:attention}Stone",
					"cards, {C:mult}-2{} Mult per hand played",
					"{br:2}ERROR - CONTACT STEAK",
					"Played {C:attention}Toxic{} cards retrigger if a",					
					"{C:attention}Stone{} card is in poker hand",
					"{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)",
				} 
			},

		},
		poke_item = {
			c_stall_blacksludge = {
				name = "Black Sludge",
				text = {
					"Enhance {C:attention}1{} selected", 
					"card and {C:attention}2{} random cards",
					"in hand into {C:attention}Toxic cards{}", 
				},
			},
			c_stall_clue = {
				name = "Clue",
				text = {
					"Gain {C:attention}+#1#{} hand size this",
					"round and draw {C:attention}1{} card",
				},
			},
			c_stall_blackbelt = { 
				name = "Black Belt",
				text = {
					"Enhances {C:attention}#1#{} selected", 
					"card into a",
					"{C:attention}Focused card{}",
				},
			},
			c_stall_dustygeode = { 
				name = "Dusty Geode",
				text = {
					"Enhances {C:attention}#1#{} selected", 
					"card into a",
					"{B:1,V:2}#2#{C:attention} Gem card{}",
				},
			},
			c_stall_silphscope = { 
				name = "Silph Scope",
				text = {
					"Enhances {C:attention}#1#{} selected", 
					"card into a",
					"{C:attention}Vestige card{}",
				},
			},
			c_stall_choiceband = { 
				name = "Choice Band",
				text = {
					"Enhances {C:attention}#1#{} selected", 
					"card into a",
					"{C:attention}Brave card{}",
				},
			},	
			c_stall_ejectbutton = { 
				name = "Eject Button",
				text = {
					"Enhances {C:attention}#1#{} selected", 
					"card into a",
					"{C:attention}Sleight card{}",
				},
			},				
		},
		Enhanced = {
			m_stall_toxic = {
				name = "Toxic Card",
				text = {
					"Gives {X:red,C:white}X#2#{} Mult per {C:purple}Toxic{}",
					"card triggered this",			
					"{C:attention}Blind{} when triggered",
					"{br:2}ERROR - CONTACT STEAK",
					"Remove enhancement in {C:attention}#3#{} rounds,",
					"resets when a {C:attention}Blind{} is skipped",
					"{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult)",
				}
			},
			m_stall_focused = {
				name = "Focused Card",
				text = {
					"{C:poke_fighting}Combo{C:inactive}: {C:attention}#2#{}, {V:1}#3#{}",
					"{br:2}ERROR - CONTACT STEAK",
					"Permanently gain {C:mult}+#1#{} Mult",
					"if poker hand contains",
					"both {C:poke_fighting}Combo{} cards",
				}
			},
			m_stall_gem = {
				name = "Gem Card",
				text = {
					"{B:1,V:2}#2#{} {C:poke_pink}Type{} Jokers have",
					"{C:poke_pink}+#1#{} Energy while card",
					"is in poker hand",
					"{C:inactive,s:0.8}({C:poke_pink,s:0.8}Type{C:inactive,s:0.8} changes when discarded){}",
				}
			},
			m_stall_vestige = {
				name = "Vestige Card",
				text = {
					"Becomes rank of",
					"{C:attention}left{} card minus {C:attention}1{}",
				}
			},
			m_stall_brave = {
				name = "Brave Card",
				text = {
					"Changes rank or suit",
					"after being drawn {C:attention}#1#{} times",
					"{br:2}ERROR - CONTACT STEAK",					
					"{C:attention}Retriggers{} and increases", 
					"draw limit by {C:attention}1{} if scored",
					"before next draw",
					"{C:inactive,s:0.8}(#2#){}",
				}
			},
			m_stall_sleight = {
				name = "Sleight Card",
				text = {
					"Gives the highest Chips,",
					"Mult, and {X:red,C:white}X{} Mult from",
					"cards in {C:attention}poker hand{}",
					"{C:green}#1# in #2#{} chance to {C:attention}Prank{}",
				}
			},
		},		
		Spectral = {
			c_stall_z_crystal = {
				name = "Z-Crystal",
				text = {
						"Add a {C:green}Zeal{}",
						"to {C:attention}1{} selected",
						"card in your hand",
				},
			},
		},
		
		Other = {
			ancient_suits = {
				name = "Ancient Suits",
				text = {
						"Effect based on",
						"number of {C:attention}#1#{} and",
						"{C:attention}#2#{} in {C:attention}poker hand{}",
						"{C:inactive}(Effects are {C:attention}cumulative{C:inactive})",
				}
			},
			
			stall_zeal_seal = {
				name = "Zeal",
				text = {
					"Effect depends on",
					"card's enhancement",
				},
			},
			waterium_zeal = {
				name = "{X:poke_water}Waterium{} Zeal",
				text = {
					"{X:chips,C:white}X#1#{} Chips",
				},
			},
			firium_zeal = {
				name = "{X:poke_fire}Firium{} Zeal",
				text = {
					"Adds base {C:mult}Mult{} of",
					"{C:attention}poker hand{} to {C:mult}Mult{}",
				},
			},
			buginium_zeal = {
				name = "{X:green}Buginium{} Zeal",
				text = {
					"Cannot be debuffed",
					"Create a {C:attention}Pickup {C:poke_item}Item{}",
					"{C:inactive,s:0.8}(Must have room){}",
				},
			},
			icium_zeal = {
				name = "{X:planet}Icium{} Zeal",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
					"Lowers {C:attention}self-destruct{} chance",
					"Create an {C:spectral}Aura{} card if",
					"this card {C:attention}self-destructs{}",
					"{C:inactive,s:0.8}(Must have room){}",
				},
			},	
			steelium_zeal = {
				name = "{X:poke_metal}Steelium{} Zeal",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
					"when held in hand",
					"Gain {X:mult,C:white}X#2#{} Mult per",
					"{C:money}$#3#{} earned this round",
				},
			},	
			rockium_zeal = {
				name = "{X:poke_earth}Rockium{} Zeal",
				text = {
					"+1 hand selection limit",
					"while card is selected",
					"{C:inactive,s:0.8}(Max of 1){}"
				},
			},
			electrium_zeal = {
				name = "{X:poke_lightning,C:black}Electrium{} Zeal",
				text = {
					"Earn {C:money}$#1#{} at end of",
					"round per hand played",
					"while held in hand",
					"{C:inactive,s:0.8}(Currently {C:money}$#2#{C:inactive,s:0.8})"
				},
			},	
			psychium_zeal = {
				name = "{X:poke_psychic}Psychium{} Zeal",
				text = {
					"Increase all {C:attention}listed{}",
					"{C:green}probabilities{} by {C:attention}#1#{}",
					"while in {C:attention}poker hand{}",
				},
			},	
			groundium_zeal = {
				name = "{X:poke_hazard}Groundium{} Zeal",
				text = {
					"Cannot destroy self",
					"All {C:poke_hazard}Hazard{} cards held in hand",
					"retrigger {C:attention}#1#{} additional time",
					"if card is in {C:attention}poker hand{}",
				},
			},				
			grassium_zeal = {
				name = "{X:poke_grass}Grassium{} Zeal",
				text = {
					"Earn {C:money}$#1#{} per Growth",
					"Reset Growth and create a",
					"{C:planet}Planet{} card instead of",
					"becoming a {C:attention}Flower{} card",
					"{C:inactive,s:0.8}(Must have room){}",
				},
			},
			fairium_zeal = {
				name = "{X:poke_fairy}Fairium{} Zeal",
				text = {
					"{X:mult,C:white}X#1#{} Mult per {C:attention}unique{}",
					"Rank in poker hand",
				},
			},
			poisonium_zeal = {
				name = "{X:tarot}Poisonium{} Zeal",
				text = {
					"Increase Toxic scaling",
					"by {X:mult,C:white}X#1#{} Mult",
					"while in poker hand",
				},
			},
			fightinium_zeal = {
				name = "{X:poke_fighting}Fightinium{} Zeal",
				text = {
					"Permanently gain {C:chips}+#2#{} Chips",
					"and {C:mult}+#1#{} Mult when",
					"card upgrades itself"
				},
			},
			dragonium_zeal = {
				name = "{X:poke_dragon}Dragonium{} Zeal",
				text = {
					"Increase max {C:poke_pink}Energy{} of a",
					"fully {C:poke_pink}Energized {B:1,V:2}#1#{}",
					"{C:poke_pink}Type{} Joker when discarded",
				},
			},
			ghostium_zeal = {
				name = "{X:spectral}Ghostium{} Zeal",
				text = {
					"Create a {C:spectral}Spectral{} card",
					"if {C:attention}poker hand{} has exactly",
					"{C:attention}#1#{} cards with higher ranks",
				},
			}, 
			flyinium_zeal = {
				name = "{X:white,C:black}Flyinium{} Zeal",
				text = {
					"Return to deck and gain",
					"{X:mult,C:white}X#1#{} Mult if card scored,", 
					"resets each ante",
					"{br:2}ERROR - CONTACT STEAK",
					"Retriggers {C:attention}#2#{} additional times",
					"if card has scored this round",
					"{C:inactive,s:0.8}(#3#){}",
				},
			},
			darkinium_zeal = {
				name = "{X:poke_dark}Darkinium{} Zeal",
				text = {
					"Create a {C:attention}Tag{}",
					"if card {C:attention}Pranks{}",
				},
			},
			normalium_zeal = {
				name = "{X:poke_colorless}Normalium{} Zeal",
				text = {
					"Permanently gain {C:chips}+#1#{} Chips,",
					"{C:mult}+#2#{} Mult, or {X:mult,C:white}X#3#{} Mult",
					"when card changes",
					"{C:attention}Rank{} or {C:attention}Suit{}",
				},
			},
			stall_gem = {
				name = "Gem Card",
				text = {
					"{B:1,V:2}#2#{} {C:poke_pink}Type{} Jokers have",
					"{C:poke_pink}+#1#{} Energy while card",
					"is in poker hand",
					"{C:inactive,s:0.8}({C:poke_pink,s:0.8}Type{C:inactive,s:0.8} changes when discarded){}",
				}
			},
			stall_prank = {
				name = "Pranks",
				text = {
					"{C:attention}30%{}: Card moves position",
					"{C:attention}30%{}: Card doesn't score ",
					"{C:attention}20%{}: Shuffle poker hand ",
					"{C:attention}20%{}: Random Joker moves",
				
				}
			},
			stall_priority = {
				name = "Priority",
				text = {
					"Cards drawn in most",
					"recent draw step",
				}
			},
		},
	},
	misc = {
		dictionary = {
			stall_regular_pokemon1 = "Regular Pokemon 1/5",
			stall_regular_pokemon2 = "Regular Pokemon 2/5",
			stall_regular_pokemon3 = "Regular Pokemon 3/5",
			stall_regular_pokemon4 = "Regular Pokemon 4/5",
			stall_regular_pokemon5 = "Regular Pokemon 5/5",
			stall_Alolan_starters = "Alolan Starters",
			stall_toxic_pokemon1 = "Toxic Pokemon 1/2",
			stall_toxic_pokemon2 = "Toxic Pokemon 2/2",
			stall_items = "Modifier Items",
			stallzeal_variable = "Zeal",

		},
	
		labels = {
			stall_zeal_seal = "Zeal",
		},
	},
}