-------------------------------------------------------------------------------------------------------------------
-- PBW compatibility shims.
-- Functions that Selindrile removed upstream but that PBW job files (data/*.lua) still call.
-- Remove an entry once no job file uses it anymore (each job is moved onto Sel's current version over time).
-------------------------------------------------------------------------------------------------------------------

if not item_name_to_id then
	function item_name_to_id(name)
		if name == nil or name == 'empty' then
			return 22299
		else
			return (player.inventory[name] or player.wardrobe[name] or player.wardrobe2[name] or player.wardrobe3[name] or player.wardrobe4[name] or player.wardrobe5[name] or player.wardrobe6[name] or player.wardrobe7[name] or player.wardrobe8[name] or {id=nil}).id
		end
	end
end

-- Used by SCH, BLM, GEO, WHM, RDM, NIN, SMN job files.
if not get_spell_table_by_name then
	function get_spell_table_by_name(spell_name)
		for k in pairs(res.spells) do
			if res.spells[k][language] == spell_name then
				return res.spells[k]
			end
		end
		return false
	end
end

-- Used by WAR, SAM, PLD, DRK, RUN, DRG job files.
if not main_weapon_is_one_handed then
	function main_weapon_is_one_handed()
		if player.equipment.main == nil or player.equipment.main == 'empty' then return false end
		local id = item_name_to_id(player.equipment.main)
		return (id and res.items[id] and data.skills.one_handed_combat:contains(res.items[id].skill)) or false
	end
end

-- PBW: which weapons MaintainAftermath holds TP for. Default: mythic weapons only (PBW behavior).
-- 'gs c toggle PrimeAftermath' (or 'gs c set PrimeAftermath on/off') switches to Sel's list, which adds Prime weapons.
if not aftermath_weapon_list then
	function aftermath_weapon_list()
		if state.PrimeAftermath and state.PrimeAftermath.value then
			return data.equipment.aftermath_weapons
		end
		return data.equipment.mythic_weapons
	end
end
