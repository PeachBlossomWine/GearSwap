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

if item_available("Pel. Earring +2") then
	gear.empy_earring = "Pel. Earring +2"
elseif item_available("Pel. Earring +1") then
	gear.empy_earring = "Pel. Earring +1"
else
	gear.empy_earring = "Pel. Earring"
end



-- Weapons sets
sets.weapons.Trishula = {main="Trishula",sub="Utu Grip"}
sets.weapons.GaeBuide = {main="Gae Buide",sub="Utu Grip"}
sets.weapons.ShiningOne = {main="Shining One",sub="Utu Grip"}
sets.weapons.Malignance = {main="Malignance Pole",sub="Utu Grip"}
sets.weapons.Diarmuid = {main="Diarmuid",sub="Utu Grip"}
sets.weapons.Naegling = {main="Naegling",sub="Legion Scutum"}
sets.weapons.DualSavage = {main="Naegling",sub="Kraken Club"}


-- Precast Sets
sets.precast.JA.Angon = {ammo="Angon", hands="Ptero. Fin. G. +4"}
sets.precast.JA['Ancient Circle'] = {legs="Vishap Brais +4"}

sets.precast.Jump = {
	ammo="Coiste Bodhar",
	head="Hjarrandi Helm",
	body="Ptero. Mail +4",
	hands="Vish. Fin. +4",
	legs="Ptero. Brais +4",
	feet="Pelt. Schyn. +3",
	neck="Dgn. Collar +2",
	waist="Ioskeha Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Petrov Ring",
	right_ring="Niqmaddu Ring",
	back=gear.TPBack,
}
sets.precast.JA['High Jump'] = set_combine(sets.precast.Jump, {})
sets.precast.JA['Spirit Jump'] = set_combine(sets.precast.Jump, {legs="Pelt. Cuissots +3", feet="Pelt. Schyn. +3"})
sets.precast.JA['Soul Jump'] = set_combine(sets.precast.Jump, {legs="Pelt. Cuissots +3", body="Vishap Mail +4"})

sets.precast.JA['Super Jump'] = {}
sets.precast.JA['Spirit Link'] = {head="Vishap Armet +4", hands="Pel. Vambraces +3", feet="Ptero. Greaves +4"}
sets.precast.JA['Call Wyvern'] = {body="Ptero. Mail +4", neck="Dgn. Collar +2", right_ear=gear.empy_earring}
sets.precast.JA['Deep Breathing'] = {} 
sets.precast.JA['Spirit Surge'] = {body="Ptero. Mail +4"}
sets.precast.JA['Steady Wing'] = {legs="Vishap Brais +4", feet="Ptero. Greaves +4"}

-- Breath sets
sets.precast.JA['Restoring Breath'] = {head="Ptero. Armet +4", legs="Vishap Brais +4", feet="Ptero. Greaves +4", neck="Dgn. Collar +2", back="Brigantia's Mantle"}
sets.precast.JA['Smiting Breath'] = {back="Brigantia's Mantle"}
sets.HealingBreath = {back="Brigantia's Mantle"}
sets.SmitingBreath = {back="Brigantia's Mantle"}

-- Fast cast sets for spells

sets.precast.FC = {
	ammo="Impatiens",
	head="Carmine Mask +1",
	neck=gear.fc_neck,
	ear2="Loquacious Earring",
	hands="Leyline Gloves",
	ring1="Medada's Ring",
	feet="Carmine Greaves +1"
}

-- Waltz set (chr and vit)
sets.precast.Waltz = {}
	
-- Don't need any special gear for Healing Waltz.
sets.precast.Waltz['Healing Waltz'] = {}

sets.midcast.Cure = {}

sets.Self_Healing = {waist="Gishdubar Sash"}
sets.Cure_Received = {waist="Gishdubar Sash"}
sets.Self_Refresh = {waist="Gishdubar Sash"}

-- Midcast Sets
sets.midcast.FastRecast = sets.precast.FC
	
-- Put HP+ gear and the AF head to make healing breath trigger more easily with this set.
sets.midcast.HB_Trigger = set_combine(sets.midcast.FastRecast, {head="Vishap Armet +4"})

-- Weaponskill sets

-- WS with WSD
-- 52% WSD
sets.precast.WS = {
	ammo="Knobkierrie",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Dgn. Collar +2",
	waist={ name="Sailfi Belt +1", augments={'Path: A',}},
	left_ear="Thrud Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Beithir Ring",
	back=gear.jse_wsd_back,
}
	
sets.precast.WS.SubtleBlow = set_combine(sets.precast.WS, {
    left_ear="Sherida Earring",
	right_ring="Niqmaddu Ring",
})
sets.precast.WS.KI = set_combine(sets.precast.WS, {body="Found. Breastplate"})
sets.precast.WS.KI.SubtleBlow = set_combine(sets.precast.WS.SubtleBlow, {body="Found. Breastplate"})

sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Savage Blade'].SubtleBlow = set_combine(sets.precast.WS.SubtleBlow, {})
sets.precast.WS['Savage Blade'].KI = set_combine(sets.precast.WS.KI, {})
sets.precast.WS['Savage Blade'].KI.SubtleBlow = set_combine(sets.precast.WS.KI.SubtleBlow, {})

-- Stardiver - DA%
sets.precast.WS['Stardiver'] = {
	ammo="Coiste Bodhar",
	head="Ptero. Armet +4",
	body="Gleti's Cuirass",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Dgn. Collar +2",
	waist="Fotia Belt",
	left_ear="Sherida Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",
	back=gear.jse_str_back,	
}

sets.precast.WS['Impulse Drive'] = {
	ammo="Knobkierrie",
	head="Ptero. Armet +4",
	body="Gleti's Cuirass",
	hands="Nyame Gauntlets",
	legs="Pelt. Cuissots +3",
	feet="Nyame Sollerets",
	neck="Dgn. Collar +2",
	waist={ name="Sailfi Belt +1", augments={'Path: A',}},
	left_ear="Sherida Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",
	back=gear.jse_str_back,	
}

sets.precast.WS['Drakesbane'] = {
	ammo="Coiste Bodhar",
	head="Ptero. Armet +4",
	body="Gleti's Cuirass",
	hands="Gleti's Gauntlets",
	legs="Pelt. Cuissots +3",
	feet="Nyame Sollerets",
	neck="Dgn. Collar +2",
	waist={ name="Sailfi Belt +1", augments={'Path: A',}},
	left_ear="Sherida Earring",
	right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",
	back=gear.jse_str_back,	
}

sets.precast.WS['Sonic Thrust'] = set_combine(sets.precast.WS, {
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",
})


-- Idle sets
-- 40% DT/PDT
sets.idle = {
	ammo="Staunch Tathlum +1",																		-- 3%
    head="Null Masque",
    body="Crepuscular Mail",
    hands="Gleti's Gauntlets",
    legs="Nyame Flanchard",
    feet="Nyame Sollerets",
	neck="Dgn. Collar +2",
	waist="Flume Belt +1",																			-- 4%
	left_ear="Infused Earring",
	right_ear=gear.empy_earring,
	left_ring="Murky Ring",																		-- 10%
	right_ring="Gelatinous Ring +1",
	back=gear.jse_da_back,																			-- 10%
}

sets.idle.DT = set_combine(sets.idle, {
	hands="Nyame Gauntlets",
})

sets.idle.Town = sets.idle
	
sets.idle.Refresh = set_combine(sets.idle, {
	head="Nyame Helm",
	body="Crepuscular Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	right_ring="Stikini Ring +1",
})

-- Defense sets
sets.defense.PDT = {
	ammo="Staunch Tathlum +1",
	head="Nyame Helm",
	body="Adamantite Armor",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Dgn. Collar +2",
	waist="Flume Belt +1",
	left_ear="Etiolation Earring",
	right_ear="Odnowa Earring +1",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back="Moonlight Cape",
}
	
sets.defense.MDT = sets.defense.PDT 
sets.defense.MEVA = sets.defense.PDT 

sets.resting = sets.defense.PDT
sets.idle.Weak = sets.defense.PDT

sets.Kiting = {legs="Carmine Cuisses +1"}
sets.Reraise = {}
sets.buff.Doom = set_combine(sets.buff.Doom, {})

-- Extra defense sets.  Apply these on top of melee or defense sets.
sets.TreasureHunter = set_combine(sets.TreasureHunter, {})

-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {}
sets.AccMaxTP = {}
sets.AccDayMaxTPWSEars = {}
sets.DayMaxTPWSEars = {}
sets.AccDayWSEars = {}
sets.DayWSEars = {}

-- Engaged sets

--1282 ACC
--40% DA
--46% PDT/DT
--379 MEVA
sets.engaged = {
	ammo="Hesperiidae",
	head="Hjarrandi Helm",
	body="Gleti's Cuirass",
	hands="Pel. Vambraces +3",
	legs="Pelt. Cuissots +3",
	feet="Pelt. Schyn. +3",
	neck="Dgn. Collar +2",
	waist="Ioskeha Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Chirich Ring +1",
	right_ring="Niqmaddu Ring",
	back=gear.jse_da_back,
}

sets.engaged.DW = {
	ammo="Aurgelmir Orb +1",
    head="Flam. Zucchetto +2",
    neck="Vim Torque +1",
    ear1="Alabaster Earring",
    ear2="Telos Earring",
    body="Pelt. Plackart +3",
    hands="Gleti's Gauntlets",
    ring1="Moonlight Ring",
    ring2="Chirich Ring +1",
    back=gear.jse_stp_back,
    waist="Kentarch Belt +1",
    legs="Pelt. Cuissots +3",
    feet="Pelt. Schyn. +3"	
}

-- Pet LV 1+ / -33 DT
-- 49 DT/PDT
-- 1264 ACC
-- 599 MEVA
sets.engaged.DT = {
	ammo="Hesperiidae",
	head="Nyame Helm",
	body="Gleti's Cuirass",
	hands="Gleti's Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Dgn. Collar +2",
	waist="Ioskeha Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Moonlight Ring",
	right_ring="Niqmaddu Ring",
	back=gear.jse_da_back,		
}

sets.engaged.DW.DT = {
	ammo="Aurgelmir Orb +1",
    head="Flam. Zucchetto +2",
    neck="Vim Torque +1",
    ear1="Alabaster Earring",
    ear2="Telos Earring",
    body="Pelt. Plackart +3",
    hands="Gleti's Gauntlets",
    ring1="Moonlight Ring",
    ring2="Chirich Ring +1",
    back=gear.jse_stp_back,
    waist="Kentarch Belt +1",
    legs="Pelt. Cuissots +3",
    feet="Pelt. Schyn. +3"	
}

sets.engaged.AM = sets.engaged
sets.engaged.AM.DT = sets.engaged.DT

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DW.Hoxne = set_combine(sets.engaged.DW, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.Hoxne.AM = set_combine(sets.engaged.AM, {})
sets.engaged.DW.DT.Hoxne = set_combine(sets.engaged.DW.DT, {})
sets.engaged.Hoxne.AM.DT = set_combine(sets.engaged.AM.DT, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS.SubtleBlow.Hoxne = set_combine(sets.precast.WS.SubtleBlow, {})
sets.precast.WS.KI.Hoxne = set_combine(sets.precast.WS.KI, {})
sets.precast.WS["Savage Blade"].Hoxne = set_combine(sets.precast.WS["Savage Blade"], {})
sets.precast.WS.Stardiver.Hoxne = set_combine(sets.precast.WS.Stardiver, {})
sets.precast.WS["Impulse Drive"].Hoxne = set_combine(sets.precast.WS["Impulse Drive"], {})
sets.precast.WS.Drakesbane.Hoxne = set_combine(sets.precast.WS.Drakesbane, {})
sets.precast.WS["Sonic Thrust"].Hoxne = set_combine(sets.precast.WS["Sonic Thrust"], {})
sets.precast.WS.KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS.KI.SubtleBlow, {})
sets.precast.WS["Savage Blade"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Savage Blade"].SubtleBlow, {})
sets.precast.WS["Savage Blade"].KI.Hoxne = set_combine(sets.precast.WS["Savage Blade"].KI, {})
sets.precast.WS["Savage Blade"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Savage Blade"].KI.SubtleBlow, {})
