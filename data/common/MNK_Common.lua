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

if item_available("Bhikku Earring +2") then
	gear.empy_earring = "Bhikku Earring +2"
elseif item_available("Bhikku Earring +1") then
	gear.empy_earring = "Bhikku Earring +1"
else
	gear.empy_earring = "Bhikku Earring"
end

-- Weapons sets
sets.weapons.Verethragna = {main="Verethragna"}
sets.weapons.Godhands = {main="Godhands"}
sets.weapons.Malignance = {main="Malignance Pole"}

-- Precast Sets
sets.precast.JA['Hundred Fists'] = {legs="Hesy. Hose +4"}
sets.precast.JA['Boost'] = {}
sets.precast.JA['Dodge'] = {feet="Anch. Gaiters +4"}
sets.precast.JA['Focus'] = {head="Anchor. Crown +4"}
sets.precast.JA['Counterstance'] = {feet="Hesy. Gaiters +4"}
sets.precast.JA['Footwork'] = {feet="Shukuyu Sune-Ate"}
sets.precast.JA['Formless Strikes'] = {}
sets.precast.JA['Mantra'] = {feet="Hesy. Gaiters +4"}

sets.precast.JA['Chi Blast'] = {head="Hes. Crown +4"}

sets.precast.JA['Chakra'] = {
	body="Anch. Cyclas +4",
	hands="Hesy. Gloves +4",
}

-- Waltz set (chr and vit)
sets.precast.Waltz = {}
sets.precast.Waltz['Healing Waltz'] = {}
sets.precast.Step = {}
sets.precast.Flourish1 = {}

-- Fast cast sets for spells

sets.precast.FC = {
	ammo="Impatiens",
	neck=gear.fc_neck,
	body="Adhemar Jacket +1",
	hands="Leyline Gloves",
	legs="Rawhide Trousers",
	left_ear="Loquacious Earring",
	left_ring=gear.weather_ring,
	right_ring="Lebeche Ring",
}

sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {neck="Magoraga Beads",body="Passion Jacket"})

 
-- Weaponskill sets
sets.precast.WS = {
	ammo="Knobkierrie",
	head="Mpaca's Cap",
	body="Nyame Mail",
	hands="Nyame Gauntlets",		
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Mnk. Nodowa +2",
	waist="Moonbow Belt +1",
	left_ear="Schere Earring",
	right_ear="Moonshade Earring",
	left_ring="Gere Ring",
	right_ring="Niqmaddu Ring",
	back=gear.jse_wsd_back,
}

sets.precast.WS.Multi = {
	ammo="Coiste Bodhar",
	head="Mpaca's Cap",
	body="Mpaca's Doublet",
	hands="Mpaca's Gloves",		
	legs="Mpaca's Hose",
	feet="Mpaca's Boots",
	neck="Mnk. Nodowa +2",
	waist="Moonbow Belt +1",
	left_ear="Schere Earring",
	right_ear="Moonshade Earring",
	left_ring="Gere Ring",
	right_ring="Niqmaddu Ring",
	back=gear.jse_wsd_back,
}
	
sets.precast.WS.Enmity = set_combine(sets.precast.WS, {left_ear="Schere Earring"})
sets.precast.WS.Tank = set_combine(sets.precast.WS, {})

-- Specific weaponskill sets.

sets.precast.WS["Victory Smite"]   = set_combine(sets.precast.WS.Multi, {back=gear.jse_crit_back,})

sets.precast.WS['Raging Fists']    = set_combine(sets.precast.WS.Multi, {back=gear.jse_crit_back,})
sets.precast.WS['Howling Fist']    = set_combine(sets.precast.WS.Multi, {})
sets.precast.WS['Shijin Spiral']   = set_combine(sets.precast.WS.Multi,	{back=gear.jse_da_back,})
sets.precast.WS['Asuran Fists']    = set_combine(sets.precast.WS.Multi, {back=gear.jse_da_back,})
sets.precast.WS["Ascetic's Fury"]  = set_combine(sets.precast.WS.Multi, {})

sets.precast.WS['Dragon Kick']     = set_combine(sets.precast.WS, {feet="Anch. Gaiters +4"})
sets.precast.WS['Tornado Kick']    = set_combine(sets.precast.WS, {feet="Anch. Gaiters +4"})
sets.precast.WS['Spinning Attack'] = set_combine(sets.precast.WS.Multi, {back=gear.jse_da_back,})
sets.precast.WS['Shell Crusher']   = set_combine(sets.precast.WS.Multi, {
	ammo="Pemphredo Tathlum",
	neck="Sanctity Necklace",
	waist="Luminary Sash",
	left_ear="Digni. Earring",
	right_ear="Alabaster Earring",
	left_ring=gear.weather_ring,
	right_ring="Metamor. Ring +1",
	back=gear.jse_da_back,
})


-- Enmity
sets.precast.WS["Raging Fists"].Enmity = set_combine(sets.precast.WS["Raging Fists"], {left_ear="Schere Earring"})
sets.precast.WS["Howling Fist"].Enmity = set_combine(sets.precast.WS["Howling Fist"], {left_ear="Schere Earring"})
sets.precast.WS["Asuran Fists"].Enmity = set_combine(sets.precast.WS["Asuran Fists"], {left_ear="Schere Earring"})
sets.precast.WS["Ascetic's Fury"].Enmity = set_combine(sets.precast.WS["Ascetic's Fury"], {left_ear="Schere Earring"})
sets.precast.WS["Victory Smite"].Enmity = set_combine(sets.precast.WS["Victory Smite"], {left_ear="Schere Earring"})
sets.precast.WS["Shijin Spiral"].Enmity = set_combine(sets.precast.WS["Shijin Spiral"], {left_ear="Schere Earring"})
sets.precast.WS["Dragon Kick"].Enmity = set_combine(sets.precast.WS["Dragon Kick"], {left_ear="Schere Earring"})
sets.precast.WS["Tornado Kick"].Enmity = set_combine(sets.precast.WS["Tornado Kick"], {left_ear="Schere Earring"})
sets.precast.WS["Shell Crusher"].Enmity = set_combine(sets.precast.WS["Shell Crusher"], {})

-- Tank
sets.precast.WS["Raging Fists"].Tank = set_combine(sets.precast.WS["Raging Fists"], sets.precast.WS.Tank)
sets.precast.WS["Howling Fist"].Tank = set_combine(sets.precast.WS["Howling Fist"], sets.precast.WS.Tank)
sets.precast.WS["Asuran Fists"].Tank = set_combine(sets.precast.WS["Asuran Fists"], sets.precast.WS.Tank)
sets.precast.WS["Ascetic's Fury"].Tank = set_combine(sets.precast.WS["Ascetic's Fury"], sets.precast.WS.Tank)
sets.precast.WS["Victory Smite"].Tank = set_combine(sets.precast.WS["Victory Smite"], sets.precast.WS.Tank)
sets.precast.WS["Shijin Spiral"].Tank = set_combine(sets.precast.WS["Shijin Spiral"], sets.precast.WS.Tank)
sets.precast.WS["Dragon Kick"].Tank = set_combine(sets.precast.WS["Dragon Kick"], sets.precast.WS.Tank)
sets.precast.WS["Tornado Kick"].Tank = set_combine(sets.precast.WS["Tornado Kick"], sets.precast.WS.Tank)
sets.precast.WS["Shell Crusher"].Tank = set_combine(sets.precast.WS["Shell Crusher"], {})

-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {ear1="Sherida Earring",ear2="Telos Earring",}
sets.AccMaxTP = {ear1="Sherida Earring",ear2="Telos Earring"}

-- Midcast Sets
sets.midcast.FastRecast = sets.precast.FC
sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {})

-- Idle sets
sets.idle = {
	ammo="Staunch Tathlum +1",
	head="Null Masque",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Sanctity Necklace",
	waist="Moonbow Belt +1",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back=gear.jse_da_back,
}

sets.resting = sets.idle
sets.idle.Weak = sets.idle
	
sets.idle.Town = {
	ammo="Coiste Bodhar",
	head="Null Masque",
	body="Mpaca's Doublet",
	hands="Mpaca's Gloves",		
	legs="Mpaca's Hose",
	feet="Mpaca's Boots",
	neck="Mnk. Nodowa +2",
	waist="Moonbow Belt +1",
	left_ear="Sherida Earring",
	right_ear="Telos Earring",
	left_ring="Gere Ring",
	right_ring="Niqmaddu Ring",
	back=gear.jse_da_back,
}

-- Defense sets
sets.defense.PDT = {
	ammo="Staunch Tathlum +1",															-- 3
	head="Nyame Helm",																	-- 7
	body="Adamantite Armor",																-- 10
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",																
	feet="Nyame Sollerets",
	neck="Loricate Torque +1",
	waist="Moonbow Belt +1",															-- 6
	left_ear="Etiolation Earring",
	right_ear="Odnowa Earring +1",
	left_ring="Murky Ring",															-- 10
	right_ring="Gelatinous Ring +1",
	back=gear.jse_da_back,																-- 10
}
	
sets.defense.MDT = sets.defense.PDT
sets.defense.MEVA = sets.defense.MDT

sets.Kiting = {feet=gear.movement_gaiters_feet}

-- Engaged sets

-- MNK: 35 (Tier I)
-- Tier I: 45
-- Tier II: 30
-- Total: 75 (75 Cap)
sets.engaged = {
	ammo="Coiste Bodhar",
	head="Malignance Chapeau",
	body="Mpaca's Doublet",
	hands="Malignance Gloves",	
	legs="Bhikku Hose +3",
	feet="Malignance Boots",
	neck="Mnk. Nodowa +2",
	waist="Moonbow Belt +1",					-- 15 II
	left_ear="Sherida Earring",					-- 5 II
	right_ear=gear.empy_earring,
	left_ring="Chirich Ring +1",					-- 10
	right_ring="Niqmaddu Ring",					-- 5 II
	back=gear.jse_da_back,
}

sets.engaged.DT = {
	ammo="Staunch Tathlum +1",																	-- 3
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",															-- 5
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Mnk. Nodowa +2",
	waist="Moonbow Belt +1",															-- 6
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Chirich Ring +1",															-- 10
	right_ring="Niqmaddu Ring",
	back=gear.jse_da_back,																-- 10
}

sets.engaged.SubtleBlow = {
	ammo="Coiste Bodhar",
	head="Malignance Chapeau",
	body="Mpaca's Doublet",
	hands="Malignance Gloves",	
	legs="Mpaca's Hose",						-- 5
	feet="Malignance Boots",
	neck="Mnk. Nodowa +2",
	waist="Moonbow Belt +1",					-- 15 II
	left_ear="Sherida Earring",					-- 5 II
	right_ear=gear.empy_earring,
	left_ring="Chirich Ring +1",					-- 10
	right_ring="Niqmaddu Ring",					-- 5 II
	back=gear.jse_da_back,
}

sets.engaged.Tank = {
	ammo="Staunch Tathlum +1",			
	head="Malignance Chapeau",
	body="Nyame Mail",
	hands="Malignance Gloves",
	legs="Nyame Flanchard",
	feet="Malignance Boots",
	neck="Mnk. Nodowa +2",
	waist="Moonbow Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Chirich Ring +1",
	right_ring="Niqmaddu Ring",
	back=gear.jse_da_back,
}

sets.engaged.HF = set_combine(sets.engaged, {})

sets.buff.Doom = set_combine(sets.buff.Doom, {})
sets.buff.Impetus = {body="Bhikku Cyclas +3", feet="Nyame Sollerets", ammo="Staunch Tathlum +1"}
sets.buff.Footwork = {legs="Bhikku Hose +3", feet="Anch. Gaiters +4"}
sets.buff.Boost = {}

sets.FootworkWS = {legs="Bhikku Hose +3", feet="Anch. Gaiters +4"}
sets.buff.FootworkWS = sets.FootworkWS -- Sel reads sets.buff.FootworkWS
sets.DayIdle = {}
sets.NightIdle = {}
sets.Knockback = {}
sets.TreasureHunter = set_combine(sets.TreasureHunter, {hands=gear.herculean_th_hands})
sets.Skillchain = {}


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.precast.JA.Boost.OutOfCombat = {}

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.SubtleBlow.Hoxne = set_combine(sets.engaged.SubtleBlow, {})
sets.engaged.Tank.Hoxne = set_combine(sets.engaged.Tank, {})
sets.engaged.Hoxne.HF = set_combine(sets.engaged.HF, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS.Multi.Hoxne = set_combine(sets.precast.WS.Multi, {})
sets.precast.WS.Enmity.Hoxne = set_combine(sets.precast.WS.Enmity, {})
sets.precast.WS.Tank.Hoxne = set_combine(sets.precast.WS.Tank, {})
sets.precast.WS["Victory Smite"].Hoxne = set_combine(sets.precast.WS["Victory Smite"], {})
sets.precast.WS["Raging Fists"].Hoxne = set_combine(sets.precast.WS["Raging Fists"], {})
sets.precast.WS["Howling Fist"].Hoxne = set_combine(sets.precast.WS["Howling Fist"], {})
sets.precast.WS["Shijin Spiral"].Hoxne = set_combine(sets.precast.WS["Shijin Spiral"], {})
sets.precast.WS["Asuran Fists"].Hoxne = set_combine(sets.precast.WS["Asuran Fists"], {})
sets.precast.WS["Ascetic's Fury"].Hoxne = set_combine(sets.precast.WS["Ascetic's Fury"], {})
sets.precast.WS["Dragon Kick"].Hoxne = set_combine(sets.precast.WS["Dragon Kick"], {})
sets.precast.WS["Tornado Kick"].Hoxne = set_combine(sets.precast.WS["Tornado Kick"], {})
sets.precast.WS["Spinning Attack"].Hoxne = set_combine(sets.precast.WS["Spinning Attack"], {})
sets.precast.WS["Shell Crusher"].Hoxne = set_combine(sets.precast.WS["Shell Crusher"], {})
sets.precast.WS["Raging Fists"].Enmity.Hoxne = set_combine(sets.precast.WS["Raging Fists"].Enmity, {})
sets.precast.WS["Howling Fist"].Enmity.Hoxne = set_combine(sets.precast.WS["Howling Fist"].Enmity, {})
sets.precast.WS["Asuran Fists"].Enmity.Hoxne = set_combine(sets.precast.WS["Asuran Fists"].Enmity, {})
sets.precast.WS["Ascetic's Fury"].Enmity.Hoxne = set_combine(sets.precast.WS["Ascetic's Fury"].Enmity, {})
sets.precast.WS["Victory Smite"].Enmity.Hoxne = set_combine(sets.precast.WS["Victory Smite"].Enmity, {})
sets.precast.WS["Shijin Spiral"].Enmity.Hoxne = set_combine(sets.precast.WS["Shijin Spiral"].Enmity, {})
sets.precast.WS["Dragon Kick"].Enmity.Hoxne = set_combine(sets.precast.WS["Dragon Kick"].Enmity, {})
sets.precast.WS["Tornado Kick"].Enmity.Hoxne = set_combine(sets.precast.WS["Tornado Kick"].Enmity, {})
sets.precast.WS["Shell Crusher"].Enmity.Hoxne = set_combine(sets.precast.WS["Shell Crusher"].Enmity, {})
sets.precast.WS["Raging Fists"].Tank.Hoxne = set_combine(sets.precast.WS["Raging Fists"].Tank, {})
sets.precast.WS["Howling Fist"].Tank.Hoxne = set_combine(sets.precast.WS["Howling Fist"].Tank, {})
sets.precast.WS["Asuran Fists"].Tank.Hoxne = set_combine(sets.precast.WS["Asuran Fists"].Tank, {})
sets.precast.WS["Ascetic's Fury"].Tank.Hoxne = set_combine(sets.precast.WS["Ascetic's Fury"].Tank, {})
sets.precast.WS["Victory Smite"].Tank.Hoxne = set_combine(sets.precast.WS["Victory Smite"].Tank, {})
sets.precast.WS["Shijin Spiral"].Tank.Hoxne = set_combine(sets.precast.WS["Shijin Spiral"].Tank, {})
sets.precast.WS["Dragon Kick"].Tank.Hoxne = set_combine(sets.precast.WS["Dragon Kick"].Tank, {})
sets.precast.WS["Tornado Kick"].Tank.Hoxne = set_combine(sets.precast.WS["Tornado Kick"].Tank, {})
sets.precast.WS["Shell Crusher"].Tank.Hoxne = set_combine(sets.precast.WS["Shell Crusher"].Tank, {})
