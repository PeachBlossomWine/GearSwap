--------------------------------------
-- Gear selection
--------------------------------------

if item_available('Shamash Robe') then
	gear.whm_body_idle = 'Shamash Robe'
	gear.whm_dt_ring = 'Inyanga Ring'
	gear.whm_dt_hands = 'Inyanga Dastanas +2'
else
	gear.whm_body_idle = 'Piety Bliaut +4'
	gear.whm_dt_ring = 'Gelatinous Ring +1'
	gear.whm_dt_hands = 'Nyame Gauntlets'
end

if item_available('Regal Cuffs') then
	gear.whm_hands_enfeebling = 'Regal Cuffs'
else
	gear.whm_hands_enfeebling = 'Theophany Mitts +4'
end

if item_available('Kaykaus Cuffs +1') then
	gear.whm_hands_enfeebling_resist = 'Kaykaus Cuffs +1'
else
	gear.whm_hands_enfeebling_resist = 'Theophany Mitts +4'
end

if item_available('Yagrush') then
	gear.whm_aoe_weapon = 'Yagrush'
else
	gear.whm_aoe_weapon = 'Daybreak'
end

if item_available("Weather. Ring +1") then
	gear.macc_fc_ring = "Weather. Ring +1"
else
	gear.macc_fc_ring = "Weather. Ring"
end


-- Empy JSE

if item_available("Ebers Pant. +3") then
	gear.whm_empy_legs = "Ebers Pant. +3"
elseif item_available("Ebers Pant. +2") then
	gear.whm_empy_legs = "Ebers Pant. +2"
else
	gear.whm_empy_legs = "Ebers Pant. +1"
end

if item_available("Ebers Cap +3") then
	gear.whm_empy_head = "Ebers Cap +3"
	gear.fc_head = "Ebers Cap +3"
elseif item_available("Ebers Cap +2") then
	gear.whm_empy_head = "Ebers Cap +2"
	gear.fc_head = "Ebers Cap +2"
else
	gear.whm_empy_head = "Ebers Cap +1"
	gear.fc_head = "Vanya Hood"
end

if item_available("Ebers Duckbills +3") then
	gear.whm_empy_feet = "Ebers Duckbills +3"
elseif item_available("Ebers Duckbills +2") then
	gear.whm_empy_feet = "Ebers Duckbills +2"
else
	gear.whm_empy_feet = "Ebers Duckbills +1"
end

if item_available("Ebers Mitts +3") then
	gear.whm_empy_hands = "Ebers Mitts +3"
elseif item_available("Ebers Mitts +2") then
	gear.whm_empy_hands = "Ebers Mitts +2"
else
	gear.whm_empy_hands = "Ebers Mitts +1"
end

if item_available("Ebers Bliaut +3") then
	gear.whm_empy_body = "Ebers Bliaut +3"
elseif item_available("Ebers Bliaut +2") then
	gear.whm_empy_body = "Ebers Bliaut +2"
else
	gear.whm_empy_body = "Ebers Bliaut +1"
end

if item_available("Ebers Earring +2") then
	gear.empy_earring = "Ebers Earring +2"
elseif item_available("Ebers Earring +1") then
	gear.empy_earring = "Ebers Earring +1"
elseif item_available("Ebers Earring") then
	gear.empy_earring = "Ebers Earring"
else
	gear.empy_earring = "Crep. Earring"
end

-- Refresh gear
if item_available('Chironic Hat') then
	gear.whm_idle_head = gear.chironic_refresh_head
else
	gear.whm_idle_head = 'Inyanga Tiara +2'
end

if item_available('Chironic Gloves') then
	gear.whm_idle_hands = gear.chironic_refresh_hands
else
	gear.whm_idle_hands = 'Inyanga Dastanas +2'
end

if item_available('Chironic Hose') then
	gear.whm_idle_legs = gear.chironic_refresh_legs
else
	gear.whm_idle_legs = 'Assid. Pants +1'
end

if item_available('Chironic Slippers') then
	gear.whm_idle_feet = gear.chironic_refresh_feet
else
	gear.whm_idle_feet = 'Inyanga Crackows +2'
end

if item_available("Moonlight Cape") then
	gear.whm_dt_back = {name="Moonlight Cape",priority=500}
else
	gear.whm_dt_back = {name="Moonbeam Cape",priority=500}
end

if item_available('Crepuscular Cloak') then
	gear.impact_body = "Crepuscular Cloak"
else
	gear.impact_body = "Twilight Cloak"
end

-- Weapons sets
sets.weapons.Yagrush = {main="Yagrush",sub="Genmei Shield"}
sets.weapons.YagDW = {main="Yagrush",sub="Kraken Club"}
sets.weapons.Tishtrya = {main="Tishtrya",sub="Genmei Shield"}
sets.weapons.Maxentius = {main="Maxentius",sub="Genmei Shield"}
sets.weapons.LorgMor = {main="Lorg Mor",sub="Genmei Shield"}
sets.weapons.DualWeapons = {main="Tishtrya",sub="Daybreak"}
sets.weapons.DualYag = {main="Yagrush",sub="Daybreak"}
sets.weapons.DualTish = {main="Tishtrya",sub="Daybreak"}
sets.weapons.DualMaxen = {main="Maxentius",sub="Daybreak"}
sets.weapons.Blue = {main="Maxentius",sub="Genmei Shield"}

sets.buff.Sublimation = {waist="Embla Sash"}
sets.buff.DTSublimation = {waist="Embla Sash"}

-- Precast Sets

-- Fast cast sets for spells
-- 80% Cap
-- 79-81% FC at the moment with 11/10 Quick Magic
-- Could get Chironic Feet and lucky aug of 7 to overcap, or 6 to cap
sets.precast.FC = {
	main=gear.grioavolr_fc_staff,	-- 11% FC (7+4)
	sub="Clerisy Strap +1",			-- 03% FC
	ammo="Impatiens",				-- 02% QM
	head="Bunzi's Hat",				-- 10% FC
	neck="Cleric's Torque +2",		-- 10% FC
	ear1="Malignance Earring",		-- 04% FC
	ear2="Loquacious Earring",		-- 02% FC
	body={name="Inyanga Jubbah +2",priority=100},	-- 14% FC
	hands="Gende. Gages +1",		-- 07% FC
	ring1=gear.weather_ring,		-- 05% FC 03% QM
	ring2="Lebeche Ring",			-- 02% QM
	back="Perimede Cape",			-- 04% QM
	--back="Fi Follet Cape +1",		-- 10% FC
	waist="Witful Belt",			-- 03% FC 03% QM
	legs="Ayanmo Cosciales +2",		-- 06% FC
	feet="Regal Pumps +1"			-- 05-7% FC
}

sets.precast.FC.Impact =  set_combine(sets.precast.FC, {head=empty,body=gear.impact_body})
sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {main="Daybreak",sub="Genmei Shield"})

-- Precast sets to enhance JAs
sets.precast.JA.Benediction = {body="Piety Bliaut +4"}
sets.precast.JA.Devotion = {head="Piety Cap +1"}
sets.precast.JA.Sublimation = {waist="Embla Sash"}

--------------------------------
-- Waltz set (chr and vit)
sets.precast.Waltz = {}

-- Weaponskill sets

-- Default set for any weaponskill that isn't any more specifically defined
sets.precast.WS = {
	ammo="Crepuscular Pebble",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear="Ishvara Earring",
	right_ear="Moonshade Earring",
	left_ring="Vertigo Ring",
	right_ring="Rufescent Ring",
	back=gear.cure_jse_back,
}
	
sets.precast.WS.Dagan = {}
	
sets.MaxTP = {ear1="Telos Earring",ear2="Cessance Earring"}
sets.MaxTP.Dagan = {ear1="Etiolation Earring",ear2="Malignance Earring"}

--sets.precast.WS['Flash Nova'] = {}

--sets.precast.WS['Mystic Boon'] = {}

-- Midcast Sets

sets.Kiting = {feet="Crier's Gaiters"}
sets.latent_refresh = {waist="Fucho-no-obi"}
sets.latent_refresh_grip = {sub="Oneiros Grip"}
sets.TPEat = {neck="Chrys. Torque"}
sets.DayIdle = {}
sets.NightIdle = {}
sets.TreasureHunter = set_combine(sets.TreasureHunter, {legs=gear.chironic_treasure_legs})

--Situational sets: Gear that is equipped on certain targets
--sets.Self_Healing = {neck="Phalaina Locket",ring1="Kunaji Ring",ring2="Asklepian Ring",waist="Gishdubar Sash"}
--sets.Cure_Received = {neck="Phalaina Locket",ring1="Kunaji Ring",ring2="Asklepian Ring",waist="Gishdubar Sash"}
sets.Self_Refresh = {back="Grapevine Cape",waist="Gishdubar Sash",feet="Inspirited Boots"}

-- Conserve Mp set for spells that don't need anything else, for set_combine.
-- 25% when /BLM or /SCH

--     PDT/DT:    -50%+
--     SIRD: 10% + 96% = 106%
sets.ConserveMP = {						-- CMP     /    PDT/DT    /    SIRD
	main="Queller Rod",					--  
	sub="Genmei Shield",				--            /     10
	ammo=gear.dt_ammo,					--            /    3            11
	head=gear.vanya_cmp_head,			-- 6		/				/	(15)	
	body="Theo. Bliaut +4",
	hands=gear.chironic_sird_hands,		--	 						31 (20+11)
	legs=gear.whm_empy_legs,			--            /     12
	feet="Theo. Duckbills +4",			--                            29
	neck="Loricate Torque +1",			--            /    6            5
	waist="Korin Obi",
	left_ear="Nourish. Earring +1",		--                         5
	--right_ear="Magnetic Earring",		--                             8
	right_ear="Halasz Earring",			--                             5
	left_ring="Murky Ring",			--                10
	right_ring="Freke Ring",			--                            10
	back=gear.jse_cure_back,			--             10
}


sets.midcast.Teleport = sets.ConserveMP
sets.midcast['Warp II'] = sets.ConserveMP
sets.midcast['Arise'] = sets.ConserveMP
sets.midcast['Arise'].DT = set_combine(sets.ConserveMP, {

})	
-- Gear for Magic Burst mode.
sets.MagicBurst = {neck="Mizu. Kubikazari",ring1="Mujin Band"}

sets.midcast.FastRecast = set_combine(sets.precast.FC, {
	ammo="Hasty Pinion +1",
})

	
-- Cure sets
-- Cure potency cap is 50% (outside of CPII)

sets.midcast['Full Cure'] = sets.midcast.FastRecast
sets.midcast['Sacrifice'] = sets.midcast.FastRecast

-- Currently 56% CP, 15% CP II... 20% Haste 9.5 Cure VI with no arts vs 8.3
-- Honestly, Cureskin and MP return are required, but capped gear haste is as well
-- sets.midcast.Cure = {
	-- main="Chatoyant Staff",		-- 10% CP
	-- sub="Enki Strap",			-- 
	-- ammo="Pemphredo Tathlum",
	-- head="Kaykaus Mitra +1",	-- 11% CP 02% CP II
	-- neck="Cleric's Torque +2",		-- 10% CP
	-- ear1="Mendicant's Earring",	-- 05% CP
	-- ear2="Glorious Earring",	-- 02% CP II
	-- body="Theo. Bliaut +4",		-- 06% CP II
	-- hands="Theophany Mitts +4",	-- 04% CP II
	-- ring1="Lebeche Ring",		-- 03% CP
	-- ring2="Janniston Ring",		-- 05% CP II
	-- back=gear.cure_jse_back,	-- +10 Solace
	-- waist="Luminary Sash",
	-- legs="Ebers Pant. +3",		-- 07% HP -> MP
	-- feet="Kaykaus Boots +1"		-- 17% CP (11 + 06) 02% CP II
-- }

-- CureSolace
-- HP: 2372
-- DT: 59DT (10+3+6+10+7+10+13)
-- Haste
-- Enmity- 
-- CP
-- CP II
-- SIRD
-- FC

 sets.midcast.Cure = {
	main="Queller Rod",					-- Enmity -15, 15% CP, 2% CP II
	--main="Raetic Rod +1",				-- 23% CP, 10% CP II
	sub="Genmei Shield",                                            --            /     10
	ammo=gear.dt_ammo,                                                --            /    3            11
	head=gear.whm_empy_head,                                        -- 22%
	body="Theo. Bliaut +4",
	hands=gear.chironic_sird_hands,									--	 						31
	legs=gear.whm_empy_legs,                                        --            /     12
	feet="Theo. Duckbills +4",                                        --                            29
	neck="Loricate Torque +1",                                        --            /    6            5
	waist="Korin Obi",
	left_ear="Nourish. Earring +1",                                    -- 6%                        5
	--right_ear="Magnetic Earring",                                    --                             8
	right_ear="Halasz Earring",                                    --                             5
	left_ring="Murky Ring",                                        --                10
	right_ring="Gelatinous Ring +1",			-- 07 PDT +1MDT
	--right_ring="Freke Ring",                                        --                            10
	back=gear.jse_cure_back,                                        -- 10%            10
}

-- Ebers +1 39%
sets.midcast.CureSolace = set_combine(sets.midcast.Cure, { body="Ebers Bliaut +3" } )
sets.midcast.Curaga = sets.midcast.Cure
sets.midcast.LightWeatherCure = set_combine(sets.midcast.Cure, { waist="Korin Obi" } )
sets.midcast.LightWeatherCureSolace = set_combine(sets.midcast.Cure, { body="Ebers Bliaut +3", waist="Korin Obi" } )
sets.midcast.LightDayCureSolace = set_combine(sets.midcast.Cure, { body="Ebers Bliaut +3", waist="Korin Obi" } )
sets.midcast.LightDayCure = set_combine(sets.midcast.Cure, { waist="Korin Obi" } )
sets.midcast.LightWeatherCuraga = set_combine(sets.midcast.Cure ,{ waist="Korin Obi" } )
sets.midcast.LightDayCuraga = set_combine(sets.midcast.Cure, { waist="Korin Obi" } )

-- Divine Benison is -25 Enmity for status removal, another -10 from Ebers Legs
-- Tranquil Heart is -25 Enmity EXTRA at 500 skill (@520 now, over cap)

-- At or over Cap
-- CP (50% Cap) 	- 23 Club + 11 Head + 10 Neck + 11 Feet = 55%, 5% OVER CAP
-- CP II (30% Cap) 	- 10 Club + 2 Earring + 4 Hands + 4 (Kaykaus +1 Set) = 20%, 10% under cap, +6% more if Curaga
-- DT (50% Cap) 	- Shield 10 + ammo 3 + Ebers Earring 3 + dring 10 + gel ring 7 + ambu cape 10 + legs 13 = 56%, 6% OVER CAP
-- Haste (25% Cap) 	- 6 Head + 3 Hands + 10 Ambu Cape + 5 Legs + 3 Feet = 27%, 2% OVER CAP
-- Enmity (50 cap) 	- 5 Merits + 6 Head + 25 JSE Neck + 8 Earring + 5 Earring + 7 Hands + 6 Feet = 62, 12 OVER CAP, extra +6 if Curaga

-- FC (80% Cap)
-- HP
-- MEVA
-- MDB
-- DEF
-- EVA
-- MND
-- VIT
-- SIRD???
sets.midcast.Cure.DT = {
	--main="Queller Rod",					-- Enmity -15, 15% CP, 2% CP II
	main="Raetic Rod +1",				-- 23% CP, 10% CP II
	sub="Genmei Shield",				-- 10 PDT
	ammo="Staunch Tathlum +1",			-- 03 DT, Resistance to all status ailments +11, SIRD -11%
	head="Kaykaus Mitra +1",			-- 11% CP 02% CP II set bonus, 6% Haste, Enmity-6, Cure Spellcasting time -7%
	neck="Cleric's Torque +2",			-- Enmity -25, 10% CP
	--ear1="Odnowa Earring +1",			-- 3DT, 2MDT, 110MP -> HP
	ear1=gear.empy_earring,				-- Enmity - 8, 3 DT
	ear2="Glorious Earring",			-- Enmity -5 2% CP II
	body="Theo. Bliaut +4",				-- 06% CP II, Enmity -6, 3% Haste (But using +18 Solace Body except for Curagas. Same Haste on Ebers)
	hands="Theophany Mitts +4",			-- 04% CP II, Enmity -7, 3% Haste
	ring1="Murky Ring",				-- 10 DT
	ring2="Gelatinous Ring +1",			-- 07 PDT +1MDT
	back=gear.cure_jse_back,			-- 10 DT 10% Haste
	waist="Luminary Sash",				-- Replaced with Korin Obi automatically if appropriate
	legs="Ebers Pant. +3",				-- 5% Haste, 13DT, 20%+ Benison FC, -10+ Benison Enmity, 15% Healing Magic FC
	feet="Kaykaus Boots +1"				-- Enmity -6, 11% CP, 02% CP II set bonus, 3% Haste, Cure Spellcasting time -7%, SIRD -12%
}

--    Cure: 48% + 2% II
--     PDT/DT:    -50%+
--     SIRD: 10% + 96% = 106%
sets.midcast.Cure.SIRD = {                                            -- Cure     /    PDT/DT    /    SIRD
	main="Queller Rod",                                                -- 10% / 2% 
	sub="Genmei Shield",                                            --            /     10
	ammo=gear.dt_ammo,                                                --            /    3            11
	head=gear.whm_empy_head,                                        -- 22%
	body="Theo. Bliaut +4",
	hands=gear.chironic_sird_hands,									--	 						31
	legs=gear.whm_empy_legs,                                        --            /     12
	feet="Theo. Duckbills +4",                                        --                            29
	neck="Loricate Torque +1",                                        --            /    6            5
	waist="Korin Obi",
	left_ear="Nourish. Earring +1",                                    -- 6%                        5
	--right_ear="Magnetic Earring",                                    --                             8
	right_ear="Halasz Earring",                                    --                             5
	left_ring="Murky Ring",                                        --                10
	right_ring="Freke Ring",                                        --                            10
	back=gear.jse_cure_back,                                        -- 10%            10
}

--ear1="Ethereal Earring",			-- Damage to MP
--hands="Bunzi's Gloves",			-- 08 DT, Enmity -8 3% Haste
		
sets.midcast.CureSolace.DT = set_combine(sets.midcast.Cure.DT, {body="Ebers Bliaut +3"}) -- 3% Haste
sets.midcast.LightWeatherCure.DT = set_combine(sets.midcast.Cure.DT, {waist="Korin Obi"})
sets.midcast.LightWeatherCureSolace.DT = set_combine(sets.midcast.Cure.DT, {body="Ebers Bliaut +3",waist="Korin Obi"})
sets.midcast.LightDayCureSolace.DT = set_combine(sets.midcast.Cure.DT, {body="Ebers Bliaut +3",waist="Korin Obi"})
sets.midcast.LightDayCure.DT = set_combine(sets.midcast.Cure.DT, {waist="Korin Obi"})
sets.midcast.LightDayCure.SIRD = set_combine(sets.midcast.Cure.SIRD, {waist="Korin Obi"})
sets.midcast.Curaga.DT = set_combine(sets.midcast.Cure.DT, {})
sets.midcast.LightWeatherCuraga.DT = set_combine(sets.midcast.Cure.DT, {waist="Korin Obi"})
sets.midcast.LightDayCuraga.DT = set_combine(sets.midcast.Cure.DT, {waist="Korin Obi"})

sets.midcast["Reraise"] = sets.midcast.Cure.DT
sets.midcast["Reraise"].DT = sets.midcast.Cure.DT

--Melee Curesets are used whenever your Weapons state is set to anything but None.
sets.midcast.MeleeCure = sets.midcast.Cure 

sets.midcast.MeleeCure.DT = set_combine(sets.midcast.Cure.DT, {})

sets.midcast.MeleeCureSolace = set_combine(sets.midcast.MeleeCure, {body="Ebers Bliaut +3"})
sets.midcast.MeleeLightWeatherCure = set_combine(sets.midcast.MeleeCure, {waist="Korin Obi"})
sets.midcast.MeleeLightWeatherCureSolace = set_combine(sets.midcast.MeleeCure, {body="Ebers Bliaut +3",waist="Korin Obi"})
sets.midcast.MeleeLightDayCureSolace = set_combine(sets.midcast.MeleeCure, {body="Ebers Bliaut +3",waist="Korin Obi"})
sets.midcast.MeleeLightDayCure = set_combine(sets.midcast.MeleeCure, {waist="Korin Obi"})
sets.midcast.MeleeCuraga = set_combine(sets.midcast.MeleeCure, {})
sets.midcast.MeleeLightWeatherCuraga = set_combine(sets.midcast.MeleeCure, {waist="Korin Obi"})
sets.midcast.MeleeLightDayCuraga = set_combine(sets.midcast.MeleeCure, {waist="Korin Obi"})

sets.midcast.MeleeCureSolace.DT = set_combine(sets.midcast.Cure.DT, {body="Ebers Bliaut +3"})
sets.midcast.MeleeLightWeatherCure.DT = set_combine(sets.midcast.Cure.DT, {waist="Korin Obi"})
sets.midcast.MeleeLightWeatherCureSolace.DT = set_combine(sets.midcast.Cure.DT, {body="Ebers Bliaut +3",waist="Korin Obi"})
sets.midcast.MeleeLightDayCureSolace.DT = set_combine(sets.midcast.Cure.DT, {body="Ebers Bliaut +3",waist="Korin Obi"})
sets.midcast.MeleeLightDayCure.DT = set_combine(sets.midcast.Cure.DT, {waist="Korin Obi"})
sets.midcast.MeleeCuraga.DT = set_combine(sets.midcast.Cure.DT, {})
sets.midcast.MeleeLightWeatherCuraga.DT = set_combine(sets.midcast.Cure.DT, {waist="Korin Obi"})
sets.midcast.MeleeLightDayCuraga.DT = set_combine(sets.midcast.Cure.DT, {waist="Korin Obi"})

-- 510+16 Base ML50 Skill, 679 skill with gear, 116% Cursna
-- (10 + Healing-Skill / 30) * (1 + Cursna Gear / 100) * (1 + Cursna Gear Recieved / 100)
-- ~70.5% chance to remove. Empy would push to near 100
-- If target has 45+ received gear, it'd be 95/79.34% without empy (100% with), with empy only need like 17
-- 29% Haste, over cap!! Can switch back to Fast Cast cape then
-- 09% Fast Cast, -10 = -1% Fast Cast, Divine Benison + 50% = 49%, Yagrush +20 = 69%
-- 4.5s recast atm

sets.midcast.Cursna = set_combine(sets.midcast.FastRecast, {
	--main="Gambanteinn",
	main="Yagrush",
	sub="Thuellaic Ecu +1",			--02% Haste	
	-- sub="Chanter's Shield",		--03% Fast Cast	
	ammo="Incantor Stone",			--02% Fast Cast
	head=gear.vanya_cursna_head,	--06% Haste
	neck="Debilis Medallion",		--15% Cursna
	--ear1="Beatific Earring",
	ear1="Meili Earring",			--10 Healing Magic skill
	ear2=gear.empy_earring,			--11 Healing Magic skill, 3DT. Can be 12 with +2, 5DT or 6- with +2
	body="Ebers Bliaut +3",			--03% Haste
	hands="Fanatic Gloves",			--15% Cursna, 10 Healing Magic max aug, 03% Haste, 07% Fast Cast
	ring1="Haoma's Ring",			--15% Cursna
	ring2="Menelaus's Ring",		--20% Cursna, -10% Fast Cast
	back="Alaunus's Cape",			--25% Cursna, 10% Haste
	waist="Bishop's Sash",			--5 Healing Magic Skill
	legs="Theo. Pantaloons +4",			--21% Cursna, 05% Haste
	feet=gear.vanya_cursna_feet		--05% Cursna, 03% Haste
})

sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast, {
	main="Yagrush",
	neck="Cleric's Torque +2",
	back="Mending Cape"
})
sets.midcast.Erase = set_combine(sets.midcast.StatusRemoval, {neck="Cleric's Torque +2"})

-- Barspell/Boost caps at 500 enhancing skill
-- ML20 naked with merits: 496 skill
-- 512 skill, 522 with Mimir, can't swap in legs unless 526+
sets.midcast['Enhancing Magic'] = {
	main=gear.gada_enhancing_club, 							-- 5% (could be 6%)
	sub="Ammurapi Shield",
	ammo="Staunch Tathlum +1",
	head=gear.enh_duration_head, 							-- 10%
	neck="Incanter's Torque",
	ear1="Mimir Earring",
	ear2="Andoaa Earring",
	body=gear.enh_duration_body, 							-- 10%
	hands=gear.enh_duration_hands, 							-- 09% (could be 10%)
	ring1={name="Stikini Ring +1",bag="Wardrobe 1"},
	ring2={name="Stikini Ring +1",bag="Wardrobe 4"},
	back="Mending Cape",
	waist="Embla Sash", 									-- 10%
	legs="Piety Panta. +4",
	feet="Theophany Duckbills +4"							-- 10%
}

sets.midcast['Enhancing Magic'].Duration = set_combine(sets.midcast['Enhancing Magic'], {
	head=gear.enh_duration_head, 							-- 10%
	body=gear.enh_duration_body, 							-- 10%
	hands=gear.enh_duration_hands, 							-- 10%
	waist="Embla Sash", 									-- 10%
	legs=gear.enh_duration_legs, 							-- 10%
	feet="Theophany Duckbills +4"							-- 10%
})
	
-- 501 skill, 236 Max resistance	
sets.midcast.BarElement = set_combine(sets.midcast['Enhancing Magic'].Duration, {
	ammo="Staunch Tathlum +1",
	main="Beneficus",
	head="Ebers Cap +3",
	neck="Loricate Torque +1",
	left_ear="Genmei Earring",
	body="Ebers Bliaut +3",
	hands="Ebers Mitts +3",
	back=gear.idle_jse_back,								
	waist="Embla Sash", 									-- 10%
	legs="Piety Panta. +4",
	feet="Ebers Duckbills +3"
})

--496 skill until Mimir, then can take out Andoaa Earring
sets.midcast.BarStatus = set_combine(sets.midcast['Enhancing Magic'].Duration, {
	ammo="Staunch Tathlum +1",
	neck="Sroda Necklace",
	back=gear.idle_jse_back,								
})

-- Regen IV is 30/tick base
-- WHM Merits +5
-- WHM Gift +5
-- Telchine +0-3 each
-- Bole+Inyanga+Piety = 76% (10+14+52%)
-- Duration JP +60seconds
-- 10% duration is ~20 seconds
-- Current mix: 65hp/tic for 3m41s
-- Current max potency mix: 74hp/tic for 2m24s, can get 
-- Absolute Max duration: 4m40s

-- 2m 24s
sets.midcast.Regen = {
	-- Potency
	main="Bolelabunga",				-- 10% Regen
	head="Inyanga Tiara +2",		-- 14% Regen
	body="Piety Bliaut +4",			-- 52% Regen
	hands=gear.tel_regen_hands,		-- 3 Regen
	legs=gear.tel_regen_legs,		-- 3 Regen
	feet="Bunzi's Sabots",			-- 1-9 Potency, currently at 7 r20 can go to 9 r25
	
	-- Duration
	sub="Ammurapi Shield",			-- 10% Duration
	waist="Embla Sash", 			-- 10% Duration
}

--3m 44s
sets.midcast.Regen.DT = {
	-- Potency
	main="Bolelabunga",				-- 10% Regen
	head="Inyanga Tiara +2",		-- 14% Regen
	body="Piety Bliaut +4",			-- 52% Regen
	--hands=gear.tel_regen_hands,		-- 3 Regen
	--legs=gear.tel_regen_legs,		-- 3 Regen
	--feet=gear.tel_regen_feet		-- 3 Regen
	--feet="Bunzi's Sabots"		-- 1-9 Potency, currently at 2, can go to 7 r20, 9 r25
	
	-- Duration
	sub="Ammurapi Shield",			-- 10% Duration
	-- head=gear.enh_duration_head, 							-- 10%
	-- body=gear.enh_duration_body, 							-- 10%
	hands="Ebers Mitts +3",			-- Regen duration +24 seconds (8 ticks)	
	legs="Theophany Pantaloons +4",		-- Regen duration +24 seconds (8 ticks)
	feet=gear.enh_duration_feet,		-- 10% Duration

	waist="Embla Sash", 			-- 10% Duration
}		

-- Buff for duration
sets.midcast.Protectra = set_combine(sets.midcast['Enhancing Magic'].Duration, {})
sets.midcast.Protect = sets.midcast.Protectra 
sets.midcast.Shellra = set_combine(sets.midcast['Enhancing Magic'].Duration, {})
sets.midcast.Shell = sets.midcast.Shellra
sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'].Duration, {})

sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {
	neck="Nodens Gorget",
	ear1="Earthcry Earring",
	waist="Siegel Sash",
	legs="Shedir Seraweels"	-- Don't Have
})

sets.midcast.Aquaveil = set_combine(sets.midcast['Enhancing Magic'], {
	main="Vadose Rod",
	head="Chironic Hat",
	hands="Regal Cuffs",
	waist="Emphatikos Rope",
	legs="Shedir Seraweels"
})
sets.midcast.Auspice = set_combine(sets.midcast['Enhancing Magic'].Duration,{feet="Ebers Duckbills +3"})

sets.midcast.Impact = {}

--Elemental based magic
sets.midcast['Elemental Magic'] = {}
sets.midcast['Elemental Magic'].Resistant = sets.midcast['Elemental Magic']

--Light based magic
sets.midcast['Divine Magic'] = {
	main="Daybreak",
	sub="Ammurapi Shield",
	ammo="Ghastly Tathlum +1",
	head="",
	body="Cohort Cloak +1", -- Bunzi Head/Shamash or Bunzi Body for MDMG vs. MAB?
	hands="Bunzi's Gloves",
	legs="Bunzi's Pants",
	feet="Bunzi's Sabots",
	neck="Sibyl Scarf",
	waist="Eschan Stone",
	left_ear="Regal Earring",
	right_ear="Malignance Earring",
	left_ring="Medada's Ring",
	right_ring="Metamor. Ring +1",
	back=gear.cure_jse_back -- Swap out for a MND+30/MACC+20/MAB+10 one if desired
}
sets.midcast.Holy = {}

--Dark based magic
sets.midcast['Dark Magic'] = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
	ammo="Pemphredo Tathlum",
	head="Pixie Hairpin +1",
	body=gear.whm_body_idle,
	hands=gear.whm_hands_enfeebling,
	legs="Inyanga Shalwar +2",
	feet="Inyanga Crackows +2",
	neck="Erra Pendant",
	waist="Fucho-no-obi",
	left_ear="Regal Earring",
	right_ear="Malignance Earring",
	left_ring="Evanescence Ring",
	right_ring="Archon Ring",
	back=gear.jse_macc_fc_back
}

sets.midcast.Drain = sets.midcast['Dark Magic']
sets.midcast.Drain.Resistant = sets.midcast.Drain
sets.midcast.Aspir = sets.midcast.Drain
sets.midcast.Aspir.Resistant = sets.midcast.Drain.Resistant

sets.midcast['Enfeebling Magic'] = {
	main="Daybreak", 	-- 40Macc, 242 Skill, 30MND
	--main="Yagrush", 	-- 40Macc, 269 Skill, at R15 you get 30 more MAcc
	--main="Bunzi's Rod", -- 40Macc, 255 Skill, 15 MND, at Rank 16-20 you get 1-5 more MAcc
	sub="Ammurapi Shield",
	ammo="Quartz Tathlum +1",	-- 4MND, 4 Enfeebling Skill
	head="Theophany Cap +4",
	neck="Cleric's Torque +2",		-- 15MND/INT
	ear1="Regal Earring",
	ear2="Malignance Earring",
	body="Theo. Bliaut +4",
	hands="Regal Cuffs",		-- 20% Duration, 45 Macc, 40INT, 40MND
	ring1="Kishar Ring",		-- 10% Duration, 05 Macc
	ring2="Metamor. Ring +1",	-- 16 INT/MND, 11-15 Macc
	back="Aurist's Cape +1",
	waist="Obstin. Sash",		-- 05% Duration, 05MND, 05 Macc (R5/20)
	legs=gear.chironic_enfeeble_legs,	-- 20Macc, 29MND, Immunobreak+1; Aug: 37Macc, 7MND
	feet="Theo. Duckbills +4"
	
	-- ammo="Pemphredo Tathlum",
	-- neck="Erra Pendant",
	-- ring2={name="Stikini Ring +1",bag="Wardrobe 4"},
}

sets.midcast['Enfeebling Magic'].Resistant = set_combine(sets.midcast['Enfeebling Magic'], {    
	main="Bunzi's Rod", -- 40Macc, 255 Skill, 15 MND, at Rank 16-20 you get 1-5 more MAcc
	hands="Kaykaus Cuffs +1", -- 53Macc (33+20), 47(35+12) MND, 16 Skill
	ring2={name="Stikini Ring +1",bag="Wardrobe 1"},
	waist="Luminary Sash",
})
sets.midcast['Enfeebling Magic'].Duration = set_combine(sets.midcast['Enfeebling Magic'], {ring1="Kishar Ring",})
sets.midcast['Enfeebling Magic'].DT = set_combine(sets.midcast['Enfeebling Magic'], {})

sets.midcast.Silence = sets.midcast['Enfeebling Magic'].Resistant

sets.midcast.Dia = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
sets.midcast.Diaga = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
sets.midcast['Dia II'] = sets.midcast['Enfeebling Magic'].Duration
sets.midcast.Bio = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
sets.midcast['Bio II'] = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)

sets.midcast.ElementalEnfeeble = set_combine(sets.midcast['Enfeebling Magic'], {})
sets.midcast.ElementalEnfeeble.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})

sets.midcast.IntEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {waist="Acuity Belt +1"})
sets.midcast.IntEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {waist="Acuity Belt +1"})

sets.midcast.MndEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {})
sets.midcast.MndEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})

sets.midcast.Stun = sets.midcast['Enfeebling Magic']
sets.midcast.Stun.Resistant = sets.midcast.Stun 

sets.midcast['Dispelga'] = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {main="Daybreak"})
sets.midcast['Dispelga'].DT = set_combine(sets.midcast['Enfeebling Magic'].DT, {main="Daybreak"})

sets.midcast.Impact = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {
	main="Bunzi's Rod",
	head=empty,
	body=gear.impact_body,
})

sets.midcast.Impact.DT = set_combine(sets.midcast.Impact, {})

--MEVA
sets.midcast.Dia.DT = set_combine(sets.midcast['Enfeebling Magic'].DT, sets.TreasureHunter)
sets.midcast.Diaga.DT = set_combine(sets.midcast['Enfeebling Magic'].DT, sets.TreasureHunter)
sets.midcast['Dia II'].DT = sets.midcast['Enfeebling Magic'].DT
sets.midcast.Bio.DT = set_combine(sets.midcast['Enfeebling Magic'].DT, sets.TreasureHunter)
sets.midcast['Bio II'].DT = set_combine(sets.midcast['Enfeebling Magic'].DT, sets.TreasureHunter)

sets.midcast.ElementalEnfeeble.DT = set_combine(sets.midcast['Enfeebling Magic'].DT, {})
sets.midcast.IntEnfeebles.DT = set_combine(sets.midcast['Enfeebling Magic'].DT, {})
sets.midcast.MndEnfeebles.DT = set_combine(sets.midcast['Enfeebling Magic'].DT, {})
sets.midcast.Stun.DT = sets.midcast['Enfeebling Magic'].DT

-- Sets to return to when not performing an action.

-- Idle sets
-- Fucho-no-Obi auto-equips when under 50% MP
-- 52 DT

-- sets.idle = {
	-- main="Terra's Staff",		-- 20 PDT
	--main="Malignance Pole",	-- 20 DT
	-- sub="Oneiros Grip",
	-- ammo="Staunch Tathlum +1",	-- 03 DT
	-- head="Inyanga Tiara +2",	-- 05 MDT
	-- neck="Loricate Torque +1",	-- 06 DT
	-- ear1="Odnowa Earring +1",	-- 3DT, 2MDT, 110MP -> HP
	-- ear2="Eabani Earring",		
	-- body="Theo. Bliaut +4",
	-- hands="Inyan. Dastanas +2",	-- 04 MDT
	-- ring1="Murky Ring",		-- 10 DT
	-- ring2="Inyanga Ring",
	-- back=gear.idle_jse_back,	-- 10 PDT
	-- waist="Carrier's Sash",
	-- legs="Inyanga Shalwar +2",	-- 06 MDT
	-- feet="Inyan. Crackows +2"	-- 03 MDT
-- }

-- Defense sets
-- PDT/DT: 		50
-- MDT:			32 (Shellra will cap)
-- MEva: 		30+114+106+77+30+15+147+147
-- Refresh:		7 MP
sets.idle  = {
	main="Daybreak",								-- 			/		/	1 MP
	sub="Genmei Shield",							-- 10 PDT	/		/
	ammo="Homiliary",								-- 			/		/	1 MP
	head="Null Masque",								--			/		/	1 MP
	body="Shamash Robe",							-- 	10 PDT 	/		/	3 MP
	hands="Inyan. Dastanas +2",						--	(4 MDT)		/		/	0.5 MP
	legs="Inyanga Shalwar +2",						--	(6 MDT)		/		/
	feet="Inyanga Crackows +2",						-- 	(3 MDT)		/ 		/	1 MP
	neck="Sibyl Scarf",								-- 			/ 		/
	waist="Carrier's Sash",							-- 15 MEva
	left_ear="Odnowa Earring +1",					-- 	(2 MDT)		/ 3 DT	/
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",						-- 			/ 10 DT	/
	right_ring="Gelatinous Ring +1",				-- 7 PDT (+1 MDT)	/		/
	back=gear.idle_jse_back,						-- 10 PDT			/ 	/
}	

-- Resting sets
sets.resting = sets.idle

-- Break Raetic Gloves out into an Enmity only set

-- 1469 MP
sets.idle.DT = {
	main="Daybreak",								-- 			/		/	1 MP
	sub="Genmei Shield",							-- 10 PDT	/		/
	ammo="Homiliary",								-- 			/		/	1 MP
	head="Null Masque",								--			/		/	1 MP
	body="Shamash Robe",							-- 	10 DT /		/	3 MP
	hands="Volte Gloves",							--			/		/	1 MP
	--hands="Raetic Bangles +1",							--			/		/	
	legs="Inyanga Shalwar +2",						--			/		/
	feet="Inyanga Crackows +2",						-- 			/ 		/	0.5 MP
	--neck="Loricate Torque +1",						-- 			/ 6 DT	/
	neck="Yngvi Choker",							-- 			/ 	/
	waist="Carrier's Sash",
	left_ear="Odnowa Earring +1",					-- 			/ 3 DT	/
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",						-- 			/ 10 DT	/
	right_ring="Gelatinous Ring +1",				-- 7 PDT	/		/
	back=gear.idle_jse_back,						-- 10 PDT		/  	/
}	

sets.idle.PDT = sets.idle.DT

sets.idle.MEVA = sets.idle.DT

sets.idle.Hybrid = sets.idle.DT
sets.idle.Weak = sets.idle.DT

sets.idle.Town = set_combine(sets.idle.DT, {feet="Crier's Gaiters"})

 -- Defense sets

sets.defense.PDT = {
	main="Daybreak",
	sub="Genmei Shield",
	ammo="Staunch Tathlum +1",	-- 03 DT
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Loricate Torque +1",
	waist="Porous Rope",
	left_ear="Etiolation Earring",
	right_ear="Odnowa Earring +1",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back=gear.idle_jse_back,	-- 10 PDT
}

sets.defense.MDT = sets.defense.PDT
sets.defense.MEVA = sets.defense.MDT

-- Gear for specific elemental nukes.
sets.element.Wind = {}
sets.element.Ice = {}
sets.element.Earth = {}

-- Engaged sets

sets.engaged = {
	ammo="Crepuscular Pebble",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Combatant's Torque",
	waist="Grunfeld Rope",
	left_ear="Telos Earring",
	right_ear="Crep. Earring",
	left_ring="Petrov Ring",
	right_ring="Ilabrat Ring",
	back=gear.idle_jse_back,	-- 10 PDT
}

sets.engaged.DW = set_combine(sets.engaged, {
	right_ear="Suppanomimi",
	waist="Shetal Stone"
})

-- Buff sets: Gear that needs to be worn to actively enhance a current player buff.
sets.buff['Divine Caress'] = {main="Yagrush", hands="Ebers Mitts +3",back="Mending Cape"}

sets.HPDown = {}
sets.HPCure = {}
sets.buff.Doom = set_combine(sets.buff.Doom, {})
sets.buff.Sleep = set_combine(sets.buff.Sleep, {main="Lorg Mor"})


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.Refresh_Received = {back="Grapevine Cape",waist="Gishdubar Sash",feet="Inspirited Boots"}
sets.precast.FC.DT = set_combine(sets.precast.FC, {sub="Clerisy Strap +1",ammo="Impatiens",head="Bunzi's Hat",ear1="Loquac. Earring",ear2="Malignance Earring",body="Inyanga Jubbah +2",hands="Fanatic Gloves",ring1="Kishar Ring",ring2="Lebeche Ring",back="Perimede Cape",waist="Witful Belt",legs="Aya. Cosciales +2",feet="Regal Pumps +1"})  -- Sel uses: main=gear.grioavolr_fc_staff, neck="Clr. Torque +1"
