-- WS earring: Hoxne Earring at Mastery Rank 7+, otherwise the fallback (hoxne_earring() is in user-globals.lua).
gear.ws_earring = hoxne_earring("Ishvara Earring")

-- Fast Cast neck: Orunmila's Torque, else Voltsurge Torque, else Baetyl Pendant.
if item_available("Orunmila's Torque") then
	gear.fc_neck = "Orunmila's Torque"
elseif item_available("Voltsurge Torque") then
	gear.fc_neck = "Voltsurge Torque"
else
	gear.fc_neck = "Baetyl Pendant"
end

--------------------------------------
-- Start defining the sets
--------------------------------------
if item_available('Crepuscular Cloak') then
	gear.impact_body = "Crepuscular Cloak"
else
	gear.impact_body = "Twilight Cloak"
end

if item_available("Heath. Earring +2") then
	gear.empy_earring = "Heath. Earring +2"
elseif item_available("Heath. Earring +1") then
	gear.empy_earring = "Heath. Earring +1"
else
	gear.empy_earring = "Thrud Earring"
end

autows_list = {['Caladbolg']='Torcleaver',['Liberator']='Insurgency',['Apocalypse']='Cross Reaper',['Anguta']='Shadow of Death',['Foenaria']='Origin',['Helheim']='Fimbulvetr',['Loxotic']='Judgment',['Lycurgos']='Armor Break',['Naegling']='Savage Blade'}

-- Weapons sets
sets.weapons.Caladbolg = {main="Caladbolg",sub="Utu Grip"}
sets.weapons.Liberator = {main="Liberator",sub="Utu Grip"}
sets.weapons.Apocalypse = {main="Apocalypse",sub="Utu Grip"}
sets.weapons.Anguta = {main="Anguta",sub="Utu Grip"}
sets.weapons.Helheim = {main="Helheim",sub="Utu Grip"}
sets.weapons.Foenaria = {main="Foenaria",sub="Utu Grip"}
sets.weapons.Lycurgos = {main="Lycurgos",sub="Khonsu"}
sets.weapons.Loxotic = {main="Loxotic Mace +1",sub="Blurred Shield +1"}
sets.weapons.Naegling = {main="Naegling",sub="Blurred Shield +1"}

-- Precast Sets
-- Precast sets to enhance JAs
sets.precast.JA['Diabolic Eye'] = {}
sets.precast.JA['Arcane Circle'] = {}
sets.precast.JA['Souleater'] = {}
sets.precast.JA['Weapon Bash'] = {}
sets.precast.JA['Nether Void'] = {legs="Heath. Flanchard +3"}
sets.precast.JA['Blood Weapon'] = {}
sets.precast.JA['Dark Seal'] = {}
sets.precast.JA['Last Resort'] = {back="Ankou's Mantle"}
			   
-- Waltz set (chr and vit)
sets.precast.Waltz = {}
			   
-- Don't need any special gear for Healing Waltz.
sets.precast.Waltz['Healing Waltz'] = {}
	   
sets.precast.Step = {}

sets.precast.Flourish1 = {}
	   
-- Fast cast sets for spells

sets.precast.FC = {
	ammo="Sapience Orb",																			-- 2
	head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},		-- 14
	body="Fall. Cuirass +4",																		-- 10
	hands="Leyline Gloves",																			-- 7
	legs=gear.odyssean_fc_legs,																		-- 6
	feet=gear.odyssean_fc_feet,																		-- 11
	neck=gear.fc_neck,																			-- 4
	waist="Flume Belt +1",
	left_ear="Loquac. Earring",																		-- 2
	right_ear="Malignance Earring",																	-- 4
	left_ring=gear.weather_ring,																	-- 6
	right_ring="Medada's Ring",																		-- 4
	back=gear.jse_FC_Back,																			-- 10
}

sets.precast.FC['Dark Magic'] = set_combine(sets.precast.FC, {})

sets.precast.FC.Impact = set_combine(sets.precast.FC, {head=empty,body=gear.impact_body})

-- Weaponskill sets
-- Default set for any weaponskill that isn't any more specifically defined
sets.precast.WS = {
	ammo="Knobkierrie",																	-- 6
	head="Nyame Helm",
	body="Nyame Mail",      															-- 10
	hands="Nyame Gauntlets",															-- 5
	legs="Nyame Flanchard",																-- 9
	feet="Nyame Sollerets",																-- 7
	neck="Abyssal Beads +2",
	waist="Sailfi Belt +1",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_earring,														-- 3 to 4
	left_ring="Regal Ring",
	right_ring="Beithir Ring",															-- 3
	back=gear.jse_STR_Back,																-- 10
}

sets.precast.WS.SubtleBlow = set_combine(sets.precast.WS, {
	hands="Sakpata's Gauntlets",
	feet="Sakpata's Leggings",
	right_ring="Niqmaddu Ring",
})

sets.precast.WS.Enmity = set_combine(sets.precast.WS, {left_ear="Schere Earring"})
sets.precast.WS.KI = set_combine(sets.precast.WS, {body="Found. Breastplate"})
sets.precast.WS.KI.SubtleBlow = set_combine(sets.precast.WS.SubtleBlow, {body="Found. Breastplate"})

sets.precast.WS.MaxHP = {
	ammo="Knobkierrie",																	-- 6
	head="Ratri Sallet +1",
	body="Ratri Plate +1",      															-- 10
	hands="Raetic Bangles +1",															-- 5
	legs="Ratri Cuisses",																-- 9
	feet="Ratri Sollerets +1",																-- 7
	neck="Abyssal Beads +2",
	waist="Sailfi Belt +1",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_earring,														-- 3 to 4
	left_ring="Regal Ring",
	right_ring="Beithir Ring",															-- 3
	back=gear.jse_STR_Back,																-- 10
}

-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.	
sets.precast.WS['Torcleaver'] = set_combine(sets.precast.WS, {
	ammo="Crepuscular Pebble",															-- 3
	head="Nyame Helm",
	body="Nyame Mail",          														-- 10
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",																-- 9
	feet="Nyame Sollerets",																-- 7
	neck="Abyssal Beads +2",
	waist="Fotia Belt",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_earring,														-- 3 to 4
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",															-- 3
	back=gear.jse_VIT_Back,																-- 10
})
sets.precast.WS['Torcleaver'].Enmity = set_combine(sets.precast.WS['Torcleaver'], {right_ear="Schere Earring"})
sets.precast.WS['Torcleaver'].SubtleBlow = set_combine(sets.precast.WS['Torcleaver'], {
	hands="Sakpata's Gauntlets",	-- 8
	feet="Sakpata's Leggings",		-- 13
	right_ring="Niqmaddu Ring",		-- 5
})
sets.precast.WS['Torcleaver'].KI = set_combine(sets.precast.WS['Torcleaver'], {body="Found. Breastplate"})
sets.precast.WS['Torcleaver'].KI.SubtleBlow = set_combine(sets.precast.WS['Torcleaver'].SubtleBlow, {body="Found. Breastplate"})

sets.precast.WS['Resolution'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Catastrophe'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Cross Reaper'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Entropy'] = set_combine(sets.precast.WS, {})

sets.precast.WS['Insurgency'] = {
	ammo="Knobkierrie",																		
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Abyssal Beads +2",
	waist="Sailfi Belt +1",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_earring,														-- 3 to 4
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",
	back=gear.jse_STR_Back,
}

sets.precast.WS['Shadow of Death'] = {
	ammo="Knobkierrie",																		
	head="Pixie Hairpin +1",
	body="Fall. Cuirass +4",																
	hands={ name="Fall. Fin. Gaunt. +4", augments={'Enhances "Diabolic Eye" effect',}},
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Abyssal Beads +2",
	waist="Hachirin-no-Obi",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear="Malignance Earring",
	left_ring="Medada's Ring",
	right_ring="Archon Ring",
	back=gear.jse_STR_Back,
}

sets.precast.WS['Armor Break'] = {
	ammo="Pemphredo Tathlum",
	head="Sakpata's Helm",
	body="Sakpata's Plate",
	hands="Sakpata's Gauntlets",
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",	
	neck="Erra Pendant",
	waist="Eschan Stone",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear="Malignance Earring",
	left_ring="Metamor. Ring +1",
	right_ring="Medada's Ring",
	back=gear.jse_FC_Back,
}

sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {
	ammo="Crepuscular Pebble",															-- 3
	head="Nyame Helm",
	body="Nyame Mail",          														-- 10
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",																-- 9
	feet="Nyame Sollerets",																-- 7
	neck="Abyssal Beads +2",
	waist="Sailfi Belt +1",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_earring,														-- 3 to 4
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",															-- 3
	back=gear.jse_STR_Back,																-- 10
})
sets.precast.WS['Savage Blade'].Enmity = set_combine(sets.precast.WS['Savage Blade'], {right_ear="Schere Earring"})
sets.precast.WS['Savage Blade'].SubtleBlow = set_combine(sets.precast.WS['Savage Blade'], {
	hands="Sakpata's Gauntlets",	-- 8
	feet="Sakpata's Leggings",		-- 13
	right_ring="Niqmaddu Ring",		-- 5
})
sets.precast.WS['Savage Blade'].KI = set_combine(sets.precast.WS['Savage Blade'], {body="Found. Breastplate"})
sets.precast.WS['Savage Blade'].KI.SubtleBlow = set_combine(sets.precast.WS['Savage Blade'].SubtleBlow, {body="Found. Breastplate"})

-- Midcast Sets
sets.midcast.FastRecast = sets.precast.FC
			   
-- Specific spells

sets.midcast['Dark Magic'] = {
	ammo="Pemphredo Tathlum",
	head={ name="Fall. Burgeonet +4", augments={'Enhances "Dark Seal" effect',}},
	body="Heath. Cuirass +3",
	hands={ name="Fall. Fin. Gaunt. +4", augments={'Enhances "Diabolic Eye" effect',}},
	legs="Heath. Flanchard +3",
	feet="Nyame Sollerets",
	neck="Erra Pendant",
	waist="Eschan Stone",
	left_ear="Digni. Earring",
	right_ear="Malignance Earring",
	left_ring="Archon Ring",
	right_ring="Evanescence Ring",
	back=gear.jse_FC_Back,
}
	   
sets.midcast['Enfeebling Magic'] = {
	ammo="Pemphredo Tathlum",
	head="Hjarrandi Helm",
	body="Heath. Cuirass +3",
	hands="Heath. Gauntlets +3",
	legs="Heath. Flanchard +3",
	feet="Nyame Sollerets",
	neck="Erra Pendant",
	waist="Eschan Stone",
	left_ear="Digni. Earring",
	right_ear="Malignance Earring",
	left_ring="Archon Ring",
	right_ring="Medada's Ring",
	back=gear.jse_FC_Back,
}

sets.midcast['Elemental Magic'] = {
	ammo="Pemphredo Tathlum",
	head="Nyame Helm",
	body="Fall. Cuirass +4",
	hands="Fall. Fin. Gaunt. +4",
	legs="Nyame Flanchard",
	feet="Bale Sollerets +1", --Heath. +3
	neck="Sibyl Scarf",
	waist="Eschan Stone",
	left_ear="Friomisi Earring",
	right_ear="Malignance Earring",
	left_ring="Metamor. Ring +1",
	right_ring="Medada's Ring",
	back=gear.jse_FC_Back,
}
	   
sets.midcast['Dread Spikes'] = set_combine(sets.midcast['Dark Magic'], {body="Heath. Cuirass +3"})
sets.midcast.Absorb = set_combine(sets.midcast['Dark Magic'], {hands="Heath. Gauntlets +3", feet="Ratri Sollerets +1", back="Ankou's Mantle"})
sets.midcast.Drain = set_combine(sets.midcast['Dark Magic'], {ring1="Evanescence Ring",ring2="Archon Ring", back=gear.Drain_back})
sets.midcast.Aspir = sets.midcast.Drain
sets.midcast.Impact = set_combine(sets.midcast['Dark Magic'], {head=empty,body=gear.impact_body})
sets.midcast.Stun = sets.midcast['Enfeebling Magic']
sets.midcast.Cure = {}

sets.Self_Healing = {waist="Gishdubar Sash"}
sets.Cure_Received = {waist="Gishdubar Sash"}
sets.Self_Refresh = {waist="Gishdubar Sash"}

sets.DrainWeapon = {main="Misanthropy",sub="Khonsu"}
sets.AbsorbWeapon = {main="Liberator",sub="Khonsu"}
	   
-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccMaxTP = {ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccDayMaxTPWSEars = {ear1="Thrud Earring",ear2="Lugra Earring +1"}
sets.DayMaxTPWSEars = {ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccDayWSEars = {ear1="Lugra Earring +1",ear2="Moonshade Earring"}
sets.DayWSEars = {ear1="Lugra Earring +1",ear2="Moonshade Earring",}
 
-- Idle sets
	   
sets.idle = {
	ammo="Staunch Tathlum +1",
	head="Null Masque",
	body="Crepuscular Mail",
	hands="Sakpata's Gauntlets",
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",
	neck="Coatl Gorget +1",
	waist="Flume Belt +1",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Chirich Ring +1",
	right_ring="Gelatinous Ring +1",
	back=gear.jse_TP_Back,
}

sets.idle.MaxHP = {
	ammo="Coiste Bodhar",				-- 3
	head="Ratri Sallet +1",
	body="Ratri Plate +1",
	hands="Raetic Bangles +1",	 -- Ratri	
	legs="Ratri Cuisses",
	feet="Ratri Sollerets +1",
	neck="Abyssal Beads +2",
	waist="Windbuffet Belt +1",
	left_ear="Alabaster Earring",
	right_ear="Schere Earring",
	left_ring="Chirich Ring +1",		-- 10
	right_ring="Niqmaddu Ring",
	back=gear.jse_TP_Back;				-- 10
}

sets.AutoReraise = {head="Crepuscular Helm", body="Crepuscular Mail",}

sets.idle.Reraise = set_combine(sets.idle, {})
	   
-- Defense sets
sets.defense.PDT = {
	ammo="Staunch Tathlum +1",
	head="Nyame Helm",
	body="Adamantite Armor",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Loricate Torque +1",
	waist="Flume Belt +1",
	left_ear="Odnowa Earring +1",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back="Moonlight Cape",
}

sets.defense.MDT = sets.defense.PDT
sets.defense.MEVA = sets.defense.PDT

sets.idle.Weak = sets.defense.PDT
sets.resting = sets.defense.PDT
sets.Kiting = {legs="Carmine Cuisses +1"}
sets.passive.Reraise = {}
sets.buff.Doom = set_combine(sets.buff.Doom, {})
sets.buff['Dark Seal'] = {head="Fall. Burgeonet +4"}
sets.buff['Nether Void'] = {legs="Heath. Flanchard +3"}

--Extra Special Sets
sets.buff.Souleater = {}
sets.buff.ScarletDelirium = {
    ammo="Coiste Bodhar",
    head="Carmine Mask +1",
    body="Dagon Breast.",
    hands="Fall. Fin. Gaunt. +4",
    legs="Carmine Cuisses +1",
    feet="Ostro Greaves",
    neck="Abyssal Beads +2",
	waist="Ioskeha Belt +1",
	left_ear="Crep. Earring",
	right_ear="Telos Earring",
	left_ring="Chirich Ring +1",
	right_ring="Niqmaddu Ring",
	back=gear.jse_TP_Back,
}
sets.buff.ScarletDelirium.Mboze = {
    ammo="Coiste Bodhar",
    head=empty,
    body="Dagon Breast.",			-- 10 II
    hands=empty,
    legs=empty,
    feet="Sakpata's Leggings",      -- 13
    neck="Abyssal Beads +2",
    waist="Sarissapho. Belt",		-- 5
	left_ear="Digni. Earring",		-- 5
	right_ear="Telos Earring",
    left_ring="Chirich Ring +1",	-- 10
    right_ring="Niqmaddu Ring",		-- 5 II
	back=gear.Drain_back,
}
sets.buff.Doom = set_combine(sets.buff.Doom, {})
sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
 
-- Engaged sets
sets.engaged = {
	ammo="Coiste Bodhar",				-- 3
	head="Sakpata's Helm",				-- 7
	body="Sakpata's Plate",				-- 10
	hands="Sakpata's Gauntlets",		-- 5
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",
	neck="Abyssal Beads +2",
	waist="Ioskeha Belt +1",
	left_ear="Crep. Earring",
	right_ear="Telos Earring",
	left_ring="Chirich Ring +1",		-- 10
	right_ring="Niqmaddu Ring",
	back=gear.jse_TP_Back;				-- 10
}
	
sets.engaged.DT ={
	ammo="Coiste Bodhar",				-- 3
	head="Sakpata's Helm",				-- 7
	body="Sakpata's Plate",				-- 10
	hands="Sakpata's Gauntlets",		-- 5
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",
	neck="Abyssal Beads +2",
	waist="Ioskeha Belt +1",
	left_ear="Crep. Earring",
	right_ear="Telos Earring",
	left_ring="Chirich Ring +1",		-- 10
	right_ring="Niqmaddu Ring",
	back=gear.jse_TP_Back;				-- 10
}

-- I - 41
-- II - 15
sets.engaged.SubtleBlow ={
	ammo="Staunch Tathlum +1",
	head="Sakpata's Helm",
	body="Dagon Breast.",												-- 10 II
	hands="Sakpata's Gauntlets",										-- 8
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",											-- 13
	neck="Abyssal Beads +2",
	waist="Sarissapho. Belt",											-- 5
	left_ear="Digni. Earring",											-- 5
	right_ear="Schere Earring", 										
	left_ring="Chirich Ring +1",										-- 10
	right_ring="Niqmaddu Ring",											-- 5 II
	back=gear.jse_TP_Back;			
}
sets.engaged.SubtleBlow.Auspice = set_combine(sets.engaged.SubtleBlow, {
	waist="Ioskeha Belt +1",
	left_ear="Crep. Earring",
	right_ear="Telos Earring",
})

sets.engaged.MaxHP = sets.idle.MaxHP

sets.idle.Town = sets.engaged.DT
sets.idle.Town.MaxHP = sets.engaged.MaxHP

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.SubtleBlow.Hoxne = set_combine(sets.engaged.SubtleBlow, {})
sets.engaged.MaxHP.Hoxne = set_combine(sets.engaged.MaxHP, {})
sets.engaged.SubtleBlow.Hoxne.Auspice = set_combine(sets.engaged.SubtleBlow.Auspice, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS.SubtleBlow.Hoxne = set_combine(sets.precast.WS.SubtleBlow, {})
sets.precast.WS.Enmity.Hoxne = set_combine(sets.precast.WS.Enmity, {})
sets.precast.WS.KI.Hoxne = set_combine(sets.precast.WS.KI, {})
sets.precast.WS.MaxHP.Hoxne = set_combine(sets.precast.WS.MaxHP, {})
sets.precast.WS.Torcleaver.Hoxne = set_combine(sets.precast.WS.Torcleaver, {})
sets.precast.WS.Resolution.Hoxne = set_combine(sets.precast.WS.Resolution, {})
sets.precast.WS.Catastrophe.Hoxne = set_combine(sets.precast.WS.Catastrophe, {})
sets.precast.WS["Cross Reaper"].Hoxne = set_combine(sets.precast.WS["Cross Reaper"], {})
sets.precast.WS.Entropy.Hoxne = set_combine(sets.precast.WS.Entropy, {})
sets.precast.WS.Insurgency.Hoxne = set_combine(sets.precast.WS.Insurgency, {})
sets.precast.WS["Shadow of Death"].Hoxne = set_combine(sets.precast.WS["Shadow of Death"], {})
sets.precast.WS["Armor Break"].Hoxne = set_combine(sets.precast.WS["Armor Break"], {})
sets.precast.WS["Savage Blade"].Hoxne = set_combine(sets.precast.WS["Savage Blade"], {})
sets.precast.WS.KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS.KI.SubtleBlow, {})
sets.precast.WS.Torcleaver.Enmity.Hoxne = set_combine(sets.precast.WS.Torcleaver.Enmity, {})
sets.precast.WS.Torcleaver.SubtleBlow.Hoxne = set_combine(sets.precast.WS.Torcleaver.SubtleBlow, {})
sets.precast.WS.Torcleaver.KI.Hoxne = set_combine(sets.precast.WS.Torcleaver.KI, {})
sets.precast.WS["Savage Blade"].Enmity.Hoxne = set_combine(sets.precast.WS["Savage Blade"].Enmity, {})
sets.precast.WS["Savage Blade"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Savage Blade"].SubtleBlow, {})
sets.precast.WS["Savage Blade"].KI.Hoxne = set_combine(sets.precast.WS["Savage Blade"].KI, {})
sets.precast.WS.Torcleaver.KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS.Torcleaver.KI.SubtleBlow, {})
sets.precast.WS["Savage Blade"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Savage Blade"].KI.SubtleBlow, {})
