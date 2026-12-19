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

autows_list = {['Masamune']='Tachi: Fudo',['Dojikiri']='Tachi: Jinpu',['Kusanagi']='Tachi: Mumei'}

if item_available("Kasuga Earring +2") then
	gear.empy_earring = "Kasuga Earring +2"
	gear.empy_wsd_earring = "Kasuga Earring +2"
elseif item_available("Kasuga Earring +1") then
	gear.empy_earring = "Kasuga Earring +1"
	gear.empy_wsd_earring = "Kasuga Earring +1"
elseif item_available("Kasuga Earring") then
	gear.empy_earring = "Kasuga Earring"
	gear.empy_wsd_earring = "Thrud Earring"
else
	gear.empy_earring = "Crep. Earring"
	gear.empy_wsd_earring = "Thrud Earring"
end

if item_available("Sacro Breastplate") then
	gear.idle_body = "Sacro Breastplate"
else
	gear.idle_body = "Nyame Mail"
end

-- Weapons sets
sets.weapons.Kusanagi = {main="Kusanagi",sub="Utu Grip"}
sets.weapons.Masamune = {main="Masamune",sub="Utu Grip"}
sets.weapons.Dojikiri = {main="Dojikiri Yasutsuna",sub="Utu Grip"}
sets.weapons.ShiningOne = {main="Shining One",sub="Utu Grip"}
sets.weapons.Norifusa = {main="Norifusa +1",sub="Utu Grip"}
sets.weapons.Yoichinoyumi = {main="Kustawi +1",sub=empty, range="Yoichinoyumi", ammo="Yoichi's Arrow"}

-- Precast Sets
sets.precast.JA.Meditate = {head="Wakido Kabuto +4", hands="Sakonji Kote +4", back=gear.da_jse_back}
sets.precast.JA['Warding Circle'] = {head="Wakido Kabuto +4"}
sets.precast.JA['Blade Bash'] = {hands="Sakonji Kote +4"}
sets.precast.JA['Sekkanoki'] = {hands="Kasuga Kote +3"}
sets.precast.JA['Sengikori'] = {feet="Kasuga Sune-Ate +3"}

-- Fast cast sets for spells
sets.precast.FC = {
	ammo="Sapience Orb",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck=gear.fc_neck,
	waist="Flume Belt +1",
	left_ear="Loquac. Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Medada's Ring",
	back=gear.da_jse_back,
}
   
-- Ranged snapshot gear
sets.precast.RA = {}

sets.precast.Jump = {
	ammo="Coiste Bodhar",
	head="Mpaca's Cap",														
	body="Kasuga Domaru +3",																
	hands="Nyame Gauntlets",
	legs="Kasuga Haidate +3",															
	feet="Nyame Sollerets",
	neck="Sam. Nodowa +2",
	waist="Sailfi Belt +1",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_earring,															-- 3
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",
	back=gear.da_jse_back,
}
   
-- Weaponskill sets
-- Default set for any weaponskill that isn't any more specifically defined
-- 51%
sets.precast.WS = {
	ammo="Knobkierrie",																		-- 6
	head="Mpaca's Cap",														
	body="Nyame Mail",																		-- 10
	hands="Kasuga Kote +3",
	legs="Nyame Flanchard",																	-- 10
	feet="Kasuga Sune-Ate +3",
	neck="Sam. Nodowa +2",
	waist="Sailfi Belt +1",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_wsd_earring,														-- 3
	left_ring="Regal Ring",
	right_ring="Rufescent Ring",
	back=gear.ws_jse_back,																	-- 10
}
sets.precast.WS.Enmity = set_combine(sets.precast.WS, {left_ear="Schere Earring"})
sets.precast.WS.SubtleBlow = set_combine(sets.precast.WS, {
	right_ring="Niqmaddu Ring",
})
sets.precast.WS.KI = set_combine(sets.precast.WS, {body="Found. Breastplate"})
sets.precast.WS.KI.SubtleBlow = set_combine(sets.precast.WS.SubtleBlow, {body="Found. Breastplate"})

sets.precast.WS['Tachi: Fudo'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Tachi: Fudo'].Enmity = set_combine(sets.precast.WS, {left_ear="Schere Earring"})
sets.precast.WS['Tachi: Fudo'].KI = set_combine(sets.precast.WS.KI, {})
sets.precast.WS['Tachi: Fudo'].KI.SubtleBlow = set_combine(sets.precast.WS.KI.SubtleBlow, {})

sets.precast.WS['Tachi: Shoha'] = {
	ammo="Knobkierrie",
	head="Mpaca's Cap",
	body="Nyame Mail",																
	hands="Kasuga Kote +3",
	legs="Nyame Flanchard",																
	feet="Kasuga Sune-Ate +3",
	neck="Sam. Nodowa +2",
	waist="Fotia Belt",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_wsd_earring,														-- 3
	left_ring="Regal Ring",
	right_ring="Niqmaddu Ring",
	back=gear.ws_jse_back,
}

sets.precast.WS['Tachi: Shoha'].Enmity = set_combine(sets.precast.WS['Tachi: Shoha'], {left_ear="Schere Earring"})

sets.precast.WS['Tachi: Rana'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Tachi: Rana'].Enmity = set_combine(sets.precast.WS['Tachi: Rana'], {left_ear="Schere Earring"})

sets.precast.WS['Tachi: Kasha'] = set_combine(sets.precast.WS, {})
sets.precast.WS['Tachi: Kasha'].Enmity = set_combine(sets.precast.WS['Tachi: Kasha'], {left_ear="Schere Earring"})

sets.precast.WS['Tachi: Jinpu'] = {
	ammo="Knobkierrie",																		
	head="Nyame Helm",
	body="Nyame Mail",																
	hands="Kasuga Kote +3",
	legs="Nyame Flanchard",																
	feet="Kasuga Sune-Ate +3",
	neck="Sam. Nodowa +2",
	waist="Fotia Belt",
	left_ear="Friomisi Earring",
	right_ear=gear.empy_wsd_earring,
	left_ring={name="Regal Ring",priority=500},
	right_ring="Metamor. Ring +1",															
	back=gear.mab_jse_back,																
}
sets.precast.WS['Tachi: Jinpu'].Enmity = set_combine(sets.precast.WS['Tachi: Jinpu'], {left_ear="Schere Earring"})
sets.precast.WS['Tachi: Jinpu'].SubtleBlow = set_combine(sets.precast.WS['Tachi: Jinpu'], {})
sets.precast.WS['Tachi: Jinpu'].KI = set_combine(sets.precast.WS['Tachi: Jinpu'], {body="Found. Breastplate"})
sets.precast.WS['Tachi: Jinpu'].KI.SubtleBlow = set_combine(sets.precast.WS['Tachi: Jinpu'].KI, {})

--Magical WS
sets.precast.WS['Tachi: Kagero'] = {
	ammo="Knobkierrie",																		
	head="Nyame Helm",
	body="Nyame Mail",																
	hands="Kasuga Kote +3",
	legs="Nyame Flanchard",																
	feet="Kasuga Sune-Ate +3",
	neck="Sam. Nodowa +2",
	waist="Fotia Belt",
	left_ear="Friomisi Earring",
	right_ear=gear.empy_wsd_earring,
	left_ring={name="Metamor. Ring +1",priority=500},
	right_ring=gear.weather_ring,
	back=gear.mab_jse_back,																
}
sets.precast.WS['Tachi: Kagero'].Enmity = set_combine(sets.precast.WS['Tachi: Kagero'], {left_ear="Schere Earring"})
sets.precast.WS['Tachi: Kagero'].SubtleBlow = set_combine(sets.precast.WS['Tachi: Kagero'], {})
sets.precast.WS['Tachi: Kagero'].KI = set_combine(sets.precast.WS['Tachi: Kagero'], {body="Found. Breastplate"})
sets.precast.WS['Tachi: Kagero'].KI.SubtleBlow = set_combine(sets.precast.WS['Tachi: Kagero'].KI, {})

sets.precast.WS['Tachi: Goten'] = set_combine(sets.precast.WS['Tachi: Kagero'], {})
sets.precast.WS['Tachi: Goten'].Enmity = set_combine(sets.precast.WS['Tachi: Goten'], {left_ear="Schere Earring"})
sets.precast.WS['Tachi: Goten'].SubtleBlow = set_combine(sets.precast.WS['Tachi: Goten'], {})
sets.precast.WS['Tachi: Goten'].KI = set_combine(sets.precast.WS['Tachi: Goten'], {body="Found. Breastplate"})
sets.precast.WS['Tachi: Goten'].KI.SubtleBlow = set_combine(sets.precast.WS['Tachi: Goten'].KI, {})

sets.precast.WS['Tachi: Koki'] = set_combine(sets.precast.WS['Tachi: Kagero'], {right_ring=gear.weather_ring,})
sets.precast.WS['Tachi: Koki'].Enmity = set_combine(sets.precast.WS['Tachi: Koki'], {left_ear="Schere Earring"})
sets.precast.WS['Tachi: Koki'].SubtleBlow = set_combine(sets.precast.WS['Tachi: Koki'], {})
sets.precast.WS['Tachi: Koki'].KI = set_combine(sets.precast.WS['Tachi: Koki'], {body="Found. Breastplate"})
sets.precast.WS['Tachi: Koki'].KI.SubtleBlow = set_combine(sets.precast.WS['Tachi: Koki'].KI, {})

sets.precast.WS['Tachi: Ageha'] = {
	ammo="Pemphredo Tathlum",
	head="Kasuga Kabuto +3",
	body="Kasuga Domaru +3",
	hands="Kasuga Kote +3",
	legs="Kasuga Haidate +3",
	feet="Kasuga Sune-Ate +3",
	neck="Null Loop",
	waist="Null Belt",
	left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
	right_ear=gear.empy_wsd_earring,
	left_ring={name="Metamor. Ring +1",priority=500},
	right_ring=gear.weather_ring,
	back="Null Shawl",
}

sets.precast.WS['Tachi: Ageha'].Enmity = set_combine(sets.precast.WS['Tachi: Ageha'], {left_ear="Schere Earring"})
	
sets.precast.WS['Tachi: Hobaku'] = set_combine(sets.precast.WS['Tachi: Ageha'], {})
sets.precast.WS['Tachi: Hobaku'].Enmity = set_combine(sets.precast.WS['Tachi: Ageha'], {left_ear="Schere Earring"})

sets.precast.WS['Impulse Drive'] = set_combine(sets.precast.WS, {body="Dagon Breast."})
sets.precast.WS['Impulse Drive'].Enmity = set_combine(sets.precast.WS['Impulse Drive'], {left_ear="Schere Earring"})
sets.precast.WS['Impulse Drive'].SubtleBlow = set_combine(sets.precast.WS.SubtleBlow, {body="Dagon Breast."})
sets.precast.WS['Impulse Drive'].KI = set_combine(sets.precast.WS.KI, {})
sets.precast.WS['Impulse Drive'].KI.SubtleBlow = set_combine(sets.precast.WS.KI.SubtleBlow, {})


sets.precast.RA = {
	waist="Yemaya Belt",
	left_ring="Crepuscular Ring",			-- 3
}
	
-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {head="Nyame Helm",ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccMaxTP = {head="Nyame Helm",ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccDayMaxTPWSEars = {ear1="Thrud Earring",ear2="Lugra Earring +1"}
sets.DayMaxTPWSEars = {ear1="Thrud Earring",ear2="Lugra Earring +1",}
sets.AccDayWSEars = {ear1="Lugra Earring +1",ear2="Moonshade Earring"}
sets.DayWSEars = {ear1="Lugra Earring +1",ear2="Moonshade Earring",}

-- Midcast Sets
sets.midcast.FastRecast = sets.precast.FC
	
-- Specific spells
sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {})
	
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
	back=gear.da_jse_back,
}


sets.Kiting = {feet="Danzo Sune-ate"}
sets.TreasureHunter = set_combine(sets.TreasureHunter, {})

sets.idle = {
	ammo="Staunch Tathlum +1",
	head="Wakido Kabuto +4",
	body=gear.idle_body,
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Sanctity Necklace",
	waist="Flume Belt +1",
	left_ear="Infused Earring",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Chirich Ring +1",
	back=gear.da_jse_back,
}

sets.idle.Town = {
	ammo="Coiste Bodhar",
	head="Nyame Helm",
	body="Kasuga Domaru +3",
	hands="Nyame Gauntlets",
	legs="Kasuga Haidate +3",
	feet="Nyame Sollerets",
	neck="Sam. Nodowa +2",
	waist="Sailfi Belt +1",
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring="Niqmaddu Ring",
	right_ring="Chirich Ring +1",
	back=gear.da_jse_back,
}
	
sets.resting = sets.idle
sets.idle.Weak = sets.idle
sets.DayIdle = {}
sets.NightIdle = {}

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
	left_ear="Etiolation Earring",
	right_ear="Odnowa Earring +1",
	left_ring="Murky Ring",
	right_ring="Gelatinous Ring +1",
	back="Moonlight Cape",
}

sets.defense.MDT = sets.defense.PDT
sets.defense.MEVA = sets.defense.PDT

-- Engaged sets
sets.engaged = {
	ammo="Coiste Bodhar",
	head="Kasuga Kabuto +3",
	body="Kasuga Domaru +3",
	hands="Mpaca's Gloves",
	legs="Kasuga Haidate +3",
	feet="Mpaca's Boots",
	neck="Sam. Nodowa +2",
    waist="Ioskeha Belt +1",
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring="Niqmaddu Ring",
	right_ring="Chirich Ring +1",
	back=gear.da_jse_back,
}

-- 47% DT/PDT
-- 501 MEVA
sets.engaged.DT = {
	Ammo="Coiste Bodhar",
	head="Kasuga Kabuto +3",
	body="Kasuga Domaru +3",
	hands="Nyame Gauntlets",
	legs="Kasuga Haidate +3",
	feet="Nyame Sollerets",
	neck="Sam. Nodowa +2",
	waist="Ioskeha Belt +1",
	left_ear="Telos Earring",
	right_ear=gear.empy_earring,
	left_ring="Niqmaddu Ring",
	right_ring="Chirich Ring +1",
	back=gear.da_jse_back,
}

--43 SB
sets.engaged.SubtleBlow = {
    ammo="Staunch Tathlum +1",
    head="Nyame Helm",
    body="Dagon Breast.",                                           -- 10 II
    hands="Wakido Kote +4",
    legs="Mpaca's Hose",								            -- 5 II
    feet="Nyame Sollerets",
    neck="Sam. Nodowa +2",
    waist="Sarissapho. Belt",                                       -- 5
    left_ear="Digni. Earring",                                      -- 5
    right_ear="Schere Earring",									    -- 3
    left_ring="Niqmaddu Ring",                                      -- 5 II
    right_ring="Chirich Ring +1",                                   -- 10
	back=gear.da_jse_back,
}

-- Buff sets
sets.Cure_Received = {waist="Gishdubar Sash"}
sets.buff.Doom = set_combine(sets.buff.Doom, {})
sets.buff.Hasso = {}
sets.buff.LastResort = {hands="Mpaca's Gloves"}
sets.buff['Third Eye'] = {}
sets.buff.Sekkanoki = {hands="Kasuga Kote +3"}
sets.buff.Sengikori = {feet="Kasuga Sune-Ate +3"}
sets.buff['Meikyo Shisui'] = {}

sets.buff.Sleep = {neck="Vim Torque +1"}


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.Reraise = {}  -- Sel uses: head="Twilight Helm", body="Twilight Mail"
sets.Skillchain = {}
sets.buff.Seigan = {}
sets.precast.Waltz = {head="Flam. Zucchetto +2",neck="Unmoving Collar +1",ear1="Handler's Earring +1",ring1="Asklepian Ring",back="Moonlight Cape",waist="Chaac Belt"}  -- Sel uses: ear2="Handler's Earring", body="Tartarus Platemail", hands="Flam. Manopolas +2", ring2="Valseur's Ring", legs="Wakido Haidate +3", feet="Sak. Sune-Ate +1"
sets.precast.WS.Proc = set_combine(sets.engaged, {ammo="Hasty Pinion +1",head="Flam. Zucchetto +2",ear2="Telos Earring"})  -- Sel uses: neck="Moonbeam Nodowa", ear1="Mache Earring +1", body="Tartarus Platemail", hands="Flam. Manopolas +2", ring1="Ramuh Ring +1", ring2="Ramuh Ring +1", back=gear.stp_jse_back, waist="Olseni Belt", legs="Wakido Haidate +3", feet="Flam. Gambieras +2"

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.SubtleBlow.Hoxne = set_combine(sets.engaged.SubtleBlow, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS.Enmity.Hoxne = set_combine(sets.precast.WS.Enmity, {})
sets.precast.WS.SubtleBlow.Hoxne = set_combine(sets.precast.WS.SubtleBlow, {})
sets.precast.WS.KI.Hoxne = set_combine(sets.precast.WS.KI, {})
sets.precast.WS["Tachi: Fudo"].Hoxne = set_combine(sets.precast.WS["Tachi: Fudo"], {})
sets.precast.WS["Tachi: Shoha"].Hoxne = set_combine(sets.precast.WS["Tachi: Shoha"], {})
sets.precast.WS["Tachi: Rana"].Hoxne = set_combine(sets.precast.WS["Tachi: Rana"], {})
sets.precast.WS["Tachi: Kasha"].Hoxne = set_combine(sets.precast.WS["Tachi: Kasha"], {})
sets.precast.WS["Tachi: Jinpu"].Hoxne = set_combine(sets.precast.WS["Tachi: Jinpu"], {})
sets.precast.WS["Tachi: Kagero"].Hoxne = set_combine(sets.precast.WS["Tachi: Kagero"], {})
sets.precast.WS["Tachi: Goten"].Hoxne = set_combine(sets.precast.WS["Tachi: Goten"], {})
sets.precast.WS["Tachi: Koki"].Hoxne = set_combine(sets.precast.WS["Tachi: Koki"], {})
sets.precast.WS["Tachi: Ageha"].Hoxne = set_combine(sets.precast.WS["Tachi: Ageha"], {})
sets.precast.WS["Tachi: Hobaku"].Hoxne = set_combine(sets.precast.WS["Tachi: Hobaku"], {})
sets.precast.WS["Impulse Drive"].Hoxne = set_combine(sets.precast.WS["Impulse Drive"], {})
sets.precast.WS.Proc.Hoxne = set_combine(sets.precast.WS.Proc, {})
sets.precast.WS.KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS.KI.SubtleBlow, {})
sets.precast.WS["Tachi: Fudo"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Fudo"].Enmity, {})
sets.precast.WS["Tachi: Fudo"].KI.Hoxne = set_combine(sets.precast.WS["Tachi: Fudo"].KI, {})
sets.precast.WS["Tachi: Shoha"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Shoha"].Enmity, {})
sets.precast.WS["Tachi: Rana"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Rana"].Enmity, {})
sets.precast.WS["Tachi: Kasha"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Kasha"].Enmity, {})
sets.precast.WS["Tachi: Jinpu"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Jinpu"].Enmity, {})
sets.precast.WS["Tachi: Jinpu"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Jinpu"].SubtleBlow, {})
sets.precast.WS["Tachi: Jinpu"].KI.Hoxne = set_combine(sets.precast.WS["Tachi: Jinpu"].KI, {})
sets.precast.WS["Tachi: Kagero"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Kagero"].Enmity, {})
sets.precast.WS["Tachi: Kagero"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Kagero"].SubtleBlow, {})
sets.precast.WS["Tachi: Kagero"].KI.Hoxne = set_combine(sets.precast.WS["Tachi: Kagero"].KI, {})
sets.precast.WS["Tachi: Goten"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Goten"].Enmity, {})
sets.precast.WS["Tachi: Goten"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Goten"].SubtleBlow, {})
sets.precast.WS["Tachi: Goten"].KI.Hoxne = set_combine(sets.precast.WS["Tachi: Goten"].KI, {})
sets.precast.WS["Tachi: Koki"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Koki"].Enmity, {})
sets.precast.WS["Tachi: Koki"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Koki"].SubtleBlow, {})
sets.precast.WS["Tachi: Koki"].KI.Hoxne = set_combine(sets.precast.WS["Tachi: Koki"].KI, {})
sets.precast.WS["Tachi: Ageha"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Ageha"].Enmity, {})
sets.precast.WS["Tachi: Hobaku"].Enmity.Hoxne = set_combine(sets.precast.WS["Tachi: Hobaku"].Enmity, {})
sets.precast.WS["Impulse Drive"].Enmity.Hoxne = set_combine(sets.precast.WS["Impulse Drive"].Enmity, {})
sets.precast.WS["Impulse Drive"].SubtleBlow.Hoxne = set_combine(sets.precast.WS["Impulse Drive"].SubtleBlow, {})
sets.precast.WS["Impulse Drive"].KI.Hoxne = set_combine(sets.precast.WS["Impulse Drive"].KI, {})
sets.precast.WS["Tachi: Fudo"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Fudo"].KI.SubtleBlow, {})
sets.precast.WS["Tachi: Jinpu"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Jinpu"].KI.SubtleBlow, {})
sets.precast.WS["Tachi: Kagero"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Kagero"].KI.SubtleBlow, {})
sets.precast.WS["Tachi: Goten"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Goten"].KI.SubtleBlow, {})
sets.precast.WS["Tachi: Koki"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Tachi: Koki"].KI.SubtleBlow, {})
sets.precast.WS["Impulse Drive"].KI.SubtleBlow.Hoxne = set_combine(sets.precast.WS["Impulse Drive"].KI.SubtleBlow, {})
