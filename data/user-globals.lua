OurReso = windower.get_windower_settings()
X_pos_view = OurReso.x_res - 305
X_pos_ffxidb = OurReso.x_res - 370
send_command('lua l equipviewer; wait 2; equipviewer pos ' .. X_pos_view .. ' 280')
send_command('wait 3; ffxidb map pos ' .. X_pos_ffxidb .. ' 40')
send_command('wait 5; input /cm party')

send_command('bind ^= gs c cycle treasuremode')
send_command('bind !f2 mc fin')
send_command('bind ^end mc wsall')
send_command('bind !f3 mc cc')
send_command('bind @f2 mc dispelga')
send_command('bind ^pagedown sa fullcircle')
--send_command('wait 1.5; lua r healbot')
autofood = 'Grape Daifuku'
--Binds
send_command('bind !@^f7 gs c toggle AutoWSMode') --Turns auto-ws mode on and off.
send_command('bind !^f7 gs c toggle AutoFoodMode') --Turns auto-ws mode on and off.
send_command('bind f7 gs c cycle Weapons') --Cycle through weapons sets.
send_command('bind @f8 gs c toggle AutoNukeMode') --Turns auto-nuke mode on and off.
send_command('bind ^f8 gs c toggle AutoStunMode') --Turns auto-stun mode off and on.
send_command('bind !f8 gs c toggle AutoDefenseMode') --Turns auto-defense mode off and on.
send_command('bind ^@!f8 gs c toggle AutoTrustMode') --Summons trusts automatically.
send_command('bind @pause gs c toggle AutoBuffMode') --Automatically keeps certain buffs up, job-dependant.
send_command('bind @scrolllock gs c cycle Passive') --Changes offense settings such as accuracy.
send_command('bind f9 gs c cycle OffenseMode') --Changes offense settings such as accuracy.
send_command('bind ^f9 gs c cycle HybridMode') --Changes defense settings for melee such as PDT.
--send_command('bind @f9 gs c cycle RangedMode') --Changes ranged offense settings such as accuracy.
send_command('bind !f9 gs c cycle WeaponskillMode') --Allows automatic weaponskilling if the job is setup to handle it.
send_command('bind f10 gs c set DefenseMode Physical') --Turns your physical defense set on.
send_command('bind ^f10 gs c cycle PhysicalDefenseMode') --Changes your physical defense set.
send_command('bind !f10 gs c toggle Kiting') --Keeps your kiting gear on..
send_command('bind f11 gs c set DefenseMode Magical') --Turns your magical defense set on.
send_command('bind ^f11 gs c cycle MagicalDefenseMode') --Changes your magical defense set.
send_command('bind @f11 gs c cycle CastingMode') --Changes your castingmode options such as magic accuracy.
send_command('bind !f11 gs c cycle ExtraMeleeMode') --Adds another set layered on top of your engaged set.
send_command('bind ^f12 gs c cycle ResistDefenseMode') --Changes your resist defense set.
send_command('bind f12 gs c set DefenseMode Resist') --Turns your resist defense set on.
send_command('bind @f12 gs c cycle IdleMode') --Changes your idle mode options such as refresh.
send_command('bind !f12 gs c reset DefenseMode') --Turns your defensive mode off.
send_command('bind ^@!f12 gs reload') --Reloads gearswap.
send_command('bind pause gs c update user') --Runs a quick check to make sure you have the right gear on and checks variables.
send_command('bind ^@!pause gs org') --Runs organizer.
send_command('bind ^@!backspace gs c buffup') --Buffup macro because buffs are love.
send_command('bind ^o fillmode') --Lets you see through walls

state.AutoSubMode = M{['description'] = 'Auto Sublimation Mode','Off','On','Sleep'}
state.AutoBPMode = M(false, 'AutoBPMode')
state.BPWardToggle = M(false, 'BPWardToggle')
state.AutoWardMode =  M{['description']='AutoWardMode','Off','Ward_Defense','Ward_Offense','Ward_Full'}
state.AutoAvatarMode = M(false, 'AutoAvatarMode')
state.AutoAPMode = M(true, 'AutoAPMode')
state.MaintainTenebrae = M(false, 'Maintain Tenebrae')
state.AutoArts = M{['description'] = 'Auto Arts Mode','Off','On','Light','Dark'}
state.AutoTankFull = M(false, 'Auto Tank Full')
state.AutoSMNSCMode = M(false, 'AutoSMNSCMode')
state.AutoOtherTargetWS = M(false, 'AutoOtherTargetWS')
state.AutoTPReductionMode = M(false, 'Auto TP Reduction Mode')
state.AutoTomahawkMode = M(false, 'AutoTomahawkMode')
state.AutoJumpMode = M(false, 'Auto Jump Mode')
state.AutoCallPet = M(false, 'Auto Call Pet')
state.AutoEmergencyShadowMode = M(false, 'Auto Emergency Shadow Mode')

-- MAA / MaaLite / QAA send 'gs c MAABurst <elements>' right before casting into a skillchain.
-- Turn on Magic Burst gear for that one nuke (Sel's 'Single' mode resets itself after the nuke).
function handle_maaburst(cmdParams)
	if state.MagicBurstMode and state.MagicBurstMode.value == 'Off' then
		state.MagicBurstMode:set('Single')
		if state.DisplayMode.value then update_job_states() end
	end
end

-- Bag used items are put back into after use. Lookups check satchel, sack and case (find_consumable_bag in Sel-Utility).
consumable_bag = 'sack'

data.weaponskills.mythic = {
    ["Conqueror"] = "King's Justice",
    ["Glanzfaust"] = "Ascetic's Fury",
    ["Yagrush"] = "Mystic Boon",
    ["Laevateinn"] = "Vidohunir",
    ["Murgleis"] = "Death Blossom",
    ["Vajra"] = "Mandalic Stab",
    ["Burtgang"] = "Atonement",
    ["Liberator"] = "Insurgency",
    ["Aymur"] = "Primal Rend",
    ["Carnwenhan"] = "Mordant Rime",
    ["Gastraphetes"] = "Trueflight",
    ["Kogarasumaru"] = "Tachi: Rana",
    ["Nagi"] = "Blade: Kamu",
    ["Ryunohige"] = "Drakesbane",
    ["Nirvana"] = "Garland of Bliss",
    ["Tizona"] = "Expiacion",
    ["Death Penalty"] = "Leaden Salute",
    ["Kenkonken"] = "Stringing Pummel",
    ["Terpsichore"] = "Pyrrhic Kleos",
    ["Tupsimati"] = "Omniscience",
    ["Idris"] = "Exudation",
    ["Epeolatry"] = "Dimidiation",
	
	["Armageddon"] = "Wildfire",
	["Verethragna"] = "Victory Smite",
	["Foenaria"] = "Origin",
	["Laphria"] = "Disaster",
	["Helheim"] = "Fimbulvetr",
}

data.weaponskills.empyrean = {
    ["Verethragna"] = "Victory Smite",
    ["Twashtar"] = "Rudra's Storm",
    ["Almace"] = "Chant du Cygne",
    ["Caladbolg"] = "Torcleaver",
    ["Farsha"] = "Cloudsplitter",
    ["Ukonvasara"] = "Ukko's Fury",
    ["Redemption"] = "Quietus",
    ["Rhongomiant"] = "Camlann's Torment",
    ["Kannagi"] = "Blade: Hi",
    ["Masamune"] = "Tachi: Fudo",
    ["Gambanteinn"] = "Dagann",
    ["Hvergelmir"] = "Myrkr",
    ["Gandiva"] = "Jishnu's Radiance",
}

data.equipment.mythic_weapons = S{'Conqueror','Glanzfaust','Yagrush','Laevateinn','Murgleis','Vajra','Burtgang','Liberator',
	'Aymur','Carnwenhan','Gastraphetes','Kogarasumaru','Nagi','Ryunohige','Nirvana','Tizona','Death Penalty','Kenkonken',
	'Terpsichore','Tupsimati','Idris','Epeolatry','Armageddon','Verethragna','Foenaria','Laphria','Helheim'}
	
data.equipment.rema_ranged_weapons = S{'Fomalhaut','Gastraphetes','Death Penalty','Armageddon','Fail-Not','Gandiva','Yoichinoyumi','Annihilator','Anarchy +2'}

sets.buff.Doom = {neck="Nicander's Necklace",waist="Gishdubar Sash",right_ring="Purity Ring"}
-- Holy/Hallowed Water sets: applied for macros, typed /item commands and AutoItem; not applied when used from the inventory menu.
sets.precast.Item['Hallowed Water'] = {neck="Nicander's Necklace",waist="Gishdubar Sash",left_ring="Blenmot's Ring +1",right_ring="Blenmot's Ring +1"}
sets.precast.Item['Holy Water'] = {neck="Nicander's Necklace",waist="Gishdubar Sash",left_ring="Blenmot's Ring +1",right_ring="Blenmot's Ring +1"}

-- Phalanx head/legs defaults (Sworn, R30 = +4). <Char>-Items overrides these with +5 Chironic/Herculean rolls where owned.
gear.taeon_phalanx_head = "Sworn Crown"
gear.taeon_phalanx_legs = "Sworn Brais"

-- Hoxne Earring: All stats scale with Mastery Rank (rank 4 = +0, 5 = +5, 6 = +10, 7 = +15, 8 = +20, 10 = +30).
-- Set mastery_rank in <Char>-Items.lua. Returns Hoxne Earring at rank 7+, otherwise the job's fallback earring.
function hoxne_earring(fallback)
	if (mastery_rank or 0) >= 7 then
		return "Hoxne Earring"
	end
	return fallback
end

data.spells.geo_buffs = S{'Regen','Refresh','Haste','STR','DEX','VIT','AGI','INT','MND','CHR','Str','Dex','Vit','Agi','Int','Mnd','Chr','Fury','Barrier','Acumen','Fend','Precision','Voidance','Focus','Attunement'}
data.spells.reraise = S{'Reraise II','Reraise III','Reraise'}
spell_stepdown = {
    ['Aspir III'] = 'Aspir II',
    ['Aspir II'] = 'Aspir',
    ['Sleepga II'] = 'Sleepga',
    ['Sleep II'] = 'Sleep',
    ['Arise'] = 'Raise III',
    ['Raise III'] = 'Raise II',
    ['Raise II'] = 'Raise',
    ['Reraise IV'] = 'Reraise III',
    ['Reraise III'] = 'Reraise II',
    ['Reraise II'] = 'Reraise',
    ['Gravity II'] = 'Gravity',
    ['Horde Lullaby II'] = 'Horde Lullaby',
    ['Foe Lullaby II'] = 'Foe Lullaby',
	['Scop\'s Operetta'] = 'Puppet\'s Operetta',
	['Puppet\'s Operetta'] = 'Goblin Gavotte',
	['Goblin Gavotte'] = 'Shining Fantasia',
	['Stoneja'] = 'Stone VI',
	['Stone VI'] = 'Stone V',
	['Stone V'] = 'Stone IV',
	['Stone IV'] = 'Stone III',
	['Waterja'] = 'Water VI',
	['Water VI'] = 'Water V',
	['Water V'] = 'Water IV',
	['Water IV'] = 'Water III',
	['Aeroja'] = 'Aero VI',
	['Aero VI'] = 'Aero V',
	['Aero V'] = 'Aero IV',
	['Aero IV'] = 'Aero III',
	['Firaja'] = 'Fire VI',
	['Fire VI'] = 'Fire V',
	['Fire V'] = 'Fire IV',
	['Fire IV'] = 'Fire III',
	['Blizzaja'] = 'Blizzard VI',
	['Blizzard VI'] = 'Blizzard V',
	['Blizzard V'] = 'Blizzard IV',
	['Blizzard IV'] = 'Blizzard III',
	['Thundaja'] = 'Thunder VI',
	['Thunder VI'] = 'Thunder V',
	['Thunder V'] = 'Thunder IV',
	['Thunder IV'] = 'Thunder III',
	['Spectral Floe'] = 'Tenebral Crush',
	['Anvil Lightning'] = 'Silent Storm',
	['Utsusemi: San'] = 'Utsusemi: Ni',
	['Utsusemi: Ni'] = 'Utsusemi: Ichi',
	['Tonko: Ni'] = 'Tonko: Ichi',
	['Katon: San'] = 'Katon: Ni',
	['Katon: Ni'] = 'Katon: Ichi',
	['Suiton: San'] = 'Suiton: Ni',
	['Suiton: Ni'] = 'Suiton: Ichi',
	['Doton: San'] = 'Doton: Ni',
	['Doton: Ni'] = 'Doton: Ichi',
	['Hyoton: San'] = 'Hyoton: Ni',
	['Hyoton: Ni'] = 'Hyoton: Ichi',
	['Huton: San'] = 'Huton: Ni',
	['Huton: Ni'] = 'Huton: Ichi',
	['Raiton: San'] = 'Raiton: Ni',
	['Raiton: Ni'] = 'Raiton: Ichi',
	['Hojo: Ni'] = 'Hojo: Ichi',
	['Kurayami: Ni'] = 'Kurayami: Ichi',
}

item_stepdown = {
	['Warp Ring'] = {'Treat Staff','main'},
	['Treat Staff'] = {'Warp Cudgel','main'},
	['Warp Cudgel'] = {'Instant Warp','item'},
	['Dusty Reraise'] = {'Hi-Reraiser','item'},
    ['Hi-Reraiser'] = {'Reraiser','item'},
	['Reraiser'] = {'Instant Reraise','item'},
	['Instant Reraise'] = {'Scapegoat','item'},
    ['Scapegoat'] = {'Super Reraiser','item'},
	['Super Reraiser'] = {'Revive Feather','item'},
	['Revive Feather'] = {'Rebirth Feather','item'},
	['Rebirth Feather'] = {'Reraise Ring','ring2'},
	['Reraise Ring'] = {'Reraise Earring','ear2'},
	['Reraise Earring'] = {'Reraise Hairpin','head'},
	['Reraise Hairpin'] = {'Wh. Rarab Cap +1','head'},
    ['Grape Daifuku'] = {'Oden','item'},
    ['Oden'] = {'Seafood Gratin','item'},
}

function user_unload()
	currentPC=windower.ffxi.get_player()

	if currentPC.main_job == "BRD" then
		send_command('sing off')
		send_command('lua u singer')
	elseif currentPC.main_job == "COR" or currentPC.sub_job == "COR" then
		send_command('lua u roller')
	elseif currentPC.main_job == "GEO" then
		send_command('lua u autogeo')
	elseif currentPC.main_job == "BLU" then
		send_command('lua u azuresets')
	elseif currentPC.main_job == "PUP" then
		send_command('lua u autocontrol')
	elseif currentPC.main_job == "RNG" then
		send_command('lua u hovershot')
	elseif currentPC.main_job == "DRK" then
		send_command('unbind @f7')
	end

	send_command('lua u dressup')
end

function check_shadows()
	if moving or data.areas.cities:contains(world.area) then return false end
	
	local spell_recasts = windower.ffxi.get_spell_recasts()
	local currentshadows = has_shadows()
	if player.main_job == 'NIN' then
		if currentshadows < 1  and state.AutoShadowMode.value then
			if spell_recasts[340] < spell_latency then
				windower.chat.input('/ma "Utsusemi: San" <me>')
				tickdelay = os.clock() + 1.8
				return true
			elseif spell_recasts[339] < spell_latency then
				windower.chat.input('/ma "Utsusemi: Ni" <me>')
				tickdelay = os.clock() + 1.8
				return true
			else
				return false
			end
		elseif currentshadows < 2 and state.AutoShadowMode.value then
			if spell_recasts[339] > spell_latency and spell_recasts[340] > spell_latency and spell_recasts[338] < spell_latency then
				windower.chat.input('/ma "Utsusemi: Ichi" <me>')
				tickdelay = os.clock() + 2
				return true
			end
		elseif player.hpp < 50 and currentshadows < 2 and state.AutoEmergencyShadowMode.value then
			if spell_recasts[340] < spell_latency then
				windower.chat.input('/ma "Utsusemi: San" <me>')
				tickdelay = os.clock() + 1.8
				return true
			elseif spell_recasts[339] < spell_latency then
				windower.chat.input('/ma "Utsusemi: Ni" <me>')
				tickdelay = os.clock() + 1.8
				return true
			else
				return false
			end
			return false
		end
	elseif player.sub_job == 'NIN' and not buffactive['SJ Restriction'] then
		if currentshadows < 1 and state.AutoShadowMode.value then
			if spell_recasts[339] < spell_latency then
				windower.chat.input('/ma "Utsusemi: Ni" <me>')
				tickdelay = os.clock() + 1.8
				return true
			else
				return false
			end
		elseif currentshadows < 2 and state.AutoShadowMode.value then
			if spell_recasts[339] > spell_latency and spell_recasts[338] < spell_latency then
				windower.chat.input('/ma "Utsusemi: Ichi" <me>')
				tickdelay = os.clock() + 2
				return true
			end
		elseif player.hpp < 50 and currentshadows < 1 and state.AutoEmergencyShadowMode.value then
			if spell_recasts[339] < spell_latency then
				windower.chat.input('/ma "Utsusemi: Ni" <me>')
				tickdelay = os.clock() + 1.8
				return true
			else
				return false
			end
			return false
		else
			return false
		end
	elseif currentshadows == 0 then
		if state.AutoShadowMode.value then
			if player.main_job == 'SAM' and windower.ffxi.get_ability_recasts()[133] < latency then
				windower.chat.input('/ja "Third Eye" <me>')
				tickdelay = os.clock() + 1.1
				return true
			elseif silent_can_use(679) and spell_recasts[679] < spell_latency and not buffactive['Blink'] and player.mp > res.spells[679].mp_cost then
				windower.chat.input('/ma "Occultation" <me>')
				tickdelay = os.clock() + 2
				return true
			elseif silent_can_use(53) and spell_recasts[53] < spell_latency and not buffactive['Blink'] and player.mp > res.spells[53].mp_cost then
				windower.chat.input('/ma "Blink" <me>')
				tickdelay = os.clock() + 2
				return true
			elseif player.sub_job == 'SAM' and windower.ffxi.get_ability_recasts()[133] < latency and not buffactive['SJ Restriction'] then
				windower.chat.input('/ja "Third Eye" <me>')
				tickdelay = os.clock() + 1.1
				return true
			else
				return false
			end
		elseif player.hpp < 50 and player.in_combat then
			if player.main_job == 'SAM' and windower.ffxi.get_ability_recasts()[133] < latency then
				windower.chat.input('/ja "Third Eye" <me>')
				tickdelay = os.clock() + 1.1
				return true
			elseif silent_can_use(679) and spell_recasts[679] < spell_latency and not buffactive['Blink'] and player.mp > res.spells[679].mp_cost and state.AutoEmergencyShadowMode.value then
				windower.chat.input('/ma "Occultation" <me>')
				tickdelay = os.clock() + 2
				return true
			elseif player.sub_job == 'SAM' and not buffactive['SJ Restriction'] and windower.ffxi.get_ability_recasts()[133] < latency then
				windower.chat.input('/ja "Third Eye" <me>')
				tickdelay = os.clock() + 1.1
				return true
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end


step_timer = 0

function check_steps_subjob()
	local abil_recasts = windower.ffxi.get_ability_recasts()
    
    if state.AutoBuffMode.value ~= 'Off' and not buffactive['SJ Restriction'] then
        if player.sub_job == 'DNC' and player.tp > 140 and not silent_check_amnesia() and os.clock() > step_timer and abil_recasts[220] < latency and player.status == 'Engaged' then
            windower.add_to_chat('[AutoStep] Using Box Step')
            windower.chat.input('/ja "Box Step" <t>')
            tickdelay = os.clock() + 3.5
            step_timer = os.clock() + 35
            return true
        else
            return false
        end
    else
        return false
    end
end


function getAngle(index)
    local P = windower.ffxi.get_mob_by_target('me') --get player
    local M = index and windower.ffxi.get_mob_by_id(index) or windower.ffxi.get_mob_by_target('t') --get target
    local delta = {Y = (P.y - M.y),X = (P.x - M.x)} --subtracts target pos from player pos
    local angleInDegrees = (math.atan2( delta.Y, delta.X) * 180 / math.pi)*-1 
    local mult = 10^0
    return math.floor(angleInDegrees * mult + 0.5) / mult
end

function default_zone_change(new_id,old_id)
	tickdelay = os.clock() + 10
	state.AutoBuffMode:reset()
	state.AutoSubMode:reset()
	state.AutoTrustMode:reset()
	state.AutoTankMode:reset()
	state.AutoRuneMode:reset()
	state.AutoFoodMode:reset()
	state.AutoWSMode:reset()
	state.AutoNukeMode:reset()
	state.AutoArts:reset()
	state.AutoCallPet:reset()
	state.AutoSambaMode:reset()
	--state.AutoShadowMode:reset()
	state.AutoJumpMode:reset()
	--Custom states
	state.AutoZergMode:reset()
	state.AutoWardMode:reset()
	state.AutoBPMode:reset()
	state.AutoAPMode:reset()
	state.AutoAvatarMode:reset()
	state.AutoArts:reset()
	state.AutoTankFull:reset()
	state.AutoSMNSCMode:reset()
	state.AutoOtherTargetWS:reset()
	state.AutoTPReductionMode:reset()
	--state.MaintainTenebrae:reset()
	if state.CraftingMode.value ~= 'None' then
		enable('main','sub','range','ammo','head','neck','lear','rear','body','hands','lring','rring','back','waist','legs','feet')
		state.CraftingMode:reset()
	end
	send_command('gs rh disable')
	state.RngHelper:reset()
	useItem = false
	useItemName = ''
	useItemSlot = ''
	lastincombat = false
	being_attacked = false
	
	if world.area:contains('Abyssea') or data.areas.proc:contains(world.area) then
		state.SkipProcWeapons:set('False')
	else
		state.SkipProcWeapons:reset()
	end
	
	-- PBW: Sel's default_zone_change (which this one replaces) also does these. in_town gates auto food,
	-- shadows, BST/PUP/SMN pet calls and Capacity; without this it stays true after a reload in town.
	if data.areas.cities:contains(world.area) then
		in_town = true
	else
		in_town = false
	end
	rolled_eleven = T{}
	silent_can_use_cache = {['/ma']={},['/ja']={},['/ws']={}}
	
	if state.DisplayMode.value then update_job_states()	end
end

--------------------------------------------------------------------------------------------------
-- Hoxne Ampulla (ammo). Enchantment: "Double Attack"+100% for 30 min; costs 1,000 gil per DA proc.
-- The effect ends if the ammo is unequipped or you zone, so the mode locks ammo (and empties range).
-- Toggle: //gs c toggle HoxneAmpulla
-- While the effect is up:
--   engaged sets use a .Hoxne subset when one exists (e.g. sets.engaged.DT.Hoxne, sets.engaged.Hoxne)
--   WS sets use a .Hoxne subset when one exists (e.g. sets.precast.WS['Savage Blade'].Hoxne, or .Acc.Hoxne)
-- There is no buff for it, so activation is read from the item-use action packet and timed (30 min).
--------------------------------------------------------------------------------------------------
state.HoxneAmpulla = M(false, 'Hoxne Ampulla')
hoxne_ampulla = {id = 22310, name = 'Hoxne Ampulla', duration = 1800, active_until = 0, refresh = false}

-- The lock needs a slot in Sel's disable priority list: above Doom/UseItem/Weapons, below Showset/User.
if disable_priority and not disable_priority:contains('Hoxne') then
	for i, priority in ipairs(disable_priority) do
		if priority == 'Showset' then
			table.insert(disable_priority, i, 'Hoxne')
			break
		end
	end
end

function hoxne_ampulla_active()
	return state.HoxneAmpulla.value and hoxne_ampulla.active_until > os.time()
		and player.equipment.ammo == hoxne_ampulla.name
end

function hoxne_ampulla_start()
	hoxne_ampulla.active_until = os.time() + hoxne_ampulla.duration
	hoxne_ampulla.refresh = true
end

function hoxne_ampulla_stop()
	if hoxne_ampulla.active_until > 0 then
		hoxne_ampulla.active_until = 0
		hoxne_ampulla.refresh = true
	end
end

function user_state_change(stateField, newValue, oldValue)
	if stateField ~= 'Hoxne Ampulla' then return end
	if newValue then
		if player.main_job == 'BRD' then
			add_to_chat(123, 'Hoxne Ampulla: not used on BRD (it would remove the instrument). Mode left off.')
			state.HoxneAmpulla:reset()
			return
		elseif player.main_job == 'COR' or player.main_job == 'RNG' then
			add_to_chat(167, 'Hoxne Ampulla: '..player.main_job..' range slot is locked empty, so no ranged attacks or ranged WS until you turn this off.')
		end
		internal_disable_set({ammo=hoxne_ampulla.name, range=empty}, 'Hoxne')
	else
		internal_enable_set('Hoxne')
		hoxne_ampulla_stop()
	end
	hoxne_ampulla_label()
	send_command('gs c update')
end

-- Engaged subsets: put 'Hoxne' first so sets.engaged.X.Hoxne.AM falls back to sets.engaged.X.Hoxne.
hoxne_base_update_melee_groups = hoxne_base_update_melee_groups or update_melee_groups
function update_melee_groups()
	hoxne_base_update_melee_groups()
	if hoxne_ampulla_active() then
		local groups = {}
		for _, group in ipairs(classes.CustomMeleeGroups) do groups[#groups+1] = group end
		classes.CustomMeleeGroups:clear()
		classes.CustomMeleeGroups:append('Hoxne')
		for _, group in ipairs(groups) do classes.CustomMeleeGroups:append(group) end
	end
end

-- WS subsets: runs after the WS set is chosen and before job/default post-precast (obi, TH, Capacity).
-- Follows Sel's breadcrumbs to the exact set it picked and uses that set's .Hoxne; if the job equipped
-- its own WS set (no breadcrumbs), falls back to sets.precast.WS[ws][mode].Hoxne or [ws].Hoxne.
function user_post_precast(spell, spellMap, eventArgs)
	if spell.type ~= 'WeaponSkill' or not hoxne_ampulla_active() then return end
	local hoxneSet
	local crumbs = mote_vars and mote_vars.set_breadcrumbs
	if crumbs and crumbs[1] == 'sets' then
		local node = sets
		for i, key in ipairs(crumbs) do
			if i > 1 then node = node and node[key] end
		end
		hoxneSet = node and node.Hoxne
	end
	if not hoxneSet then
		local wsSet = sets.precast.WS[spell.english] or sets.precast.WS
		local mode = state.WeaponskillMode.value
		hoxneSet = (wsSet[mode] and wsSet[mode].Hoxne) or wsSet.Hoxne
	end
	if hoxneSet then equip(hoxneSet) end
end

-- Effect start: item-use packet (also catches use from the inventory menu), plus aftercast as a backup.
windower.raw_register_event('action', function(act)
	if act.category == 5 and player and act.actor_id == player.id and act.param == hoxne_ampulla.id then
		hoxne_ampulla_start()
	end
end)

function user_post_aftercast(spell, spellMap, eventArgs)
	if spell.english == hoxne_ampulla.name and not spell.interrupted then
		hoxne_ampulla_start()
	end
end

function user_zone_change(new_id, old_id)
	hoxne_ampulla_stop()
end

-- Keeps the effect up while engaged out of town; same approach Sel uses for capacity rings.
function user_tick()
	if not state.HoxneAmpulla.value then return false end

	if hoxne_ampulla.active_until > 0 and (os.time() >= hoxne_ampulla.active_until or player.equipment.ammo ~= hoxne_ampulla.name) then
		hoxne_ampulla_stop()
	end

	if hoxne_ampulla.refresh then
		hoxne_ampulla.refresh = false
		update_melee_groups()
		hoxne_ampulla_label()
		if state.DisplayMode.value then update_job_states() end
		send_command('gs c update')
		add_tick_delay(1)
		return true
	end

	if hoxne_ampulla.active_until > 0 or player.status ~= 'Engaged' or data.areas.cities:contains(world.area) then
		return false
	end

	if player.equipment.ammo == hoxne_ampulla.name then
		local item = get_usable_item(hoxne_ampulla.name)
		if item and item.usable then
			windower.chat.input('/item "'..hoxne_ampulla.name..'" <me>')
			add_tick_delay(3)
			return true
		end
	end
	return false
end

-- New Display functions, needs to come after globals for user settings.
include('Sel-Display.lua')

-- Hoxne Ampulla on the display bar (every job): "Hoxne" while the mode is on, "Hoxne: Active" while the effect is up.
function hoxne_ampulla_label()
	display.labels = display.labels or {}
	display.labels.HoxneAmpulla = hoxne_ampulla.active_until > os.time() and 'Hoxne: Active' or 'Hoxne'
end

-- Runs after job_setup/user_setup, i.e. after each job's init_job_states() has built the display list.
-- (Sel-Include loads Sel-Display again after this file, so init_job_states itself can't be wrapped here.)
function extra_user_setup()
	if type(stateBool) ~= 'table' then return end
	for _, name in ipairs(stateBool) do
		if name == 'HoxneAmpulla' then return end
	end
	table.insert(stateBool, 'HoxneAmpulla')
	hoxne_ampulla_label()
	if state.DisplayMode.value then update_job_states() end
end

-- PBW AutoMovingMode hook (Sel-Include's prerender tick calls default_tick_moving when
-- AutoMovingMode is on; nothing defined it, so auto-WS never fired while moving).
-- Weapon skill while moving; check_ws still needs engaged, TP and melee range.
-- Standing still is unchanged: the normal tick's default_tick handles it after the job's own checks.
function default_tick_moving()
	if moving and check_ws() then return true end
	return false
end
