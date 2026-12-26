local E, L = unpack(ElvUI)
local _G = _G
local string = _G.string
local stringformat = string.format
local OKAY = _G.OKAY
local GetAddOnMetadata = _G.C_AddOns and _G.C_AddOns.GetAddOnMetadata or _G.GetAddOnMetadata
local tonumber = _G.tonumber
local select = _G.select
local GetBuildInfo = _G.GetBuildInfo
local type = _G.type
local strmatch = _G.strmatch

function ElvUI_EltreumUI:CompareVersion(v1, v2)
	if not v1 or not v2 then return 0 end
	local maj1, min1, pat1, hot1, ext1 = strmatch(v1, "^v?(%d+)%.?(%d*)%.?(%d*)%.?(%d*)(.*)")
	local maj2, min2, pat2, hot2, ext2 = strmatch(v2, "^v?(%d+)%.?(%d*)%.?(%d*)%.?(%d*)(.*)")
	maj1, min1, pat1, hot1 = tonumber(maj1) or 0, tonumber(min1) or 0, tonumber(pat1) or 0, tonumber(hot1) or 0
	maj2, min2, pat2, hot2 = tonumber(maj2) or 0, tonumber(min2) or 0, tonumber(pat2) or 0, tonumber(hot2) or 0
	if maj1 ~= maj2 then return maj1 < maj2 and -1 or 1 end
	if min1 ~= min2 then return min1 < min2 and -1 or 1 end
	if pat1 ~= pat2 then return pat1 < pat2 and -1 or 1 end
	if hot1 ~= hot2 then return hot1 < hot2 and -1 or 1 end
	ext1, ext2 = ext1 or "", ext2 or ""
	if ext1 ~= ext2 then
		if ext1 == "" then return 1 end
		if ext2 == "" then return -1 end
		return ext1 < ext2 and -1 or 1
	end
	return 0
end

function ElvUI_EltreumUI:VersionCheckInit()
	local needsUpdate = E.private.ElvUI_EltreumUI.install_version and ElvUI_EltreumUI:CompareVersion(E.private.ElvUI_EltreumUI.install_version, ElvUI_EltreumUI.Version) < 0
	if needsUpdate then
		ElvUI_EltreumUI:DatabaseConversions()
		ElvUI_EltreumUI:ProfileCheck()
	end
	ElvUI_EltreumUI:ElvUIVersionCheck()
end

function ElvUI_EltreumUI:ElvUIVersionCheck()
	E.PopupDialogs["ELVUIVERSIONCHECK"] = {
		text = L["Your ElvUI version is out of date, please update to avoid issues!"].."\n\n"..L["Your ElvUI Version:"].."|cffFF0000 "..E.versionString.."|r\n"..L["Latest ElvUI Version:"].."|cff00FF00 "..GetAddOnMetadata("ElvUI_EltreumUI", 'X-ElvUI'),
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
	local retailPTR = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfacePTR'))
	local foreverPTR = tonumber(GetAddOnMetadata("ElvUI_EltreumUI", 'X-InterfacePTRForever'))
	local isPTR = (currentversion == retailPTR) or (currentversion == foreverPTR)

	if _G.PTR_IssueReporter and isPTR then
		requiredversion = currentversion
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
