local E, L = unpack(ElvUI)
local _G = _G
local string = _G.string
local stringformat = string.format
local OKAY = _G.OKAY
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local GetAddOnMetadata = _G.C_AddOns and _G.C_AddOns.GetAddOnMetadata or _G.GetAddOnMetadata
local tonumber = _G.tonumber
local select = _G.select
local GetBuildInfo = _G.GetBuildInfo
local type = _G.type
local strmatch = _G.strmatch

function ElvUI_EltreumUI:VersionCheckInit()
	if E.private.ElvUI_EltreumUI.install_version < ElvUI_EltreumUI.Version then
		ElvUI_EltreumUI:DatabaseConversions()
	end
	if E.private.ElvUI_EltreumUI.install_version and E.private.ElvUI_EltreumUI.install_version < ElvUI_EltreumUI.Version then
		ElvUI_EltreumUI:ProfileCheck()
	end
	ElvUI_EltreumUI:ElvUIVersionCheck()
end

function ElvUI_EltreumUI:ElvUIVersionCheck()
	E.PopupDialogs["ELVUIVERSIONCHECK"] = {
		text = L["Your ElvUI version is out of date, please update to avoid issues!"].."\n\n"..L["Your ElvUI Version:"].."   "..E.versionString.."\n"..L["Latest ElvUI Version:"].."   "..GetAddOnMetadata("ElvUI_EltreumUI", 'X-ElvUI'),
		--button1 = OKAY,
		timeout = 0,
		whileDead = 1,
		hideOnEscape = false,
	}
	E.PopupDialogs["ELVUIVERSIONCHECK2"] = {
		text = L["Your ElvUI version is higher than expected for Eltruism, please update Eltruism or you might run into issues.\n|cffFF0000(You are likely having errors right now!)|r"],
		button1 = OKAY,
		timeout = 0,
		whileDead = 1,
		hideOnEscape = false,
	}
	E.PopupDialogs["GAMEVERSIONCHECKHIGHER"] = {
		text = L["Your World of Warcraft version is higher than expected for Eltruism, please update Eltruism or you might run into issues.\n|cffFF0000(You are likely having errors right now!)|r"],
		button1 = OKAY,
		timeout = 0,
		whileDead = 1,
		hideOnEscape = false,
	}
	E.PopupDialogs["GAMEVERSIONCHECKLOWER"] = {
		text = L["Your World of Warcraft version is older than Eltruism, you might run into issues!"],
		button1 = OKAY,
		timeout = 0,
		whileDead = 1,
		hideOnEscape = false,
	}
	E.PopupDialogs["USEELVUIDEV"] = {
		text = L["You are using Eltruism Dev\nIt is highly recommended to use ElvUI Dev"],
		button1 = OKAY,
		timeout = 0,
		whileDead = 1,
		hideOnEscape = false,
	}

	--check if using alpha, recommend elvui dev
	if ElvUI_EltreumUI.DevRelease then
		local elvuivcheck = GetAddOnMetadata("ElvUI", 'Version')
		local _, extra = strmatch(elvuivcheck, '^v?([%d.]+)(.*)')
		local isDev = (elvuivcheck == "@project-version@") or (extra and extra ~= "")
		if not isDev then
			E:StaticPopup_Show('USEELVUIDEV')
		end
	end

	--elvui check
	if E.version < 99999 then
		if E.version < (tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-ElvUI'))) then
			E:StaticPopup_Show('ELVUIVERSIONCHECK')
			ElvUI_EltreumUI:Print(L["Your ElvUI version is out of date, please update to avoid issues!"])
		elseif E.version > (tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-ElvUI')) + 0.03) then
			E:StaticPopup_Show('ELVUIVERSIONCHECK2')
			ElvUI_EltreumUI:Print(L["Your ElvUI version is higher than expected for Eltruism, please update Eltruism or you might run into issues.\n|cffFF0000(You are likely having errors right now!)|r"])
		end
	end

	--game version check
	local currentversion = select(4,GetBuildInfo())
	local requiredversion = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-Interface'))
	if _G.PTR_IssueReporter and (currentversion == tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfacePTR'))) then
		requiredversion = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfacePTR'))
	elseif E.Classic then
		requiredversion = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfaceVanilla'))
	elseif E.TBC then
		requiredversion = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfaceTBC'))
	elseif E.Wrath then
		requiredversion = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfaceWrath'))
	elseif E.Mists then
		requiredversion = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfaceMists'))
	elseif E.Forever then
		requiredversion = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfaceForever'))
	end
	if requiredversion < tonumber(currentversion) then
		E:StaticPopup_Show('GAMEVERSIONCHECKHIGHER')
		ElvUI_EltreumUI:Print(L["Your World of Warcraft version is higher than expected for Eltruism, please update Eltruism or you might run into issues.\n|cffFF0000(You are likely having errors right now!)|r"])
	elseif requiredversion > tonumber(currentversion) then
		E:StaticPopup_Show('GAMEVERSIONCHECKLOWER')
		ElvUI_EltreumUI:Print(L["Your World of Warcraft version is older than Eltruism, you might run into issues!"])
	end
end

function ElvUI_EltreumUI:ProfileCheck()
	if E.db.ElvUI_EltreumUI.otherstuff.ABlikeWA then
		ElvUI_EltreumUI:Print("You are using WeakAuras mode for ActionBars. If you wish to stop using it, make sure to disable by typing /eltruism weakauras or disabling it in the options, failing to do can cause errors")
	end

	if E.db.ElvUI_EltreumUI.skins.doom.maxAlpha > 1 then --fix alpha values
		E.db.ElvUI_EltreumUI.skins.doom.maxAlpha = (E.db.ElvUI_EltreumUI.skins.doom.maxAlpha * 0.01)
	end

	--fix due to variable type change
	if type(E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture.portraits.player.rare) == "boolean" then
		E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture.portraits.player.rare = "NONE"
	end

	--remove entries no longer used
	if E.db.ElvUI_EltreumUI.skins.classiconsblizz then
		E.db.ElvUI_EltreumUI.skins.classiconsblizz = nil
		E.db.ElvUI_EltreumUI.skins.classiconsstyle = "BLIZZARD"
	end
	if E.db.ElvUI_EltreumUI.skins.classiconsreleaf then
		E.db.ElvUI_EltreumUI.skins.classiconsreleaf = nil
		E.db.ElvUI_EltreumUI.skins.classiconsstyle = "RELEAF"
	end

	--changes only for my profiles
	--if not (ElvDB.profileKeys[E.mynameRealm]:match("Eltreum DPS") or ElvDB.profileKeys[E.mynameRealm]:match("Eltreum Healer")) then
	--	return
	--elseif E.private.ElvUI_EltreumUI.install_version >= "4.1.2" and E.private.ElvUI_EltreumUI.install_version < "4.1.3" then --fix era priest paging shadowform
	--end

	--issue with old tooltip itemCount
	if type(E.db.tooltip.itemCount) ~= "table" then
		E.db.tooltip.itemCount = {
			bags = false,
			bank = false,
			stack = false
		}
	end

	--fix the style filter
	--[[if E.global.nameplates.filters.EltreumWorldCombatFriendly and not E.global.nameplates.filters.EltreumWorldCombatFriendly.triggers.instanceType.none then
		E.global["nameplates"]["filters"]["EltreumWorldCombatFriendly"]["triggers"]["instanceType"]["none"] = true
	end]]


	E.private.ElvUI_EltreumUI.install_version = ElvUI_EltreumUI.Version
	local version = (stringformat("|cff82B4ff"..ElvUI_EltreumUI.Version.."|r"))
	ElvUI_EltreumUI:Print("Welcome to version "..version..". If you have any issues please join the |TInterface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\tinydisc.tga:0:0:0:0|t Discord for help")
	if E.db.ElvUI_EltreumUI.autoupdate then
		ElvUI_EltreumUI:UpdateEltruismSettings(true)
		ElvUI_EltreumUI:UpdateElvUISettings(true)
	end
end
