local E = unpack(ElvUI)
local _G = _G
local CopyTable = _G.CopyTable
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded

--Setup Shadow & Light
function ElvUI_EltreumUI:GetSLEProfile()
	if IsAddOnLoaded("ElvUI_ShadowLight") then
		-- Load Shadow & Light profile
		E.global["snl"]["advanced"]["general"] = true
		E.private["snl"]["install_complete"] = true

		-- Professions
		E.db["snl"]["professions"]["processing"]["enable"] = false
		E.db["snl"]["professions"]["processing"]["slotGlow"]["style"] = "Pixel Glow"
		E.db["snl"]["professions"]["fishing"]["easyCast"] = true

		-- UI Buttons
		E.db["snl"]["uibuttons"]["style"] = "dropdown"

		-- Objective Tracker
		E.db["snl"]["objectiveTracker"]["accents"]["enable"] = false

		-- Armory
		E.db["snl"]["armory"]["character"]["enable"] = false
		E.db["snl"]["armory"]["character"]["modelStyle"]["enable"] = false
		E.db["snl"]["armory"]["character"]["modelStyle"]["backgroundImage"] = "NONE"
		E.db["snl"]["armory"]["character"]["durability"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["character"]["durability"]["fontSize"] = 11
		E.db["snl"]["armory"]["character"]["durability"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["character"]["enchant"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["character"]["enchant"]["fontSize"] = 10
		E.db["snl"]["armory"]["character"]["enchant"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["character"]["enchant"]["yOffset"] = -1
		E.db["snl"]["armory"]["character"]["gem"]["sideSlots"]["size"] = 11
		E.db["snl"]["armory"]["character"]["gem"]["sideSlots"]["xOffset"] = 4
		E.db["snl"]["armory"]["character"]["ilvl"]["colorType"] = "QUALITY"
		E.db["snl"]["armory"]["character"]["ilvl"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["character"]["ilvl"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["character"]["ilvl"]["sideSlots"]["fontSize"] = 11
		E.db["snl"]["armory"]["character"]["stats"]["enable"] = false
		E.db["snl"]["armory"]["character"]["stats"]["decimals"] = 0
		E.db["snl"]["armory"]["character"]["stats"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["character"]["stats"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["character"]["stats"]["averageItemLevel"]["color"]["r"] = 0.66666666666667
		E.db["snl"]["armory"]["character"]["stats"]["averageItemLevel"]["color"]["g"] = 0
		E.db["snl"]["armory"]["character"]["stats"]["averageItemLevel"]["color"]["b"] = 1
		E.db["snl"]["armory"]["character"]["stats"]["averageItemLevel"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["character"]["stats"]["averageItemLevel"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["character"]["stats"]["averageItemLevel"]["fontSize"] = 20
		E.db["snl"]["armory"]["character"]["stats"]["headers"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["character"]["stats"]["headers"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["character"]["stats"]["headers"]["fontSize"] = 10
		E.db["snl"]["armory"]["character"]["stats"]["labels"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["character"]["stats"]["labels"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["character"]["stats"]["values"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["character"]["stats"]["values"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)

		E.db["snl"]["armory"]["inspect"]["enable"] = false
		E.db["snl"]["armory"]["inspect"]["modelStyle"]["enable"] = false
		E.db["snl"]["armory"]["inspect"]["modelStyle"]["backgroundImage"] = "NONE"
		E.db["snl"]["armory"]["inspect"]["enchant"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["inspect"]["enchant"]["fontSize"] = 10
		E.db["snl"]["armory"]["inspect"]["enchant"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["inspect"]["enchant"]["yOffset"] = -1
		E.db["snl"]["armory"]["inspect"]["gem"]["sideSlots"]["size"] = 11
		E.db["snl"]["armory"]["inspect"]["gem"]["sideSlots"]["xOffset"] = 4
		E.db["snl"]["armory"]["inspect"]["ilvl"]["colorType"] = "QUALITY"
		E.db["snl"]["armory"]["inspect"]["ilvl"]["font"] = E.db.general.font
		E.db["snl"]["armory"]["inspect"]["ilvl"]["fontStyle"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["armory"]["inspect"]["ilvl"]["sideSlots"]["fontSize"] = 11

		-- Bags
		E.db["snl"]["bags"]["equipmentmanager"]["enable"] = true

		-- Minimap
		E.db["snl"]["minimap"]["rectangle"] = false
		E.db["snl"]["minimap"]["coords"]["enable"] = true
		E.db["snl"]["minimap"]["coords"]["font"] = E.db.general.font
		E.db["snl"]["minimap"]["coords"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["minimap"]["coords"]["fontSize"] = 13
		E.db["snl"]["minimap"]["coords"]["format"] = "%.2f"
		E.db["snl"]["minimap"]["coords"]["mouseover"] = true
		E.db["snl"]["minimap"]["coords"]["yOffset"] = -70
		E.db["snl"]["minimap"]["instance"]["enable"] = false
		E.db["snl"]["minimap"]["instance"]["font"] = E.db.general.font
		E.db["snl"]["minimap"]["instance"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["minimap"]["instance"]["fontSize"] = 13
		E.db["snl"]["minimap"]["instance"]["xoffset"] = -5
		E.db["snl"]["minimap"]["instance"]["yoffset"] = -20

		-- Location Panel
		E.db["snl"]["locationPanel"]["combathide"] = true
		E.db["snl"]["locationPanel"]["enable"] = false
		E.db["snl"]["locationPanel"]["font"] = E.db.general.font
		E.db["snl"]["locationPanel"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["locationPanel"]["fontSize"] = 14
		E.db["snl"]["locationPanel"]["height"] = 28
		E.db["snl"]["locationPanel"]["width"] = 425
		E.db["snl"]["locationPanel"]["coords"]["font"] = E.db.general.font
		E.db["snl"]["locationPanel"]["coords"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["locationPanel"]["coords"]["fontSize"] = 14
		E.db["snl"]["locationPanel"]["coords"]["format"] = "%.2f"
		E.db["snl"]["locationPanel"]["travel"]["cdFormat"] = "ICON_FIRST"
		E.db["snl"]["locationPanel"]["travel"]["customWidthValue"] = 270
		E.db["snl"]["locationPanel"]["travel"]["font"] = E.db.general.font
		E.db["snl"]["locationPanel"]["travel"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["locationPanel"]["travel"]["headerFont"] = E.db.general.font
		E.db["snl"]["locationPanel"]["travel"]["headerFontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)

		-- PvP
		E.db["snl"]["pvp"]["autorelease"] = true
		E.db["snl"]["pvp"]["duels"]["announce"] = true

		-- Quests
		E.db["snl"]["quests"]["rewardHint"] = false

		-- Raidmarkers
		E.db["snl"]["raidmarkers"]["backdrop"] = true
		E.db["snl"]["raidmarkers"]["enable"] = false
		E.db["snl"]["raidmarkers"]["mouseover"] = true
		E.db["snl"]["raidmarkers"]["spacing"] = 3
		E.db["snl"]["raidmarkers"]["visibility"] = "ALWAYS"

		-- Chat
		E.db["snl"]["chat"]["dpsSpam"] = true
		E.db["snl"]["chat"]["guildmaster"] = true
		E.db["snl"]["chat"]["invite"]["altInv"] = true
		E.db["snl"]["chat"]["textureAlpha"]["alpha"] = 0.47

		-- Databars
		E.db["snl"]["databars"]["experience"]["chatfilter"]["enable"] = true
		E.db["snl"]["databars"]["honor"]["chatfilter"]["enable"] = true
		E.db["snl"]["databars"]["reputation"]["chatfilter"]["enable"] = true

		-- Datatexts
		E.db["snl"]["dt"]["friends"]["combat"] = true
		E.db["snl"]["dt"]["friends"]["hideAFK"] = true
		E.db["snl"]["dt"]["friends"]["hideDND"] = true
		E.db["snl"]["dt"]["friends"]["hide_hintline"] = true
		E.db["snl"]["dt"]["friends"]["hide_titleline"] = true
		E.db["snl"]["dt"]["guild"]["combat"] = true
		E.db["snl"]["dt"]["guild"]["hide_hintline"] = true
		E.db["snl"]["dt"]["guild"]["hide_titleline"] = true

		-- Loot
		E.db["snl"]["loot"]["enable"] = false
		E.db["snl"]["loot"]["looticons"]["enable"] = false

		-- AFK Screensaver
		E.db["snl"]["afk"]["enable"] = false
		E.db["snl"]["afk"]["panels"][1]["height"] = 120
		E.db["snl"]["afk"]["panels"][2]["height"] = 120

		local graphicTemplate = E.db["snl"]["afk"]["graphics"][1]
		E.db["snl"]["afk"]["graphics"][1]["parent"] = 1
		E.db["snl"]["afk"]["graphics"][1]["kind"] = "slLogo"
		E.db["snl"]["afk"]["graphics"][1]["point"] = "RIGHT"
		E.db["snl"]["afk"]["graphics"][1]["relativePoint"] = "RIGHT"
		E.db["snl"]["afk"]["graphics"][1]["width"] = 256
		E.db["snl"]["afk"]["graphics"][1]["height"] = 128
		E.db["snl"]["afk"]["graphics"][1]["xOffset"] = 0
		E.db["snl"]["afk"]["graphics"][1]["yOffset"] = 0

		E.db["snl"]["afk"]["graphics"][2]["parent"] = 2
		E.db["snl"]["afk"]["graphics"][2]["kind"] = "class"
		E.db["snl"]["afk"]["graphics"][2]["style"] = "benikui"
		E.db["snl"]["afk"]["graphics"][2]["point"] = "TOPLEFT"
		E.db["snl"]["afk"]["graphics"][2]["relativePoint"] = "TOPLEFT"
		E.db["snl"]["afk"]["graphics"][2]["width"] = 128
		E.db["snl"]["afk"]["graphics"][2]["height"] = 128
		E.db["snl"]["afk"]["graphics"][2]["xOffset"] = 0
		E.db["snl"]["afk"]["graphics"][2]["yOffset"] = 5

		E.db["snl"]["afk"]["graphics"][3]["parent"] = 1
		E.db["snl"]["afk"]["graphics"][3]["kind"] = "race"
		E.db["snl"]["afk"]["graphics"][3]["style"] = "sltheme"
		E.db["snl"]["afk"]["graphics"][3]["point"] = "CENTER"
		E.db["snl"]["afk"]["graphics"][3]["relativePoint"] = "CENTER"
		E.db["snl"]["afk"]["graphics"][3]["xOffset"] = -220
		E.db["snl"]["afk"]["graphics"][3]["yOffset"] = 0

		local eltruismLogo = CopyTable(graphicTemplate)
		eltruismLogo["name"] = "EltruismLogo"
		eltruismLogo["enable"] = true
		eltruismLogo["deleted"] = false
		eltruismLogo["parent"] = 1
		eltruismLogo["kind"] = "custom"
		eltruismLogo["path"] = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\logohq"
		eltruismLogo["point"] = "CENTER"
		eltruismLogo["relativePoint"] = "CENTER"
		eltruismLogo["width"] = 320
		eltruismLogo["height"] = 80
		eltruismLogo["xOffset"] = 0
		eltruismLogo["yOffset"] = 0
		eltruismLogo["layer"] = "ARTWORK"
		E.db["snl"]["afk"]["graphics"][4] = eltruismLogo

		local elvuiLogo = CopyTable(graphicTemplate)
		elvuiLogo["name"] = "ElvUI"
		elvuiLogo["enable"] = true
		elvuiLogo["deleted"] = false
		elvuiLogo["parent"] = 1
		elvuiLogo["kind"] = "elvuiLogo"
		elvuiLogo["style"] = "sltheme"
		elvuiLogo["point"] = "LEFT"
		elvuiLogo["relativePoint"] = "LEFT"
		elvuiLogo["width"] = 256
		elvuiLogo["height"] = 128
		elvuiLogo["xOffset"] = 0
		elvuiLogo["yOffset"] = 0
		E.db["snl"]["afk"]["graphics"][5] = elvuiLogo

		local factionCrest = CopyTable(graphicTemplate)
		factionCrest["name"] = "FactionCrest"
		factionCrest["enable"] = true
		factionCrest["deleted"] = false
		factionCrest["parent"] = 1
		factionCrest["kind"] = "crest"
		factionCrest["style"] = "sltheme"
		factionCrest["point"] = "CENTER"
		factionCrest["relativePoint"] = "CENTER"
		factionCrest["width"] = 128
		factionCrest["height"] = 128
		factionCrest["xOffset"] = 220
		factionCrest["yOffset"] = 0
		E.db["snl"]["afk"]["graphics"][6] = factionCrest

		local expansionLogo = CopyTable(graphicTemplate)
		expansionLogo["name"] = "Expansion"
		expansionLogo["enable"] = true
		expansionLogo["deleted"] = false
		expansionLogo["parent"] = 2
		expansionLogo["kind"] = "expansion"
		expansionLogo["style"] = "blizzard"
		expansionLogo["point"] = "CENTER"
		expansionLogo["relativePoint"] = "CENTER"
		expansionLogo["width"] = 150
		expansionLogo["height"] = 75
		expansionLogo["xOffset"] = 0
		expansionLogo["yOffset"] = -15
		E.db["snl"]["afk"]["graphics"][7] = expansionLogo

		E.db["snl"]["afk"]["text"]["clock"]["parent"] = 2
		E.db["snl"]["afk"]["text"]["clock"]["point"] = "CENTER"
		E.db["snl"]["afk"]["text"]["clock"]["relativePoint"] = "CENTER"
		E.db["snl"]["afk"]["text"]["clock"]["font"] = E.db.general.font
		E.db["snl"]["afk"]["text"]["clock"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["afk"]["text"]["clock"]["fontSize"] = 32
		E.db["snl"]["afk"]["text"]["clock"]["showDate"] = false
		E.db["snl"]["afk"]["text"]["clock"]["showTime"] = true
		E.db["snl"]["afk"]["text"]["clock"]["yOffset"] = 40

		E.db["snl"]["afk"]["text"]["timer"]["parent"] = 2
		E.db["snl"]["afk"]["text"]["timer"]["point"] = "LEFT"
		E.db["snl"]["afk"]["text"]["timer"]["relativePoint"] = "LEFT"
		E.db["snl"]["afk"]["text"]["timer"]["font"] = E.db.general.font
		E.db["snl"]["afk"]["text"]["timer"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["afk"]["text"]["timer"]["fontSize"] = 20
		E.db["snl"]["afk"]["text"]["timer"]["xOffset"] = 127
		E.db["snl"]["afk"]["text"]["timer"]["yOffset"] = 0

		E.db["snl"]["afk"]["text"]["reminders"]["enable"] = false
		E.db["snl"]["afk"]["text"]["reminders"]["font"] = E.db.general.font
		E.db["snl"]["afk"]["text"]["reminders"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)

		E.db["snl"]["afk"]["identity"]["name"]["parent"] = 2
		E.db["snl"]["afk"]["identity"]["name"]["point"] = "TOPLEFT"
		E.db["snl"]["afk"]["identity"]["name"]["relativePoint"] = "TOPLEFT"
		E.db["snl"]["afk"]["identity"]["name"]["font"] = E.db.general.font
		E.db["snl"]["afk"]["identity"]["name"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["afk"]["identity"]["name"]["fontSize"] = 20
		E.db["snl"]["afk"]["identity"]["name"]["xOffset"] = 128
		E.db["snl"]["afk"]["identity"]["name"]["yOffset"] = -30

		E.db["snl"]["afk"]["identity"]["guild"]["enable"] = false
		E.db["snl"]["afk"]["identity"]["guild"]["font"] = E.db.general.font
		E.db["snl"]["afk"]["identity"]["guild"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["afk"]["identity"]["guild"]["fontSize"] = 20

		E.db["snl"]["afk"]["identity"]["rank"]["enable"] = false
		E.db["snl"]["afk"]["identity"]["rank"]["font"] = E.db.general.font
		E.db["snl"]["afk"]["identity"]["rank"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["afk"]["identity"]["rank"]["fontSize"] = 20

		E.db["snl"]["afk"]["identity"]["realm"]["enable"] = false
		E.db["snl"]["afk"]["identity"]["realm"]["font"] = E.db.general.font
		E.db["snl"]["afk"]["identity"]["realm"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)

		E.db["snl"]["afk"]["identity"]["title"]["enable"] = false
		E.db["snl"]["afk"]["identity"]["title"]["font"] = E.db.general.font
		E.db["snl"]["afk"]["identity"]["title"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)

		E.db["snl"]["afk"]["model"]["pose"] = "STAND"

		-- Friends List
		E.db["snl"]["friendsList"]["name"]["font"] = E.db.general.font
		E.db["snl"]["friendsList"]["name"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["friendsList"]["info"]["font"] = E.db.general.font
		E.db["snl"]["friendsList"]["info"]["fontOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)

		-- Skins
		E.db["snl"]["skins"]["merchant"]["enable"] = true
		E.db["snl"]["skins"]["merchant"]["list"]["nameFont"] = E.db.general.font
		E.db["snl"]["skins"]["merchant"]["list"]["nameSize"] = 12
		E.db["snl"]["skins"]["merchant"]["list"]["nameOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["skins"]["merchant"]["list"]["subFont"] = E.db.general.font
		E.db["snl"]["skins"]["merchant"]["list"]["subOutline"] = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
		E.db["snl"]["skins"]["merchant"]["list"]["subSize"] = 8
		E.db["snl"]["skins"]["petbattles"]["enable"] = false
		E.db["snl"]["skins"]["talkinghead"]["hide"] = false

		-- Media
		E.db["snl"]["media"]["roleIcons"]["style"] = "Eltruism"
		E.db["snl"]["media"]["roleIcons"]["unitframe"] = false
		E.db["snl"]["media"]["roleIcons"]["chat"] = false
		E.db["snl"]["media"]["roleIcons"]["raidRoster"] = true

		-- Unitframes
		E.db["snl"]["unitframe"]["statusbarTextures"]["aurabar"]["enable"] = false
		E.db["snl"]["unitframe"]["statusbarTextures"]["aurabar"]["texture"] = "ElvUI Norm1"
		E.db["snl"]["unitframe"]["statusbarTextures"]["castbar"]["enable"] = false
		E.db["snl"]["unitframe"]["statusbarTextures"]["castbar"]["texture"] = "ElvUI Norm1"
		E.db["snl"]["unitframe"]["statusbarTextures"]["classbar"]["enable"] = false
		E.db["snl"]["unitframe"]["statusbarTextures"]["classbar"]["texture"] = "ElvUI Norm1"
		E.db["snl"]["unitframe"]["statusbarTextures"]["powerbar"]["enable"] = false
		E.db["snl"]["unitframe"]["statusbarTextures"]["powerbar"]["texture"] = "ElvUI Norm1"

		E.db["snl"]["unitframe"]["units"]["arena"]["deathIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Dead\\dead5.tga"
		E.db["snl"]["unitframe"]["units"]["arena"]["deathIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["arena"]["deathIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["arena"]["deathIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["arena"]["offlineIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Disconnect\\dc2.tga"
		E.db["snl"]["unitframe"]["units"]["arena"]["offlineIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["arena"]["offlineIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["arena"]["offlineIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["assist"]["deathIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Dead\\dead5.tga"
		E.db["snl"]["unitframe"]["units"]["assist"]["deathIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["assist"]["deathIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["assist"]["deathIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["assist"]["offlineIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Disconnect\\dc2.tga"
		E.db["snl"]["unitframe"]["units"]["assist"]["offlineIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["assist"]["offlineIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["assist"]["offlineIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["party"]["deathIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Dead\\dead5.tga"
		E.db["snl"]["unitframe"]["units"]["party"]["deathIndicator"]["size"] = 25
		E.db["snl"]["unitframe"]["units"]["party"]["deathIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["party"]["deathIndicator"]["yOffset"] = 10
		E.db["snl"]["unitframe"]["units"]["party"]["offlineIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Disconnect\\dc2.tga"
		E.db["snl"]["unitframe"]["units"]["party"]["offlineIndicator"]["size"] = 25
		E.db["snl"]["unitframe"]["units"]["party"]["offlineIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["party"]["offlineIndicator"]["yOffset"] = 10
		E.db["snl"]["unitframe"]["units"]["raid1"]["deathIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Dead\\dead5.tga"
		E.db["snl"]["unitframe"]["units"]["raid1"]["deathIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["raid1"]["deathIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["raid1"]["deathIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["raid1"]["offlineIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Disconnect\\dc2.tga"
		E.db["snl"]["unitframe"]["units"]["raid1"]["offlineIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["raid1"]["offlineIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["raid1"]["offlineIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["raid2"]["deathIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Dead\\dead5.tga"
		E.db["snl"]["unitframe"]["units"]["raid2"]["deathIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["raid2"]["deathIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["raid2"]["deathIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["raid2"]["offlineIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Disconnect\\dc2.tga"
		E.db["snl"]["unitframe"]["units"]["raid2"]["offlineIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["raid2"]["offlineIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["raid2"]["offlineIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["raid3"]["deathIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Dead\\dead5.tga"
		E.db["snl"]["unitframe"]["units"]["raid3"]["deathIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["raid3"]["deathIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["raid3"]["deathIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["raid3"]["offlineIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Disconnect\\dc2.tga"
		E.db["snl"]["unitframe"]["units"]["raid3"]["offlineIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["raid3"]["offlineIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["raid3"]["offlineIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["tank"]["deathIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Dead\\dead5.tga"
		E.db["snl"]["unitframe"]["units"]["tank"]["deathIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["tank"]["deathIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["tank"]["deathIndicator"]["texture"] = "CUSTOM"
		E.db["snl"]["unitframe"]["units"]["tank"]["offlineIndicator"]["custom"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Disconnect\\dc2.tga"
		E.db["snl"]["unitframe"]["units"]["tank"]["offlineIndicator"]["enable"] = true
		E.db["snl"]["unitframe"]["units"]["tank"]["offlineIndicator"]["size"] = 15
		E.db["snl"]["unitframe"]["units"]["tank"]["offlineIndicator"]["texture"] = "CUSTOM"

		ElvUI_EltreumUI:Print("Shadow and Light profile has been set")

		E.private.ElvUI_EltreumUI.isInstalled.sle = true
	else
		ElvUI_EltreumUI:Print("Shadow and Light is not loaded")
	end
end
