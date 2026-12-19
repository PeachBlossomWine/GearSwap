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

autows_list = {['Aeneas']='Rudra\'s Storm',['Terpsichore']='Pyrrhic Kleos',['Mpu']='Ruthless Stroke',['MpuCento']='Ruthless Stroke',['Twash']='Rudra\'s Storm',['TwashCento']='Rudra\'s Storm'} --['Karambit']='Asuran Fists'

sets.TreasureHunter = set_combine(sets.TreasureHunter, {})

if item_available("Maculele Earring +2") then
	gear.empy_earring = "Maculele Earring +2"
elseif item_available("Maculele Earring +1") then
	gear.empy_earring = "Maculele Earring +1"
else
	gear.empy_earring = "Telos Earring"
end

if item_available("Skd. Jambeaux +1") then
    gear.movement_feet = "Skd. Jambeaux +1"
else
    gear.movement_feet = "Tandava Crackows"
end

-- Weapons sets
sets.weapons.Aeneas = {main="Aeneas",sub="Crepuscular Knife"}
sets.weapons.Terpsichore = {main="Terpsichore",sub="Crepuscular Knife"}
sets.weapons.Mpu = {main="Mpu Gandring",sub="Crepuscular Knife"}
sets.weapons.MpuCento = {main="Mpu Gandring",sub="Centovente"}
sets.weapons.Karambit = {main="Karambit",sub=empty}
sets.weapons.Twash = {main="Twashtar",sub="Crepuscular Knife"}
sets.weapons.TwashCento = {main="Twashtar",sub="Centovente"}

-- Precast Sets

-- Precast sets to enhance JAs
sets.precast.JA['No Foot Rise'] = {body="Horos Casaque +4"}
sets.precast.JA['Trance'] = {head="Horos Tiara +4"}


-- Waltz set (chr and vit)
sets.precast.Waltz = {
	ammo="Yamarang",
	head={ name="Horos Tiara +4", augments={'Enhances "Trance" effect',}},		-- 15
	body="Gleti's Cuirass",														-- 10
	hands="Maxixi Bangles +4",
	legs="Dashing Subligar",													-- 10
	feet="Maxixi Toe Sh. +4",													-- 15
	neck="Etoile Gorget +2",
	waist="Flume Belt +1",
	left_ear="Odnowa Earring +1",
	right_ear="Handler's Earring +1",
	left_ring="Murky Ring",
	right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
	back=gear.waltz_back,
}
	
sets.Self_Waltz = {} --body="Passion Jacket"
	
-- Don't need any special gear for Healing Waltz.
sets.precast.Waltz['Healing Waltz'] = {}
sets.precast.Samba = {head="Maxixi Tiara +4", back=gear.jse_stp_back}
sets.precast.Jig = {legs="Horos Tights +4", feet="Maxixi Toe Sh. +4"}

sets.precast.Step = {
	ammo="Yamarang",
	head="Maxixi Tiara +4",
	body="Malignance Tabard",
	hands="Maxixi Bangles +4",
	legs="Malignance Tights",
	feet={ name="Horos Toe Shoes +4", augments={'Enhances "Closed Position" effect',}},
	neck="Etoile Gorget +2",
	waist="Null Belt",
	left_ear="Alabaster Earring",
	right_ear="Telos Earring",
	left_ring="Regal Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_stp_back,
}
	
	sets.Enmity = {}
	
sets.precast.JA.Provoke = sets.Enmity

sets.precast.Flourish1 = {}
sets.precast.Flourish1['Violent Flourish'] = {
	ammo="Yamarang",
	head="Malignance Chapeau",
	body="Horos Casaque +4",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Etoile Gorget +2",
	waist="Eschan Stone",
	left_ear="Alabaster Earring",
	right_ear="Telos Earring",
	left_ring="Regal Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_stp_back,
}
	
sets.precast.Flourish1['Animated Flourish'] = sets.Enmity
	
sets.precast.Flourish1['Desperate Flourish'] = {
	ammo="Yamarang",
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Etoile Gorget +2",
	waist="Reiki Yotai",
	left_ear="Alabaster Earring",
	right_ear="Telos Earring",
	left_ring="Regal Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_stp_back,
}

sets.precast.Flourish2 = {}
sets.precast.Flourish2['Reverse Flourish'] = {back=gear.waltz_back}

sets.precast.Flourish3 = {}
sets.precast.Flourish3['Striking Flourish'] = {}
sets.precast.Flourish3['Climactic Flourish'] = {
	ammo="Yamarang",
	head="Maculele Tiara +3",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Etoile Gorget +2",
	waist="Fotia Belt",
	left_ear="Moonshade Earring",
	right_ear="Odr Earring",
	left_ring="Regal Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_wsd_back,
}

-- Fast cast sets for spells

sets.precast.FC = {
	ammo="Sapience Orb",
	head="Nyame Helm",
	body="Adhemar Jacket +1",
	hands="Leyline Gloves",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck=gear.fc_neck,
	waist="Flume Belt +1",
	left_ear="Loquac. Earring",
	right_ear="Etiolation Earring",
	left_ring=gear.weather_ring,
	right_ring="Medada's Ring",
	back=gear.jse_stp_back,
}

sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {})

   
-- Weaponskill sets
-- Default set for any weaponskill that isn't any more specifically defined
sets.precast.WS = {
	ammo="Oshasha's Treatise",
	head="Maculele Tiara +3",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Etoile Gorget +2",
	waist="Fotia Belt",
	left_ear="Moonshade Earring",
	right_ear="Ishvara Earring",
	left_ring="Regal Ring",
	right_ring="Beithir Ring",
	back=gear.jse_wsd_back,
}

-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
sets.precast.WS["Rudra's Storm"] = {
	ammo="Oshasha's Treatise",
	head="Maculele Tiara +3",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Etoile Gorget +2",
	waist="Fotia Belt",
	left_ear="Moonshade Earring",
	right_ear="Odr Earring",
	left_ring="Regal Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_wsd_back,
}

sets.precast.WS['Evisceration'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Pyrrhic Kleos'] = {
	ammo="Oshasha's Treatise",
	head="Maculele Tiara +3",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Etoile Gorget +2",
	waist="Fotia Belt",
	left_ear="Sherida Earring",
	right_ear="Cessance Earring",
	left_ring="Regal Ring",
	right_ring="Gere Ring",
	back=gear.jse_str_back,	
}

sets.precast.WS['Ruthless Stroke'] = {
	ammo="Oshasha's Treatise",
	head="Maculele Tiara +3",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Etoile Gorget +2",
	waist="Fotia Belt",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Regal Ring",
	right_ring="Gere Ring",
	back=gear.jse_str_back,	
}

-- 20 SB
sets.precast.WS.SubtleBlow = set_combine(sets.precast.WS, {
	waist="Sarissapho. Belt",
    left_ear="Sherida Earring",
	right_ring="Chirich Ring +1",
})

sets.precast.WS['Ruthless Stroke'].SubtleBlow = set_combine(sets.precast.WS['Ruthless Stroke'] , {
	waist="Sarissapho. Belt",
    left_ear="Sherida Earring",
	right_ring="Chirich Ring +1",
})

sets.precast.WS['Rudra\'s Storm'].SubtleBlow = set_combine(sets.precast.WS['Rudra\'s Storm'] , {
	waist="Sarissapho. Belt",
    left_ear="Sherida Earring",
	right_ring="Chirich Ring +1",
})
-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {ear1="Sherida Earring",ear2="Ishvara Earring"}
sets.AccMaxTP = {ear1="Sherida Earring",ear2="Telos Earring"}
sets.Skillchain = {}

-- Midcast Sets
sets.midcast.FastRecast = sets.precast.FC
sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {})

-- Sets to return to when not performing an action.

-- Resting sets
sets.resting = {}
sets.ExtraRegen = {}

-- Idle sets
sets.idle = {
	ammo="Staunch Tathlum +1",			-- 3%
	head="Null Masque",
	body="Gleti's Cuirass",
	hands="Gleti's Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Sanctity Necklace",
	waist="Null Belt",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",			-- 10%
	right_ring="Gelatinous Ring +1",
	back=gear.jse_stp_back,				-- 10%
}
	
sets.idle.DT = set_combine(sets.idle, {})

sets.idle.Regain = set_combine(sets.idle, {
	head="Null Masque",
	legs="Gleti's Breeches",
	feet="Gleti's Boots",
	neck="Loricate Torque +1",
})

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
sets.Kiting = {feet=gear.movement_feet}
sets.rollerRing = {left_ring="Roller's Ring"}

-- Engaged sets

sets.engaged = {
	ammo="Coiste Bodhar",
	head="Malignance Chapeau",
	body="Horos Casaque +4",
	hands="Gleti's Gauntlets",
	legs="Malignance Tights",
	feet="Horos Toe Shoes +4",
	neck="Etoile Gorget +2",
	waist="Windbuffet Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Gere Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_stp_back,
}

sets.engaged.DT = {
	ammo="Coiste Bodhar",
	head="Nyame Helm",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Nyame Sollerets",
	neck="Etoile Gorget +2",
	waist="Windbuffet Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Murky Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_stp_back,
}

sets.engaged.Regain = {
	ammo="Coiste Bodhar",
	head="Null Masque",
	body="Gleti's Cuirass",
	hands="Gleti's Gauntlets",
	legs="Gleti's Breeches",
	feet="Gleti's Boots",
	neck="Etoile Gorget +2",
	waist="Windbuffet Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Roller's Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_stp_back,
}

-- Buff sets: Gear that needs to be worn to actively enhance a current player buff.
sets.buff['Saber Dance'] = {legs="Horos Tights +4"}
sets.buff['Climactic Flourish'] = {head="Maculele Tiara +3"} --ammo="Charis Feather", 
sets.buff.Doom = set_combine(sets.buff.Doom, {})


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.precast.WS.Proc = set_combine(sets.engaged, {ammo="Yamarang",neck="Loricate Torque +1",hands="Nyame Gauntlets",ring1="Murky Ring",back="Moonlight Cape",waist="Flume Belt +1",legs="Nyame Flanchard"})  -- Sel uses: head="Wh. Rarab Cap +1", ear1="Brutal Earring", ear2="Sanare Earring", body="Dread Jupon", ring2="Dark Ring", feet="Ahosi Leggings"

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.Regain.Hoxne = set_combine(sets.engaged.Regain, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS["Rudra's Storm"].Hoxne = set_combine(sets.precast.WS["Rudra's Storm"], {})
sets.precast.WS.Evisceration.Hoxne = set_combine(sets.precast.WS.Evisceration, {})
sets.precast.WS["Pyrrhic Kleos"].Hoxne = set_combine(sets.precast.WS["Pyrrhic Kleos"], {})
sets.precast.WS["Ruthless Stroke"].Hoxne = set_combine(sets.precast.WS["Ruthless Stroke"], {})
sets.precast.WS.SubtleBlow.Hoxne = set_combine(sets.precast.WS.SubtleBlow, {})
sets.precast.WS.Proc.Hoxne = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS["Ruthless Stroke"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Ruthless Stroke"].SubtleBlow, {})
sets.precast.WS["Rudra's Storm"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Rudra's Storm"].SubtleBlow, {})
