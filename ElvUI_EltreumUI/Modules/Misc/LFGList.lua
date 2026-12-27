local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local select = _G.select
local GetClassInfo =_G.GetClassInfo
local GetRealmName = _G.GetRealmName
local hooksecurefunc = _G.hooksecurefunc
local tremove = _G.tremove
local C_LFGList = _G.C_LFGList
local C_AccountServices = _G.C_AccountServices
local GetCurrentRegion = _G.GetCurrentRegion
local C_ChallengeMode = _G.C_ChallengeMode
local UnitGUID = _G.UnitGUID
local table = _G.table
local tsort = table.sort
local tconcat = table.concat
local unpack = _G.unpack
local pairs = _G.pairs
local CreateFrame = _G.CreateFrame
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local min = _G.math.min
local wipe = _G.wipe
local strfind = _G.string.find
local strmatch = _G.string.match
local strsub = _G.string.sub

--region table adapted from https://wago.io/JhmeKOgMw
local REGION_COLORED = {
	["DE"] = "|cFF878787D|r|cFFDD0000E|r|cFFFFCE00U|r",
	["FR"] = "|cFF0062FFF|r|cFFFFFFFFR|r|cFFED2939A|r",
	["GB"] = "|cFFFFFFFFG|r|cFFC8102EB|r|cFF0062FFR|r",
	["IT"] = "|cFF00FF7EI|r|cFFF4F9FFT|r|cFFCD212AA|r",
	["ES"] = "|cFFfa020aE|r|cFFFCB507S|r|cFFfa020aP|r",
	["RU"] = "|cFFFFFFFFR|r|cFF0062FFU|r|cFFE4181CS|r",
	["PT"] = "|cFF05fa82P|r|cFFDA291CR|r|cFFFFE900T|r",
	["OCE"] = "|cFF0062FFO|r|cFFE4002BC|r|cFFFFFFFFE|r",
	["US-P"] = "|cFF0062FFU|r|cFFfa0221S|r-|cFFFFFFFFP|r",
	["US-M"] = "|cFF0062FFU|r|cFFfa0221S|r-|cFFFFFFFFM|r",
	["US-C"] = "|cFF0062FFU|r|cFFfa0221S|r-|cFFFFFFFFC|r",
	["US-E"] = "|cFF0062FFU|r|cFFfa0221S|r-|cFFFFFFFFE|r",
	["MEX"] = "|cFF006341M|r|cFFFFFFFFE|r|cFFC8102EX|r",
	["BR"] = "|cFF009739B|r|cFFFEDD00Z|r|cFF0062FFL|r"
}
local REGION_FLAG = {
	["DE"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/Germany",':20:20'),
	["FR"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/France",':20:20'),
	["GB"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/UnitedKingdom",':20:20'),
	["IT"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/Italy",':20:20'),
	["ES"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/Spain",':20:20'),
	["RU"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/Russia",':20:20'),
	["PT"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/Portugal",':20:20'),
	["OCE"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/Australia",':20:20'),
	["US-P"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/UnitedStates",':20:20'),
	["US-M"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/UnitedStates",':20:20'),
	["US-C"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/UnitedStates",':20:20'),
	["US-E"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/UnitedStates",':20:20'),
	["MEX"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/Mexico",':20:20'),
	["BR"] = E:TextureString("Interface/Addons/ElvUI_EltreumUI/Media/Textures/Countries/Brazil",':20:20'),
}
local function GetRegionRealms(regionID)
	if regionID == 1 then
		return {
		["OCE"] = {
			"Aman'Thul", "Barthilas", "Caelestrasz", "Dath'Remar", "Dreadmaul",
			"Frostmourne", "Gundrak", "Jubei'Thos", "Khaz'goroth", "Nagrand",
			"Saurfang", "Thaurissan"
		},
		["US-P"] = {
			"Aerie Peak", "Anvilmar", "Arathor", "Antonidas", "Azuremyst",
			"Baelgun", "Blade's Edge", "Bladefist", "Bronzebeard", "Cenarius",
			"Darrowmere", "Draenor", "Dragonblight", "Echo Isles", "Galakrond",
			"Gnomeregan", "Hyjal", "Kilrogg", "Korialstrasz", "Lightbringer",
			"Misha", "Moonrunner", "Nordrassil", "Proudmoore", "Shadowsong",
			"Shu'Halo", "Silvermoon", "Skywall", "Suramar", "Uldum", "Uther",
			"Velen", "Windrunner", "Blackrock", "Blackwing Lair", "Bonechewer",
			"Boulderfist", "Coilfang", "Crushridge", "Daggerspine", "Dark Iron",
			"Destromath", "Dethecus", "Dragonmaw", "Dunemaul", "Frostwolf",
			"Gorgonnash", "Gurubashi", "Kalecgos", "Kil'Jaeden", "Lethon", "Maiev",
			"Nazjatar", "Ner'zhul", "Onyxia", "Rivendare", "Shattered Halls",
			"Spinebreaker", "Spirestone", "Stonemaul", "Stormscale", "Tichondrius",
			"Ursin", "Vashj", "Blackwater Raiders", "Cenarion Circle",
			"Feathermoon", "Sentinels", "Silver Hand", "The Scryers",
			"Wyrmrest Accord", "The Venture Co"
		},
		["US-M"] = {
			"Azjol-Nerub", "AzjolNerub", "Doomhammer", "Icecrown", "Perenolde",
			"Terenas", "Zangarmarsh", "Kel'Thuzad", "Darkspear", "Deathwing",
			"Bloodscalp", "Nathrezim", "Shadow Council"
		},
		["US-C"] = {
			"Aegwynn", "Agamaggan", "Aggramar", "Akama", "Alexstrasza", "Alleria",
			"Archimonde", "Azgalor", "Azshara", "Balnazzar", "Blackhand",
			"Blood Furnace", "Borean Tundra", "Burning Legion", "Cairne",
			"Cho'gall", "Chromaggus", "Dawnbringer", "Dentarg", "Detheroc",
			"Drak'tharon", "Drak'thul", "Draka", "Eitrigg", "Emerald Dream",
			"Farstriders", "Fizzcrank", "Frostmane", "Garithos", "Garona",
			"Ghostlands", "Greymane", "Grizzly Hills", "Gul'dan", "Hakkar",
			"Hellscream", "Hydraxis", "Illidan", "Kael'thas", "Khaz Modan",
			"Kirin Tor", "Korgath", "Kul Tiras", "Laughing Skull", "Lightninghoof",
			"Madoran", "Maelstrom", "Mal'Ganis", "Malfurion", "Malorne", "Malygos",
			"Mok'Nathal", "Moon Guard", "Mug'thol", "Muradin", "Nesingwary",
			"Quel'Dorei", "Ravencrest", "Rexxar", "Runetotem", "Sargeras",
			"Scarlet Crusade", "Sen'Jin", "Sisters of Elune", "Staghelm",
			"Stormreaver", "Terokkar", "The Underbog", "Thorium Brotherhood",
			"Thunderhorn", "Thunderlord", "Twisting Nether", "Vek'nilash",
			"Whisperwind", "Wildhammer", "Winterhoof"
		},
		["US-E"] = {
			"Altar of Storms", "Alterac Mountains", "Andorhal", "Anetheron",
			"Anub'arak", "Area 52", "Argent Dawn", "Arthas", "Arygos", "Auchindoun",
			"Black Dragonflight", "Bleeding Hollow", "Bloodhoof", "Burning Blade",
			"Dalaran", "Dalvengyr", "Demon Soul", "Drenden", "Durotan", "Duskwood",
			"Earthen Ring", "Eldre'Thalas", "Elune", "Eonar", "Eredar", "Executus",
			"Exodar", "Fenris", "Firetree", "Garrosh", "Gilneas", "Gorefiend",
			"Grizzly Hills", "Haomarush", "Jaedenar", "Kargath", "Khadgar",
			"Lightning's Blade", "Llane", "Lothar", "Magtheridon", "Mannoroth",
			"Medivh", "Nazgrel", "Norgannon", "Ravenholdt", "Scilla", "Shadowmoon",
			"Shandris", "Shattered Hand", "Skullcrusher", "Smolderthorn",
			"Steamwheedle Cartel", "Stormrage", "Tanaris", "The Forgotten Coast",
			"Thrall", "Tortheldrin", "Trollbane", "Turalyon", "Uldaman",
			"Undermine", "Warsong", "Ysera", "Ysondre", "Zul'jin", "Zuluhed"
		},
		["MEX"] = {"Drakkari", "Quel'Thalas", "Ragnaros"},
		["BR"] = {"Azralon", "Gallywix", "Goldrinn", "Nemesis", "Tol Barad"}
		}
	elseif regionID == 3 then
		return {
		["DE"] = {
			"Aegwynn", "Alexstrasza", "Alleria", "Aman’Thul", "Aman'Thul", "Ambossar",
			"Anetheron", "Antonidas", "Anub'arak", "Area52", "Arthas",
			"Arygos", "Azshara", "Baelgun", "Blackhand", "Blackmoore",
			"Blackrock", "Blutkessel", "Dalvengyr", "DasKonsortium",
			"DasSyndikat", "DerMithrilorden", "DerRatvonDalaran",
			"DerAbyssischeRat", "Destromath", "Dethecus", "DieAldor",
			"DieArguswacht", "DieNachtwache", "DieSilberneHand", "DieTodeskrallen",
			"DieewigeWacht", "DunMorogh", "Durotan", "Echsenkessel", "Eredar",
			"FestungderStürme", "Forscherliga", "Frostmourne", "Frostwolf",
			"Garrosh", "Gilneas", "Gorgonnash", "Gul'dan", "Kargath", "Kel'Thuzad",
			"Khaz'goroth", "Kil'jaeden", "Krag'jin", "KultderVerdammten", "Lordaeron",
			"Lothar", "Madmortem", "Mal'Ganis", "Malfurion", "Malorne", "Malygos", "Mannoroth",
			"Mug'thol", "Nathrezim", "Nazjatar", "Nefarian", "Nera'thor", "Nethersturm",
			"Norgannon", "Nozdormu", "Onyxia", "Perenolde", "Proudmoore", "Rajaxx", "Rexxar",
			"Sen'jin", "Shattrath", "Taerar", "Teldrassil", "Terrordar", "Theradras", "Thrall",
			"Tichondrius", "Tirion", "Todeswache", "Ulduar", "Un'Goro", "Vek'lor", "Wrathbringer",
			"Ysera", "ZirkeldesCenarius", "Zuluhed"
		},
		["FR"] = {
			"Arakarahm", "Arathi", "Archimonde", "Chantséternels", "Cho’gall", "Cho'gall",
			"ConfrérieduThorium", "ConseildesOmbres", "Dalaran", "Drek’Thar", "Drek'Thar",
			"Eitrigg", "Eldre’Thalas", "Eldre'Thalas", "Elune", "Garona", "Hyjal", "Illidan",
			"Kael’thas", "Kael'thas", "KhazModan", "KirinTor", "Krasus", "LaCroisadeécarlate",
			"LesClairvoyants", "LesSentinelles", "MarécagedeZangar", "Medivh", "Naxxramas",
			"Ner’zhul", "Ner'zhul", "Rashgarroth", "Sargeras", "Sinstralis", "Suramar",
			"Templenoir", "Throk’Feroth", "Throk'Feroth", "Uldaman", "Varimathras", "Vol’jin",
			"Vol'jin", "Ysondre"
		},
		["GB"] = {
			"AeriePeak", "Agamaggan", "Aggramar", "Ahn'Qiraj", "Al'Akir", "Alonsus", "Anachronos",
			"Arathor", "ArenaPass", "ArenaPass1", "ArgentDawn", "Aszune", "Auchindoun", "AzjolNerub",
			"Azuremyst", "Balnazzar", "Blade'sEdge", "Bladefist", "Bloodfeather", "Bloodhoof", "Bloodscalp",
			"Boulderfist", "BronzeDragonflight", "Bronzebeard", "BurningBlade", "BurningLegion", "BurningSteppes",
			"C'Thun", "ChamberofAspects", "Chromaggus", "ColinasPardas", "Crushridge", "CultedelaRivenoire",
			"Daggerspine", "DarkmoonFaire", "Darksorrow", "Darkspear", "Deathwing", "DefiasBrotherhood",
			"Dentarg", "Doomhammer", "Draenor", "Dragonblight", "Dragonmaw", "Drak'thul", "Dunemaul",
			"EarthenRing", "EmeraldDream", "Emeriss", "Eonar", "Executus", "Frostmane", "Frostwhisper",
			"Genjuros", "Ghostlands", "GrimBatol", "Hakkar", "Haomarush", "Hellfire", "Hellscream",
			"Jaedenar", "Karazhan", "Kazzak", "Khadgar", "Kilrogg", "Kor'gall", "KulTiras", "LaughingSkull",
			"Lightbringer", "Lightning'sBlade", "Magtheridon", "Mazrigos", "Moonglade", "Nagrand",
			"Neptulon" , "Nordrassil", "Outland", "Quel'Thalas", "Ragnaros", "Ravencrest", "Ravenholdt",
			"Runetotem", "Saurfang", "ScarshieldLegion", "Shadowsong", "ShatteredHalls", "ShatteredHand",
			"Silvermoon", "Skullcrusher", "Spinebreaker", "Sporeggar", "SteamwheedleCartel", "Stormrage",
			"Stormreaver", "Stormscale", "Sunstrider", "Sylvanas", "Talnivarr", "TarrenMill", "Terenas",
			"Terokkar", "TheMaelstrom", "TheSha'tar", "TheVentureCo", "Thunderhorn", "Trollbane", "Turalyon",
			"Twilight'sHammer", "TwistingNether", "Vashj", "Vek'nilash", "Wildhammer", "Xavius", "Zenedar"
		},
		["IT"] = {
			"Nemesis", "Pozzodell'Eternità"
		},
		["ES"] = {
			"DunModr", "EuskalEncounter", "Exodar", "LosErrantes", "Minahonda", "Sanguino", "Shen'dralar",
			"Tyrande", "Uldum", "Zul'jin"
		},
		["RU"] = {
			"Азурегос", "Борейскаятундра", "ВечнаяПесня", "Галакронд", "Голдринн", "Гордунни",
			"Гордунни", "Гром", "Дракономор", "Корольлич", "Пиратскаябухта", "Подземье", "ПропускнаАрену1",
			"Разувий", "Ревущийфьорд", "СвежевательДуш", "Седогрив", "СтражСмерти", "Термоштепсель",
			"ТкачСмерти", "ЧерныйШрам", "Ясеневыйлес"
		},
		["PT"] = {"Aggra(Português)"}
		}
	end
end

local function GetForeverServers(regionID)
	if regionID == 1 then
		return {
			["6796"] = "US-E",
			["6929"] = "US-E",
			["6931"] = "US-E",
			["6933"] = "US-E",
			["6794"] = "US-P",
			["6921"] = "US-P",
			["6923"] = "US-P",
			["6925"] = "US-P",
			["6797"] = "OCE",
			["6801"] = "OCE",
		}
	end
end

local LFG_LIST_INACTIVE_STATUSES = {
	["cancelled"] = true,
	["failed"] = true,
	["declined"] = true,
	["timedout"] = true,
	["invitedeclined"] = true,
	["declined_delisted"] = true,
	["declined_full"] = true,
}

local foreverLFGDebug = false
local foreverDebugButton

function ElvUI_EltreumUI:ToggleForeverLFGDebug()
	foreverLFGDebug = not foreverLFGDebug
	ElvUI_EltreumUI:Print("Forever LFG debug "..(foreverLFGDebug and "enabled" or "disabled"))
	if foreverDebugButton then
		foreverDebugButton:SetShown(foreverLFGDebug)
	end
	if _G.LFGBrowseFrame and _G.LFGBrowseFrame:IsShown() then
		_G.LFGBrowseFrame:UpdateResults()
	end
end

--LFG Spec Icons, based on https://wago.io/cFpgwuLe0
function ElvUI_EltreumUI:DungeonRoleIcons()
	if E.db.ElvUI_EltreumUI.skins.groupfinderSpecIcons then
		if self.DungeonRoleIconsHooked then return end
		self.DungeonRoleIconsHooked = true

		if E.Forever then
			--forever lfg
			local roleTextures
			if E.db.ElvUI_EltreumUI.otherstuff.eltruismroleicons and E.db.ElvUI_EltreumUI.otherstuff.roleiconstype == "CUSTOM" and E.db.ElvUI_EltreumUI.otherstuff.eltruismroleiconscustomtank ~= "" and E.db.ElvUI_EltreumUI.otherstuff.eltruismroleiconscustomhealer ~= "" and E.db.ElvUI_EltreumUI.otherstuff.eltruismroleiconscustomdps ~= "" then
				roleTextures = {
					TANK = [[Interface\AddOns\]]..E.db.ElvUI_EltreumUI.otherstuff.eltruismroleiconscustomtank,
					HEALER = [[Interface\AddOns\]]..E.db.ElvUI_EltreumUI.otherstuff.eltruismroleiconscustomhealer,
					DAMAGER = [[Interface\AddOns\]]..E.db.ElvUI_EltreumUI.otherstuff.eltruismroleiconscustomdps,
				}
			else
				local roleStyle = (E.db.ElvUI_EltreumUI.otherstuff.eltruismroleicons and E.db.ElvUI_EltreumUI.otherstuff.roleiconstype) or "ELTRUISM"
				if roleStyle == "CUSTOM" then
					roleStyle = "ELTRUISM"
				end
				roleTextures = {
					TANK = 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Unitframes\\'..roleStyle..'\\Tank.tga',
					HEALER = 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Unitframes\\'..roleStyle..'\\Healer.tga',
					DAMAGER = 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Unitframes\\'..roleStyle..'\\DPS.tga',
				}
			end

			local roleIndex = { TANK = 1, HEALER = 2, DAMAGER = 3 }
			local classIndex = {}
			for i = 1, #_G.CLASS_SORT_ORDER do
				classIndex[_G.CLASS_SORT_ORDER[i]] = i
			end
			local atlasToRole = {
				["groupfinder-icon-role-large-tank"] = "TANK",
				["groupfinder-icon-role-large-heal"] = "HEALER",
				["groupfinder-icon-role-large-dps"] = "DAMAGER",
			}
			local foreverServers = GetForeverServers(GetCurrentRegion())
			local seenServers = {}
			local partymembers = {}
			local lfgloader

			local function GetDebugString()
				local parts = {}
				parts[#parts + 1] = "R:"..GetCurrentRegion()
				parts[#parts + 1] = "P:"..UnitGUID("player")

				local _, locID, dcID = C_AccountServices.GetPreferredPlaySettings()
				parts[#parts + 1] = "Play:"..(locID or 0)..","..(dcID or 0)

				local dcIDs, dcNames = C_AccountServices.GetPreferredDatacenterLocalities()
				if dcIDs and #dcIDs > 0 then
					local dcParts = {}
					for i = 1, #dcIDs do
						dcParts[i] = dcIDs[i].."="..dcNames[i]
					end
					parts[#parts + 1] = "DC:"..tconcat(dcParts, ",")
				end

				local locIDs, locNames = C_AccountServices.GetPreferredLocales()
				if locIDs and #locIDs > 0 then
					local locParts = {}
					for i = 1, #locIDs do
						locParts[i] = locIDs[i].."="..locNames[i]
					end
					parts[#parts + 1] = "LOC:"..tconcat(locParts, ",")
				end

				local prefixes = {}
				local counts = {}
				local _, results = C_LFGList.GetSearchResults()
				for i = 1, #results do
					local info = C_LFGList.GetSearchResultInfo(results[i])
					if info then
						local id, hex = strmatch(info.partyGUID, "Party%-(%d+)%-%d+%-(%x+)")
						if id then
							local prefix = strsub(hex, 1, 7)
							prefixes[id] = prefix
							seenServers[id] = prefix
							counts[id] = (counts[id] or 0) + 1
						end
					end
				end
				for id, prefix in pairs(seenServers) do
					if not prefixes[id] then
						prefixes[id] = prefix
						counts[id] = 0
					end
				end

				local sortedIDs = {}
				for id in pairs(prefixes) do
					sortedIDs[#sortedIDs + 1] = id
				end
				tsort(sortedIDs)

				local idParts = {}
				for i = 1, #sortedIDs do
					local id = sortedIDs[i]
					idParts[i] = id.."="..prefixes[id].."("..counts[id]..")"
				end
				parts[#parts + 1] = "IDs:"..tconcat(idParts, ",")

				return tconcat(parts, " | ")
			end

			local function HookForeverLFG()
				--debug button for unknown server ids
				foreverDebugButton = CreateFrame("Button", "EltruismLFGDebugButton", _G.LFGBrowseFrame, "UIPanelButtonTemplate")
				foreverDebugButton:SetSize(165, 22)
				foreverDebugButton:SetPoint("TOP", _G.LFGBrowseFrame, "BOTTOM", 0, -2)
				foreverDebugButton:SetText("Copy LFG Server IDs")
				S:HandleButton(foreverDebugButton)
				foreverDebugButton:SetShown(foreverLFGDebug)
				foreverDebugButton:SetScript("OnClick", function()
					E:StaticPopup_Show('ELVUI_EDITBOX', nil, nil, GetDebugString())
				end)
				foreverDebugButton:SetScript("OnEnter", function()
					_G.GameTooltip:SetOwner(foreverDebugButton, "ANCHOR_BOTTOM")
					_G.GameTooltip:AddLine("Forever LFG debug mode is enabled.")
					_G.GameTooltip:AddLine("Click to open a copyable debug string.", 1, 1, 1)
					_G.GameTooltip:Show()
				end)
				foreverDebugButton:SetScript("OnLeave", function()
					_G.GameTooltip:Hide()
				end)

				hooksecurefunc(_G.LFGBrowseFrame, "UpdateResultList", function()
					local _, results = C_LFGList.GetSearchResults()
					for i = 1, #results do
						local info = C_LFGList.GetSearchResultInfo(results[i])
						if info then
							local id, hex = strmatch(info.partyGUID, "Party%-(%d+)%-%d+%-(%x+)")
							if id then
								seenServers[id] = strsub(hex, 1, 7)
							end
						end
					end
				end)

				--role icons
				hooksecurefunc("LFGBrowseUtil_MapRoleStatesToRoleIcons", function(iconArray, isTank, isHealer, isDPS)
					local roleButtonIndex = 1
					if isTank then
						iconArray[roleButtonIndex]:SetTexture(roleTextures.TANK)
						iconArray[roleButtonIndex]:SetTexCoord(0, 1, 0, 1)
						roleButtonIndex = roleButtonIndex + 1
					end
					if isHealer then
						iconArray[roleButtonIndex]:SetTexture(roleTextures.HEALER)
						iconArray[roleButtonIndex]:SetTexCoord(0, 1, 0, 1)
						roleButtonIndex = roleButtonIndex + 1
					end
					if isDPS then
						iconArray[roleButtonIndex]:SetTexture(roleTextures.DAMAGER)
						iconArray[roleButtonIndex]:SetTexCoord(0, 1, 0, 1)
					end
				end)

				hooksecurefunc("LFGBrowseSearchEntryTooltip_UpdateAndShow", function(tooltip)
					for frame in tooltip.memberPool:EnumerateActive() do
						local role = atlasToRole[frame.Role:GetAtlas()]
						if role then
							frame.Role:SetTexture(roleTextures[role])
							frame.Role:SetTexCoord(0, 1, 0, 1)
						end
					end
				end)

				local function UpdateForeverEntry(entry)
					local enumerate = entry.DataDisplay.Enumerate
					if enumerate.EltruismClass then
						for i = 1, 5 do
							if enumerate.EltruismClass[i] then
								enumerate.EltruismClass[i]:Hide()
								enumerate.EltruismRole[i]:Hide()
							end
						end
					end

					if not entry.resultID then return end
					local resultInfo = C_LFGList.GetSearchResultInfo(entry.resultID)
					if not resultInfo then return end
					local isDelisted = resultInfo.isDelisted

					--region and server id
					if (foreverServers and E.db.ElvUI_EltreumUI.skins.groupfinderDungeonScore) or foreverLFGDebug then
						local serverID, hex = strmatch(resultInfo.partyGUID, "Party%-(%d+)%-%d+%-(%x+)")
						if serverID then
							local regionKey = foreverServers and foreverServers[serverID]
							local region
							if regionKey then
								if E.db.ElvUI_EltreumUI.skins.groupfinderIconStyle == "TEXT" then
									region = REGION_COLORED[regionKey]
								elseif regionKey == "US-E" then
									region = REGION_FLAG["US-E"].."E"
								elseif regionKey == "US-P" then
									region = REGION_FLAG["US-P"].."W"
								else
									region = REGION_FLAG[regionKey]
								end
							elseif foreverLFGDebug then
								region = "???"
								seenServers[serverID] = strsub(hex, 1, 7)
							end

							if region then
								if foreverLFGDebug then
									region = region.." ("..serverID..")"
								end

								local activityText = entry.ActivityName:GetText()
								if activityText and activityText ~= "" and not strfind(activityText, region, 1, true) then
									entry.ActivityName:SetFormattedText("%s %s", region, activityText)
								end
							end
						end
					end

					--solo
					if resultInfo.numMembers == 1 then
						local memberInfo = C_LFGList.GetSearchResultPlayerInfo(entry.resultID, 1)
						if memberInfo and entry.ClassIcon:IsShown() then
							entry.ClassIcon:SetTexture(ElvUI_EltreumUI:GetClassIcons("GRADIENT", memberInfo.classFilename, false, "64", true))
							entry.ClassIcon:SetTexCoord(0, 1, 0, 1)
						end
					end

					--raid role counts
					if entry.DataDisplay.RoleCount:IsShown() then
						local rolecount = entry.DataDisplay.RoleCount
						local alpha = isDelisted and 0.5 or 1
						rolecount.TankIcon:SetTexture(roleTextures.TANK)
						rolecount.TankIcon:SetTexCoord(0, 1, 0, 1)
						rolecount.TankIcon:SetSize(18, 18)
						rolecount.TankIcon:SetAlpha(alpha)
						rolecount.HealerIcon:SetTexture(roleTextures.HEALER)
						rolecount.HealerIcon:SetTexCoord(0, 1, 0, 1)
						rolecount.HealerIcon:SetSize(18, 18)
						rolecount.HealerIcon:SetAlpha(alpha)
						rolecount.DamagerIcon:SetTexture(roleTextures.DAMAGER)
						rolecount.DamagerIcon:SetTexCoord(0, 1, 0, 1)
						rolecount.DamagerIcon:SetSize(18, 18)
						rolecount.DamagerIcon:SetAlpha(alpha)
					end

					--group class and role icons
					if enumerate:IsShown() then
						local _, maxNumPlayers = _G.LFGBrowseUtil_GetBestDisplayTypeForActivityIDs(resultInfo.activityIDs)
						wipe(partymembers)
						for i = 1, resultInfo.numMembers do
							local playerInfo = C_LFGList.GetSearchResultPlayerInfo(entry.resultID, i)
							if playerInfo then
								local role, class = playerInfo.assignedRole, playerInfo.classFilename
								partymembers[#partymembers + 1] = { roleIndex[role] or 4, classIndex[class] or 99, class, role }
							end
						end

						tsort(partymembers, function(a, b)
							if a[1] ~= b[1] then
								return a[1] < b[1]
							else
								return a[2] < b[2]
							end
						end)

						enumerate.EltruismClass = enumerate.EltruismClass or {}
						enumerate.EltruismRole = enumerate.EltruismRole or {}
						local totalSlots = min(maxNumPlayers, #enumerate.Icons)
						for i = 1, #partymembers do
							local iconIndex = totalSlots - i + 1
							if iconIndex < 1 then break end

							local slotIcon = enumerate.Icons[iconIndex]
							slotIcon:Hide()

							if not enumerate.EltruismClass[iconIndex] then
								enumerate.EltruismClass[iconIndex] = enumerate:CreateTexture(nil, "ARTWORK")
								enumerate.EltruismClass[iconIndex]:SetSize(22, 22)
								enumerate.EltruismClass[iconIndex]:SetPoint("CENTER", slotIcon, "CENTER", 0, -6)
								enumerate.EltruismRole[iconIndex] = enumerate:CreateTexture(nil, "OVERLAY")
								enumerate.EltruismRole[iconIndex]:SetSize(12, 12)
								enumerate.EltruismRole[iconIndex]:SetPoint("BOTTOM", enumerate.EltruismClass[iconIndex], "TOP", 0, 1)
							end

							enumerate.EltruismClass[iconIndex]:SetTexture(ElvUI_EltreumUI:GetClassIcons("GRADIENT", partymembers[i][3], false, "64", true))
							enumerate.EltruismClass[iconIndex]:SetTexCoord(0, 1, 0, 1)
							enumerate.EltruismClass[iconIndex]:SetDesaturated(isDelisted)
							enumerate.EltruismClass[iconIndex]:SetAlpha(isDelisted and 0.5 or 1)
							enumerate.EltruismClass[iconIndex]:Show()

							local roleTex = roleTextures[partymembers[i][4]]
							if roleTex then
								enumerate.EltruismRole[iconIndex]:SetTexture(roleTex)
								enumerate.EltruismRole[iconIndex]:SetTexCoord(0, 1, 0, 1)
								enumerate.EltruismRole[iconIndex]:SetDesaturated(isDelisted)
								enumerate.EltruismRole[iconIndex]:SetAlpha(isDelisted and 0.5 or 1)
								enumerate.EltruismRole[iconIndex]:Show()
							else
								enumerate.EltruismRole[iconIndex]:Hide()
							end
						end
					end
				end
				if _G.LFGBrowseSearchEntry_Update then
					hooksecurefunc("LFGBrowseSearchEntry_Update", UpdateForeverEntry)
				elseif _G.LFGBrowseSearchEntryMixin then
					hooksecurefunc(_G.LFGBrowseSearchEntryMixin, "Update", UpdateForeverEntry)
					if _G.LFGBrowseFrame and _G.LFGBrowseFrame.ScrollBox then
						_G.LFGBrowseFrame.ScrollBox:ForEachFrame(function(frame)
							if frame.Update and not frame.EltruismUpdateHooked then
								hooksecurefunc(frame, "Update", UpdateForeverEntry)
								frame.EltruismUpdateHooked = true
								if frame.resultID then
									UpdateForeverEntry(frame)
								end
							end
						end)
					end
				end
			end

			if IsAddOnLoaded("Blizzard_GroupFinder_VanillaStyle") then
				HookForeverLFG()
			else
				lfgloader = CreateFrame("Frame")
				lfgloader:RegisterEvent("ADDON_LOADED")
				lfgloader:SetScript("OnEvent", function(_, _, addon)
					if addon == "Blizzard_GroupFinder_VanillaStyle" then
						HookForeverLFG()
						lfgloader:UnregisterAllEvents()
					end
				end)
			end

			return
		end
		local role_order = _G.LFG_LIST_GROUP_DATA_ROLE_ORDER
		local class_order = _G.LFG_LIST_GROUP_DATA_CLASS_ORDER
		local raidClassColors = _G.RAID_CLASS_COLORS

		local roleIndex = {}
		local classIndex = {}

		for i=1, #role_order do
			roleIndex[role_order[i]] = i
		end

		for i=1, #class_order do
			classIndex[class_order[i]] = i
		end

		--C_LFGList.GetSearchResultMemberInfo returns a localized name for the spec, which would fail in other languages, so get the localized name and icon for the spec before running
		local GetSpecializationInfoForClassID = _G.GetSpecializationInfoForClassID
		local iconTable = {}
		for classID = 1, 13 do --13 classes in retail
			if GetClassInfo(classID) then --nil check for classic
				local className = select(2, GetClassInfo(classID))
				iconTable[className] = {}
				if E.Retail and E.db.ElvUI_EltreumUI.skins.groupfinderSpecIconsType == "SPEC" then
					for i = 1, 4 do --druids have 4 in retail
						--local id, name, description, icon, role, isRecommended, isAllowed = GetSpecializationInfoForClassID(classID, specIndex)
						local _, name, _, icon = GetSpecializationInfoForClassID(classID, i)
						if name and icon then --nil check for classic
							iconTable[className][name] = icon
						end
					end
				else
					--iconTable[className] = _G.CLASS_ICON_TCOORDS[className]
					--get rid of the border
					iconTable[className][1] = _G.CLASS_ICON_TCOORDS[className][1] + 0.02
					iconTable[className][2] = _G.CLASS_ICON_TCOORDS[className][2] - 0.02
					iconTable[className][3] = _G.CLASS_ICON_TCOORDS[className][3] + 0.02
					iconTable[className][4] = _G.CLASS_ICON_TCOORDS[className][4] - 0.02
				end
			end
		end

		--filter spam
		if E.Retail then
			local function UpdateResultList(frame)
				local results = frame.results
				if (not frame:IsShown()) then
					return
				end
				local numResults = #results
				if numResults > 0 then
					local filtered = false
					for j = numResults, 1, -1 do
						local searchResultInfo = C_LFGList.GetSearchResultInfo(results[j])
						if searchResultInfo then
							local score = searchResultInfo.leaderOverallDungeonScore or 0
							--doesnt seem to work in raid tab due to some of the fields being protected
							if score < 1 and searchResultInfo.voiceChat ~= "" then --no score and voice chat? its spam
								tremove(results, j)
								filtered = true
							end
						end
					end
					if filtered then
						_G.LFGListSearchPanel_UpdateResults(frame)
					end
				end
			end
			hooksecurefunc("LFGListSearchPanel_UpdateResultList", UpdateResultList)
		end

		local normalizedRealms
		local normalizedRealmRegion
		local playerNormalizedRealm
		local function GetRegion(name)
			if not name then return nil end
			local regionID = GetCurrentRegion()
			if normalizedRealmRegion ~= regionID then
				normalizedRealmRegion = regionID
				local regionTable = GetRegionRealms(regionID)
				if regionTable then
					normalizedRealms = {}
					for regionvalue, regionRealms in pairs(regionTable) do
						for _, realm in pairs(regionRealms) do
							normalizedRealms[realm:lower():gsub(" ", "")] = regionvalue
						end
					end
				else
					normalizedRealms = nil
				end
			end
			if not normalizedRealms then return nil end
			local leaderRealm = name:match("%-(.+)")
			if leaderRealm then
				leaderRealm = leaderRealm:lower():gsub(" ", "")
			else
				if not playerNormalizedRealm then
					playerNormalizedRealm = GetRealmName():lower():gsub(" ", "")
				end
				leaderRealm = playerNormalizedRealm
			end
			return normalizedRealms[leaderRealm]
		end

		local function SortPartyByRole(a, b)
			if a[1] ~= b[1] then
				return a[1] < b[1]
			else
				return a[2] < b[2]
			end
		end

		local function SortPartyByClass(a, b)
			return a[2] < b[2]
		end

		local partymembers = {}
		local partymemberPool = {}

		--add spec icons and IO and region
		local function SearchEntry_Update(entry)
			if _G.LFGListFrame.EntryCreation:IsShown() then return end
			if not _G.LFGListFrame.SearchPanel:IsShown() then return end
			if not entry.resultID then return end
			local resultInfo = C_LFGList.GetSearchResultInfo(entry.resultID)
			if not resultInfo or not resultInfo.activityIDs or not resultInfo.activityIDs[1] then return end
			local activityTable = C_LFGList.GetActivityInfoTable(resultInfo.activityIDs[1]) --can be secret it seems
			if not activityTable then return end
			local categoryID = activityTable.categoryID

			--start of the io/region thing
			if E.db.ElvUI_EltreumUI.skins.groupfinderDungeonScore then
				if categoryID == 2 or categoryID == 7 then --not in arenas (4)
					if E.Retail then
						local regionID = GetCurrentRegion()
						if regionID == 1 or regionID == 3 then
							local regionKey = GetRegion(resultInfo.leaderName)
							local region
							if REGION_COLORED[regionKey] then
								if E.db.ElvUI_EltreumUI.skins.groupfinderIconStyle == "TEXT" then
									region = REGION_COLORED[regionKey]
								else
									region = REGION_FLAG[regionKey]
								end
							else
								region = "???"
							end

							--appears to still double the text sometimes
							local actText = entry.ActivityName:GetText()
							if actText ~= nil and actText ~= "" then
								if not strfind(actText, region, 1, true) then
									entry.ActivityName:SetFormattedText("%s %s", region, actText)
									entry.ActivityName.EltruismRegion = true
								else
									entry.ActivityName.EltruismRegion = false
								end
							end
						end
						local name = entry.Name:GetText()
						if name ~= nil then
							local score = resultInfo.leaderOverallDungeonScore or 0
							local color = C_ChallengeMode.GetDungeonScoreRarityColor(score) or { r = 1, g = 1, b = 1 }
							local hex = E:RGBToHex(color.r, color.g, color.b, 'ff')
							if not name:match(hex) then
								entry.Name:SetText("[|c"..hex..score.."|r] "..name)
							end
							entry.Name:SetWidth(176)
						end
					end
				end
			end
			--end of the io/region thing

			-- reset textures
			local resetCount = entry.DataDisplay.Enumerate.EltruismMaxShown or 5
			for i = 1, resetCount do
				if entry.DataDisplay.Enumerate[i] then
					entry.DataDisplay.Enumerate[i]:Hide()
					entry.DataDisplay.Enumerate[i.."b"]:Hide()
					if E.Retail then
						entry.DataDisplay.Enumerate[i.."c"]:Hide()
					end
				end
			end

			--only in dungeon or arena listings
			if categoryID == 2 or categoryID == 4 or categoryID == 7 then
				local maxNumPlayers = activityTable.maxNumPlayers
				local numMembers = resultInfo.numMembers
				local useSpecIcons = E.Retail and E.db.ElvUI_EltreumUI.skins.groupfinderSpecIconsType == "SPEC"
				local memberCount = 0

				for i = 1, numMembers do
					local playerInfo = C_LFGList.GetSearchResultPlayerInfo(entry.resultID, i)
					if playerInfo then
						local role, class, specLocalized, isLeaver = playerInfo.assignedRole, playerInfo.classFilename, playerInfo.specName, playerInfo.isLeaver
						local icon
						if useSpecIcons then
							icon = iconTable[class] and specLocalized and iconTable[class][specLocalized]
						else
							icon = iconTable[class]
						end
						memberCount = memberCount + 1
						local member = partymemberPool[memberCount]
						if not member then
							member = {}
							partymemberPool[memberCount] = member
						end
						member[1] = roleIndex[role]
						member[2] = classIndex[class]
						member[3] = raidClassColors[class]
						member[4] = icon
						member[5] = isLeaver
						partymembers[memberCount] = member
					end
				end
				for j = #partymembers, memberCount + 1, -1 do
					partymembers[j] = nil
				end

				if categoryID == 2 then --sort dungeon members
					tsort(partymembers, SortPartyByRole)
				else
					tsort(partymembers, SortPartyByClass)
				end

				entry.DataDisplay:SetPoint("RIGHT", entry.DataDisplay:GetParent(), "RIGHT", 0, -5)

				local _, appStatus = C_LFGList.GetApplicationInfo(entry.resultID)
				local isInactive = entry.isNowFilteredOut or (LFG_LIST_INACTIVE_STATUSES[appStatus] and true or false) or resultInfo.isDelisted
				if numMembers > resetCount then
					entry.DataDisplay.Enumerate.EltruismMaxShown = numMembers
				end

				for i = 1, numMembers do
					local member = partymembers[i]
					if not member then break end
					if not entry.DataDisplay.Enumerate[i] then
						entry.DataDisplay.Enumerate[i] = entry.DataDisplay:CreateTexture(nil, "BORDER")
						entry.DataDisplay.Enumerate[i]:SetSize(17, 17)
					end
					if not entry.DataDisplay.Enumerate[i.."b"] then
						entry.DataDisplay.Enumerate[i.."b"] = entry.DataDisplay:CreateTexture(nil, "BACKGROUND")
						entry.DataDisplay.Enumerate[i.."b"]:SetSize(19, 19)
					end
					if E.Retail then
						if not entry.DataDisplay.Enumerate[i.."c"] then
							entry.DataDisplay.Enumerate[i.."c"] = entry.DataDisplay:CreateTexture(nil, "BORDER")
							entry.DataDisplay.Enumerate[i.."c"]:SetSize(10, 10)
							entry.DataDisplay.Enumerate[i.."c"]:SetAtlas('groupfinder-icon-leaver',false)
						end
					end

					entry.DataDisplay.Enumerate[i]:SetPoint("RIGHT", entry.DataDisplay.Enumerate, "RIGHT", -13 - 21*(maxNumPlayers-i), -1)
					if member[4] then
						entry.DataDisplay.Enumerate[i]:Show()
						if useSpecIcons then
							entry.DataDisplay.Enumerate[i]:SetTexture(member[4])
							entry.DataDisplay.Enumerate[i]:SetTexCoord(0.08,0.92,0.08,0.92)
						else
							entry.DataDisplay.Enumerate[i]:SetTexture("Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES")
							entry.DataDisplay.Enumerate[i]:SetTexCoord(unpack(member[4]))
						end
					end

					if isInactive then
						entry.DataDisplay.Enumerate[i]:SetDesaturated(true)
						entry.DataDisplay.Enumerate[i.."b"]:SetDesaturated(true)
					else
						entry.DataDisplay.Enumerate[i]:SetDesaturated(false)
						entry.DataDisplay.Enumerate[i.."b"]:SetDesaturated(false)
					end

					--leaver icon
					if E.Retail then
						if member[5] then
							entry.DataDisplay.Enumerate[i.."c"]:SetPoint("CENTER", entry.DataDisplay.Enumerate[i], "TOPRIGHT", 0, 2)
							entry.DataDisplay.Enumerate[i.."c"]:Show()
						else
							entry.DataDisplay.Enumerate[i.."c"]:Hide()
						end
					end

					local r, g, b, _ = member[3]:GetRGBA()
					entry.DataDisplay.Enumerate[i.."b"]:SetPoint("CENTER", entry.DataDisplay.Enumerate[i], "CENTER", 0, 0)
					entry.DataDisplay.Enumerate[i.."b"]:Show()
					entry.DataDisplay.Enumerate[i.."b"]:SetColorTexture(r, g, b, 0.75)
					entry.DataDisplay.Enumerate:Hide()
				end
			end
		end
		hooksecurefunc("LFGListSearchEntry_Update", SearchEntry_Update)

		--fix taint by replacing the function with the same function https://github.com/0xbs/premade-groups-filter/issues/64#issuecomment-1001230231
		--[[local function LFMPlus_GetPlaystyleString(playstyle,activityInfo)
			if activityInfo and playstyle ~= (0 or nil) and C_LFGList.GetLfgCategoryInfo(activityInfo.categoryID).showPlaystyleDropdown then
				local typeStr
				if activityInfo.isMythicPlusActivity then
					typeStr = "GROUP_FINDER_PVE_PLAYSTYLE"
				elseif activityInfo.isRatedPvpActivity then
					typeStr = "GROUP_FINDER_PVP_PLAYSTYLE"
				elseif activityInfo.isCurrentRaidActivity then
					typeStr = "GROUP_FINDER_PVE_RAID_PLAYSTYLE"
				elseif activityInfo.isMythicActivity then
					typeStr = "GROUP_FINDER_PVE_MYTHICZERO_PLAYSTYLE"
				end

				return typeStr and _G[typeStr .. tostring(playstyle)] or nil
			else
				return nil
			end
		end

		C_LFGList.GetPlaystyleString = function(playstyle,activityInfo)
			return LFMPlus_GetPlaystyleString(playstyle, activityInfo)
		end

		--i dont like it but it taints otherwise
		--C_LFGList.SetEntryTitle = function() return end
		_G.LFGListEntryCreation_SetTitleFromActivityInfo = function(self)
			local activeEntryInfo = C_LFGList.GetActiveEntryInfo()
			if(not self.selectedActivity or not self.selectedGroup or not self.selectedCategory) then
				return
			end
			local activityID = activeEntryInfo and activeEntryInfo.activityID or (self.selectedActivity or 0)
			local activityInfo = C_LFGList.GetActivityInfoTable(activityID)
			if((activityInfo and activityInfo.isMythicPlusActivity) or not C_LFGList.IsPlayerAuthenticatedForLFG(self.selectedActivity)) then
				C_LFGList.SetEntryTitle(self.selectedActivity, self.selectedGroup, self.selectedPlaystyle)
			end
		end]]
	end
end
