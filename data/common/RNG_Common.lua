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

--autows_list = {['Gastraphetes']='Trueflight',['Armageddon']='Wildfire',['Fomalhaut']='Last Stand',['Annihilator']='Last Stand',['Yoichinoyumi']='Namas Arrow',['FailNot']='Apex Arrow',['Naegling']='Savage Blade',['DualGastra']='Trueflight',['DualArma']='Wildfire',['DualFoma']='Last Stand',['DualAnni']='Last Stand',['DualYoichi']='Namas Arrow',['DualFailNot']='Apex Arrow',['DualSavage']='Savage Blade',}

if item_available("Amini Earring +2") then
	gear.empy_earring = "Amini Earring +2"
elseif item_available("Amini Earring +1") then
	gear.empy_earring = "Amini Earring +1"
elseif item_available("Amini Earring") then
	gear.empy_earring = "Amini Earring"
else
	gear.empy_earring = "Telos Earring"
end

-- Weapons sets
sets.weapons.Gastraphetes = {main="Tauret",sub="Nusku Shield",range="Gastraphetes",ammo="Quelling Bolt"}
sets.weapons.Armageddon = {main="Perun +1",sub="Nusku Shield",range="Armageddon",ammo="Chrono Bullet"}
sets.weapons.Fomalhaut = {main="Perun +1",sub="Nusku Shield",range="Fomalhaut",ammo="Chrono Bullet"}
sets.weapons.Annihilator = {main="Perun +1",sub="Nusku Shield",range="Annihilator",ammo="Chrono Bullet"}
sets.weapons.Yoichinoyumi = {main="Perun +1",sub="Nusku Shield",range="Yoichinoyumi",ammo="Chrono Arrow"}
sets.weapons.FailNot = {main="Perun +1",sub="Nusku Shield",range="Fail-Not",ammo="Chrono Arrow"}
sets.weapons.Naegling = {main="Naegling",sub="Nusku Shield",range="Sparrowhawk +2"}
sets.weapons.Tauret = {main="Tauret",sub="Nusku Shield",range="Sparrowhawk +2"}
-- K club
sets.weapons.DualKCSavage = {main="Naegling",sub="Kraken Club",range="Sparrowhawk +2",ammo="Hauksbok Arrow"}
sets.weapons.DualKCTrueFlight = {main="Tauret",sub="Kraken Club",range="Gastraphetes",ammo="Quelling Bolt"}
-- DW
sets.weapons.DualGastra = {main="Tauret",sub="Gleti's Knife",range="Gastraphetes",ammo="Quelling Bolt"}
sets.weapons.DualArma = {main="Tauret",sub="Gleti's Knife",range="Armageddon",ammo="Chrono Bullet"}
sets.weapons.DualFoma = {main="Perun +1",sub="Kustawi +1",range="Fomalhaut",ammo="Chrono Bullet"}
sets.weapons.DualAnni = {main="Perun +1",sub="Kustawi +1",range="Annihilator",ammo="Chrono Bullet"}
sets.weapons.DualYoichi = {main="Perun +1",sub="Kustawi +1",range="Yoichinoyumi",ammo="Chrono Arrow"}
sets.weapons.DualFailNot = {main="Perun +1",sub="Kustawi +1",range="Fail-Not",ammo="Chrono Arrow"}
sets.weapons.DualSavage = {main="Naegling",sub="Gleti's Knife",range="Sparrowhawk +2"}
sets.weapons.DualAeolian = {main="Tauret",sub="Malevolence",range="Sparrowhawk +2"}

--------------------------------------
-- Precast sets
--------------------------------------

-- Precast sets to enhance JAs
sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
sets.precast.JA['Bounty Shot'] = set_combine(sets.TreasureHunter, {})	--{hands="Amini Glove. +1"}
sets.precast.JA['Camouflage'] = {}	--{body="Orion Jerkin +1"}
sets.precast.JA['Scavenge'] = {}	--{feet="Orion Socks +1"}
sets.precast.JA['Shadowbind'] = {hands="Orion Bracers +4"}
sets.precast.JA['Sharpshot'] = {legs="Orion Braccae +4"}
sets.precast.JA['Double Shot'] = {body="Arc. Jerkin +4", back=gear.jse_midshot_back}
sets.precast.JA['Velocity Shot'] = {body="Amini Caban +3"}

-- Fast cast sets for spells
sets.precast.FC = {
	head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
	body="Adhemar Jacket +1",
	hands="Leyline Gloves",
	legs={ name="Rawhide Trousers", augments={'MP+50','"Fast Cast"+5','"Refresh"+1',}},
	feet={ name="Carmine Greaves +1", augments={'HP+80','MP+80','Phys. dmg. taken -4',}},
	neck=gear.fc_neck,
	waist="Flume Belt +1",
	left_ear="Loquac. Earring",
	right_ear="Etiolation Earring",
	left_ring=gear.weather_ring,
	right_ring="Lebeche Ring",
}

sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {body="Passion Jacket"})

-- Ranged sets (snapshot)

-- (10% Snapshot, 5% Rapid from Merits)
-- Snapshot: the cap is simply 70% and all sources count.
-- Flurry I = 15% snapshot	-- Flurry II = 30% snapshot
-- merit 10%
-- Rapid Shot no cap
-- Snapshot cap = 70%, 5/5 Snapshot merits = 10%, so:
	-- Flurry 2: need 30 snapshot
	-- Flurry 1: need 45 snapshot
	-- Flurry 0: need 60 snapshot 

-- 60% + 10% = 70%
sets.precast.RA = {
	head={ name="Taeon Chapeau", augments={'"Snapshot"+5','"Snapshot"+5',}},							-- 10
	body="Amini Caban +3",
	hands={ name="Carmine Fin. Ga. +1", augments={'Rng.Atk.+20','"Mag.Atk.Bns."+12','"Store TP"+6',}},	-- 8
	legs="Orion Braccae +4",																			-- 15
	feet="Meg. Jam. +2",																				-- 10
	neck="Scout's Gorget +2",																			-- 4
	waist="Yemaya Belt",
	left_ear="Odnowa Earring +1",
	right_ear="Etiolation Earring",
	left_ring="Murky Ring",
	right_ring="Crepuscular Ring",																		-- 3
	back=gear.jse_snapshot_back,																		-- 10
}
		
-- Flurry = 15%
-- 45 Snapshot + 15 -> 60
sets.precast.RA.Flurry = set_combine(sets.precast.RA, {
	head="Orion Beret +4",					-- "Rapid Shot"+18
	legs="Adhemar Kecks +1",				-- "Snapshot"+10, "Rapid Shot"+13
})

-- Flurry II = 30%
sets.precast.RA.Flurry2 = set_combine(sets.precast.RA, {
	head="Orion Beret +4",				-- "Rapid Shot"+18
	legs="Adhemar Kecks +1",			-- "Snapshot"+10, "Rapid Shot"+13
	feet="Arc. Socks +4"  			-- "Rapid Shot"+10
})

-- Weaponskill sets
-- Default set for any weaponskill that isn't any more specifically defined
-- 51% WSD
sets.precast.WS = {
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",						
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear="Moonshade Earring",
	right_ear="Telos Earring",
	left_ring="Regal Ring",
	right_ring="Dingir Ring",																								
	back=gear.jse_agi_back,
}

-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.

sets.precast.WS['Last Stand'] = {
	head="Nyame Helm",
	body="Amini Caban +3",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",						
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear="Moonshade Earring",
	right_ear=gear.empy_earring,
	left_ring="Regal Ring",
	right_ring="Dingir Ring",																								
	back=gear.jse_agi_back,
}

sets.precast.WS['Coronach'] = {
	head="Nyame Helm",
	body="Amini Caban +3",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",						
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear="Moonshade Earring",
	right_ear=gear.empy_earring,
	left_ring="Regal Ring",
	right_ring="Dingir Ring",																								
	back=gear.jse_agi_back,
}
	
sets.precast.WS['Wildfire'] = {
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Scout's Gorget +2",
	waist="Eschan Stone",
	left_ear="Moonshade Earring",
	right_ear="Friomisi Earring",
	left_ring="Regal Ring",
	right_ring="Dingir Ring",
	back=gear.jse_mab_back,
}

sets.precast.WS['Hotshot'] = set_combine(sets.precast.WS['Wildfire'], {left_ear="Ishvara Earring",right_ring="Beithir Ring"})
sets.precast.WS['Trueflight'] = set_combine(sets.precast.WS['Wildfire'], {left_ring=gear.weather_ring,})

sets.precast.WS['Jishnu\'s Radiance'] = {
	head="Nyame Helm",
	body="Amini Caban +3",
	hands="Amini Glove. +3",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Fotia Belt",
	left_ear="Odr Earring",
	right_ear=gear.empy_earring,
	left_ring="Regal Ring",
	right_ring="Dingir Ring",
	back=gear.jse_agi_back,
}

sets.precast.WS['Namas Arrow'] = set_combine(sets.precast.WS['Jishnu\'s Radiance'], {left_ear="Ishvara Earring",right_ring="Beithir Ring"})
sets.precast.WS['Apex Arrow'] = set_combine(sets.precast.WS['Jishnu\'s Radiance'], {left_ear="Ishvara Earring",right_ring="Beithir Ring"})

sets.precast.WS['Flaming Arrow'] = {
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Eschan Stone",
	left_ear="Moonshade Earring",
	right_ear=gear.empy_earring,
	left_ring="Regal Ring",
	right_ring="Beithir Ring",
	back=gear.jse_mab_back,
}

sets.precast.WS['Savage Blade'] = {
	ammo="Hauksbok Arrow",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Fotia Gorget",
	waist="Sailfi Belt +1",
	left_ear="Moonshade Earring",
	right_ear=gear.empy_earring,
	left_ring="Regal Ring",
	right_ring="Beithir Ring",
	back=gear.jse_str_back,
}

sets.precast.WS['Aeolian Edge'] = {
	ammo="Hauksbok Arrow",
	head="Nyame Helm",
	body="Nyame Mail",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Baetyl Pendant",
	waist="Eschan Stone",
	left_ear="Moonshade Earring",
	right_ear="Friomisi Earring",
	left_ring="Dingir Ring",
	right_ring="Beithir Ring",
	back=gear.jse_mab_back,
}

-- Swap to these on Moonshade using WS if at 3000 TP
sets.MaxTP = {}
sets.AccMaxTP = {}

--------------------------------------
-- Midcast sets
--------------------------------------

-- Fast recast for spells
sets.midcast.FastRecast = sets.precast.FC
	
-- Ranged sets
sets.midcast.RA = {
	head={ name="Arcadian Beret +4", augments={'Enhances "Recycle" effect',}},
	body="Ikenga's Vest",
	hands="Amini Glove. +3",
	legs="Amini Bragues +3",
	feet="Ikenga's Clogs",
	neck="Scout's Gorget +2",
	waist="Yemaya Belt",
	left_ear="Alabaster Earring",
	right_ear="Telos Earring",
	left_ring="Regal Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_midshot_back,
}

sets.midcast.RA.AM = {
	head="Meghanada Visor +2",
	body="Nisroch Jerkin",
	hands="Amini Glove. +3",
	legs="Amini Bragues +3",
	feet="Osh. Leggings +1",
	neck="Scout's Gorget +2",
	waist="K. Kachina Belt +1",
	left_ear="Odr Earring",
	right_ear=gear.empy_earring,
	left_ring="Regal Ring",
	right_ring="Ilabrat Ring",
	back=gear.jse_crit_back,
}

--These sets will overlay based on accuracy level, regardless of other options.
sets.buff.Camouflage = {}
sets.buff['Double Shot'] = {head="Arcadian Beret +4", body="Arc. Jerkin +4", hands="Oshosi Gloves +1", legs="Osh. Trousers +1", feet="Osh. Leggings +1", back=gear.jse_midshot_back,}
sets.buff.Barrage = {head="Ikenga's Hat", body="Ikenga's Vest",hands="Orion Bracers +4", legs="Ikenga's Trousers", feet="Ikenga's Clogs", waist="K. Kachina Belt +1", right_ear=gear.empy_earring}

sets.Self_Healing = {waist="Gishdubar Sash"}
sets.Cure_Received = {waist="Gishdubar Sash"}
sets.Self_Refresh = {waist="Gishdubar Sash"}

sets.midcast.Utsusemi = sets.midcast.FastRecast

--------------------------------------
-- Idle/resting/defense/etc sets
--------------------------------------

-- Idle sets
sets.idle = {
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
	back=gear.jse_midshot_back,				
}
sets.resting = sets.idle

sets.idle.Town = {
	head="Null Masque",
	body="Nisroch Jerkin",
	hands="Nyame Gauntlets",
	legs="Nyame Flanchard",
	feet="Nyame Sollerets",
	neck="Scout's Gorget +2",
	waist="Windbuffet Belt +1",
	left_ear="Alabaster Earring",
	right_ear="Telos Earring",
	left_ring="Regal Ring",
	right_ring="Dingir Ring",
	back=gear.jse_midshot_back,
}

-- Defense sets
sets.defense.PDT = {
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

sets.Kiting = {legs="Carmine Cuisses +1"}
--------------------------------------
-- Engaged sets
--------------------------------------

sets.engaged = {
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Combatant's Torque",
	waist="Windbuffet Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Petrov Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_tp_back,
}

sets.engaged.DT = {
	head="Malignance Chapeau",
	body="Malignance Tabard",
	hands="Malignance Gloves",
	legs="Malignance Tights",
	feet="Malignance Boots",
	neck="Combatant's Torque",
	waist="Windbuffet Belt +1",
	left_ear="Sherida Earring",
	right_ear=gear.empy_earring,
	left_ring="Murky Ring",
	right_ring="Chirich Ring +1",
	back=gear.jse_tp_back,
}
	
sets.engaged.DW = set_combine(sets.engaged, {left_ear="Suppanomimi"})
sets.engaged.DW.DT = set_combine(sets.engaged.DT, {left_ear="Suppanomimi"})

--------------------------------------
-- Custom buff sets
--------------------------------------
sets.buff.Doom = set_combine(sets.buff.Doom, {})


--------------------------------------
-- Sets Selindrile's current code supports (added 2026-11-30 during the Sel sync).
-- Built from Sel's sample (Mytha) sets, keeping only gear already used in these Common files;
-- variants start from your existing set. "Sel uses:" lists pieces/capes not matched to your gear.
-- Adjust freely; an empty set {} does nothing.
--------------------------------------
sets.DayIdle = {}
sets.NightIdle = {}
sets.buff['Velocity Shot'] = {}

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla subsets: used while the Ampulla's "Double Attack"+100% is up (see user-globals.lua).
-- They start as copies of the normal sets. Rework them: DA gear is wasted while the effect is up,
-- and Triple/Quad Attack procs also avoid the 1,000 gil DA charge.
--------------------------------------------------------------------------------------------------
-- Engaged
sets.engaged.Hoxne = set_combine(sets.engaged, {})
sets.engaged.DT.Hoxne = set_combine(sets.engaged.DT, {})
sets.engaged.DW.Hoxne = set_combine(sets.engaged.DW, {})
sets.engaged.DW.DT.Hoxne = set_combine(sets.engaged.DW.DT, {})
-- Weaponskills
sets.precast.WS.Hoxne = set_combine(sets.precast.WS, {})
sets.precast.WS["Last Stand"].Hoxne = set_combine(sets.precast.WS["Last Stand"], {})
sets.precast.WS.Coronach.Hoxne = set_combine(sets.precast.WS.Coronach, {})
sets.precast.WS.Wildfire.Hoxne = set_combine(sets.precast.WS.Wildfire, {})
sets.precast.WS.Hotshot.Hoxne = set_combine(sets.precast.WS.Hotshot, {})
sets.precast.WS.Trueflight.Hoxne = set_combine(sets.precast.WS.Trueflight, {})
sets.precast.WS["Jishnu's Radiance"].Hoxne = set_combine(sets.precast.WS["Jishnu's Radiance"], {})
sets.precast.WS["Namas Arrow"].Hoxne = set_combine(sets.precast.WS["Namas Arrow"], {})
sets.precast.WS["Apex Arrow"].Hoxne = set_combine(sets.precast.WS["Apex Arrow"], {})
sets.precast.WS["Flaming Arrow"].Hoxne = set_combine(sets.precast.WS["Flaming Arrow"], {})
sets.precast.WS["Savage Blade"].Hoxne = set_combine(sets.precast.WS["Savage Blade"], {})
sets.precast.WS["Aeolian Edge"].Hoxne = set_combine(sets.precast.WS["Aeolian Edge"], {})
