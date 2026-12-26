local E, L = unpack(ElvUI)

--profile updates, so that whole profile doesnt need to be reimported
function ElvUI_EltreumUI:UpdateElvUISettings(update)
	if not E.db.movers then E.db.movers = {} end
	local profile = ElvDB.profileKeys[E.mynameRealm]

	if update then
		if profile and (profile:find("Eltreum DPS/Tank") or profile:find("Eltreum Healer") or profile:find("Eltreum Thin")) then
			--enable np class colors
			E.db["nameplates"]["classColorNames"] = true

			--fix power prediction color overlapping some other colors
			E.db["unitframe"]["colors"]["powerPrediction"]["additional"]["a"] = 0.7
			E.db["unitframe"]["colors"]["powerPrediction"]["additional"]["b"] = 1
			E.db["unitframe"]["colors"]["powerPrediction"]["additional"]["g"] = 1
			E.db["unitframe"]["colors"]["powerPrediction"]["additional"]["r"] = 1
			E.db["unitframe"]["colors"]["powerPrediction"]["color"]["a"] = 0.7
			E.db["unitframe"]["colors"]["powerPrediction"]["color"]["b"] = 1
			E.db["unitframe"]["colors"]["powerPrediction"]["color"]["g"] = 1
			E.db["unitframe"]["colors"]["powerPrediction"]["color"]["r"] = 1
			E.db["unitframe"]["colors"]["powerPrediction"]["enable"] = true

			--fix interruptible castbar color
			E.db["unitframe"]["colors"]["castColor"]["b"] = 0
			E.db["unitframe"]["colors"]["castColor"]["g"] = 0.58823531866074
			E.db["unitframe"]["colors"]["castColor"]["r"] = 1
			E.db["nameplates"]["colors"]["castColor"]["b"] = 0
			E.db["nameplates"]["colors"]["castColor"]["g"] = 0.58823531866074
			E.db["nameplates"]["colors"]["castColor"]["r"] = 1

			if not (E.Retail or E.Mists) and E.db["unitframe"]["units"]["pet"]["customTexts"] and E.db["unitframe"]["units"]["pet"]["customTexts"]["EltreumPetName"] then
				E.db["unitframe"]["units"]["pet"]["customTexts"]["EltreumPetName"]["text_format"] = "[name:eltruism:gradient][happiness:discord]"
			end

			--setup eltruism aura filters
			ElvUI_EltreumUI:SetupAllAuras('Eltruism', true)

			--reset threat scale to 1, otherwise can cause issues
			E.db["nameplates"]["threat"]["badScale"] = 1
			E.db["nameplates"]["threat"]["goodScale"] = 1
			E.db["nameplates"]["threat"]["useSoloColor"] = true

			--cooldown text on nameplates
			E.db["cooldown"]["nameplates"]["offsetX"] = 0
			E.db["cooldown"]["nameplates"]["offsetY"] = 3
			E.db["cooldown"]["nameplates"]["position"] = "TOP"

			--enemy npc castbar target
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["displayTarget"] = true
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["displayTargetClass"] = true
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["targetStyle"] = "SEPARATE"
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["targetAnchorPoint"] = "BOTTOMLEFT"
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["targetFont"] = "Kimberley"
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["targetFontSize"] = 11
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["targetYOffset"] = -3
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["targetXOffset"] = 0
			E.db["nameplates"]["units"]["ENEMY_NPC"]["castbar"]["targetJustifyH"] = 'LEFT'

			--nameplate aura offsets
			E.db["nameplates"]["units"]["ENEMY_NPC"]["auras"]["yOffset"] = 25
			E.db["nameplates"]["units"]["ENEMY_NPC"]["buffs"]["yOffset"] = 15
			E.db["nameplates"]["units"]["ENEMY_NPC"]["debuffs"]["yOffset"] = 26
			E.db["nameplates"]["units"]["ENEMY_PLAYER"]["auras"]["yOffset"] = 25
			E.db["nameplates"]["units"]["ENEMY_PLAYER"]["buffs"]["yOffset"] = 15
			E.db["nameplates"]["units"]["ENEMY_PLAYER"]["debuffs"]["yOffset"] = 26

			--nameplate health tag and width
			E.db["nameplates"]["units"]["ENEMY_NPC"]["health"]["text"]["format"] = "[eltruism:perhpstatus]"
			E.db["nameplates"]["units"]["ENEMY_NPC"]["health"]["width"] = 150
			E.db["nameplates"]["units"]["ENEMY_PLAYER"]["health"]["text"]["format"] = "[eltruism:perhpstatus]"
			E.db["nameplates"]["units"]["ENEMY_PLAYER"]["health"]["width"] = 150
			E.db["nameplates"]["units"]["FRIENDLY_NPC"]["health"]["text"]["format"] = "[eltruism:perhpstatus]"
			E.db["nameplates"]["units"]["FRIENDLY_NPC"]["health"]["width"] = 150
			E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["health"]["text"]["format"] = "[eltruism:perhpstatus]"
			E.db["nameplates"]["units"]["FRIENDLY_PLAYER"]["health"]["width"] = 150
			E.db["nameplates"]["units"]["PLAYER"]["health"]["width"] = 150

			--general unitframe, itemlevel, mover and paging updates
			E.db["unitframe"]["debuffHighlighting"] = "FILL"
			E.db["unitframe"]["units"]["boss"]["buffs"]["yOffset"] = 15
			E.db["unitframe"]["units"]["focus"]["power"]["powerPrediction"] = true
			E.db["unitframe"]["units"]["party"]["healPrediction"]["enable"] = true
			E.db["general"]["itemLevel"]["totalLevelFontSize"] = E.Modern and 22 or 12
			if E.Modern then
				E.db["movers"]["ObjectiveFrameMover"] = "BOTTOMRIGHT,ElvUIParent,BOTTOMRIGHT,-4,254"
			end

			--update actionbar paging
			if E.db.ElvUI_EltreumUI.otherstuff.ABlikeWA then
				ElvUI_EltreumUI:SetActionBarPaging(1)
			else
				ElvUI_EltreumUI:SetActionBarPaging(4)
			end

			--profile specific updates
			if profile:find("Eltreum DPS/Tank") then
				E.db["unitframe"]["units"]["player"]["debuffs"]["yOffset"] = -53
				E.db["unitframe"]["units"]["player"]["debuffs"]["numrows"] = 1
				E.db["unitframe"]["units"]["target"]["buffs"]["yOffset"] = -65
			elseif profile:find("Eltreum Healer") then
				E.db["unitframe"]["units"]["party"]["buffs"]["enable"] = false
				E.db["unitframe"]["units"]["player"]["debuffs"]["yOffset"] = -32
				E.db["unitframe"]["units"]["target"]["buffs"]["attachTo"] = "DEBUFFS"
				E.db["unitframe"]["units"]["target"]["buffs"]["perrow"] = 7
				E.db["unitframe"]["units"]["target"]["debuffs"]["yOffset"] = -32
				E.db["unitframe"]["units"]["player"]["smartAuraPosition"] = "FLUID_BUFFS_ON_DEBUFFS"
				E.db["unitframe"]["units"]["target"]["smartAuraPosition"] = "FLUID_BUFFS_ON_DEBUFFS"
				E.db["unitframe"]["units"]["target"]["aurabar"]["enemyFilter"]["filterLists"]["group3"]["enable"] = true
				E.db["unitframe"]["units"]["target"]["aurabar"]["enemyFilter"]["filterLists"]["group3"]["filter"] = "HELPFUL"
				E.db["unitframe"]["units"]["target"]["aurabar"]["enemyFilter"]["filterLists"]["group3"]["candidates"]["nameplateShowPersonal"] = 1
				E.db["unitframe"]["units"]["pet"]["buffs"]["attachTo"] = "DEBUFFS"
				E.db["unitframe"]["units"]["pet"]["debuffs"]["attachTo"] = "FRAME"
				E.db["unitframe"]["units"]["pet"]["smartAuraPosition"] = "FLUID_BUFFS_ON_DEBUFFS"
				E.db["unitframe"]["units"]["focus"]["healPrediction"]["enable"] = true
				E.db["unitframe"]["units"]["targettarget"]["healPrediction"]["enable"] = true
				if E.Forever then
					E.db["movers"]["BNETMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-6,-239"
				end
				if E.Modern then
					E.db["movers"]["ObjectiveFrameMover"] = "BOTTOMRIGHT,ElvUIParent,BOTTOMRIGHT,-6,235"
				end
			elseif profile:find("Eltreum Thin") then
				E.db["movers"]["PlayerPowerBarMover"] = "BOTTOM,ElvUIParent,BOTTOM,-222,292"
				E.db["movers"]["TargetPowerBarMover"] = "BOTTOM,ElvUIParent,BOTTOM,222,292"
				E.db["unitframe"]["units"]["player"]["aurabar"]["height"] = 15
				E.db["unitframe"]["units"]["player"]["power"]["detachFromFrame"] = true
				E.db["unitframe"]["units"]["player"]["power"]["detachedWidth"] = 135
				if E.db["unitframe"]["units"]["player"]["customTexts"] then
					if E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumHealth"] then
						E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumHealth"]["xOffset"] = 0
						E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumHealth"]["yOffset"] = 13
					end
					if E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumName"] then
						E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumName"]["size"] = 14
						E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumName"]["enable"] = true
					end
					if E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumPower"] then
						E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumPower"]["xOffset"] = -15
						E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumPower"]["yOffset"] = -20
						E.db["unitframe"]["units"]["player"]["customTexts"]["EltreumPower"]["size"] = 14
					end
				end
				E.db["unitframe"]["units"]["target"]["aurabar"]["height"] = 15
				E.db["unitframe"]["units"]["target"]["power"]["detachFromFrame"] = true
				E.db["unitframe"]["units"]["target"]["power"]["detachedWidth"] = 135
				if E.db["unitframe"]["units"]["target"]["customTexts"] then
					if E.db["unitframe"]["units"]["target"]["customTexts"]["EltreumTargetHealth"] then
						E.db["unitframe"]["units"]["target"]["customTexts"]["EltreumTargetHealth"]["yOffset"] = 13
					end
					if E.db["unitframe"]["units"]["target"]["customTexts"]["EltreumTargetPower"] then
						E.db["unitframe"]["units"]["target"]["customTexts"]["EltreumTargetPower"]["xOffset"] = 15
						E.db["unitframe"]["units"]["target"]["customTexts"]["EltreumTargetPower"]["yOffset"] = -20
						E.db["unitframe"]["units"]["target"]["customTexts"]["EltreumTargetPower"]["size"] = 14
					end
				end
			end

			--max duration for buffs
			E.db["unitframe"]["units"]["target"]["buffs"]["maxDuration"] = 1200
			E.db["unitframe"]["units"]["target"]["buffs"]["filterLists"]["group1"]["maxDuration"] = 1200
			E.db["unitframe"]["units"]["target"]["buffs"]["filterLists"]["group2"]["maxDuration"] = 1200
			E.db["unitframe"]["units"]["target"]["buffs"]["filterLists"]["group3"]["maxDuration"] = 1200
			E.db["unitframe"]["units"]["target"]["buffs"]["filterLists"]["group4"]["maxDuration"] = 1200

			ElvUI_EltreumUI:Print(L["Settings for ElvUI were updated."])
		end
	else
		--luckyone based optimizations
		E.db["general"]["tagUpdateRate"] = 0.5 --default is 0.2
		E.db["auras"]["buffs"]["seperateOwn"] = 0 -- do not sort auras
		E.db["auras"]["debuffs"]["seperateOwn"] = 0 -- do not sort auras
		E.db["chat"]["fade"] = true -- fade text again
		E.db["unitframe"]["units"]["assist"]["enable"] = false --disable assist/tank frames
		E.db["unitframe"]["units"]["tank"]["enable"] = false --disable assist/tank frames
		E.db["unitframe"]["units"]["boss"]["fader"]["smooth"] = 0 --used to be 0.25
		E.db["unitframe"]["units"]["player"]["fader"]["smooth"] = 0 --used to be 0.25
		E.db["unitframe"]["units"]["target"]["fader"]["smooth"] = 0 --used to be 0.25
		E.db["unitframe"]["units"]["targettarget"]["fader"]["smooth"] = 0
		E.db["unitframe"]["units"]["focus"]["fader"]["smooth"] = 0 --used to be 0.25
		E.db["unitframe"]["units"]["pet"]["fader"]["smooth"] = 0 --used to be 0.25
		E.db["unitframe"]["units"]["arena"]["fader"]["smooth"] = 0
		E.db["unitframe"]["units"]["party"]["fader"]["smooth"] = 0
		E.db["unitframe"]["units"]["raid1"]["fader"]["smooth"] = 0
		E.db["unitframe"]["units"]["raid2"]["fader"]["smooth"] = 0
		E.db["unitframe"]["units"]["raid3"]["fader"]["smooth"] = 0
		E.db["general"]["altPowerBar"]["smoothbars"] = false --was true
		E.db["databars"]["threat"]["smoothbars"] = false --was true
		E.db["tooltip"]["inspectDataEnable"] = false --was true
		E.db["tooltip"]["mythicDataEnable"] = false --was true
		E.db["tooltip"]["role"] = false --was true
		E.db["tooltip"]["targetInfo"] = false --was true
		E.db["tooltip"]["showMount"] = false --was true

		--enable np class colors
		E.db["nameplates"]["classColorNames"] = true
		E.db["nameplates"]["threat"]["badScale"] = 1
		E.db["nameplates"]["threat"]["goodScale"] = 1

		--disable rarity color, so that items color by lowest ilvl > highest
		E.db["general"]["itemLevel"]["itemLevelRarity"] = false
		E.db["general"]["itemLevel"]["enchantAbbrev"] = true
		E.db["general"]["itemLevel"]["showItemLevel"] = true
		E.db["general"]["itemLevel"]["showEnchants"] = true
		E.db["general"]["itemLevel"]["showGems"] = true

		ElvUI_EltreumUI:Print(L["Settings for ElvUI were updated."])
	end
end
