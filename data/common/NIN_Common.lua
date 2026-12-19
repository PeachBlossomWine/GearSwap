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

if item_available("Andartia's Mantle") then
    gear.jse_dex_back = {name="Andartia's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%','DEX+10','Phys. dmg. taken-10%',}}
    gear.jse_da_back = {name="Andartia's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Accuracy+10','Phys. dmg. taken-10%',}}
    gear.jse_str_back = {name="Andartia's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%','STR+10','Phys. dmg. taken-10%',}}
else
    gear.jse_dex_back = "Alabaster Mantle"
    gear.jse_da_back = "Null Shawl"
    gear.jse_str_back = "Alabaster Mantle"
end

if item_available("Hattori Earring +2") then
	gear.empy_earring = "Hattori Earring +2"
elseif item_available("Hattori Earring +1") then
	gear.empy_earring = "Hattori Earring +1"
elseif item_available("Hattori Earring") then
	gear.empy_earring = "Hattori Earring"
else
	gear.empy_earring = "Crep. Earring"
end


-- Weapons sets
sets.weapons.Kikoku = {main="Kikoku",sub="Kunimitsu"}
sets.weapons.Heishi = {main="Heishi Shorinken",sub="Kunimitsu"}
sets.weapons.Naegling = {main="Naegling",sub="Kunimitsu"}
sets.weapons.Tauret = {main="Tauret",sub="Kunimitsu"}

-- Proc sets
sets.weapons.ProcKatana = {main="Trainee Burin",sub="Qutrub Knife"}
sets.weapons.ProcGreatKatana = {main="Mutsunokami +1",sub=empty}
sets.weapons.ProcDagger = {main="Qutrub Knife",sub="Trainee Burin"}
sets.weapons.ProcSword = {main="Nihility",sub="Qutrub Knife"}
sets.weapons.ProcClub = {main="Kyuka Uchiwa +1",sub="Qutrub Knife"}
sets.weapons.ProcGreatSword = {main="Lament",sub=empty}
sets.weapons.ProcScythe = {main="Lost Sickle",sub=empty}
sets.weapons.ProcPolearm = {main="Hotengeki",sub=empty}
sets.weapons.ProcStaff = {main="Sophistry",sub=empty}

--------------------------------------
-- Precast sets
--------------------------------------

sets.Enmity = {
	ammo="Date Shuriken",
	head={ name="Nyame Helm", augments={'Path: B',}},
	body={ name="Nyame Mail", augments={'Path: B',}},
	hands={ name="Nyame Gauntlets", augments={'Path: B',}},
	legs={ name="Nyame Flanchard", augments={'Path: B',}},
	feet={ name="Nyame Sollerets", augments={'Path: B',}},
	neck={ name="Loricate Torque +1", augments={'Path: A',}},
	waist="Flume Belt +1",
	left_ear="Friomisi Earring",
	right_ear="Suppanomimi",
	left_ring="Petrov Ring",
	right_ring="Begrudging Ring",
	back=gear.jse_da_back,
}

-- Precast sets to enhance JAs
sets.precast.JA['Mijin Gakure'] = {}
sets.precast.JA['Futae'] = {}
sets.precast.JA['Sange'] = {body="Mochi. Chainmail +4"}
sets.precast.JA['Provoke'] = sets.Enmity
sets.precast.JA['Warcry'] = sets.Enmity

-- Waltz set (chr and vit)
sets.precast.Waltz = {}

-- Don't need any special gear for Healing Waltz.
sets.precast.Waltz['Healing Waltz'] = {}

-- Set for acc on steps, since Yonin drops acc a fair bit
sets.precast.Step = {}
sets.precast.Flourish1 = {}

-- Fast cast sets for spells
sets.precast.FC = {
	ammo="Impatiens",
	head={ name="Nyame Helm", augments={'Path: B',}},
	body="Adhemar Jacket +1",
	hands={ name="Nyame Gauntlets", augments={'Path: B',}},
	legs={ name="Rawhide Trousers", augments={'MP+50','"Fast Cast"+5','"Refresh"+1',}},
	feet={ name="Nyame Sollerets", augments={'Path: B',}},
	neck=gear.fc_neck,
	waist="Flume Belt +1",
	left_ear="Loquac. Earring",
	right_ear="Etiolation Earring",
	left_ring=gear.weather_ring,
	right_ring="Medada's Ring",
	back=gear.jse_da_back,
}

sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {neck="Magoraga Beads",body="Mochi. Chainmail +4", feet="Hattori Kyahan +3" })
sets.precast.FC.Shadows = set_combine(sets.precast.FC.Utsusemi, {})

-- Snapshot for ranged
sets.precast.RA = {}

-- Weaponskill sets

sets.precast.WS = {
	ammo="Oshasha's Treatise",
	head="Mpaca's Cap",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Ninja Nodowa +2",
	waist="Sailfi Belt +1",
	left_ear="Lugra Earring +1",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Beithir Ring",
	back=gear.jse_str_back,
}

sets.precast.WS.Proc = {
	ammo="Date Shuriken",
	head="Rawhide Mask",
	body="Adhemar Jacket +1",
	hands="Malignance Gloves",
	legs="Rawhide Trousers",
	feet="Hachiya Kyahan +4",
	neck="Combatant's Torque",
	waist="Gishdubar Sash",
	left_ear="Infused Earring",
	right_ear="Telos Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back="Moonlight Cape",
}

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

sets.precast.WS['Blade: Metsu'] = set_combine(sets.precast.WS, {waist="Fotia Belt", back=gear.jse_dex_back,})
sets.precast.WS['Blade: Shun'] = set_combine(sets.precast.WS, {waist="Fotia Belt", back=gear.jse_dex_back,})
sets.precast.WS['Blade: Ten'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})

sets.precast.WS['Blade: Chi'] ={
	ammo="Oshasha's Treatise",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Ninja Nodowa +2",
	waist="Sailfi Belt +1",
	left_ear="Lugra Earring +1",
	right_ear="Moonshade Earring",
	left_ring={name="Medada's Ring",priority=250},
	right_ring={name="Beithir Ring",priority=500},
	back=gear.jse_str_back,
}
sets.precast.WS['Blade: To'] = set_combine(sets.precast.WS['Blade: Chi'], {})

-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {head="Nyame Helm",ear1="Lugra Earring +1",ear2="Alabaster Earring"}
sets.AccMaxTP = {head="Nyame Helm",ear1="Lugra Earring +1",ear2="Alabaster Earring"}
sets.AccDayMaxTPWSEars = {ear1="Lugra Earring +1",ear2="Alabaster Earring"}
sets.DayMaxTPWSEars = {ear1="Lugra Earring +1",ear2="Alabaster Earring"}
sets.AccDayWSEars = {ear1="Lugra Earring +1",ear2="Moonshade Earring"}
sets.DayWSEars = {ear1="Lugra Earring +1",ear2="Moonshade Earring"}

--------------------------------------
-- Midcast sets
--------------------------------------

sets.midcast.FastRecast = sets.precast.FC

sets.midcast.ElementalNinjutsu = {
	ammo="Pemphredo Tathlum",
	head={ name="Nyame Helm", augments={'Path: B',}},
	body={ name="Nyame Mail", augments={'Path: B',}},
	hands={ name="Nyame Gauntlets", augments={'Path: B',}},
	legs={ name="Nyame Flanchard", augments={'Path: B',}},
	feet={ name="Nyame Sollerets", augments={'Path: B',}},
	neck="Baetyl Pendant",
	waist="Eschan Stone",
	left_ear="Friomisi Earring",
	right_ear="Alabaster Earring",
	left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	right_ring="Medada's Ring",
	--back="",
}

sets.midcast.ElementalNinjutsu.Resistant = set_combine(sets.midcast.ElementalNinjutsu, {})

sets.midcast.NinjutsuDebuff = {
	ammo="Yamarang",
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Incanter's Torque",
	waist="Eschan Stone",
	left_ear="Alabaster Earring",
	right_ear="Crep. Earring",
	left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	right_ring="Medada's Ring",
	--back
}

sets.midcast.NinjutsuBuff = set_combine(sets.midcast.FastRecast, {})
sets.midcast.Utsusemi = set_combine(sets.midcast.NinjutsuBuff, {back="Andartia's Mantle",}) --feet="Hattori Kyahan +1"

sets.midcast.RA = {
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Ninja Nodowa +2",
	waist="Yemaya Belt",
	left_ear="Telos Earring",
	right_ear="Alabaster Earring",
	left_ring="Dingir Ring",
	right_ring="Crepuscular Ring",
	back=gear.jse_da_back,
}

--------------------------------------
-- Idle/resting/defense/etc sets
--------------------------------------

sets.idle = {
	ammo="Date Shuriken",
	head="Null Masque",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Sanctity Necklace",
	waist="Flume Belt +1",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back=gear.jse_da_back,
}
	
sets.idle.Town = {
	ammo="Date Shuriken",
	head="Null Masque",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Ninja Nodowa +2",
	waist="Windbuffet Belt +1",
	left_ear="Telos Earring",
	right_ear="Alabaster Earring",
	left_ring={name="Petrov Ring",priority=500},
	right_ring={name="Gere Ring",priority=250},
	back=gear.jse_da_back,
}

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


sets.resting = sets.idle
sets.idle.Weak = sets.defense.PDT

sets.Kiting = {feet="Danzo Sune-Ate"}
sets.DuskKiting = {feet="Hachiya Kyahan +4"}
sets.DuskIdle = {}
sets.DayIdle = {}
sets.NightIdle = {}


--------------------------------------
-- Engaged sets
--------------------------------------

sets.engaged = {
	ammo="Date Shuriken",
	head="Malignance Chapeau",
	body="Mpaca's Doublet",
	hands="Malignance Gloves",
	legs="Mpaca's Hose",
	feet="Malignance Boots",
	neck="Ninja Nodowa +2",
	waist="Windbuffet Belt +1",
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring={name="Chirich Ring +1",priority=500},
	right_ring={name="Gere Ring",priority=250},
	back=gear.jse_da_back,
}

sets.engaged.DT = {
	ammo="Date Shuriken",
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Ninja Nodowa +2",
	waist="Windbuffet Belt +1",
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring={name="Murky Ring",priority=500},
	right_ring={name="Gere Ring",priority=250},
	back=gear.jse_da_back,
}

sets.engaged.Proc = set_combine(sets.engaged.DT, {ammo="Staunch Tathlum +1",})

--------------------------------------
-- Custom buff sets
--------------------------------------

sets.buff.Migawari = {} --body="Hattori Ningi +1"
sets.buff.Doom = set_combine(sets.buff.Doom, {})
sets.buff.Yonin = {} --legs="Hattori Hakama +1"
sets.buff.Innin = {} --head="Hattori Zukin +1"

-- Extra Melee sets.  Apply these on top of melee sets.
sets.Knockback = {}
sets.TreasureHunter = set_combine(sets.TreasureHunter, {})


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.MagicBurst = {ring1="Mujin Band"}  -- Sel uses: ring2="Locus Ring"
sets.Skillchain = {}  -- Sel uses: legs="Ryuo Hakama"
sets.buff.Futae = {}

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.Proc.Hoxne = set_combine(sets.engaged.Proc, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS.Proc.Hoxne = set_combine(sets.precast.WS.Proc, {})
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
sets.precast.WS["Blade: Metsu"].Hoxne = set_combine(sets.precast.WS["Blade: Metsu"], {})
sets.precast.WS["Blade: Shun"].Hoxne = set_combine(sets.precast.WS["Blade: Shun"], {})
sets.precast.WS["Blade: Ten"].Hoxne = set_combine(sets.precast.WS["Blade: Ten"], {})
sets.precast.WS["Savage Blade"].Hoxne = set_combine(sets.precast.WS["Savage Blade"], {})
sets.precast.WS["Blade: Chi"].Hoxne = set_combine(sets.precast.WS["Blade: Chi"], {})
sets.precast.WS["Blade: To"].Hoxne = set_combine(sets.precast.WS["Blade: To"], {})
