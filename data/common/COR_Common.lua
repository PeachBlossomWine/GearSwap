
autows_list = {['DualSavage']='Savage Blade',['DualLeaden']='Leaden Salute',['DualLeadenRanged']='Leaden Salute',['DualWildfire']='Wildfire',['DualWildfireRanged']='Wildfire',['DualLastStand']='Last Stand',['DualLastStandRanged']='Last Stand',['DeathPenalty']='Leaden Salute',['Armageddon']='Wildfire',['Fomalhaut']='Last Stand',['Naegling']='Savage Blade',['Earp']="Terminus",['Aminon']='Savage Blade',['AeolianEdge']='Aeolian Edge',}

if item_available("Chas. Earring +2") then
	gear.empy_earring = "Chas. Earring +2"
elseif item_available("Chas. Earring +1") then
	gear.empy_earring = "Chas. Earring +1"
else
	gear.empy_earring = "Telos Earring"
end

if item_available("Chasseur's Frac +3") then
	gear.jse_empy_body = "Chasseur's Frac +3"
elseif item_available("Chasseur's Frac +2") then
	gear.jse_empy_body = "Chasseur's Frac +2"
end

if item_available("Chasseur's Gants +3") then
	gear.jse_empy_hands = "Chasseur's Gants +3"
elseif item_available("Chasseur's Gants +2") then
	gear.jse_empy_hands = "Chasseur's Gants +2"
end

if item_available("Chass. Bottes +3") then
	gear.jse_empy_feet = "Chass. Bottes +3"
elseif item_available("Chass. Bottes +2") then
	gear.jse_empy_feet = "Chass. Bottes +2"
end

if item_available("Lanun Tricorne +4") then
	gear.jse_relic_head = "Lanun Tricorne +4"
elseif item_available("Lanun Tricorne +3") then
	gear.jse_relic_head = "Lanun Tricorne +3"
elseif item_available("Lanun Tricorne +2") then
	gear.jse_relic_head = "Lanun Tricorne +2"
elseif item_available("Lanun Tricorne +1") then
	gear.jse_relic_head = "Lanun Tricorne +1"
else
	gear.jse_relic_head = "Lanun Tricorne"
end

if item_available("Nisroch Jerkin") then
	gear.crit_body = "Nisroch Jerkin"
	gear.town_body = "Nisroch Jerkin"
else
	gear.crit_body = "Meg. Cuirie +2"
	gear.town_body = "Ikenga's Vest"
end

if item_available("Armageddon") then
	gear.arma_gun = "Armageddon"
else
	gear.arma_gun = "Fomalhaut"
end

sets.weapons.DualSavage = 				{main="Naegling",sub="Gleti's Knife",range="Anarchy +2",ammo="Bayeux Bullet"}
sets.weapons.DualLeaden = 				{main=gear.cor_leaden_rostam,sub="Gleti's Knife",range="Fomalhaut"}
sets.weapons.DualLeadenRanged = 		{main=gear.cor_leaden_rostam,sub="Tauret",range="Fomalhaut"}
sets.weapons.DualWildfire = 			{main=gear.cor_leaden_rostam,sub="Gleti's Knife",range=gear.arma_gun}
sets.weapons.DualWildfireRanged = 		{main=gear.cor_leaden_rostam,sub="Tauret",range=gear.arma_gun}
sets.weapons.DualLastStand = 			{main=gear.cor_leaden_rostam,sub="Gleti's Knife",range="Fomalhaut"}
sets.weapons.DualLastStandRanged = 		{main=gear.cor_leaden_rostam,sub="Kustawi +1",range="Fomalhaut"}
sets.weapons.DualEarp = 				{main=gear.cor_leaden_rostam,sub="Kustawi +1",range="Earp"}
sets.weapons.DeathPenalty = 			{main=gear.cor_leaden_rostam,sub="Nusku Shield",range="Fomalhaut"}
sets.weapons.Armageddon =				{main=gear.cor_leaden_rostam,sub="Nusku Shield",range=gear.arma_gun}
sets.weapons.Fomalhaut = 				{main=gear.cor_leaden_rostam,sub="Nusku Shield",range="Fomalhaut"}
sets.weapons.Naegling = 				{main="Naegling",sub="Nusku Shield",range="Anarchy +2"}
sets.weapons.AeolianEdge = 				{main="Tauret",sub="Naegling",range="Anarchy +2"}
sets.weapons.Earp = 					{main=gear.cor_leaden_rostam,sub="Nusku Shield",range="Earp"}
sets.weapons.Aminon = 					{main="Naegling",sub="Nusku Shield",range="Fomalhaut"}
sets.weapons.RostamComp = 				{main=gear.cor_roll_rostam,sub="Nusku Shield",range="Compensator"}

-- Precast sets to enhance JAs

sets.precast.JA['Triple Shot'] = {body=gear.jse_empy_body}
sets.precast.JA['Snake Eye'] = {legs="Lanun Trews +1"}
sets.precast.JA['Wild Card'] = {feet="Lanun Bottes +4"}
sets.precast.JA['Random Deal'] = {body="Lanun Frac +4"}
sets.precast.FoldDoubleBust = {hands="Lanun Gants +4"}

sets.precast.CorsairRoll = {head=gear.jse_relic_head,back="Camulus's Mantle",neck="Regal Necklace",hands=gear.jse_empy_hands}

-- sets.precast.CorsairRoll["Caster's Roll"] = set_combine(sets.precast.CorsairRoll, {legs="Navarch's Culottes +2"})
sets.precast.CorsairRoll["Courser's Roll"] = set_combine(sets.precast.CorsairRoll, {feet=gear.jse_empy_feet})
-- sets.precast.CorsairRoll["Blitzer's Roll"] = set_combine(sets.precast.CorsairRoll, {head="Navarch's Tricorne +2"})

sets.precast.CorsairRoll["Tactician's Roll"] = set_combine(sets.precast.CorsairRoll, {body=gear.jse_empy_body})
sets.precast.CorsairRoll["Allies' Roll"] = set_combine(sets.precast.CorsairRoll, {hands=gear.jse_empy_hands})

sets.precast.LuzafRing = {ring2="Luzaf's Ring"}
 
-- Mirke Wardecors with "Quick Draw" ability delay -5 and "Store TP" +4, "Subtle Blow" +4
-- Blood Mask with QD recast down

sets.precast.CorsairShot = {
	ammo=gear.QDbullet,
	head="Nyame Helm",
	body={ name="Lanun Frac +4", augments={'Enhances "Loaded Deck" effect',}},
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet=gear.jse_empy_feet,
	neck=gear.cor_jse_neck,
	waist="Eschan Stone",
	left_ear="Friomisi Earring",
	right_ear="Crep. Earring",
	left_ring="Dingir Ring",
	right_ring="Regal Ring",
	back=gear.jse_mab_back,
}
	
sets.precast.CorsairShot.Damage = sets.precast.CorsairShot
sets.precast.CorsairShot.Resistant = set_combine(sets.precast.CorsairShot, {feet=gear.jse_empy_feet,})

sets.precast.CorsairShot['Light Shot'] = {
	ammo=gear.QDbullet,
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Sanctity Necklace",
	waist="Eschan Stone",
	left_ear="Digni. Earring",
	right_ear="Crep. Earring",
	left_ring=gear.weather_ring,
	right_ring="Regal Ring",
	back=gear.jse_mab_back,
}

sets.precast.CorsairShot['Dark Shot'] = set_combine(sets.precast.CorsairShot['Light Shot'], {})


-- Waltz set (chr and vit)
sets.precast.Waltz = {}
sets.Self_Waltz = {}
-- Don't need any special gear for Healing Waltz.
sets.precast.Waltz['Healing Waltz'] = {}

-- Fast cast sets for spells
-- 78% FC

sets.precast.FC = {
	head="Carmine Mask +1", 								-- 14
	body="Adhemar Jacket +1",								-- 10
	hands="Leyline Gloves",									-- 7
	legs="Rawhide Trousers",								-- 5
	feet="Carmine Greaves +1",								-- 8
	neck="Voltsurge Torque",									-- 4
	waist=gear.dt_waist,
	left_ear="Loquac. Earring",								-- 2
	right_ear="Etiolation Earring",							-- 1
	left_ring=gear.weather_ring,							-- 6
	right_ring="Medada's Ring",
	back=gear.jse_fc_back,									-- 10
}

sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {body="Passion Jacket", neck="Magoraga Beads"})

sets.precast.FC.Cure = set_combine(sets.precast.FC, {right_ear="Mendi. Earring"})

-- Snapshot/Rapidshot
-- 52.5 + 10 JP = 62.5
sets.precast.RA = {
	ammo=gear.RAbullet,
	head="Taeon Chapeau",					-- 10
	body="Laksa. Frac +4",
	hands="Carmine Finger Gauntlets +1",	-- 8
	legs="Laksamana's Trews +4",			-- 15
	feet="Meghanada Jambeaux +2",			-- 10
	neck=gear.cor_jse_neck,					-- 4
	waist="Yemaya Belt",
	left_ring="Crepuscular Ring",			-- 3
	back=gear.jse_snapshot_back,			-- 10
}
	
sets.precast.RA.Flurry = set_combine(sets.precast.RA, {})
sets.precast.RA.Flurry2 = set_combine(sets.precast.RA, {})
   
-- Weaponskill sets
-- Default set for any weaponskill that isn't any more specifically defined
sets.precast.WS = {
	head="Nyame Helm",
	body="Nyame Mail",
	hands=gear.jse_empy_hands,
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear="Ishvara Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Rufescent Ring",
	back=gear.jse_str_back,
}

sets.precast.WS.STP = {
	head="Malignance Chapeau",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck="Iskur Gorget",
    waist="Fotia Belt",
    left_ear="Telos Earring",
    right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
    left_ring="Ilabrat Ring",
    right_ring="Rufescent Ring",
	back=gear.jse_midshot_back,
}

-- 20 SB
sets.precast.WS.SubtleBlow = set_combine(sets.precast.WS, {
	waist="Sarissapho. Belt",
    left_ear="Digni. Earring",
	right_ring="Chirich Ring +1",
})

-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
sets.precast.WS['Evisceration'] = {
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear="Telos Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Rufescent Ring",
	back=gear.jse_tp_back,
}
sets.precast.WS['Exenterator'] = sets.precast.WS

sets.precast.WS['Savage Blade'] = {
	ammo="Bayeux Bullet",
	head="Nyame Helm",
	body="Nyame Mail",
	hands=gear.jse_empy_hands,
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck=gear.cor_sav_neck,
	waist="Sailfi Belt +1",
	left_ear="Ishvara Earring",
	right_ear="Moonshade Earring",
	left_ring="Regal Ring",
	right_ring="Rufescent Ring",
	back=gear.jse_str_back,
}

-- 20 SB
sets.precast.WS['Savage Blade'].SubtleBlow = set_combine(sets.precast.WS['Savage Blade'] , {
	waist="Null Belt",
    left_ear="Digni. Earring",
	left_ring={name="Chirich Ring +1", bag="wardrobe3"},
	right_ring={name="Chirich Ring +1", bag="wardrobe4"},
})

sets.precast.WS['Last Stand'] = {
	ammo=gear.WSbullet,
	head="Nyame Helm",
	body="Ikenga's Vest",
	hands=gear.jse_empy_hands,
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear="Telos Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Dingir Ring",
	back=gear.jse_agi_back
}

-- 31 SB
sets.precast.WS['Last Stand'].SubtleBlow = set_combine(sets.precast.WS['Last Stand'] , {
	head="Ikenga's Hat",
	waist="Sarissapho. Belt",
    left_ear="Digni. Earring",
	right_ring="Chirich Ring +1",
})

sets.precast.WS['Wildfire'] = {
	ammo=gear.MAbullet,
	head="Nyame Helm",
	body={ name="Lanun Frac +4", augments={'Enhances "Loaded Deck" effect',}},
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet={ name="Lanun Bottes +4", augments={'Enhances "Wild Card" effect',}},
	neck=gear.cor_jse_neck,
	waist="Eschan Stone",
	left_ear="Friomisi Earring",
	right_ear="Moonshade Earring",
	left_ring="Dingir Ring",
	right_ring="Medada's Ring",
	back=gear.jse_mab_back,
}

sets.precast.WS['Wildfire'].STP = set_combine(sets.precast.WS.STP, {
	ammo=gear.MAbullet,
})

sets.precast.WS['Leaden Salute'] = {
	ammo=gear.MAbullet,
	head="Pixie Hairpin +1",
	body={ name="Lanun Frac +4", augments={'Enhances "Loaded Deck" effect',}},
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet={ name="Lanun Bottes +4", augments={'Enhances "Wild Card" effect',}},
	neck=gear.cor_jse_neck,
	waist="Eschan Stone",
	left_ear="Friomisi Earring",
	right_ear="Moonshade Earring",
	left_ring="Dingir Ring",
	right_ring="Archon Ring",
	back=gear.jse_mab_back,
}

sets.precast.WS['Leaden Salute'].STP = set_combine(sets.precast.WS.STP, {
	ammo=gear.MAbullet,
})

sets.MaxTP = {}
sets.AccMaxTP = {}

-- Midcast Sets
sets.midcast.FastRecast = sets.precast.FC
	
-- Specific spells
sets.midcast.Utsusemi = sets.midcast.FastRecast

-- 12% Cure Potency
sets.midcast.Cure = {
	ammo=gear.RAbullet,
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Loricate Torque +1",
	waist=gear.dt_waist,
	left_ear="Calamitous Earring",
	right_ear="Mendi. Earring",																-- 5%
	left_ring="Vertigo Ring",
	right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	back="Solemnity Cape",																	-- 7%
}

sets.midcast['Enfeebling Magic'] = {
	ammo=gear.MACCbullet,
	head="Ikenga's Hat",
	body=gear.jse_empy_body,
	hands=gear.jse_empy_hands,
	legs="Ikenga's Trousers",
	feet=gear.jse_empy_feet,
	neck="Null Loop",
	waist="Null Belt",
	left_ear="Crep. Earring",
	right_ear=gear.empy_earring,
	left_ring=gear.stikini_ring,
	right_ring="Metamorph Ring +1",
	back="Null Shawl",
}

sets.midcast['Dark Magic'] = set_combine(sets.midcast['Enfeebling Magic'])

sets.Self_Healing = {}
sets.Cure_Received = {}
sets.Self_Refresh = {}

-- Ranged gear

sets.midcast.RA = {
	ammo=gear.RAbullet,
	head="Ikenga's Hat",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Ikenga's Trousers",
	feet="Ikenga's Clogs",
	neck="Iskur Gorget",
	waist="Yemaya Belt",
	left_ear="Crep. Earring",
	right_ear=gear.empy_earring,
	left_ring="Dingir Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_midshot_back,
}

sets.midcast.RA.AM = {
	ammo=gear.RAbullet,
	head="Meghanada Visor +2",
	body=gear.crit_body,
	hands=gear.jse_empy_hands,
	legs="Ikenga's Trousers",
	feet="Osh. Leggings +1",
	neck="Iskur Gorget",
	waist="K. Kachina Belt +1",
	left_ear="Odr Earring",
	right_ear=gear.empy_earring,
	left_ring="Dingir Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_crit_back,
}

sets.buff['Triple Shot'] = {hands="Lanun Gants +4", body=gear.jse_empy_body, legs="Osh. Trousers +1", feet="Osh. Leggings +1", back=gear.jse_midshot_back}

-- Sets to return to when not performing an action.
sets.buff.Doom = set_combine(sets.buff.Doom, {})


-- Idle sets
sets.idle = {
	ammo=gear.RAbullet,
	head="Null Masque",
	body="Adamantite Armor",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Sanctity Necklace",
	waist="Null Belt",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",																	-- 10%
	right_ring="Gelatinous Ring +1",
	back=gear.jse_tp_back,																		-- 10%
}

sets.idle.Town = {
	ammo=gear.RAbullet,
	head="Null Masque",
	body=gear.town_body,
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck=gear.cor_jse_neck,
	waist="Null Belt",
	left_ear="Telos Earring",
	right_ear="Crep. Earring",
	left_ring="Regal Ring",
	right_ring="Dingir Ring",
	back=gear.jse_tp_back,
}
	
sets.idle.Refresh = set_combine(sets.idle,{
	ammo=gear.RAbullet,
	body="Mekosu. Harness",
	head="Rawhide Mask",
	legs="Rawhide Trousers",
	neck="Sanctity Necklace",
})

-- Defense sets
sets.defense.PDT = {
	ammo=gear.RAbullet,
	head="Nyame Helm",
	body="Adamantite Armor",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Loricate Torque +1",
	waist="Null Belt",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back=gear.dt_moon_back,
}

sets.defense.MDT = sets.defense.PDT
sets.defense.MEVA = sets.defense.PDT

sets.Kiting = {legs="Carmine Cuisses +1"}
sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
sets.rollerRing = {left_ring="Roller's Ring"}

-- Engaged sets
sets.engaged = {
	ammo=gear.RAbullet,
	head="Malignance Chapeau",			
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Null Loop",
	waist=gear.tp_dw_waist,
	left_ear="Cessance Earring",
	right_ear=gear.empy_earring,
	left_ring="Ilabrat Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_tp_back
}
	
sets.engaged.Acc = {
	ammo=gear.RAbullet,
	head="Malignance Chapeau",	
	body=gear.jse_empy_body,
	hands=gear.jse_empy_hands,
	legs="Malignance Tights",
	feet=gear.jse_empy_feet,
	neck="Null Loop",
	waist=gear.tp_dw_waist,
	left_ear="Cessance Earring",
	right_ear=gear.empy_earring,
	left_ring="Ilabrat Ring",
	right_ring="Regal Ring",
	back=gear.jse_tp_back,
}

sets.engaged.DT = {
	ammo=gear.RAbullet,
	head="Nyame Helm",
	body="Adamantite Armor",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Nyame Sollerets",
	neck="Null Loop",
	waist=gear.tp_dw_waist,
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring="Ilabrat Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_tp_back,
}

sets.engaged.Tank = {
	ammo=gear.RAbullet,
	head="Nyame Helm",
	body="Adamantite Armor",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Null Loop",
	waist=gear.tp_dw_waist,
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring="Murky Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_tp_back,
}

--------
-- DW --
--------
sets.engaged.DW = set_combine(sets.engaged, {waist="Reiki Yotai", left_ear="Suppanomimi",})
sets.engaged.Acc.DW = set_combine(sets.engaged.Acc, {waist="Reiki Yotai", left_ear="Suppanomimi",})
sets.engaged.DW.DT = set_combine(sets.engaged.DT, {waist="Reiki Yotai", left_ear="Suppanomimi",})
sets.engaged.DW.Tank = set_combine(sets.engaged.Tank, {waist="Reiki Yotai", left_ear="Suppanomimi",})
sets.engaged.Acc.DW.DT = set_combine(sets.engaged.DW.DT, {waist="Reiki Yotai", left_ear="Suppanomimi",})
sets.engaged.Acc.DW.Tank = set_combine(sets.engaged.DW.Tank, {waist="Reiki Yotai", left_ear="Suppanomimi",})


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.DayIdle = {}
sets.NightIdle = {}
sets.resting = set_combine(sets.idle, {})
sets.precast.CorsairShot.Proc = set_combine(sets.precast.CorsairShot, {neck="Iskur Gorget",ear1="Crep. Earring",ear2="Telos Earring",body="Malignance Tabard",ring1="Chirich Ring +1",ring2="Chirich Ring +1",waist="Yemaya Belt",legs="Malignance Tights",feet="Malignance Boots"})  -- Sel uses: ammo=gear.RAbullet, head="Volte Cap", hands="Volte Bracers", back=gear.ranger_wsd_jse_back
sets.precast.WS.Proc = set_combine(sets.engaged, {head="Malignance Chapeau",neck="Null Loop",ear1="Crep. Earring",body="Malignance Tabard",hands="Malignance Gloves",ring2="Chirich Ring +1",back="Null Shawl",waist="Null Belt",legs="Malignance Tights",feet="Malignance Boots"})  -- Sel uses: ear2="Chas. Earring +1", ring1="Cacoethic Ring +1"
