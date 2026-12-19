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

autows_list = {['TizThib']='Expiacion',['TizThib']='Expiacion',['NaegThib']='Savage Blade',['NaegZan']='Savage Blade',['Maxentius']='Black Halo',}

if item_available("Hashi. Earring +2") then
	gear.empy_earring = "Hashi. Earring +2"
	gear.empy_nuke_earring = "Hashi. Earring +2"
elseif item_available("Hashi. Earring +1") then
	gear.empy_earring = "Hashi. Earring +1"
	gear.empy_nuke_earring = "Friomisi Earring"
elseif item_available("Hashishin Earring") then
	gear.empy_earring = "Hashishin Earring"
	gear.empy_nuke_earring = "Friomisi Earring"
else
	gear.empy_earring = "Telos Earring"
	gear.empy_nuke_earring = "Friomisi Earring"
end

-- Weapons sets
sets.weapons.TizThib = {main="Tizona",sub="Thibron"}
sets.weapons.TizZan = {main="Tizona",sub="Zantetsuken"}
sets.weapons.TizSak = {main="Tizona",sub="Sakpata's Sword"}
sets.weapons.NaegThib = {main="Naegling",sub="Thibron"}
sets.weapons.NaegZan = {main="Naegling",sub="Zantetsuken"}
sets.weapons.TizBunzi = {main="Tizona",sub="Bunzi's Rod"}
sets.weapons.SequenceThib = {main="Sequence",sub="Thibron"}
sets.weapons.SequenceZan = {main="Sequence",sub="Zantetsuken"}
sets.weapons.Maxentius = {main="Maxentius",sub="Thibron"}
sets.weapons.Magic = {main="Maxentius",sub="Bunzi's Rod"}
sets.weapons.MACC = {main="Sakpata's Sword",sub="Bunzi's Rod"}

sets.weapons.Learn = {main="Nihility",sub="Qutrub Knife"}

-- Buff sets
sets.buff['Burst Affinity'] = {feet="Hashi. Basmak +3"}
sets.buff['Chain Affinity'] = {} --feet="Assim. Charuqs +2"
sets.buff.Convergence = {} --head="Luh. Keffiyeh +1"
sets.buff.Diffusion = {feet="Luhlaza Ch. +4"}
sets.buff.Enchainment = {}
sets.buff.Efflux = {back=gear.jse_da_back} --legs="Hashishin Tayt +1"
sets.buff.Doom = set_combine(sets.buff.Doom, {})
sets.buff.Sleep = set_combine(sets.buff.Sleep, {})

	sets.HPDown = {}

-- Precast Sets
sets.precast.JA['Azure Lore'] = {} --hands="Luh. Bazubands +1"

-- Waltz set (chr and vit)
sets.precast.Waltz = {}
sets.Self_Waltz = {}
sets.precast.Waltz['Healing Waltz'] = {}
sets.precast.Step = {}
sets.precast.Flourish1 = {}

-- Fast cast sets for spells

-- 67%
-- BLU Spells: 71%
-- 15% RDM or Traits
-- Total: 82% / 86%

sets.precast.FC = {
	ammo="Sapience Orb",																								-- 2
	head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},							-- 14
	body={ name="Adhemar Jacket +1", augments={'HP+105','"Fast Cast"+10','Magic dmg. taken -4',}},						-- 10
	hands="Leyline Gloves",																								-- 8
	legs="Psycloth Lappas",																								-- 7
	feet={ name="Carmine Greaves +1", augments={'HP+80','MP+80','Phys. dmg. taken -4',}},								-- 8
	neck=gear.fc_neck,																								-- 4
	--neck="Baetyl Pendant",																								-- 4
	waist="Witful Belt",																								-- 3
	left_ear="Loquac. Earring",																							-- 2
	right_ear="Enchanter's Earring +1",																						-- 1
	--right_ear="Etiolation Earring",																						-- 1
	left_ring="Medada's Ring",																							-- 10
	right_ring=gear.weather_ring,																						-- 5 + QC
	back="Perimede Cape",
}

sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {})
sets.precast.FC['Blue Magic'] = set_combine(sets.precast.FC, {body="Hashishin Mintan +3"}) 	-- 15

sets.precast.RA = {ranged="Aureole"}

-- Weaponskill sets

-- For Savage and Expiacion
-- WSD:
sets.precast.WS = {
	ammo="Oshasha's Treatise",
	head="Nyame Helm",
	body="Nyame Mail",																						-- 10
	hands="Nyame Gauntlets",																				-- 7
	legs="Nyame Flanchard",																					-- 10
	feet="Nyame Sollerets",
	neck="Mirage Stole +2",
	waist="Sailfi Belt +1",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear="Ishvara Earring",																			-- 2
	left_ring="Rufescent Ring",
	right_ring="Beithir Ring",																				-- 3
	back=gear.jse_str_back,																					-- 10
}

sets.precast.WS['Chant du Cygne'] = {
	ammo="Coiste Bodhar",
	head="Gleti's Mask",
	body="Gleti's Cuirass",
	hands="Gleti's Gauntlets",
	legs="Gleti's Breeches",
	feet="Gleti's Boots",
	neck="Mirage Stole +2",
	waist="Fotia Belt",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear="Odr Earring",
	left_ring="Begrudging Ring",
	right_ring="Beithir Ring",
	back=gear.jse_crit_back,
}

sets.precast.WS['Black Halo'] = {
	ammo="Oshasha's Treatise",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Luh. Shalwar +4",
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear="Regal Earring",
	left_ring="Metamorph Ring +1",
	right_ring="Medada's Ring",
	back=gear.jse_hybrid_back,
}

sets.precast.WS['Seraph Blade'] = {
	ammo="Pemphredo Tathlum",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Luh. Shalwar +4",
	feet="Nyame Sollerets",
	neck="Mirage Stole +2",
	waist="Sacro Cord",
	left_ear="Moonshade Earring",
	right_ear="Regal Earring",
	left_ring="Metamorph Ring +1",
	right_ring="Medada's Ring",
	back=gear.jse_hybrid_back
}

sets.precast.WS['Sanguine Blade'] = {
	ammo="Pemphredo Tathlum",
	head="Pixie Hairpin +1",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Luh. Shalwar +4",
	feet="Nyame Sollerets",
	neck="Mirage Stole +2",
	waist="Sacro Cord",
	left_ear="Friomisi Earring",
	right_ear="Regal Earring",
	left_ring="Metamorph Ring +1",
	right_ring="Archon Ring",
	back=gear.jse_hybrid_back
}


-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
sets.precast.WS['Requiescat'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Realmrazer'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Vorpal Blade'] = sets.precast.WS['Chant du Cygne']
sets.precast.WS['Expiacion'] = set_combine(sets.precast.WS,{})
sets.precast.WS['Flash Nova'] = set_combine(sets.precast.WS, {})

-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {left_ear="Telos Earring"}

-- Midcast Sets
sets.midcast.FastRecast = sets.precast.FC

sets.midcast['Blue Magic'] = {}

-- Physical Spells --

sets.midcast['Blue Magic'].Physical = {
	ammo={ name="Coiste Bodhar", augments={'Path: A',}},
	head="Malignance Chapeau",
	body="Assim. Jubbah +4",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Mirage Stole +2",
	waist="Grunfeld Rope",
	left_ear="Telos Earring",
	right_ear="Alabaster Earring",
	left_ring="Ilabrat Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_str_back,
}

sets.midcast['Blue Magic'].Physical.Resistant = set_combine(sets.midcast['Blue Magic'].Physical, {})

sets.midcast['Blue Magic'].PhysicalAcc = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalAcc.Resistant = set_combine(sets.midcast['Blue Magic'].PhysicalAcc, {})

sets.midcast['Blue Magic'].PhysicalStr = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalStr.Resistant = set_combine(sets.midcast['Blue Magic'].Physical.Resistant, {})

sets.midcast['Blue Magic'].PhysicalDex = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalDex.Resistant = set_combine(sets.midcast['Blue Magic'].Physical.Resistant, {})

sets.midcast['Blue Magic'].PhysicalVit = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalVit.Resistant = set_combine(sets.midcast['Blue Magic'].Physical.Resistant, {})

sets.midcast['Blue Magic'].PhysicalAgi = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalAgi.Resistant = set_combine(sets.midcast['Blue Magic'].Physical.Resistant, {})

sets.midcast['Blue Magic'].PhysicalInt = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalInt.Resistant = set_combine(sets.midcast['Blue Magic'].Physical.Resistant, {})

sets.midcast['Blue Magic'].PhysicalMnd = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalMnd.Resistant = set_combine(sets.midcast['Blue Magic'].Physical.Resistant, {})

sets.midcast['Blue Magic'].PhysicalChr = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalChr.Resistant = set_combine(sets.midcast['Blue Magic'].Physical.Resistant, {})

sets.midcast['Blue Magic'].PhysicalHP = set_combine(sets.midcast['Blue Magic'].Physical, {})
sets.midcast['Blue Magic'].PhysicalHP.Resistant = set_combine(sets.midcast['Blue Magic'].Physical.Resistant, {})


-- Magical Spells --

-- Target: Lilith VD with max FC/Haste
-- /RDM Sub is 20% FC
-- TP Reset set is 25% FC
-- Sakpata sword is 10% FC
-- Right ear fallback is 2% FC
-- Waist fallback is 3% Haste, 3% FC?
-- Left Ear fallback is 1% FC

sets.midcast['Blue Magic'].Magical = {
	ammo="Pemphredo Tathlum",
	head="Hashishin Kavuk +3",			-- 8% Haste
	body="Hashishin Mintan +3",			-- 4% Haste, 15% FC "Blue magic recast delay"
	hands="Hashi. Bazu. +3",			-- 3% Haste, 15% FC "Blue magic recast delay"
	legs="Hashishin Tayt +3",			-- 5% Haste
	feet="Hashi. Basmak +3",			-- 3% Haste
	neck="Mirage Stole +2",
	waist="Sacro Cord",
	left_ear="Regal Earring",
	right_ear=gear.empy_nuke_earring,
	left_ring="Medada's Ring",			-- 10% FC
	right_ring=gear.weather_ring,		-- 05% FC
	--back=gear.jse_mab_back,
	back=gear.jse_macc_fc_back,				-- 10% FC
}
				 
-- For MACC / Recast
-- 476 MACC
-- 26% FC (16%)
-- 32% SRCT
-- 572 Blue Magic
-- +304 INT
sets.midcast['Blue Magic'].Magical.Resistant = {
	ammo="Pemphredo Tathlum",
	head="Hashishin Kavuk +3",
	body="Hashishin Mintan +3",				-- 16% SRCT		/ -13% DT
	hands="Hashi. Bazu. +3",				-- 16% SRCT		/ -10% DT
	legs="Hashishin Tayt +3",				--				/ -12% DT
	feet="Hashi. Basmak +3",
	neck="Mirage Stole +2",
	waist="Acuity Belt +1",
	left_ear="Alabaster Earring",
	right_ear="Regal Earring",
	left_ring="Medada's Ring",
	right_ring=gear.weather_ring,			-- 6% FC
	back=gear.jse_macc_fc_back,				-- 10% FC
}
sets.midcast['Tenebral Crush'] = set_combine(sets.midcast['Blue Magic'].Magical, {})

sets.midcast['Tenebral Crush'].Resistant = set_combine(sets.midcast['Blue Magic'].Magical.Resistant, {
	head="Assim. Keffiyeh +4",
	back="Aurist's Cape +1",
})


sets.midcast['Blue Magic'].MagicalMnd = set_combine(sets.midcast['Blue Magic'].Magical, {})
sets.midcast['Blue Magic'].MagicalChr = set_combine(sets.midcast['Blue Magic'].Magical, {})
sets.midcast['Blue Magic'].MagicalVit = set_combine(sets.midcast['Blue Magic'].Magical, {})
sets.midcast['Blue Magic'].MagicalDex = set_combine(sets.midcast['Blue Magic'].Magical, {})

sets.midcast['Blue Magic'].MagicAccuracy = sets.midcast['Blue Magic'].Magical.Resistant

sets.midcast['Enfeebling Magic'] = {
	ammo="Pemphredo Tathlum",
	head="Malignance Chapeau",
	body="Hashishin Mintan +3",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Mirage Stole +2",
	waist="Luminary Sash",
	left_ear="Alabaster Earring",
	right_ear="Regal Earring",
	left_ring="Kishar Ring",
	right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	back=gear.jse_mab_back,
}

sets.midcast['Dark Magic'] = set_combine(sets.midcast['Enfeebling Magic'], {
	head="Pixie Hairpin +1", 
	left_ring="Evanescence Ring",
	right_ring="Archon Ring",
})

sets.midcast['Enhancing Magic'] = {
	ammo="Hydrocera",
	head=gear.telchine_enhancing_head,												-- 8%
	neck="Incanter's Torque",														-- 10 Skill
	body=gear.telchine_enhancing_body,												-- 8%
	hands=gear.telchine_enhancing_hands,											-- 10%
	legs=gear.telchine_enhancing_legs,												-- 8%
	feet=gear.telchine_enhancing_feet,												-- 10%
	waist="Flume Belt +1",
	left_ear="Andoaa Earring",														-- 5 Skill
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
}
	
		sets.midcast['Phalanx'] = set_combine(sets.midcast['Enhancing Magic'],{})

sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'], {head="Amalric Coif +1"})
sets.midcast.Aquaveil = set_combine(sets.midcast['Enhancing Magic'], {head="Amalric Coif +1",hands="Regal Cuffs"})
sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {waist="Siegel Sash"})
sets.midcast.BarElement = set_combine(sets.midcast['Enhancing Magic'], {})

sets.midcast.Protect = set_combine(sets.midcast['Enhancing Magic'], {})
sets.midcast.Protectra = set_combine(sets.midcast['Enhancing Magic'], {})
sets.midcast.Shell = set_combine(sets.midcast['Enhancing Magic'], {})
sets.midcast.Shellra = set_combine(sets.midcast['Enhancing Magic'], {})

sets.midcast['Divine Magic'] = set_combine(sets.midcast['Enfeebling Magic'], {})
sets.midcast['Elemental Magic'] = set_combine(sets.midcast['Blue Magic'].Magical, {})
sets.midcast['Elemental Magic'].Resistant = set_combine(sets.midcast['Elemental Magic'], {})

sets.midcast.Helix = sets.midcast['Elemental Magic']
sets.midcast.Helix.Resistant = sets.midcast['Elemental Magic'].Resistant

sets.element.Dark = {head="Pixie Hairpin +1",ring2="Archon Ring"}

sets.element.Light = {}

sets.midcast.Cure = {
	ammo="Hydrocera",
	head="Nyame Helm",
	body="Hashishin Mintan +3",
	hands=gear.telchine_enhancing_hands,
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Incanter's Torque",
	waist="Luminary Sash",
	left_ear="Mendi. Earring",
	right_ear="Regal Earring",
	left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	right_ring="Lebeche Ring",
	back="Solemnity Cape",
}

sets.midcast.Cursna =  set_combine(sets.midcast.Cure, {
	waist="Witful Belt"
})

-- Breath Spells --

sets.midcast['Blue Magic'].Breath = set_combine(sets.midcast['Blue Magic'].Magical, {})

-- Physical Added Effect Spells most notably "Stun" spells --

sets.midcast['Blue Magic'].Stun = {
	ammo="Hydrocera",
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Luh. Shalwar +4",
	feet="Malignance Boots",
	neck="Mirage Stole +2",
	waist="Luminary Sash",
	left_ear="Alabaster Earring",
	right_ear="Regal Earring",
	left_ring="Metamorph Ring +1",
	right_ring="Vertigo Ring",
	back=gear.jse_mab_back,
}

sets.midcast['Blue Magic'].Stun.Resistant = set_combine(sets.midcast['Blue Magic'].Stun , {})


-- Other Specific Spells --


sets.midcast['Blue Magic']['White Wind'] = {
	ammo="Hydrocera",
	head="Nyame Helm",
	body="Hashishin Mintan +3",
	hands=gear.telchine_enhancing_hands,
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Incanter's Torque",
	waist="Plat. Mog. Belt",
	left_ear="Mendi. Earring",
	right_ear="Odnowa Earring +1",
	left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	right_ring="Lebeche Ring",
	back="Solemnity Cape",
}
				
sets.midcast['Blue Magic']['Healing Breeze'] = sets.midcast['Blue Magic']['White Wind']

sets.midcast['Blue Magic'].Healing = {
	ammo="Hydrocera",
	head="Nyame Helm",
	body="Hashishin Mintan +3",
	hands=gear.telchine_enhancing_hands,
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Incanter's Torque",
	waist="Luminary Sash",
	left_ear="Mendi. Earring",
	right_ear="Odnowa Earring +1",
	left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	right_ring="Lebeche Ring",
	back="Solemnity Cape",
}

--Overwrite certain spells with these peices even if the day matches, because of resource inconsistancies.
sets.NonElementalCure = {waist="Luminary Sash"}

sets.midcast['Blue Magic'].SkillBasedBuff = {
	ammo="Pemphredo Tathlum",
	head="Assim. Keffiyeh +4",
	body="Assim. Jubbah +4",
	hands="Malignance Gloves",
	legs="Assim. Shalwar +4",
	feet={ name="Luhlaza Ch. +4", augments={'Enhances "Diffusion" effect',}},
	neck="Mirage Stole +2",
	waist="Luminary Sash",
	left_ear="Regal Earring",
	right_ear=gear.empy_nuke_earring,
	left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	right_ring=gear.weather_ring,
	back=gear.jse_mab_back,
}

sets.midcast['Blue Magic'].Buff = set_combine(sets.midcast['Blue Magic'].SkillBasedBuff, {})

sets.midcast['Blue Magic']['Battery Charge'] = set_combine(sets.midcast['Blue Magic'].Buff, {head="Amalric Coif +1",waist="Gishdubar Sash"})
sets.midcast['Blue Magic']['Carcharian Verve'] = set_combine(sets.midcast['Blue Magic'].Buff, {head="Amalric Coif +1",hands="Regal Cuffs"})

-- Sets to return to when not performing an action.

sets.latent_refresh = {waist="Fucho-no-obi"}
sets.latent_refresh_grip = {}
sets.DayIdle = {}
sets.NightIdle = {}

-- Gear for learning spells: +skill and AF hands.
sets.Learning = {}

-- Idle sets

sets.idle = {
	ammo="Staunch Tathlum +1",
	head="Nyame Helm",
	body="Hashishin Mintan +3",		
	hands="Gleti's Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Sanctity Necklace",
	waist="Flume Belt +1",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back=gear.jse_da_back,
}

sets.idle.DT = set_combine(sets.idle, {})

sets.idle.Town = {
	ammo="Staunch Tathlum +1",
	head="Nyame Helm",
	body="Shamash Robe",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Mirage Stole +2",
	waist="Flume Belt +1",
	left_ear="Telos Earring",
	right_ear="Suppanomimi",
	left_ring="Petrov Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_da_back,
}

sets.idle.Refresh = set_combine(sets.idle, {head="Rawhide Mask", legs="Rawhide Trousers"})
sets.resting = sets.idle

-- Defense sets
sets.defense.PDT = {
	ammo="Staunch Tathlum +1",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Loricate Torque +1",
	waist="Flume Belt +1",
	left_ear="Etiolation Earring",
	right_ear="Odnowa Earring +1",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back="Moonlight Cape",
}

sets.defense.MDT = sets.defense.PDT
sets.defense.MEVA = sets.defense.MDT

sets.defense.NukeLock = sets.midcast['Blue Magic'].Magical

sets.Kiting = {legs="Carmine Cuisses +1"}

-- Extra Melee sets.  Apply these on top of melee sets.
sets.Knockback = {}
sets.MP = {}
sets.MP_Knockback = {}
sets.SuppaBrutal = {}
sets.DWEarrings = {}
sets.DWMax = {}
sets.TreasureHunter = set_combine(sets.TreasureHunter, {})


-- Engaged sets

sets.engaged = {
	ammo="Coiste Bodhar",
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Mirage Stole +2",
	waist="Reiki Yotai",
	left_ear="Suppanomimi",
	right_ear=gear.empy_earring,
	left_ring="Petrov Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_da_back
}

sets.engaged.DT = {
	ammo="Staunch Tathlum +1",
	head="Nyame Helm",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Nyame Sollerets",
	neck="Mirage Stole +2",
	waist="Reiki Yotai",
	left_ear="Suppanomimi",
	right_ear=gear.empy_earring,
	left_ring="Petrov Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_da_back
}


sets.engaged.AM = sets.engaged 
sets.engaged.DT.AM = sets.engaged.DT

sets.Self_Healing = {waist="Gishdubar Sash"}
sets.Cure_Received = {waist="Gishdubar Sash"}
sets.Self_Refresh = {waist="Gishdubar Sash"}
sets.MagicBurst = {ring1="Mujin Band"}
sets.Phalanx_Received = {} -- Taeon set


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.AccMaxTP = {ear1="Regal Earring",ear2="Telos Earring"}
sets.HPCure = set_combine(sets.midcast.Cure, {main="Bunzi's Rod",ammo="Pemphredo Tathlum",head="Carmine Mask +1",neck="Incanter's Torque",ear1="Etiolation Earring",ear2="Mendi. Earring",ring1="Janniston Ring",ring2="Menelaus's Ring",back="Moonlight Cape",waist="Carrier's Sash",legs="Carmine Cuisses +1"})  -- Sel uses: sub="Nibiru Cudgel", body="Vrikodara Jupon", hands="Telchine Gloves", feet="Medium's Sabots"
sets.midcast['Blue Magic'].AoEHealing = set_combine(sets.midcast['Blue Magic'].Healing, {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Staunch Tathlum +1",head="Nyame Helm",neck="Unmoving Collar +1",ear1="Tuisto Earring",ear2="Odnowa Earring +1",ring1="Janniston Ring",ring2="Gelatinous Ring +1",back="Moonlight Cape",waist="Eschan Stone",legs="Nyame Flanchard",feet="Nyame Sollerets"})  -- Sel uses: body="Vrikodara Jupon", hands="Telchine Gloves"
sets.midcast['Blue Magic'].UnlockedAoEHealing = set_combine(sets.midcast['Blue Magic'].Healing, {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Staunch Tathlum +1",head="Nyame Helm",neck="Unmoving Collar +1",ear1="Tuisto Earring",ear2="Odnowa Earring +1",body="Nyame Mail",ring1="Janniston Ring",ring2="Gelatinous Ring +1",back="Moonlight Cape",waist="Eschan Stone",legs="Nyame Flanchard",feet="Nyame Sollerets"})  -- Sel uses: hands="Telchine Gloves"
sets.midcast['Blue Magic'].UnlockedHealing = set_combine(sets.midcast['Blue Magic'].Healing, {main="Bunzi's Rod",sub="Sakpata's Sword",ammo="Staunch Tathlum +1",head="Nyame Helm",neck="Loricate Torque +1",ear1="Regal Earring",ear2="Mendi. Earring",body="Nyame Mail",ring1="Metamor. Ring +1",ring2="Janniston Ring",back="Moonlight Cape",waist="Luminary Sash",legs="Nyame Flanchard",feet="Nyame Sollerets"})  -- Sel uses: hands="Telchine Gloves"
sets.precast.WS.DT = set_combine(sets.precast.WS, {ammo="Aurgelmir Orb +1",head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Cessance Earring",body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Ilabrat Ring",waist="Fotia Belt",legs="Malignance Tights",feet="Malignance Boots"})  -- Sel uses: ear2="Brutal Earring", back=gear.da_jse_back

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.Hoxne.AM = set_combine(sets.engaged.AM, {})
sets.engaged.DT.Hoxne.AM = set_combine(sets.engaged.DT.AM, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS["Chant du Cygne"].Hoxne = set_combine(sets.precast.WS["Chant du Cygne"], {})
sets.precast.WS["Black Halo"].Hoxne = set_combine(sets.precast.WS["Black Halo"], {})
sets.precast.WS["Seraph Blade"].Hoxne = set_combine(sets.precast.WS["Seraph Blade"], {})
sets.precast.WS["Sanguine Blade"].Hoxne = set_combine(sets.precast.WS["Sanguine Blade"], {})
sets.precast.WS.Requiescat.Hoxne = set_combine(sets.precast.WS.Requiescat, {})
sets.precast.WS.Realmrazer.Hoxne = set_combine(sets.precast.WS.Realmrazer, {})
sets.precast.WS["Savage Blade"].Hoxne = set_combine(sets.precast.WS["Savage Blade"], {})
sets.precast.WS["Vorpal Blade"].Hoxne = set_combine(sets.precast.WS["Vorpal Blade"], {})
sets.precast.WS.Expiacion.Hoxne = set_combine(sets.precast.WS.Expiacion, {})
sets.precast.WS["Flash Nova"].Hoxne = set_combine(sets.precast.WS["Flash Nova"], {})
sets.precast.WS.DT.Hoxne = set_combine(sets.precast.WS.DT, {})
