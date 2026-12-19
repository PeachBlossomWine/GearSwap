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

autows_list = {['None']="Rudra's Storm",['DualCarn']='Mordant Rime',['DualSavage']='Savage Blade',['DualAeneas']="Rudra's Storm",['MpuGandring']="Rudra's Storm",['Naegling']='Savage Blade',['Aeneas']="Rudra's Storm",['Carnwenhan']='Mordant Rime',['CarnAmmurapi']='Mordant Rime'}

--Weapons
if item_available("Carnwenhan") then
	gear.song_dagger = "Carnwenhan"
	gear.town_dagger = "Carnwenhan"
else
	gear.song_dagger = "Crepuscular Knife"
	gear.town_dagger = "Aeneas"
end

--Idle body
if item_available("Annoint. Kalasiris") then
	gear.idle_body = "Annoint. Kalasiris"
else
	gear.idle_body = "Inyanga Jubbah +2"
end

--Melee body
if item_available("Ashera Harness") then
	gear.melee_body = "Ashera Harness"
else
	gear.melee_body = "Nyame Mail"
end
 
--Empy

--JSE

if item_available("Fili Earring +2") then
	gear.empy_earring = "Fili Earring +2"
elseif item_available("Fili Earring +1") then
	gear.empy_earring = "Fili Earring +1"
elseif item_available("Fili Earring") then
	gear.empy_earring = "Fili Earring"
else
	gear.empy_earring = "Crep. Earring"
end

-- Weapons sets
sets.weapons.Aeneas = {main="Aeneas",sub="Genmei Shield"}
sets.weapons.Carnwenhan = {main=gear.song_dagger,sub="Genmei Shield"}
sets.weapons.CarnAmmurapi = {main=gear.song_dagger,sub="Ammurapi Shield"}
sets.weapons.Naegling = {main="Naegling",sub="Genmei Shield"}
sets.weapons.MpuGandring = {main="Mpu Gandring",sub="Genmei Shield"}
sets.weapons.DualAeneas = {main="Aeneas",sub="Crepuscular Knife"}
sets.weapons.DualCarn = {main=gear.song_dagger,sub="Aeneas"}
sets.weapons.DualSavage = {main="Naegling", sub="Crepuscular Knife"}
sets.weapons.DualMpu = {main="Mpu Gandring", sub="Crepuscular Knife"}
sets.weapons.Xoanon = {main="Xoanon", sub="Niobid Strap"}
-- Precast Sets

-- 78%
-- Fast cast sets for spells
sets.precast.FC = {
	--range="Gjallarhorn",
	head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},				-- 10
	body="Inyanga Jubbah +2",																-- 14
	hands="Gende. Gages +1",																-- 7
	legs="Aya. Cosciales +2",																-- 6
	feet="Fili Cothurnes +3",																-- 10
	neck=gear.fc_neck,																	-- 4
	waist="Embla Sash",																		-- 5
	left_ear="Loquacious Earring",															-- 2
	right_ear="Etiolation Earring",															-- 1
	left_ring=gear.weather_ring,															-- 6
	right_ring="Lebeche Ring",
	back=gear.jse_back,																		-- 10
}

sets.precast.FC.Cure = set_combine(sets.precast.FC, {})
sets.precast.FC.Stoneskin = set_combine(sets.precast.FC, {})
sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {waist="Siegel Sash"})

-- 86% Song + FC combined
sets.precast.FC.BardSong = set_combine(sets.precast.FC, {
	head="Fili Calot +3",   												-- 14
	body="Brioso Just. +4",												-- 15
})

sets.precast.FC.BardSong.Tank = set_combine(sets.precast.FC, {
	waist={name="Plat. Mog. Belt",priority=500},
	left_ear={name="Odnowa Earring +1",priority=500},
	right_ear={name="Tuisto Earring",priority=500},
	right_ring={name="Gelatinous Ring +1",priority=500},
	back={name="Moonlight Cape",priority=500},
})

sets.precast.FC.Daurdabla = set_combine(sets.precast.FC.BardSong, {range=info.ExtraSongInstrument})
sets.precast.FC["Honor March"] = set_combine(sets.precast.FC.BardSong, {range="Marsyas"})
sets.precast.FC["Aria of Passion"] = set_combine(sets.precast.FC.BardSong, {range="Loughnashade"})

sets.precast.FC.Daurdabla.Melee = set_combine(sets.precast.FC.BardSong, {range=info.ExtraSongInstrument})
sets.precast.FC["Honor March"].Melee = set_combine(sets.precast.FC.BardSong, {range="Marsyas"})
sets.precast.FC["Aria of Passion"].Melee = set_combine(sets.precast.FC.BardSong, {range="Loughnashade"})

-- Precast sets to enhance JAs

sets.precast.JA['Nightingale'] = {feet="Bihu Slippers +4"}
sets.precast.JA['Troubadour'] = {body="Bihu Justaucorps +4"}
sets.precast.JA['Soul Voice'] = {legs="Bihu Cannions +4"}

-- Waltz set (chr and vit)
sets.precast.Waltz = {}
	
sets.precast.FC['Dispelga'] = set_combine(sets.precast.FC, {main="Daybreak"})

   
-- Weaponskill sets
-- Default set for any weaponskill that isn't any more specifically defined
sets.precast.WS = {
	range=gear.wsd_linos,																		-- 3
	head="Nyame Helm",
	body="Nyame Mail",					-- 10%
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Bard's Charm +2",
	waist="Fotia Belt",
	left_ear="Ishvara Earring",			    -- 2%
	right_ear="Moonshade Earring",
	left_ring="Ilabrat Ring",
	right_ring="Rufescent Ring",			-- 3%
	back=gear.wsd_back,					    -- 10%
}

-- 20 SB
sets.precast.WS.SubtleBlow = set_combine(sets.precast.WS, {
	waist="Null Belt",
    left_ear="Digni. Earring",
	left_ring={name="Chirich Ring +1", bag="wardrobe3"},
	right_ring={name="Chirich Ring +1", bag="wardrobe4"},
})

sets.precast.WS['Rudra\'s Storm'] = {
	range=gear.wsd_linos,
	head="Nyame Helm",
	body="Nyame Mail",	
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Bard's Charm +2",
	waist="Fotia Belt",
	left_ear="Ishvara Earring",
	right_ear="Moonshade Earring",
	left_ring="Ilabrat Ring",
	right_ring="Rufescent Ring",
	back=gear.wsd_back,
}

-- 20 SB
sets.precast.WS['Rudra\'s Storm'].SubtleBlow = set_combine(sets.precast.WS['Rudra\'s Storm'] , {
	waist="Sarissapho. Belt",
    left_ear="Digni. Earring",
	right_ring="Chirich Ring +1",
})


sets.precast.WS['Savage Blade'] = {
	range=gear.wsd_str_linos,
	head="Nyame Helm",
	body="Nyame Mail",	
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Bard's Charm +2",
	waist="Sailfi Belt +1",
	left_ear="Ishvara Earring",
	right_ear="Moonshade Earring",
	left_ring="Ilabrat Ring",
	right_ring="Rufescent Ring",
	back=gear.wsd_str_back,
}

-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.

sets.precast.WS['Evisceration'] = set_combine(sets.precast.WS)
sets.precast.WS['Mordant Rime'] = set_combine(sets.precast.WS)
sets.precast.WS['Mordant Rime'].SubtleBlow = set_combine(sets.precast.WS['Mordant Rime'] , {
	waist="Null Belt",
    left_ear="Digni. Earring",
	left_ring={name="Chirich Ring +1", bag="wardrobe3"},
	right_ring={name="Chirich Ring +1", bag="wardrobe4"},
})


sets.precast.WS['Aeolian Edge'] = {
	range=gear.wsd_linos,
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Sanctity Necklace",
	waist="Eschan Stone",
	left_ear="Regal Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',},priority=1},
	left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	right_ring="Medada's Ring",
	back=gear.wsd_mab_back,
}

-- Midcast Sets

-- General set for recast times.
sets.midcast.FastRecast = sets.precast.FC
	
-- dummy songs:
sets.DummySong = {
	range=info.ExtraSongInstrument,
	--main="Aeneas",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Sanctity Necklace", 
}

sets.midcast["Puppet's Operetta"] =	sets.DummySong
sets.midcast["Scop's Operetta"] = sets.DummySong
sets.midcast["Goblin Gavotte"] = sets.DummySong
sets.midcast["Shining Fantasia"] = sets.DummySong

-- For song buffs (duration and AF3 set bonus)
sets.midcast.SongEffect = {
	main=gear.song_dagger,
	--sub="Genmei Shield",					-- 10
	sub="Ammurapi Shield",					-- 10
	range="Loughnashade",
	head="Fili Calot +3",
	body="Fili Hongreline +3",
	hands="Fili Manchettes +3",
	legs="Inyanga Shalwar +2",
	feet="Brioso Slippers +4",
	neck="Moonbow Whistle +1",
	waist="Flume Belt +1",					-- 4
	left_ear="Odnowa Earring +1",			-- 3
	right_ear="Genmei Earring",				-- 2
	left_ring="Murky Ring",				-- 10
	right_ring="Gelatinous Ring +1",		-- 7
	back=gear.jse_back,						-- 10
}

sets.midcast.SongEffect.Melee = {
	main=gear.song_dagger,
	range="Loughnashade",
	head="Fili Calot +3",
	body="Fili Hongreline +3",
	hands="Fili Manchettes +3",
	legs="Inyanga Shalwar +2",
	feet="Brioso Slippers +4",
	neck="Moonbow Whistle +1",
	waist="Flume Belt +1",					-- 4
	left_ear="Odnowa Earring +1",			-- 3
	right_ear="Genmei Earring",				-- 2
	left_ring="Murky Ring",				-- 10
	right_ring="Gelatinous Ring +1",		-- 7
	back=gear.jse_back,						-- 10	
}

sets.midcast.SongEffect.Pianissimo = {
	main=gear.song_dagger,
	range="Loughnashade",
	head="Fili Calot +3",
	body="Fili Hongreline +3",
	hands="Fili Manchettes +3",
	legs="Inyanga Shalwar +2",
	feet="Brioso Slippers +4",
	neck="Moonbow Whistle +1",
	waist="Flume Belt +1",					-- 4
	left_ear="Odnowa Earring +1",			-- 3
	right_ear="Genmei Earring",				-- 2
	left_ring="Murky Ring",				-- 10
	right_ring="Gelatinous Ring +1",		-- 7
	back=gear.jse_back,						-- 10	
}

-- Gear to enhance certain classes of songs.  No instruments added here since Gjallarhorn is being used.
sets.midcast.Ballad = set_combine(sets.midcast.SongEffect, {}) --{legs="Fili Rhingrave +3"})
sets.midcast.Madrigal = set_combine(sets.midcast.SongEffect, {head="Fili Calot +3"})
sets.midcast.March = set_combine(sets.midcast.SongEffect, {hands="Fili Manchettes +3"})
sets.midcast.Minuet = set_combine(sets.midcast.SongEffect, {body="Fili Hongreline +3"})
sets.midcast.Minne = set_combine(sets.midcast.SongEffect, {legs="Mousai Seraweels +1"})
sets.midcast.Etude = set_combine(sets.midcast.SongEffect, {head="Mousai Turban +1", feet="Fili Cothurnes +3"})
sets.midcast.Paeon = set_combine(sets.midcast.SongEffect, {head="Brioso Roundlet +4"})
sets.midcast.Carol = set_combine(sets.midcast.SongEffect, {head="Fili Calot +3", hands="Mousai Gages +1"})
sets.midcast["Sentinel's Scherzo"] = set_combine(sets.midcast.SongEffect, {feet="Fili Cothurnes +3"})
sets.midcast.Mazurka = {range=info.ExtraSongInstrument}
sets.midcast["Honor March"] = set_combine(sets.midcast.SongEffect, {range="Marsyas"})
sets.midcast["Aria of Passion"] = set_combine(sets.midcast.SongEffect, {range="Loughnashade"})

sets.midcast.Ballad.Melee = set_combine(sets.midcast.SongEffect.Melee, {}) --{legs="Fili Rhingrave +3"})
sets.midcast.Madrigal.Melee = set_combine(sets.midcast.SongEffect.Melee, {head="Fili Calot +3"})
sets.midcast.March.Melee = set_combine(sets.midcast.SongEffect.Melee, {hands="Fili Manchettes +3"})
sets.midcast.Minuet.Melee = set_combine(sets.midcast.SongEffect.Melee, {body="Fili Hongreline +3"})
sets.midcast.Minne.Melee = set_combine(sets.midcast.SongEffect.Melee, {legs="Mousai Seraweels +1"})
sets.midcast.Etude.Melee = set_combine(sets.midcast.SongEffect.Melee, {head="Mousai Turban +1", feet="Fili Cothurnes +3"})
sets.midcast.Paeon.Melee = set_combine(sets.midcast.SongEffect.Melee, {head="Brioso Roundlet +4"})
sets.midcast.Carol.Melee = set_combine(sets.midcast.SongEffect.Melee, {head="Fili Calot +3", hands="Mousai Gages +1"})
sets.midcast["Sentinel's Scherzo"].Melee = set_combine(sets.midcast.SongEffect.Melee, {feet="Fili Cothurnes +3"})
sets.midcast.Mazurka.Melee = {range=info.ExtraSongInstrument}
sets.midcast["Honor March"].Melee = set_combine(sets.midcast.SongEffect.Melee, {range="Marsyas"})	
sets.midcast["Aria of Passion"].Melee = set_combine(sets.midcast.SongEffect, {range="Loughnashade"})

sets.midcast.Ballad.Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {}) --{legs="Fili Rhingrave +3"})
sets.midcast.Madrigal.Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {head="Fili Calot +3"})
sets.midcast.March.Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {hands="Fili Manchettes +3"})
sets.midcast.Minuet.Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {body="Fili Hongreline +3"})
sets.midcast.Minne.Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {legs="Mousai Seraweels +1"})
sets.midcast.Etude.Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {head="Mousai Turban +1", feet="Fili Cothurnes +3"})
sets.midcast.Paeon.Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {head="Brioso Roundlet +4"})
sets.midcast.Carol.Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {head="Fili Calot +3", hands="Mousai Gages +1"})
sets.midcast["Sentinel's Scherzo"].Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {feet="Fili Cothurnes +3"})
sets.midcast.Mazurka.Pianissimo = {range=info.ExtraSongInstrument}
sets.midcast["Honor March"].Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {range="Marsyas"})
sets.midcast["Aria of Passion"].Pianissimo = set_combine(sets.midcast.SongEffect.Pianissimo, {range="Loughnashade"})	

-- For song defbuffs (duration primary, accuracy secondary)
sets.midcast.SongDebuff = {
	main=gear.song_dagger,
	sub="Ammurapi Shield",
	range="Gjallarhorn",
	head="Brioso Roundlet +4",
	body="Fili Hongreline +3",
	hands="Fili Manchettes +3",
	legs="Fili Rhingrave +3",
	feet="Brioso Slippers +4",
	neck="Moonbow Whistle +1",
	waist="Null Belt",
	left_ear="Regal Earring",
	right_ear=gear.empy_earring,
	left_ring="Metamorph Ring +1",
	right_ring=gear.weather_ring,
	back=gear.jse_back,
}

sets.midcast.Lullaby = set_combine(sets.midcast.SongDebuff, {
	range=info.ExtraSongInstrument, 
	hands="Brioso Cuffs +4",
})

sets.midcast.Threnody = set_combine(sets.midcast.SongDebuff, {
	body="Mousai Manteel +1",
})

sets.midcast.SongDebuff.Melee = {
	main=gear.song_dagger,
	range="Gjallarhorn",
	head="Brioso Roundlet +4",
	body="Fili Hongreline +3",
	hands="Fili Manchettes +3",
	legs="Fili Rhingrave +3",
	feet="Brioso Slippers +4",
	neck="Moonbow Whistle +1",
	waist="Obstin. Sash",
	left_ear="Regal Earring",
	right_ear=gear.empy_earring,
	left_ring="Metamorph Ring +1",
	right_ring=gear.weather_ring,
	back=gear.jse_back,
}

sets.midcast.SongDebuff.Tank = {
    main="Daybreak",
    sub="Genmei Shield",
    range={ name="Terpander", augments={'HP+30','Mag. Acc.+10','Damage Taken -3%',}},
    head={ name="Nyame Helm", augments={'Path: B',}},
    body="Fili Hongreline +3",
    hands={ name="Nyame Gauntlets", augments={'Path: B',}},
    legs={ name="Nyame Flanchard", augments={'Path: B',}},
    feet="Fili Cothurnes +3",
    neck={ name="Loricate Torque +1", augments={'Path: A',}},
    waist="Plat. Mog. Belt",
    left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
    right_ear="Etiolation Earring",
    left_ring="Murky Ring",
    right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
    back="Moonlight Cape",
}

sets.midcast.Lullaby.Melee = set_combine(sets.midcast.SongDebuff.Melee, {
	range=info.ExtraSongInstrument, 
	hands="Brioso Cuffs +4",
})

sets.midcast.Lullaby.Tank = {
    main="Daybreak",
    sub="Genmei Shield",
    range={ name="Terpander", augments={'HP+30','Mag. Acc.+10','Damage Taken -3%',}},
    head={ name="Nyame Helm", augments={'Path: B',}},
    body="Fili Hongreline +3",
    hands={ name="Nyame Gauntlets", augments={'Path: B',}},
    legs={ name="Nyame Flanchard", augments={'Path: B',}},
    feet="Fili Cothurnes +3",
    neck={ name="Loricate Torque +1", augments={'Path: A',}},
    waist="Plat. Mog. Belt",
    left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
    right_ear="Etiolation Earring",
    left_ring="Murky Ring",
    right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
    back="Moonlight Cape",
}

sets.midcast.Threnody.Melee = set_combine(sets.midcast.SongDebuff.Melee, {
	body="Mousai Manteel +1",
})

-- Song-specific recast reduction
sets.midcast.SongRecast = {}

-- Cast spell with normal gear, except using Daurdabla instead
sets.midcast.Daurdabla = {range=info.ExtraSongInstrument}

-- Dummy song with Daurdabla; minimize duration to make it easy to overwrite.
sets.midcast.DaurdablaDummy = sets.DummySong

-- Other general spells and classes.
sets.midcast['Dispelga'] = set_combine(sets.midcast.SongDebuff, {main="Daybreak"})

-- Duration gear
-- 70%
sets.midcast['Enhancing Magic'] = {
	main="Daybreak",
	sub="Ammurapi Shield",															-- 10%
	head=gear.telchine_enhancing_head,												-- 8%
	body=gear.telchine_enhancing_body,												-- 8%
	hands=gear.telchine_enhancing_hands,											-- 10%
	legs=gear.telchine_enhancing_legs,												-- 8%
	feet=gear.telchine_enhancing_feet,												-- 10%
	waist="Embla Sash",																-- 10%
	left_ear="Genmei Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
}

sets.midcast['Enhancing Magic'].Melee = {
	head=gear.telchine_enhancing_head,												-- 8%
	body=gear.telchine_enhancing_body,												-- 8%
	hands=gear.telchine_enhancing_hands,											-- 10%
	legs=gear.telchine_enhancing_legs,												-- 8%
	feet=gear.telchine_enhancing_feet,												-- 10%
	waist="Embla Sash",																-- 10%
	left_ear="Genmei Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
}

sets.midcast['Enfeebling Magic'] = {
	main="Crepuscular Knife",
	sub="Ammurapi Shield",
	range={ name="Nibiru Harp", augments={'MP+50','Mag. Acc.+10','All songs +2',}},
	head="Brioso Roundlet +4",
	body="Fili Hongreline +3",
	hands="Fili Manchettes +3",
	legs="Fili Rhingrave +3",
	feet="Fili Cothurnes +3",
	neck="Null Loop",
	waist="Null Belt",
	left_ear="Alabaster Earring",
	right_ear=gear.empy_earring,
	left_ring="Stikini Ring +1",
	right_ring="Metamorph Ring +1",
	back="Null Shawl",
}

sets.midcast['Dark Magic'] = set_combine(sets.midcast['Enfeebling Magic'])

sets.midcast['Enfeebling Magic'].Melee = {
	range="Gjallarhorn",
	head="Brioso Roundlet +4",
	body="Fili Hongreline +3",
	hands="Fili Manchettes +3",
	legs="Fili Rhingrave +3",
	feet="Fili Cothurnes +3",
	neck="Null Loop",
	waist="Null Belt",
	left_ear="Alabaster Earring",
	right_ear=gear.empy_earring,
	left_ring="Stikini Ring +1",
	right_ring="Metamorph Ring +1",
	back="Null Shawl",
}

sets.midcast['Dark Magic'].Melee = set_combine(sets.midcast['Enfeebling Magic'].Melee)

-- 53% Cure Potency
-- +20 Skill
sets.midcast.Cure = {
	main="Daybreak",								-- 30%
	sub="Ammurapi Shield",
	head="Vanya Hood",								-- 10%
	body="Nyame Mail",
	hands="Inyan. Dastanas +2",						-- 20 Skill
	legs="Nyame Flanchard",
	feet="Vanya Clogs",								-- 10% + Skill
	neck="Loricate Torque +1",
	waist="Flume Belt +1",
	left_ear="Mendi. Earring",						-- 5%
	right_ear="Regal Earring",
	left_ring="Murky Ring",
	right_ring="Lebeche Ring",						-- 3%
	back=gear.jse_back,
}

sets.midcast.Cure.Melee = {
	head="Vanya Hood",								-- 10%
	body="Annoint. Kalasiris",						-- 10%
	hands="Inyan. Dastanas +2",						-- 20 Skill
	legs="Nyame Flanchard",
	feet="Vanya Clogs",								-- 10% + Skill
	neck="Nodens Gorget",							-- 5%
	waist="Flume Belt +1",
	left_ear="Mendi. Earring",						-- 5%
	right_ear="Regal Earring",
	left_ring="Murky Ring",
	right_ring="Lebeche Ring",						-- 3%
	back="Solemnity Cape",							-- 7%
}

sets.midcast.Curaga = sets.midcast.Cure
sets.midcast.Curaga.Melee = sets.midcast.Cure.Melee
	
sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {})
sets.midcast.Stoneskin.Melee = set_combine(sets.midcast['Enhancing Magic'].Melee, {})
	
sets.midcast.Cursna = set_combine(sets.midcast.Cure, {
	neck="Debilis Medallion",
	ring1="Haoma's Ring"
})

sets.midcast.Cursna.Melee = set_combine(sets.midcast.Cure.Melee, {
	neck="Debilis Medallion",
	ring1="Haoma's Ring"
})

-- Idle sets
-- 11 MP Refresh
sets.idle = {
	main="Daybreak",						-- 1
	sub="Genmei Shield",
	range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
	head="Null Masque",
	body="Annoint. Kalasiris",				-- 2
	hands=gear.chironic_refresh_hands,		-- 2
	legs=gear.chironic_refresh_legs,		-- 2
	feet="Fili Cothurnes +3",
	neck="Sanctity Necklace",
	waist="Null Belt",
	left_ear="Odnowa Earring +1",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back=gear.tp_back,
}

sets.idle.Town = {
	main=gear.town_dagger,
	sub="Ammurapi Shield",
	range="Loughnashade",
	head="Null Masque",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Moonbow Whistle +1",
	waist="Null Belt",
	left_ear="Alabaster Earring",
	right_ear="Regal Earring",
	left_ring="Murky Ring",
	right_ring="Inyanga Ring",
	back=gear.jse_back,
}

-- 6 MP Refresh
-- 707 MEVA
-- 50 PDT/DT
sets.idle.DT = {
	main="Daybreak",
	sub="Genmei Shield",
	range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
	head="Null Masque",
	body="Annoint. Kalasiris",
	hands="Nyame Gauntlets",
	legs="Inyanga Shalwar +2",
	feet="Fili Cothurnes +3",
	neck="Loricate Torque +1",
	waist="Null Belt",	
	left_ear="Odnowa Earring +1",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Inyanga Ring",
	back=gear.tp_back,
}

sets.idle.Tank = {
    main="Daybreak",
    sub="Genmei Shield",
    range={ name="Terpander", augments={'HP+30','Mag. Acc.+10','Damage Taken -3%',}},
    head={ name="Nyame Helm", augments={'Path: B',}},
    body="Fili Hongreline +3",
    hands={ name="Nyame Gauntlets", augments={'Path: B',}},
    legs={ name="Nyame Flanchard", augments={'Path: B',}},
    feet="Fili Cothurnes +3",
    neck={ name="Loricate Torque +1", augments={'Path: A',}},
    waist="Plat. Mog. Belt",
    left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
    right_ear="Etiolation Earring",
    left_ring="Murky Ring",
    right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
    back="Moonlight Cape",
}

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
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back="Moonlight Cape",
}

sets.defense.MDT = sets.defense.PDT
sets.defense.MEVA = sets.defense.PDT

sets.resting = sets.idle
sets.idle.Weak = sets.idle.DT

sets.Kiting = {feet="Fili Cothurnes +3"}
sets.latent_refresh = {waist="Fucho-no-obi"}
sets.rollerRing = {left_ring="Roller's Ring"}

-- Engaged sets
sets.engaged = {
	range=gear.tp_linos,
	head="Bunzi's Hat",
	body=gear.melee_body,
	hands="Bunzi's Gloves",
	legs="Fili Rhingrave +3",
	feet="Nyame Sollerets",
	neck="Bard's Charm +2",
	waist="Windbuffet Belt +1",
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring="Ilabrat Ring",
	right_ring="Chirich Ring +1",
	back=gear.tp_back,
}

-- Set if dual-wielding
sets.engaged.DW = set_combine(sets.engaged, {waist="Reiki Yotai", left_ear="Suppanomimi"})


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.AccMaxTP = {ear2="Telos Earring"}  -- Sel uses: ear1="Mache Earring +1"
sets.Cure_Received = {neck="Phalaina Locket",ring2="Kunaji Ring",waist="Gishdubar Sash"}  -- Sel uses: hands="Buremte Gloves"
sets.MaxTP = {ear1="Ishvara Earring",ear2="Telos Earring"}
sets.Self_Healing = {neck="Phalaina Locket",ring2="Kunaji Ring",waist="Gishdubar Sash"}  -- Sel uses: hands="Buremte Gloves"
sets.Self_Refresh = {back="Grapevine Cape",waist="Gishdubar Sash"}
sets.TPEat = {neck="Chrys. Torque"}
sets.latent_refresh_grip = {sub="Oneiros Grip"}
sets.buff.DTSublimation = {waist="Embla Sash"}
sets.buff.Sublimation = {waist="Embla Sash"}
sets.precast.FC.DT = set_combine(sets.precast.FC, {sub="Clerisy Strap +1",ammo="Impatiens",head="Bunzi's Hat",neck=gear.fc_neck,ear2="Loquac. Earring",body="Inyanga Jubbah +2",hands="Leyline Gloves",ring1="Kishar Ring",ring2="Lebeche Ring",waist="Witful Belt",legs="Aya. Cosciales +2"})  -- Sel uses: main=gear.grioavolr_fc_staff, ear1="Enchntr. Earring +1", back=gear.magic_jse_back, feet="Bihu Slippers +1"

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DW.Hoxne = set_combine(sets.engaged.DW, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS.SubtleBlow.Hoxne = set_combine(sets.precast.WS.SubtleBlow, {})
sets.precast.WS["Rudra's Storm"].Hoxne = set_combine(sets.precast.WS["Rudra's Storm"], {})
sets.precast.WS["Savage Blade"].Hoxne = set_combine(sets.precast.WS["Savage Blade"], {})
sets.precast.WS.Evisceration.Hoxne = set_combine(sets.precast.WS.Evisceration, {})
sets.precast.WS["Mordant Rime"].Hoxne = set_combine(sets.precast.WS["Mordant Rime"], {})
sets.precast.WS["Aeolian Edge"].Hoxne = set_combine(sets.precast.WS["Aeolian Edge"], {})
sets.precast.WS["Rudra's Storm"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Rudra's Storm"].SubtleBlow, {})
sets.precast.WS["Mordant Rime"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Mordant Rime"].SubtleBlow, {})
