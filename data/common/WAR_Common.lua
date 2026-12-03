-- WS earring: Hoxne Earring at Mastery Rank 7+, otherwise the fallback (hoxne_earring() is in user-globals.lua).
gear.ws_earring = hoxne_earring("Ishvara Earring")

if item_available("Chango") then
	gear.war_greataxe = "Chango"
elseif item_available("Lycurgos") then
    gear.war_greataxe = "Lycurgos"
end

if item_available("Boii Earring +2") then
	gear.empy_earring = "Boii Earring +2"
elseif item_available("Boii Earring +1") then
	gear.empy_earring = "Boii Earring +1"
elseif item_available("Boii Earring") then
	gear.empy_earring = "Boii Earring"
else
	gear.empy_earring = "Cessance Earring"
end

autows_list = {['Chango']='Upheaval',['Nandaka']='Resolution',['ShiningOne']='Impulse Drive',['Drepanum']='Spiral Hell',['Laphria']='Disaster',['Helheim']='Fimbulvetr',['Loxotic']='Judgment',['Dolichenus']='Decimation',['Naegling']='Savage Blade',['Ikenga']='Calamity',['Xoanon']='Shell Crusher'}

-- Precast Sets
sets.Enmity = {}
sets.Knockback = {}

sets.weapons.Chango = {main=gear.war_greataxe,sub="Utu Grip"}
sets.weapons.Nandaka = {main="Nandaka",sub="Utu Grip"}
sets.weapons.ShiningOne = {main="Shining One",sub="Utu Grip"}
sets.weapons.Drepanum = {main="Drepanum",sub="Utu Grip"}
sets.weapons.Laphria = {main="Laphria",sub="Utu Grip"}
sets.weapons.Helheim = {main="Helheim",sub="Utu Grip"}
sets.weapons.Dolichenus = {main="Dolichenus",sub="Blurred Shield +1"}
sets.weapons.Naegling = {main="Naegling",sub="Blurred Shield +1"}
sets.weapons.Loxotic = {main="Loxotic Mace +1",sub="Blurred Shield +1"}
sets.weapons.Ikenga = {main="Ikenga's Axe",sub="Blurred Shield +1"}
sets.weapons.Xoanon = {main="Xoanon",sub="Khonsu"}

-- Proc sets
sets.weapons.ProcKatana = {main="Trainee Burin",sub="Qutrub Knife"}
sets.weapons.ProcGreatKatana = {main="Mutsunokami +1",sub="Utu Grip"}
sets.weapons.ProcDagger = {main="Qutrub Knife",sub="Trainee Burin"}
sets.weapons.ProcSword = {main="Nihility",sub="Qutrub Knife"}
sets.weapons.ProcClub = {main="Burrower's Wand",sub="Qutrub Knife"}
sets.weapons.ProcGreatSword = {main="Lament",sub="Utu Grip"}
sets.weapons.ProcScythe = {main="Lost Sickle",sub="Utu Grip"}
sets.weapons.ProcPolearm = {main="Tzee Xicu's Blade",sub="Utu Grip"}
sets.weapons.ProcStaff = {main="Sophistry",sub="Utu Grip"}

-- Precast sets to enhance JAs
sets.precast.JA['Berserk'] = {back="Cichol's Mantle", body="Pumm. Lorica +4", feet="Agoge Calligae +4"}
sets.precast.JA['Aggressor'] = {head="Pumm. Mask +4", body="Agoge Lorica +4"}
sets.precast.JA['Warcry'] = {head="Agoge Mask +4"}
sets.precast.JA['Defender'] = {hands="Agoge Mufflers +4"}
sets.precast.JA['Mighty Strikes'] = {hands="Agoge Mufflers +4"}
sets.precast.JA["Warrior's Charge"] = {}
sets.precast.JA['Tomahawk'] = {ammo="Thr. Tomahawk", feet="Agoge Calligae +4"}
sets.precast.JA['Retaliation'] = {}
sets.precast.JA['Restraint'] = {hands="Boii Mufflers +3"}
sets.precast.JA['Blood Rage'] = {body="Boii Lorica +3"}
sets.precast.JA['Brazen Rush'] = {}
sets.precast.JA['Provoke'] = set_combine(sets.Enmity,{})

sets.precast.Waltz = {}
sets.precast.Waltz['Healing Waltz'] = {}
sets.precast.Step = {}
sets.precast.Flourish1 = {}

-- Fast cast sets for spells
sets.precast.FC = {}
sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {})

-- Weaponskill sets
sets.precast.WS = {
	ammo="Knobkierrie",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Boii Cuisses +3",
	feet="Nyame Sollerets",
	neck="War. Beads +2",
	waist={ name="Sailfi Belt +1", augments={'Path: A',}},
	left_ear="Thrud Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Beithir Ring",
	back=gear.jse_str_back,
}

sets.precast.WS.Enmity = set_combine(sets.precast.WS, {left_ear="Schere Earring",})

-- 31 SB
sets.precast.WS.SubtleBlow = set_combine(sets.precast.WS, {
	--hands="Sakpata's Gauntlets",
	feet="Sakpata's Leggings",
    left_ear="Digni. Earring",
	right_ring="Niqmaddu Ring",
})

sets.precast.WS.KI = set_combine(sets.precast.WS, {body="Found. Breastplate"})
sets.precast.WS.KI.SubtleBlow = set_combine(sets.precast.WS.SubtleBlow, {body="Found. Breastplate"})

sets.precast.WS.Proc = {
	ammo="Staunch Tathlum +1",
	head="Agoge Mask +4",
	body="Dagon Breast.",
	hands="Leyline Gloves",
	legs="Sakpata's Cuisses",
	feet="Agoge Calligae +4",
	neck="Combatant's Torque",
	waist="Gishdubar Sash",
	left_ear="Infused Earring",
	right_ear="Telos Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back="Moonlight Cape",
}

sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Savage Blade'].SubtleBlow = set_combine(sets.precast.WS.SubtleBlow, {})
sets.precast.WS['Savage Blade'].KI = set_combine(sets.precast.WS.KI, {})
sets.precast.WS['Savage Blade'].KI.SubtleBlow = set_combine(sets.precast.WS.KI.SubtleBlow, {})
sets.precast.WS['Savage Blade'].Enmity = set_combine(sets.precast.WS.Enmity, {})

sets.precast.WS['Impulse Drive'] = set_combine(sets.precast.WS, {body="Dagon Breast."})
sets.precast.WS['Impulse Drive'].SubtleBlow = set_combine(sets.precast.WS.SubtleBlow, {body="Dagon Breast."})
sets.precast.WS['Impulse Drive'].KI = set_combine(sets.precast.WS.KI, {})
sets.precast.WS['Impulse Drive'].KI.SubtleBlow = set_combine(sets.precast.WS.KI.SubtleBlow, {})
sets.precast.WS['Impulse Drive'].Enmity = set_combine(sets.precast.WS.Enmity, {})

sets.precast.WS['Upheaval'] = set_combine(sets.precast.WS, {
	waist="Fotia Belt",
	back=gear.jse_vit_back,
})

sets.precast.WS['Upheaval'].Enmity = set_combine(sets.precast.WS['Upheaval'], {left_ear="Schere Earring",})

sets.precast.WS['Judgment'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Judgment'].KI = set_combine(sets.precast.WS.KI, {})
sets.precast.WS['Judgment'].Enmity = set_combine(sets.precast.WS.Enmity, {})

-- Proc WS
sets.precast.WS['Freezebite'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Raiden Thrust'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Energy Drain'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Cyclone'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Tachi: Koki'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Tachi: Jinpu'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Seraph Blade'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Red Lotus Blade'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Shadow of Death'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Blade: Ei'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Seraph Strike'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Sunburst'] = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS['Earth Crusher'] = set_combine(sets.precast.WS.Proc, {})

sets.precast.WS['Shell Crusher'] = {
	ammo="Pemphredo Tathlum",
	head="Boii Mask +3",
	body="Boii Lorica +3",
	hands="Boii Mufflers +3",
	legs="Boii Cuisses +3",
	feet="Boii Calligae +3",
	neck="Null Loop",
	waist="Eschan Stone", -- Skyrim Cord
	left_ear="Digni. Earring",
	right_ear=gear.empy_earring,
	left_ring="Stikini Ring +1", -- Medadas
	right_ring="Metamor. Ring +1",
	back=gear.jse_macc_back,
}

sets.precast.RA = {
	waist="Yemaya Belt",
	left_ring="Crepuscular Ring",			-- 3
}

-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccMaxTP = {ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccDayMaxTPWSEars = {ear1="Thrud Earring",ear2="Lugra Earring +1"}
sets.DayMaxTPWSEars = {ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccDayWSEars = {ear1="Lugra Earring +1",ear2="Moonshade Earring"}
sets.DayWSEars = {ear1="Lugra Earring +1",ear2="Moonshade Earring",}

--Specialty WS set overwrites.
sets.AccWSMightyCharge = {}
sets.AccWSCharge = {}
sets.AccWSMightyCharge = {}
sets.WSMightyCharge = {}
sets.WSCharge = {}
sets.WSMighty = {}

-- Midcast sets
sets.midcast.FastRecast = sets.precast.FC
sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {})
sets.midcast.Cure = {}
sets.midcast.RA = {}

sets.Self_Healing = {waist="Gishdubar Sash"}
sets.Cure_Received = {waist="Gishdubar Sash"}

-- Ranged gear
sets.midcast.RA = {
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Combatant's Torque",
	waist="Yemaya Belt",
	left_ear="Telos Earring",
	right_ear="Alabaster Earring",
	left_ring="Regal Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_str_back,
}

--------------------------------------
-- Idle/resting/defense/etc sets
--------------------------------------


-- Idle sets
sets.idle = {
	ammo="Staunch Tathlum +1",
	head="Null Masque",
	body="Crepuscular Mail",
	hands="Sakpata's Gauntlets",
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",
	neck="Loricate Torque +1",
	waist="Flume Belt +1",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back=gear.jse_da_back,
}

sets.resting = sets.idle
sets.idle.Weak = set_combine(sets.idle, {})
sets.idle.Reraise = set_combine(sets.idle, {})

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

sets.Kiting = {feet="Hermes' Sandals"}
sets.Reraise = {}
sets.buff.Doom = set_combine(sets.buff.Doom, {})
sets.buff.Retaliation = {}
sets.buff.Restraint = {}
sets.TreasureHunter = set_combine(sets.TreasureHunter, {feet="Valorous Greaves"})

--------------------------------------
-- Engaged sets
--------------------------------------

sets.engaged = {
	ammo="Coiste Bodhar",
	head="Hjarrandi Helm",
	body="Boii Lorica +3",
	hands="Sakpata's Gauntlets",
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",
	neck="War. Beads +2",
	waist="Ioskeha Belt +1",
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring="Chirich Ring +1",
	right_ring="Niqmaddu Ring",
	back=gear.jse_da_back,
}	

sets.engaged.DT = {
	ammo="Coiste Bodhar",
	head="Sakpata's Helm",
	body="Boii Lorica +3",
	hands="Sakpata's Gauntlets",
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",
	neck="War. Beads +2",
	waist="Ioskeha Belt +1",
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring="Chirich Ring +1",
	right_ring="Niqmaddu Ring",
	back=gear.jse_da_back,
}

sets.engaged.MEVA = {
	ammo="Hoxne Ampulla",
	head="Sakpata's Helm",
	body="Sakpata's Plate",
	hands="Sakpata's Gauntlets",
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",
	neck="Warder's Charm +1",
	waist="Ioskeha Belt +1",
	left_ear="Alabaster Earring",
	right_ear=gear.empy_earring,
	left_ring="Chirich Ring +1",
	right_ring="Niqmaddu Ring",
	back=gear.jse_da_back,
}

sets.engaged.SubtleBlow ={
	ammo="Staunch Tathlum +1",
	head="Sakpata's Helm",
	body="Dagon Breast.",												-- 10 II
	hands={ name="Sakpata's Gauntlets", augments={'Path: A',}},			-- 8
	legs="Sakpata's Cuisses",
	feet="Sakpata's Leggings",											-- 13
	neck="War. Beads +2",
	waist="Sarissapho. Belt",	                                        -- 5
	left_ear="Schere Earring",                                          -- 3
	right_ear="Digni. Earring",											-- 5
	left_ring="Chirich Ring +1",										-- 10
	right_ring="Niqmaddu Ring",											-- 5 II
	back=gear.jse_da_back,		
}

sets.engaged.SubtleBlow.Auspice = set_combine(sets.engaged.SubtleBlow, {
	waist="Ioskeha Belt +1",
	left_ear="Telos Earring",
	right_ear="Cessance Earring",
})

sets.engaged.Enmity = set_combine(sets.engaged.DT, {right_ear="Schere Earring"})
sets.engaged.Proc = set_combine(sets.engaged.DT, {neck="Combatant's Torque"})
sets.idle.Town = sets.engaged.DT

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.MEVA.Hoxne = set_combine(sets.engaged.MEVA, {})
sets.engaged.SubtleBlow.Hoxne = set_combine(sets.engaged.SubtleBlow, {})
sets.engaged.Enmity.Hoxne = set_combine(sets.engaged.Enmity, {})
sets.engaged.Proc.Hoxne = set_combine(sets.engaged.Proc, {})
sets.engaged.SubtleBlow.Hoxne.Auspice = set_combine(sets.engaged.SubtleBlow.Auspice, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS.Enmity.Hoxne = set_combine(sets.precast.WS.Enmity, {})
sets.precast.WS.SubtleBlow.Hoxne = set_combine(sets.precast.WS.SubtleBlow, {})
sets.precast.WS.KI.Hoxne = set_combine(sets.precast.WS.KI, {})
sets.precast.WS.Proc.Hoxne = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS["Savage Blade"].Hoxne = set_combine(sets.precast.WS["Savage Blade"], {})
sets.precast.WS["Impulse Drive"].Hoxne = set_combine(sets.precast.WS["Impulse Drive"], {})
sets.precast.WS.Upheaval.Hoxne = set_combine(sets.precast.WS.Upheaval, {})
sets.precast.WS.Judgment.Hoxne = set_combine(sets.precast.WS.Judgment, {})
sets.precast.WS.Freezebite.Hoxne = set_combine(sets.precast.WS.Freezebite, {})
sets.precast.WS["Raiden Thrust"].Hoxne = set_combine(sets.precast.WS["Raiden Thrust"], {})
sets.precast.WS["Energy Drain"].Hoxne = set_combine(sets.precast.WS["Energy Drain"], {})
sets.precast.WS.Cyclone.Hoxne = set_combine(sets.precast.WS.Cyclone, {})
sets.precast.WS["Tachi: Koki"].Hoxne = set_combine(sets.precast.WS["Tachi: Koki"], {})
sets.precast.WS["Tachi: Jinpu"].Hoxne = set_combine(sets.precast.WS["Tachi: Jinpu"], {})
sets.precast.WS["Seraph Blade"].Hoxne = set_combine(sets.precast.WS["Seraph Blade"], {})
sets.precast.WS["Red Lotus Blade"].Hoxne = set_combine(sets.precast.WS["Red Lotus Blade"], {})
sets.precast.WS["Shadow of Death"].Hoxne = set_combine(sets.precast.WS["Shadow of Death"], {})
sets.precast.WS["Blade: Ei"].Hoxne = set_combine(sets.precast.WS["Blade: Ei"], {})
sets.precast.WS["Seraph Strike"].Hoxne = set_combine(sets.precast.WS["Seraph Strike"], {})
sets.precast.WS.Sunburst.Hoxne = set_combine(sets.precast.WS.Sunburst, {})
sets.precast.WS["Earth Crusher"].Hoxne = set_combine(sets.precast.WS["Earth Crusher"], {})
sets.precast.WS["Shell Crusher"].Hoxne = set_combine(sets.precast.WS["Shell Crusher"], {})
sets.precast.WS.KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS.KI.SubtleBlow, {})
sets.precast.WS["Savage Blade"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Savage Blade"].SubtleBlow, {})
sets.precast.WS["Savage Blade"].KI.Hoxne = set_combine(sets.precast.WS["Savage Blade"].KI, {})
sets.precast.WS["Savage Blade"].Enmity.Hoxne = set_combine(sets.precast.WS["Savage Blade"].Enmity, {})
sets.precast.WS["Impulse Drive"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Impulse Drive"].SubtleBlow, {})
sets.precast.WS["Impulse Drive"].KI.Hoxne = set_combine(sets.precast.WS["Impulse Drive"].KI, {})
sets.precast.WS["Impulse Drive"].Enmity.Hoxne = set_combine(sets.precast.WS["Impulse Drive"].Enmity, {})
sets.precast.WS.Upheaval.Enmity.Hoxne = set_combine(sets.precast.WS.Upheaval.Enmity, {})
sets.precast.WS.Judgment.KI.Hoxne = set_combine(sets.precast.WS.Judgment.KI, {})
sets.precast.WS.Judgment.Enmity.Hoxne = set_combine(sets.precast.WS.Judgment.Enmity, {})
sets.precast.WS["Savage Blade"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Savage Blade"].KI.SubtleBlow, {})
sets.precast.WS["Impulse Drive"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Impulse Drive"].KI.SubtleBlow, {})
