local E = unpack(ElvUI)
local _G = _G
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local pairs = _G.pairs
local next = _G.next

function ElvUI_EltreumUI:SetupFontsOutlineDefault()
	if IsAddOnLoaded("ElvUI_ShadowLight") then
		E.db["snl"]["armory"]["character"]["durability"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["character"]["enchant"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["character"]["ilvl"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["character"]["stats"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["character"]["stats"]["resistances"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["character"]["stats"]["headers"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["character"]["stats"]["labels"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["character"]["stats"]["values"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["character"]["stats"]["averageItemLevel"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["inspect"]["enchant"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["armory"]["inspect"]["ilvl"]["fontStyle"] = "THICKOUTLINE"
		E.db["snl"]["minimap"]["coords"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["minimap"]["instance"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["locationPanel"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["locationPanel"]["coords"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["locationPanel"]["travel"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["locationPanel"]["travel"]["headerFontOutline"] = "THICKOUTLINE"
		E.db["snl"]["friendsList"]["name"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["friendsList"]["info"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["nameplates"]["targetcount"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["nameplates"]["threat"]["fontOutline"] = "THICKOUTLINE"
		E.db["snl"]["skins"]["merchant"]["list"]["nameOutline"] = "THICKOUTLINE"
		E.db["snl"]["skins"]["merchant"]["list"]["subOutline"] = "THICKOUTLINE"
	end
	if IsAddOnLoaded("ElvUI_WindTools") then
		E.private["WT"]["quest"]["objectiveTracker"]["header"]["style"] = "OUTLINE"
		E.private["WT"]["quest"]["objectiveTracker"]["info"]["style"] = "OUTLINE"
		E.private["WT"]["quest"]["objectiveTracker"]["title"]["style"] = "OUTLINE"
		E.db["WT"]["item"]["extraItemsBar"]["bar1"]["bindFont"]["style"] = "OUTLINE"
		E.db["WT"]["item"]["extraItemsBar"]["bar1"]["countFont"]["style"] = "OUTLINE"
		E.db["WT"]["misc"]["gameBar"]["additionalText"]["font"]["style"] = "OUTLINE"
		E.db["WT"]["misc"]["gameBar"]["time"]["font"]["style"] = "OUTLINE"
	end
	E.db["general"]["altPowerBar"]["fontOutline"] = "THICKOUTLINE"
	E.db["databars"]["azerite"]["fontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["extraActionButton"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["player"]["castbar"]["customTimeFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["player"]["aurabar"]["countFontOutline"] = "THICKOUTLINE"
	E.db["general"]["fontStyle"] = "OUTLINE"
	E.db["general"]["cooldownManager"]["nameFontOutline"] = "OUTLINE"
	E.db["general"]["cooldownManager"]["durationFontOutline"] = "OUTLINE"
	E.db["general"]["cooldownManager"]["countFontOutline"] = "OUTLINE"
	E.db["general"]["minimap"]["locationFontOutline"] = "THICKOUTLINE"
	E.db["general"]["minimap"]["timeFontOutline"] = "OUTLINE"
	if E.Modern then
		E.db["general"]["queueStatus"]["fontOutline"] = "OUTLINE"
	end
	E.db["general"]["addonCompartment"]["fontOutline"] = "OUTLINE"
	E.db["general"]["guildBank"]["countFontOutline"] = "OUTLINE"
	E.db["general"]["guildBank"]["itemLevelFontOutline"] = "OUTLINE"
	E.db["general"]["lootRoll"]["nameFontOutline"] = "OUTLINE"
	E.db["bags"]["bagBar"]["fontOutline"] = "OUTLINE"
	E.db["bags"]["countFontOutline"] = "OUTLINE"
	E.db["bags"]["itemInfoFontOutline"] = "OUTLINE"
	E.db["bags"]["itemLevelFontOutline"] = "OUTLINE"
	E.db["chat"]["fontOutline"] = "OUTLINE"
	E.db["chat"]["tabFontOutline"] = "OUTLINE"

	--E.db["cooldown"]["fonts"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["actionbar"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["aurabars"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["auraindicator"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["auras"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["bags"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["bossbutton"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["cdmanager"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["global"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["nameplates"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["totemtracker"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["unitframe"]["fontOutline"] = "THICKOUTLINE"
	E.db["cooldown"]["zonebutton"]["fontOutline"] = "THICKOUTLINE"
	for _, bar in next, E.db["cooldown"]["actionbar"]["override"] do
		bar["fontOutline"] = "THICKOUTLINE"
	end
	for _, unit in next, E.db["cooldown"]["nameplates"]["override"] do
		for _, aura in next, unit do
			aura["fontOutline"] = "THICKOUTLINE"
		end
	end
	for _, unit in next, E.db["cooldown"]["unitframe"]["override"] do
		for _, aura in next, unit do
			aura["fontOutline"] = "THICKOUTLINE"
		end
	end

	E.db["databars"]["honor"]["fontOutline"] = "THICKOUTLINE"
	E.db["databars"]["experience"]["fontOutline"] = "THICKOUTLINE"
	E.db["databars"]["petExperience"]["fontOutline"] = "THICKOUTLINE"
	E.db["databars"]["reputation"]["fontOutline"] = "THICKOUTLINE"
	E.db["databars"]["threat"]["fontOutline"] = "THICKOUTLINE"
	E.db["datatexts"]["fontOutline"] = "THICKOUTLINE"
	E.db["tooltip"]["fontOutline"] = "OUTLINE"
	E.db["tooltip"]["healthBar"]["fontOutline"] = "OUTLINE"
	E.db["tooltip"]["headerFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar1"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar1"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar1"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar10"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar10"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar10"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar13"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar13"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar13"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar14"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar14"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar14"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar15"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar15"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar15"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar2"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar2"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar2"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar3"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar3"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar3"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar4"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar4"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar4"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar5"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar5"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar5"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar6"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar6"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar6"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar7"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar7"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar7"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar8"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar8"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar8"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar9"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar9"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["bar9"]["macroFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["barPet"]["countFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["barPet"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["fontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["stanceBar"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["actionbar"]["totemBar"]["fontOutline"] = "OUTLINE"
	E.db["actionbar"]["vehicleExitButton"]["hotkeyFontOutline"] = "THICKOUTLINE"
	E.db["auras"]["buffs"]["countFontOutline"] = "THICKOUTLINE"
	E.db["auras"]["debuffs"]["countFontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["assist"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["assist"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["assist"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["assist"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["assist"]["rdebuffs"]["fontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["assist"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["assist"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["assist"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["party"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["party"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["party"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["party"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["party"]["buffs"]["countFontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["party"]["debuffs"]["countFontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["party"]["rdebuffs"]["fontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["party"]["castbar"]["customTextFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["party"]["castbar"]["customTimeFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["party"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["party"]["petsGroup"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid1"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid1"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid1"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid1"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid1"]["rdebuffs"]["fontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["raid1"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid1"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid1"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid2"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid2"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid2"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid2"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid2"]["rdebuffs"]["fontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["raid2"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid2"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid2"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid3"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid3"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid3"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid3"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid3"]["rdebuffs"]["fontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["raid3"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid3"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raid3"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["tank"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["tank"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["tank"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["tank"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["tank"]["rdebuffs"]["fontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["tank"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["tank"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["tank"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pet"]["aurabar"]["countFontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["pet"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pet"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pet"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pet"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pet"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pet"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pet"]["castbar"]["customTimeFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["pet"]["castbar"]["customTextFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["pet"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["castbar"]["customTextFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["player"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["aurabar"]["countFontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["target"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["castbar"]["customTimeFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["target"]["castbar"]["customTextFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["target"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focus"]["aurabar"]["countFontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["focus"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focus"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focus"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focus"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focus"]["castbar"]["customTimeFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["focus"]["castbar"]["customTextFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["focus"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focus"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focus"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["arena"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["arena"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["arena"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["arena"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["arena"]["castbar"]["customTimeFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["arena"]["castbar"]["customTextFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["arena"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["arena"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["boss"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["boss"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["boss"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["boss"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["boss"]["castbar"]["customTimeFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["boss"]["castbar"]["customTextFont"]["fontStyle"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["boss"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["boss"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["boss"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focustarget"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focustarget"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focustarget"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focustarget"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focustarget"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["focustarget"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pettarget"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pettarget"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pettarget"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pettarget"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pettarget"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["pettarget"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raidpet"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raidpet"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raidpet"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raidpet"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raidpet"]["buffIndicator"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raidpet"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raidpet"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["raidpet"]["rdebuffs"]["fontOutline"] = "THICKOUTLINE"
	E.db["unitframe"]["units"]["targettarget"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettarget"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettarget"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettarget"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettarget"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettarget"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettargettarget"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettargettarget"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettargettarget"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettargettarget"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettargettarget"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettargettarget"]["debuffs"]["countFontOutline"] = "OUTLINE"
	--E.db["nameplates"]["cooldown"]["fonts"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["targetFontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["health"]["text"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["level"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["name"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["questIcon"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["title"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["castbar"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["castbar"]["targetFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["health"]["text"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["level"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["name"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["power"]["text"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["questIcon"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_NPC"]["title"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_NPC"]["power"]["text"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["auras"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["auras"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["buffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["castbar"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["castbar"]["targetFontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["debuffs"]["sourceText"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["health"]["text"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["level"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["name"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["power"]["text"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["ENEMY_PLAYER"]["title"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["auras"]["countFontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["auras"]["sourceText"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["buffs"]["countFontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["buffs"]["sourceText"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["castbar"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["castbar"]["targetFontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["debuffs"]["countFontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["debuffs"]["sourceText"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["health"]["text"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["level"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["name"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["title"]["fontOutline"] = "OUTLINE"
	E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["power"]["text"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["auras"]["countFontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["auras"]["sourceText"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["buffs"]["countFontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["buffs"]["sourceText"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["castbar"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["castbar"]["targetFontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["debuffs"]["countFontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["debuffs"]["sourceText"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["health"]["text"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["PLAYER"]["level"]["fontOutline"] = "NONE"
	E.db["nameplates"]["units"]["PLAYER"]["name"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["PLAYER"]["power"]["text"]["fontOutline"] = "THICKOUTLINE"
	E.db["nameplates"]["units"]["PLAYER"]["title"]["fontOutline"] = "NONE"

	E.private["general"]["chatBubbleFontOutline"] = "OUTLINE"
	E.private["general"]["nameplateFontOutline"] = "OUTLINE"
	E.private["general"]["nameplateLargeFontOutline"] = "OUTLINE"
	E.db["general"]["fonts"]["cooldown"]["outline"] = "THICKOUTLINE"
	E.db["general"]["fonts"]["errortext"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["mailbody"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["objective"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["pvpsubzone"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["pvpzone"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["questsmall"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["questtext"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["questtitle"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["talkingtext"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["talkingtitle"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["worldsubzone"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["worldzone"]["outline"] = "OUTLINE"
	E.db["general"]["itemLevel"]["itemLevelFontOutline"] = "OUTLINE"
	E.db["general"]["itemLevel"]["totalLevelFontOutline"] = "OUTLINE"

	-- Custom Texts
	local currentprofile
	if ElvDB.profileKeys[E.mynameRealm] then
		currentprofile = ElvDB.profileKeys[E.mynameRealm]
	else
		currentprofile = false
	end
	for profile, data in pairs(ElvDB.profiles) do
		if profile == currentprofile then
			if data then
				if data.unitframe then
					if data.unitframe.units then
						if data.unitframe.units.player then
							if data.unitframe.units.player.customTexts then
								for _, customText in next, data.unitframe.units.player.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.target then
							if data.unitframe.units.target.customTexts then
								for _, customText in next, data.unitframe.units.target.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.targettarget then
							if data.unitframe.units.targettarget.customTexts then
								for _, customText in next, data.unitframe.units.targettarget.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.targettargettarget then
							if data.unitframe.units.targettargettarget.customTexts then
								for _, customText in next, data.unitframe.units.targettargettarget.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.pet then
							if data.unitframe.units.pet.customTexts then
								for _, customText in next, data.unitframe.units.pet.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.pettarget then
							if data.unitframe.units.pettarget.customTexts then
								for _, customText in next, data.unitframe.units.pettarget.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.focus then
							if data.unitframe.units.focus.customTexts then
								for _, customText in next, data.unitframe.units.focus.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.focustarget then
							if data.unitframe.units.focustarget.customTexts then
								for _, customText in next, data.unitframe.units.focustarget.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.arena then
							if data.unitframe.units.arena.customTexts then
								for _, customText in next, data.unitframe.units.arena.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.boss then
							if data.unitframe.units.boss.customTexts then
								for _, customText in next, data.unitframe.units.boss.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.party then
							if data.unitframe.units.party.customTexts then
								for _, customText in next, data.unitframe.units.party.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.raid1 then
							if data.unitframe.units.raid1.customTexts then
								for _, customText in next, data.unitframe.units.raid1.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.raid2 then
							if data.unitframe.units.raid2.customTexts then
								for _, customText in next, data.unitframe.units.raid2.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.raid3 then
							if data.unitframe.units.raid3.customTexts then
								for _, customText in next, data.unitframe.units.raid3.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.raidpet then
							if data.unitframe.units.raidpet.customTexts then
								for _, customText in next, data.unitframe.units.raidpet.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.tank then
							if data.unitframe.units.tank.customTexts then
								for _, customText in next, data.unitframe.units.tank.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
						if data.unitframe.units.assist then
							if data.unitframe.units.assist.customTexts then
								for _, customText in next, data.unitframe.units.assist.customTexts do
									if customText then
										customText["fontOutline"] = "THICKOUTLINE"
									end
								end
							end
						end
					end
				end
			end
		end
	end

	--Custom Datatext Panels
	E.global["datatexts"]["newPanelInfo"]["fonts"]["fontOutline"] = "THICKOUTLINE"
	for profile,data in pairs(ElvDB.global) do
		if profile == "datatexts" and data then
			if data.customPanels then
				for _, customPanel in next, data.customPanels do
					if customPanel then
						customPanel["fonts"]["fontOutline"] = "THICKOUTLINE"
					end
				end
			end
		end
	end
end
