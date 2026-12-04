local E, L = unpack(ElvUI)
local _G = _G
local DT = E:GetModule("DataTexts")
local STATS = {
	LE_UNIT_STAT_STRENGTH = _G.LE_UNIT_STAT_STRENGTH,
	LE_UNIT_STAT_AGILITY = _G.LE_UNIT_STAT_AGILITY,
	LE_UNIT_STAT_STAMINA = _G.LE_UNIT_STAT_STAMINA,
	LE_UNIT_STAT_INTELLECT = _G.LE_UNIT_STAT_INTELLECT,
	STAT_CATEGORY_ATTRIBUTES = _G.STAT_CATEGORY_ATTRIBUTES,
	STAT_CATEGORY_ENHANCEMENTS = _G.STAT_CATEGORY_ENHANCEMENTS,
	STAT_CATEGORY_MELEE = _G.STAT_CATEGORY_MELEE,
	STAT_CATEGORY_RANGED = _G.STAT_CATEGORY_RANGED,
	STAT_CATEGORY_SPELL = _G.STAT_CATEGORY_SPELL,
	STAT_CATEGORY_DEFENSE = _G.STAT_CATEGORY_DEFENSE,
	STAT_CATEGORY_RESISTANCE = _G.STAT_CATEGORY_RESISTANCE,
	ATTACK_POWER = _G.ATTACK_POWER,
	HIT = _G.HIT,
	CRIT_ABBR = _G.CRIT_ABBR,
	STAT_HASTE = _G.STAT_HASTE,
	STAT_MASTERY = _G.STAT_MASTERY,
	STAT_VERSATILITY = _G.STAT_VERSATILITY,
	DEFENSE = _G.DEFENSE,
	STAT_AVOIDANCE = _G.STAT_AVOIDANCE,
	NOT_APPLICABLE = _G.NOT_APPLICABLE,
}

local statLabels = {
	[1] = _G.SPELL_STAT1_NAME..":",
	[2] = _G.SPELL_STAT2_NAME..":",
	[3] = _G.SPELL_STAT3_NAME..":",
	[4] = _G.SPELL_STAT4_NAME..":",
	[5] = _G.SPELL_STAT5_NAME..":",
}
local spellSchoolLabels = {
	[2] = "  ".._G.DAMAGE_SCHOOL2..":",
	[3] = "  ".._G.DAMAGE_SCHOOL3..":",
	[4] = "  ".._G.DAMAGE_SCHOOL4..":",
	[5] = "  ".._G.DAMAGE_SCHOOL5..":",
	[6] = "  ".._G.DAMAGE_SCHOOL6..":",
	[7] = "  ".._G.DAMAGE_SCHOOL7..":",
}
local spellSchoolDamage = {}
local LABELS = {
	MELEE_ATTACK_POWER = _G.MELEE_ATTACK_POWER..":",
	RANGED_ATTACK_POWER = _G.RANGED_ATTACK_POWER..":",
	STAT_SPELLPOWER = _G.STAT_SPELLPOWER..":",
	STAT_SPELLHEALING = _G.STAT_SPELLHEALING..":",
	HIT_MELEE = _G.ITEM_MOD_HIT_MELEE_RATING_SHORT..":",
	HIT_RANGED = _G.ITEM_MOD_HIT_RANGED_RATING_SHORT..":",
	HIT_SPELL = _G.ITEM_MOD_HIT_SPELL_RATING_SHORT..":",
	STAT_CRITICAL_STRIKE = _G.STAT_CRITICAL_STRIKE..":",
	STAT_HASTE = STATS.STAT_HASTE..":",
	STAT_MASTERY = STATS.STAT_MASTERY..":",
	STAT_VERSATILITY = STATS.STAT_VERSATILITY..":",
	STAT_EXPERTISE = _G.STAT_EXPERTISE..":",
	ARMOR_PEN = _G.ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT..":",
	SPELL_PEN = _G.ITEM_MOD_SPELL_PENETRATION_SHORT..":",
	STAT_AVOIDANCE = STATS.STAT_AVOIDANCE..":",
	STAT_LIFESTEAL = _G.STAT_LIFESTEAL..":",
	STAT_SPEED = _G.STAT_SPEED..":",
	STAT_MOVEMENT_SPEED = _G.STAT_MOVEMENT_SPEED..":",
	STAT_ARMOR = _G.STAT_ARMOR..":",
	DEFENSE = STATS.DEFENSE..":",
	STAT_DODGE = _G.STAT_DODGE..":",
	STAT_PARRY = _G.STAT_PARRY..":",
	STAT_BLOCK = _G.STAT_BLOCK..":",
	STAT_STAGGER = E.Retail and _G.STAT_STAGGER..":" or nil,
	STAT_RESILIENCE = _G.STAT_RESILIENCE..":",
	STAT_PVP_POWER = _G.STAT_PVP_POWER..":",
	MANA_REGEN = _G.MANA_REGEN..":",
	MANA_REGEN_COMBAT = _G.MANA_REGEN_COMBAT..":",
	STAT_ENERGY_REGEN = _G.STAT_ENERGY_REGEN..":",
	STAT_FOCUS_REGEN = _G.STAT_FOCUS_REGEN..":",
	STAT_RUNE_REGEN = _G.STAT_RUNE_REGEN..":",
	FIRE_RES = _G.DAMAGE_SCHOOL3..":",
	NATURE_RES = _G.DAMAGE_SCHOOL4..":",
	FROST_RES = _G.DAMAGE_SCHOOL5..":",
	SHADOW_RES = _G.DAMAGE_SCHOOL6..":",
	ARCANE_RES = _G.DAMAGE_SCHOOL7..":",
}

local GetCombatRating = _G.GetCombatRating
local GetCombatRatingBonus = _G.GetCombatRatingBonus
local GetSpellBonusDamage = _G.GetSpellBonusDamage
local GetVersatilityBonus = _G.GetVersatilityBonus
local GetMasteryEffect = _G.GetMasteryEffect
local GetSpellBonusHealing = _G.GetSpellBonusHealing
local UnitAttackPower = _G.UnitAttackPower
local UnitRangedAttackPower = _G.UnitRangedAttackPower
local stringformat = _G.string.format
local mathmax = _G.math.max
local mathfloor = _G.math.floor
local mathabs = _G.math.abs
local UnitStat = _G.UnitStat
local GetHaste = _G.GetHaste
local GetCritChance = _G.GetCritChance
local GetAvoidance = _G.GetAvoidance
local GetLifesteal = _G.GetLifesteal
local GetSpeed = _G.GetSpeed
local GetSpellCritChance = _G.GetSpellCritChance
local GetRangedCritChance = _G.GetRangedCritChance
local GetExpertise = _G.GetExpertise
local GetExpertisePercent = _G.GetExpertisePercent
local GetArmorPenetration = _G.GetArmorPenetration
local GetMeleeHaste = _G.GetMeleeHaste
local GetRangedHaste = _G.GetRangedHaste
local UnitSpellHaste = _G.UnitSpellHaste
local UnitLevel = _G.UnitLevel
local GetHitModifier = _G.GetHitModifier
local GetRangedHitModifier = _G.GetRangedHitModifier
local GetSpellHitModifier = _G.GetSpellHitModifier
local GetSpellPenetration = _G.GetSpellPenetration
local GetBlockChance = _G.GetBlockChance
local GetParryChance = _G.GetParryChance
local GetDodgeChance = _G.GetDodgeChance
local UnitArmor = _G.UnitArmor
local GetManaRegen = _G.GetManaRegen
local GetPowerRegen = _G.GetPowerRegen
local GetRuneCooldown = _G.GetRuneCooldown
local UnitPowerType = _G.UnitPowerType
local UnitPowerMax = _G.UnitPowerMax
local UnitResistance = _G.UnitResistance
local GetUnitSpeed = _G.GetUnitSpeed
local IsSwimming = _G.IsSwimming
local IsFlying = _G.IsFlying
local GetGlidingInfo = E.Modern and _G.C_PlayerInfo.GetGlidingInfo
local GetStaggerPercentage = E.Retail and _G.C_PaperDollInfo.GetStaggerPercentage
local GetModResilienceDamageReduction = _G.GetModResilienceDamageReduction
local GetPvpPowerDamage = _G.GetPvpPowerDamage
local GetPvpPowerHealing = _G.GetPvpPowerHealing
local canaccessvalue = _G.canaccessvalue
local UnitDefense = _G.UnitDefense or _G.UnitDefenseSkill
local BreakUpLargeNumbers = _G.BreakUpLargeNumbers
local AbbreviateNumbers = _G.AbbreviateNumbers

local mp5AbbrevConfig = E.Modern and {
	breakpointData = {
		{
			breakpoint = 0,
			abbreviation = "",
			fractionDivisor = 1,
			significandDivisor = 0.2,
			abbreviationIsGlobal = false,
		},
	},
}
local speedAbbrevConfig = E.Modern and {
	breakpointData = {
		{
			breakpoint = 0,
			abbreviation = "",
			fractionDivisor = 1,
			significandDivisor = _G.BASE_MOVEMENT_SPEED * 0.01,
			abbreviationIsGlobal = false,
		},
	},
}

local invBaseSpeed = 100 / _G.BASE_MOVEMENT_SPEED
local versatilityLabel = E:ShortenString(STATS.STAT_VERSATILITY, 4)
local dodgeLabel = E:ShortenString(_G.DODGE, 5)
local armorLabel = E:ShortenString(_G.ARMOR, 5)
local defenseLabel = E:ShortenString(STATS.DEFENSE, 3)
local avoidanceLabel = E:ShortenString(STATS.STAT_AVOIDANCE, 5)

--prebuild format strings on valuecolor changes to avoid allocations per update
local cachedHex, naText
local tooltipNumFormat, tooltipPctFormat, tooltipFloatFormat, tooltipSecFormat, tooltipSpeedFormat, tooltipSpeedStrFormat, tooltipVersFormat, tooltipExpFormat, tooltipResilFormat, tooltipBreakdownFormat
local stat1Format, stat1HasteNA
local stat2Format, stat2SecondNA
local stat3Format, stat3ClassicFormat

local function ValueColorUpdate(_, hex)
	if cachedHex == hex then return end
	cachedHex = hex
	naText = hex..STATS.NOT_APPLICABLE.."|r"

	tooltipNumFormat = hex.."%s|r"
	tooltipPctFormat = hex.."%.2f%%|r"
	tooltipFloatFormat = hex.."%.2f|r"
	tooltipSecFormat = hex.."%.2fs|r"
	tooltipSpeedFormat = hex.."%.0f%%|r"
	tooltipSpeedStrFormat = hex.."%s%%|r"
	tooltipVersFormat = hex.."%.2f%% / %.2f%%|r"
	tooltipExpFormat = hex.."%d (%.2f%%)|r"
	tooltipResilFormat = hex.."%s (%.2f%%)|r"
	tooltipBreakdownFormat = hex.."%s|r (|cffFFFFFF%s|r + |cff09ff00%s|r - |cfff44336%s|r)"

	local critPrefix = STATS.CRIT_ABBR..": "..hex
	local hastePrefix = "|r "..STATS.STAT_HASTE..": "..hex
	stat1Format = critPrefix.."%.1f%%"..hastePrefix.."%.1f%%|r"
	stat1HasteNA = critPrefix.."%.1f%%"..hastePrefix.."%s|r"

	if E.Retail then
		local masteryPrefix = STATS.STAT_MASTERY..": "..hex
		local versPrefix = "|r "..versatilityLabel..": "..hex
		stat2Format = masteryPrefix.."%.2f%%"..versPrefix.."%.1f%%|r"
		stat2SecondNA = masteryPrefix.."%.2f%%"..versPrefix.."%s|r"
	elseif E.Mists then
		stat2Format = STATS.STAT_MASTERY..": "..hex.."%.2f%%|r "..STATS.HIT..": "..hex.."%.1f%%|r"
	else
		local powerPrefix = STATS.ATTACK_POWER..": "..hex
		local hitPrefix = "|r "..STATS.HIT..": "..hex
		stat2Format = powerPrefix.."%s"..hitPrefix.."%.1f%%|r"
		stat2SecondNA = powerPrefix.."%s"..hitPrefix.."%s|r"
	end

	if E.Modern then
		local armorPrefix = armorLabel..": "..hex
		local dodgePrefix = "|r "..dodgeLabel..": "..hex
		stat3Format = armorPrefix.."%s"..dodgePrefix.."%.2f%%|r"
	else
		stat3ClassicFormat = avoidanceLabel..": "..hex.."%.2f%%|r "..defenseLabel..": "..hex.."%d|r"
	end
end

--primary stat and combat type cache
local classPrimaryStat = {
	WARRIOR = STATS.LE_UNIT_STAT_STRENGTH,
	DEATHKNIGHT = STATS.LE_UNIT_STAT_STRENGTH,
	HUNTER = STATS.LE_UNIT_STAT_AGILITY,
	ROGUE = STATS.LE_UNIT_STAT_AGILITY,
	MAGE = STATS.LE_UNIT_STAT_INTELLECT,
	WARLOCK = STATS.LE_UNIT_STAT_INTELLECT,
	PRIEST = STATS.LE_UNIT_STAT_INTELLECT,
	EVOKER = STATS.LE_UNIT_STAT_INTELLECT,
}
local classCombatType = {
	HUNTER = "RANGED",
	WARRIOR = "MELEE",
	ROGUE = "MELEE",
	DEATHKNIGHT = "MELEE",
	MAGE = "SPELL",
	WARLOCK = "SPELL",
}
local fixedPrimaryStat = classPrimaryStat[E.myclass]
local fixedCombatType = classCombatType[E.myclass]

local cachedPrimarySpecID, cachedPrimaryStat, lastPrimaryStat
local function GetPrimaryStat()
	if fixedPrimaryStat then
		return fixedPrimaryStat
	end

	local specID = ElvUI_EltreumUI.Spec
	if specID == 0 then
		specID = ElvUI_EltreumUI:UpdateSpec()
	end
	if specID ~= 0 then
		if specID == cachedPrimarySpecID then
			return cachedPrimaryStat
		end
		local primary
		if E.myclass == "PALADIN" then
			primary = (specID == 65) and STATS.LE_UNIT_STAT_INTELLECT or STATS.LE_UNIT_STAT_STRENGTH
		elseif E.myclass == "SHAMAN" then
			primary = (specID == 263) and STATS.LE_UNIT_STAT_AGILITY or STATS.LE_UNIT_STAT_INTELLECT
		elseif E.myclass == "DRUID" then
			primary = (specID == 103 or specID == 104) and STATS.LE_UNIT_STAT_AGILITY or STATS.LE_UNIT_STAT_INTELLECT
		elseif E.myclass == "MONK" then
			primary = (specID == 270) and STATS.LE_UNIT_STAT_INTELLECT or STATS.LE_UNIT_STAT_AGILITY
		elseif E.myclass == "DEMONHUNTER" then
			primary = (specID == 1480) and STATS.LE_UNIT_STAT_INTELLECT or STATS.LE_UNIT_STAT_AGILITY
		end
		cachedPrimarySpecID = specID
		cachedPrimaryStat = primary
		return primary
	end

	--fallback when unspecialized or no talents spent yet
	local _, strength = UnitStat("player", STATS.LE_UNIT_STAT_STRENGTH)
	local _, agility = UnitStat("player", STATS.LE_UNIT_STAT_AGILITY)
	local _, intellect = UnitStat("player", STATS.LE_UNIT_STAT_INTELLECT)
	if not E.Modern or (canaccessvalue(strength) and canaccessvalue(agility) and canaccessvalue(intellect)) then
		local primary
		if strength > agility and strength > intellect then
			primary = STATS.LE_UNIT_STAT_STRENGTH
		elseif agility > strength and agility > intellect then
			primary = STATS.LE_UNIT_STAT_AGILITY
		elseif intellect > strength and intellect > agility then
			primary = STATS.LE_UNIT_STAT_INTELLECT
		elseif E.myclass == "PALADIN" then
			primary = STATS.LE_UNIT_STAT_STRENGTH
		elseif E.myclass == "MONK" or E.myclass == "DEMONHUNTER" then
			primary = STATS.LE_UNIT_STAT_AGILITY
		else
			primary = STATS.LE_UNIT_STAT_INTELLECT
		end
		lastPrimaryStat = primary
		return primary
	end

	if lastPrimaryStat then
		return lastPrimaryStat
	elseif E.myclass == "PALADIN" then
		return STATS.LE_UNIT_STAT_STRENGTH
	elseif E.myclass == "MONK" or E.myclass == "DEMONHUNTER" then
		return STATS.LE_UNIT_STAT_AGILITY
	end
	return STATS.LE_UNIT_STAT_INTELLECT
end

local cachedCombatSpecID, cachedCombatType
local function GetCombatStatType()
	if fixedCombatType then
		return fixedCombatType
	end

	local specID = ElvUI_EltreumUI.Spec
	if specID == 0 then
		specID = ElvUI_EltreumUI:UpdateSpec()
	end
	if specID ~= 0 then
		if specID == cachedCombatSpecID then
			return cachedCombatType
		end
		local combatType
		if E.myclass == "PRIEST" then
			combatType = (specID == 258) and "SPELL" or "HEAL"
		elseif E.myclass == "PALADIN" then
			combatType = (specID == 65) and "HEAL" or "MELEE"
		elseif E.myclass == "SHAMAN" then
			combatType = (specID == 263 and "MELEE") or (specID == 264 and "HEAL") or "SPELL"
		elseif E.myclass == "DRUID" then
			combatType = ((specID == 103 or specID == 104) and "MELEE") or (specID == 105 and "HEAL") or "SPELL"
		elseif E.myclass == "MONK" then
			combatType = (specID == 270) and "HEAL" or "MELEE"
		end
		cachedCombatSpecID = specID
		cachedCombatType = combatType
		return combatType
	end

	if E.myclass == "PRIEST" then
		return "HEAL"
	elseif E.myclass == "PALADIN" then
		return (GetPrimaryStat() == STATS.LE_UNIT_STAT_INTELLECT) and "HEAL" or "MELEE"
	elseif E.myclass == "SHAMAN" or E.myclass == "DRUID" then
		return (GetPrimaryStat() == STATS.LE_UNIT_STAT_INTELLECT) and "SPELL" or "MELEE"
	end
	return "MELEE"
end

--stat helpers
local function FormatStatNumber(value)
	if E.Modern then
		return BreakUpLargeNumbers(value)
	end
	return (value >= 1000 or value <= -1000) and BreakUpLargeNumbers(value) or value
end

local function FormatShortStatNumber(value)
	return E.Modern and E:AbbreviateNumbers(value, E.Abbreviate.short) or E:ShortValue(value)
end

local lastRetailUseSpellCrit
local function GetRetailCrit()
	local crit = GetCritChance()
	local spellCrit = GetSpellCritChance()
	if canaccessvalue(crit) and canaccessvalue(spellCrit) then
		lastRetailUseSpellCrit = spellCrit > crit
	end
	if lastRetailUseSpellCrit ~= nil then
		return lastRetailUseSpellCrit and spellCrit or crit
	end
	local statType = GetCombatStatType()
	return (statType == "SPELL" or statType == "HEAL") and spellCrit or crit
end

local lastRetailUseRangedHaste
local function GetRetailHaste()
	local haste = GetHaste()
	local rangedHaste = GetRangedHaste()
	if canaccessvalue(haste) and canaccessvalue(rangedHaste) then
		lastRetailUseRangedHaste = rangedHaste > haste
	end
	return lastRetailUseRangedHaste and rangedHaste or haste
end

local function GetTotalAttackPower(ranged)
	local basePower, posBuff, negBuff = (ranged and UnitRangedAttackPower or UnitAttackPower)("player")
	if E.Modern and (not canaccessvalue(basePower) or not canaccessvalue(posBuff) or not canaccessvalue(negBuff)) then
		return
	end
	return basePower + posBuff + negBuff
end

local function GetBestSpellDamage()
	local maxDamage
	for i = 2, 7 do
		local schoolDamage = GetSpellBonusDamage(i)
		if E.Modern and not canaccessvalue(schoolDamage) then
			return
		elseif not maxDamage or schoolDamage > maxDamage then
			maxDamage = schoolDamage
		end
	end
	return maxDamage
end

local function GetHitValue(statType)
	if E.Classic then
		return (statType == "SPELL") and GetSpellHitModifier() or GetHitModifier()
	end
	local rating, hitMod
	if statType == "RANGED" then
		rating = GetCombatRatingBonus(7)
		hitMod = (E.Forever and GetRangedHitModifier or GetHitModifier)()
	elseif statType == "SPELL" then
		rating = GetCombatRatingBonus(8)
		hitMod = GetSpellHitModifier()
	else
		rating = GetCombatRatingBonus(6)
		hitMod = GetHitModifier()
	end
	if E.Modern and (not canaccessvalue(rating) or not canaccessvalue(hitMod)) then
		return
	end
	return rating + hitMod
end

local function GetTotalRangedHaste()
	if E.Forever then
		local baseHaste, ammoHaste = GetRangedHaste()
		if not canaccessvalue(baseHaste) or not canaccessvalue(ammoHaste) then
			return
		end
		return baseHaste + (ammoHaste or 0)
	end
	return GetRangedHaste()
end

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------stats datatext
--tooltip helpers
local function AddUnitStatLine(statIndex, showBreakdown)
	local basestat, currentstat, statbuff, statnerf = UnitStat("player", statIndex)
	local label = statLabels[statIndex]
	if showBreakdown and (not E.Modern or (canaccessvalue(basestat) and canaccessvalue(currentstat) and canaccessvalue(statbuff) and canaccessvalue(statnerf))) then
		DT.tooltip:AddDoubleLine(label, stringformat(tooltipBreakdownFormat, FormatStatNumber(currentstat), FormatStatNumber(basestat - statbuff - statnerf), FormatStatNumber(statbuff), FormatStatNumber(mathabs(statnerf))), 1, 1, 1)
	else
		DT.tooltip:AddDoubleLine(label, stringformat(tooltipNumFormat, FormatStatNumber(currentstat)), 1, 1, 1)
	end
end

local function AddNumberLine(label, value)
	DT.tooltip:AddDoubleLine(label, stringformat(tooltipNumFormat, FormatStatNumber(value)), 1, 1, 1)
end

local function AddPercentLine(label, value)
	DT.tooltip:AddDoubleLine(label, stringformat(tooltipPctFormat, value), 1, 1, 1)
end

local function AddOptionalNumberLine(label, value)
	if value then
		AddNumberLine(label, value)
	else
		DT.tooltip:AddDoubleLine(label, naText, 1, 1, 1)
	end
end

local function AddOptionalPercentLine(label, value)
	if value then
		AddPercentLine(label, value)
	else
		DT.tooltip:AddDoubleLine(label, naText, 1, 1, 1)
	end
end

local cachedHasMana
local function AddResourceRegenLines()
	local powerType = UnitPowerType("player")
	local maxMana = UnitPowerMax("player", 0)
	if not E.Modern or canaccessvalue(maxMana) then
		cachedHasMana = maxMana > 0
	end
	if cachedHasMana or powerType == 0 then
		local baseRegen, combatRegen = GetManaRegen()
		if not E.Modern or (canaccessvalue(baseRegen) and canaccessvalue(combatRegen)) then
			baseRegen = mathfloor(baseRegen * 5)
			combatRegen = mathfloor(combatRegen * 5)
			if E.Retail then
				AddNumberLine(LABELS.MANA_REGEN, combatRegen)
			else
				AddNumberLine(LABELS.MANA_REGEN, baseRegen)
				AddNumberLine(LABELS.MANA_REGEN_COMBAT, combatRegen)
			end
		elseif E.Retail then
			DT.tooltip:AddDoubleLine(LABELS.MANA_REGEN, stringformat(tooltipNumFormat, AbbreviateNumbers(combatRegen, mp5AbbrevConfig)), 1, 1, 1)
		else
			DT.tooltip:AddDoubleLine(LABELS.MANA_REGEN, stringformat(tooltipNumFormat, AbbreviateNumbers(baseRegen, mp5AbbrevConfig)), 1, 1, 1)
			DT.tooltip:AddDoubleLine(LABELS.MANA_REGEN_COMBAT, stringformat(tooltipNumFormat, AbbreviateNumbers(combatRegen, mp5AbbrevConfig)), 1, 1, 1)
		end
	end
	if powerType == 3 then
		DT.tooltip:AddDoubleLine(LABELS.STAT_ENERGY_REGEN, stringformat(tooltipFloatFormat, GetPowerRegen()), 1, 1, 1)
	elseif powerType == 2 then
		DT.tooltip:AddDoubleLine(LABELS.STAT_FOCUS_REGEN, stringformat(tooltipFloatFormat, GetPowerRegen()), 1, 1, 1)
	end
	if E.myclass == "DEATHKNIGHT" then
		local _, runeDuration = GetRuneCooldown(1)
		DT.tooltip:AddDoubleLine(LABELS.STAT_RUNE_REGEN, stringformat(tooltipSecFormat, runeDuration), 1, 1, 1)
	end
end

local function AddMovementSpeedLine()
	local _, runSpeed, flightSpeed, swimSpeed = GetUnitSpeed("player")
	local speed = runSpeed
	local isGliding, forwardSpeed
	if E.Modern then
		isGliding, _, forwardSpeed = GetGlidingInfo()
	end
	if IsSwimming() then
		speed = swimSpeed
	elseif isGliding then
		speed = forwardSpeed
	elseif IsFlying() then
		speed = flightSpeed
	end
	if not E.Modern or canaccessvalue(speed) then
		DT.tooltip:AddDoubleLine(LABELS.STAT_MOVEMENT_SPEED, stringformat(tooltipSpeedFormat, speed * invBaseSpeed), 1, 1, 1)
	else
		DT.tooltip:AddDoubleLine(LABELS.STAT_MOVEMENT_SPEED, stringformat(tooltipSpeedStrFormat, AbbreviateNumbers(speed, speedAbbrevConfig)), 1, 1, 1)
	end
end

local function AddSpellDamageLines()
	local minDamage
	for i = 2, 7 do
		local schoolDamage = GetSpellBonusDamage(i)
		if E.Modern and not canaccessvalue(schoolDamage) then
			DT.tooltip:AddDoubleLine(LABELS.STAT_SPELLPOWER, naText, 1, 1, 1)
			return
		end
		spellSchoolDamage[i] = schoolDamage
		if not minDamage or schoolDamage < minDamage then
			minDamage = schoolDamage
		end
	end
	AddNumberLine(LABELS.STAT_SPELLPOWER, minDamage)
	for i = 2, 7 do
		if spellSchoolDamage[i] ~= minDamage then
			AddNumberLine(spellSchoolLabels[i], spellSchoolDamage[i])
		end
	end
end

local function EltruismStatsDatatextOnEnter()
	local primaryStat = GetPrimaryStat()

	DT.tooltip:ClearLines()

	if E.Retail then
		local versRatingDmg, versBonusDmg = GetCombatRatingBonus(29), GetVersatilityBonus(29)
		local versRatingDef, versBonusDef = GetCombatRatingBonus(31), GetVersatilityBonus(31)
		local _, effectiveArmor = UnitArmor("player")

		--attributes
		DT.tooltip:AddLine(STATS.STAT_CATEGORY_ATTRIBUTES)
		AddUnitStatLine(primaryStat, false)
		AddUnitStatLine(STATS.LE_UNIT_STAT_STAMINA, false)
		AddNumberLine(LABELS.STAT_ARMOR, effectiveArmor)
		if E.myclass == "MONK" and ElvUI_EltreumUI.Spec == 268 then
			AddPercentLine(LABELS.STAT_STAGGER, GetStaggerPercentage("player"))
		end
		AddResourceRegenLines()

		--enhancements
		DT.tooltip:AddLine(" ")
		DT.tooltip:AddLine(STATS.STAT_CATEGORY_ENHANCEMENTS)
		AddPercentLine(LABELS.STAT_CRITICAL_STRIKE, GetRetailCrit())
		AddPercentLine(LABELS.STAT_HASTE, GetRetailHaste())
		AddPercentLine(LABELS.STAT_MASTERY, GetMasteryEffect())
		if canaccessvalue(versRatingDmg) and canaccessvalue(versBonusDmg) and canaccessvalue(versRatingDef) and canaccessvalue(versBonusDef) then
			DT.tooltip:AddDoubleLine(LABELS.STAT_VERSATILITY, stringformat(tooltipVersFormat, versRatingDmg + versBonusDmg, versRatingDef + versBonusDef), 1, 1, 1)
		else
			DT.tooltip:AddDoubleLine(LABELS.STAT_VERSATILITY, naText, 1, 1, 1)
		end
		AddPercentLine(LABELS.STAT_AVOIDANCE, GetAvoidance())
		AddPercentLine(LABELS.STAT_LIFESTEAL, GetLifesteal())
		AddPercentLine(LABELS.STAT_SPEED, GetSpeed())
		AddMovementSpeedLine()

		--defense
		DT.tooltip:AddLine(" ")
		DT.tooltip:AddLine(STATS.STAT_CATEGORY_DEFENSE)
		AddPercentLine(LABELS.STAT_DODGE, GetDodgeChance())
		AddPercentLine(LABELS.STAT_PARRY, GetParryChance())
		AddPercentLine(LABELS.STAT_BLOCK, GetBlockChance())
	else
		local spellCrit = E.Modern and GetSpellCritChance() or mathmax(GetSpellCritChance(2), GetSpellCritChance(3), GetSpellCritChance(4), GetSpellCritChance(5), GetSpellCritChance(6), GetSpellCritChance(7))
		local _, effectiveArmor = UnitArmor("player")

		--attributes
		DT.tooltip:AddLine(STATS.STAT_CATEGORY_ATTRIBUTES)
		for i = 1, 5 do
			AddUnitStatLine(i, i == primaryStat)
		end
		AddMovementSpeedLine()

		--melee
		DT.tooltip:AddLine(" ")
		DT.tooltip:AddLine(STATS.STAT_CATEGORY_MELEE)
		AddOptionalNumberLine(LABELS.MELEE_ATTACK_POWER, GetTotalAttackPower(false))
		AddOptionalPercentLine(LABELS.HIT_MELEE, GetHitValue("MELEE"))
		AddPercentLine(LABELS.STAT_CRITICAL_STRIKE, GetCritChance())
		AddPercentLine(LABELS.STAT_HASTE, GetMeleeHaste())
		if E.TBC or E.Wrath then
			DT.tooltip:AddDoubleLine(LABELS.STAT_EXPERTISE, stringformat(tooltipExpFormat, GetExpertise(), GetExpertisePercent()), 1, 1, 1)
		elseif E.Mists or E.Forever then
			AddPercentLine(LABELS.STAT_EXPERTISE, GetExpertise())
		end
		if E.TBC or E.Forever then
			AddNumberLine(LABELS.ARMOR_PEN, GetArmorPenetration())
		elseif E.Wrath then
			AddPercentLine(LABELS.ARMOR_PEN, GetArmorPenetration())
		end

		--ranged
		DT.tooltip:AddLine(" ")
		DT.tooltip:AddLine(STATS.STAT_CATEGORY_RANGED)
		AddOptionalNumberLine(LABELS.RANGED_ATTACK_POWER, GetTotalAttackPower(true))
		AddOptionalPercentLine(LABELS.HIT_RANGED, GetHitValue("RANGED"))
		AddPercentLine(LABELS.STAT_CRITICAL_STRIKE, GetRangedCritChance())
		AddOptionalPercentLine(LABELS.STAT_HASTE, GetTotalRangedHaste())

		--spell
		DT.tooltip:AddLine(" ")
		DT.tooltip:AddLine(STATS.STAT_CATEGORY_SPELL)
		AddSpellDamageLines()
		AddNumberLine(LABELS.STAT_SPELLHEALING, GetSpellBonusHealing())
		AddOptionalPercentLine(LABELS.HIT_SPELL, GetHitValue("SPELL"))
		AddPercentLine(LABELS.STAT_CRITICAL_STRIKE, spellCrit)
		AddPercentLine(LABELS.STAT_HASTE, UnitSpellHaste("player"))
		if not E.Mists then
			AddNumberLine(LABELS.SPELL_PEN, GetSpellPenetration())
		else
			AddPercentLine(LABELS.STAT_MASTERY, GetMasteryEffect())
		end
		AddResourceRegenLines()

		--defense
		DT.tooltip:AddLine(" ")
		DT.tooltip:AddLine(STATS.STAT_CATEGORY_DEFENSE)
		AddNumberLine(LABELS.STAT_ARMOR, effectiveArmor)
		local dodgeChance, parryChance, blockChance = GetDodgeChance(), GetParryChance(), GetBlockChance()
		if not E.Mists then
			local baseDefense, armorDefense = UnitDefense("player")
			if not E.Modern or (canaccessvalue(baseDefense) and canaccessvalue(armorDefense)) then
				local totalDefense = baseDefense + armorDefense
				AddNumberLine(LABELS.DEFENSE, totalDefense)
				if not E.Modern or (canaccessvalue(dodgeChance) and canaccessvalue(parryChance) and canaccessvalue(blockChance)) then
					local miss = 5 + ((totalDefense - (UnitLevel("player") * 5)) * 0.04)
					AddPercentLine(LABELS.STAT_AVOIDANCE, miss + blockChance + parryChance + dodgeChance)
				else
					DT.tooltip:AddDoubleLine(LABELS.STAT_AVOIDANCE, naText, 1, 1, 1)
				end
			else
				DT.tooltip:AddDoubleLine(LABELS.DEFENSE, naText, 1, 1, 1)
				DT.tooltip:AddDoubleLine(LABELS.STAT_AVOIDANCE, naText, 1, 1, 1)
			end
		end
		AddPercentLine(LABELS.STAT_DODGE, dodgeChance)
		AddPercentLine(LABELS.STAT_PARRY, parryChance)
		AddPercentLine(LABELS.STAT_BLOCK, blockChance)
		if E.TBC or E.Wrath then
			DT.tooltip:AddDoubleLine(LABELS.STAT_RESILIENCE, stringformat(tooltipResilFormat, FormatStatNumber(GetCombatRating(15)), GetCombatRatingBonus(15)), 1, 1, 1)
		elseif E.Mists then
			AddPercentLine(LABELS.STAT_RESILIENCE, GetCombatRatingBonus(16) + GetModResilienceDamageReduction())
			AddPercentLine(LABELS.STAT_PVP_POWER, mathmax(GetPvpPowerDamage(), GetPvpPowerHealing()))
		end

		--resistances
		if not E.Mists then
			local _, fireRes = UnitResistance("player", 2)
			local _, natureRes = UnitResistance("player", 3)
			local _, frostRes = UnitResistance("player", 4)
			local _, shadowRes = UnitResistance("player", 5)
			local _, arcaneRes = UnitResistance("player", 6)

			DT.tooltip:AddLine(" ")
			DT.tooltip:AddLine(STATS.STAT_CATEGORY_RESISTANCE)
			AddNumberLine(LABELS.FIRE_RES, fireRes)
			AddNumberLine(LABELS.NATURE_RES, natureRes)
			AddNumberLine(LABELS.FROST_RES, frostRes)
			AddNumberLine(LABELS.SHADOW_RES, shadowRes)
			AddNumberLine(LABELS.ARCANE_RES, arcaneRes)
		end
	end

	DT.tooltip:Show()
end

--version-relevant spec and talent events
local statEvents1 = {
	"COMBAT_RATING_UPDATE",
	"UNIT_STATS",
	"UNIT_SPELL_HASTE",
	"UNIT_DAMAGE",
	"UNIT_ATTACK_SPEED",
	"SPELL_POWER_CHANGED",
	"ACTIVE_TALENT_GROUP_CHANGED",
	"PLAYER_TALENT_UPDATE",
}
local statEvents2 = {
	"COMBAT_RATING_UPDATE",
	"UNIT_STATS",
	"UNIT_RANGEDDAMAGE",
	"UNIT_ATTACK_POWER",
	"UNIT_RANGED_ATTACK_POWER",
	"UNIT_ATTACK",
	"MASTERY_UPDATE",
	"UNIT_DAMAGE",
	"SPELL_POWER_CHANGED",
	"PLAYER_DAMAGE_DONE_MODS",
	"ACTIVE_TALENT_GROUP_CHANGED",
	"PLAYER_TALENT_UPDATE",
}
if E.Modern then
	statEvents1[#statEvents1 + 1] = "TRAIT_CONFIG_UPDATED"
	statEvents2[#statEvents2 + 1] = "TRAIT_CONFIG_UPDATED"
end
if E.Retail or E.Mists then
	statEvents1[#statEvents1 + 1] = "PLAYER_SPECIALIZATION_CHANGED"
	statEvents2[#statEvents2 + 1] = "PLAYER_SPECIALIZATION_CHANGED"
else
	statEvents1[#statEvents1 + 1] = "CHARACTER_POINTS_CHANGED"
	statEvents2[#statEvents2 + 1] = "CHARACTER_POINTS_CHANGED"
end

--haste and crit datatext
local function EltruismStatsDatatext1(dt)
	if E.Retail then
		dt.text:SetFormattedText(stat1Format, GetRetailCrit(), GetRetailHaste())
	else
		local statType = GetCombatStatType()
		if statType == "RANGED" then
			local rangedHaste = GetTotalRangedHaste()
			if rangedHaste then
				dt.text:SetFormattedText(stat1Format, GetRangedCritChance(), rangedHaste)
			else
				dt.text:SetFormattedText(stat1HasteNA, GetRangedCritChance(), STATS.NOT_APPLICABLE)
			end
		elseif statType == "SPELL" or statType == "HEAL" then
			local critValue = E.Modern and GetSpellCritChance() or mathmax(GetSpellCritChance(2), GetSpellCritChance(3), GetSpellCritChance(4), GetSpellCritChance(5), GetSpellCritChance(6), GetSpellCritChance(7))
			dt.text:SetFormattedText(stat1Format, critValue, UnitSpellHaste("player"))
		else
			dt.text:SetFormattedText(stat1Format, GetCritChance(), GetMeleeHaste())
		end
	end
end
DT:RegisterDatatext("Eltruism Stats 1", STATS.STAT_CATEGORY_ENHANCEMENTS, statEvents1, EltruismStatsDatatext1, nil, nil, EltruismStatsDatatextOnEnter, nil, L["Eltruism Stats 1"], nil, ValueColorUpdate)

--mastery/vers or power/hit
local function EltruismStatsDatatext2(dt)
	if E.Retail then
		--mastery
		local masteryEffect = GetMasteryEffect()
		--versatility
		local versRatingDmg = GetCombatRatingBonus(29)
		local versBonusDmg = GetVersatilityBonus(29)
		local versRatingDef = GetCombatRatingBonus(31)
		local versBonusDef = GetVersatilityBonus(31)
		if canaccessvalue(versRatingDmg) and canaccessvalue(versBonusDmg) and canaccessvalue(versRatingDef) and canaccessvalue(versBonusDef) then
			dt.text:SetFormattedText(stat2Format, masteryEffect, mathmax(versRatingDmg + versBonusDmg, versRatingDef + versBonusDef))
		else
			dt.text:SetFormattedText(stat2SecondNA, masteryEffect, STATS.NOT_APPLICABLE)
		end
	else
		local statType = GetCombatStatType()
		local hitVal = GetHitValue((statType == "HEAL") and "SPELL" or statType)

		if E.Mists then
			dt.text:SetFormattedText(stat2Format, GetMasteryEffect(), hitVal)
		else
			--power
			local powerDisplay
			if statType == "RANGED" then
				local power = GetTotalAttackPower(true)
				powerDisplay = power and FormatShortStatNumber(power) or STATS.NOT_APPLICABLE
			elseif statType == "MELEE" then
				local power = GetTotalAttackPower(false)
				powerDisplay = power and FormatShortStatNumber(power) or STATS.NOT_APPLICABLE
			elseif statType == "HEAL" then
				local spellDmg = GetBestSpellDamage()
				local spellHeal = GetSpellBonusHealing()
				if spellDmg and (not E.Modern or canaccessvalue(spellHeal)) then
					powerDisplay = FormatShortStatNumber(mathmax(spellDmg, spellHeal))
				else
					powerDisplay = FormatShortStatNumber(spellHeal)
				end
			else
				local power = GetBestSpellDamage()
				powerDisplay = power and FormatShortStatNumber(power) or STATS.NOT_APPLICABLE
			end
			if hitVal then
				dt.text:SetFormattedText(stat2Format, powerDisplay, hitVal)
			else
				dt.text:SetFormattedText(stat2SecondNA, powerDisplay, STATS.NOT_APPLICABLE)
			end
		end
	end
end
DT:RegisterDatatext("Eltruism Stats 2", STATS.STAT_CATEGORY_ENHANCEMENTS, statEvents2, EltruismStatsDatatext2, nil, nil, EltruismStatsDatatextOnEnter, nil, L["Eltruism Stats 2"], nil, ValueColorUpdate)

--cata avoidance and defense,based on https://wago.io/qYKsfPe_W
local function EltruismStatsDatatext3(dt)
	if E.Modern then
		--dodge
		local dodgeChance = GetDodgeChance()
		--armor
		local _, effectiveArmor = UnitArmor("player")
		dt.text:SetFormattedText(stat3Format, FormatShortStatNumber(effectiveArmor), dodgeChance)
	else
		--defense
		local baseDef, armorDef = UnitDefense("player")
		local totalDef = baseDef + armorDef
		--avoidance
		local miss = 5 + ((totalDef - (UnitLevel("player") * 5)) * 0.04)
		local avoid = miss + GetBlockChance() + GetParryChance() + GetDodgeChance()
		dt.text:SetFormattedText(stat3ClassicFormat, avoid, totalDef)
	end
end
DT:RegisterDatatext("Eltruism Stats 3", STATS.STAT_CATEGORY_ENHANCEMENTS, {"COMBAT_RATING_UPDATE", "UNIT_STATS", "PLAYER_DAMAGE_DONE_MODS"}, EltruismStatsDatatext3, nil, nil, EltruismStatsDatatextOnEnter, nil, L["Eltruism Stats 3"], nil, ValueColorUpdate)
