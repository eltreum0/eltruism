local E, L = unpack(ElvUI)
local _G = _G
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local EnableAddOn = _G.C_AddOns and _G.C_AddOns.EnableAddOn or _G.EnableAddOn
local DisableAddOn = _G.C_AddOns and _G.C_AddOns.DisableAddOn
local GetAddOnInfo = _G.C_AddOns and _G.C_AddOns.GetAddOnInfo or _G.GetAddOnInfo
local GetNumAddOns = _G.C_AddOns and _G.C_AddOns.GetNumAddOns or _G.GetNumAddOns
local SaveAddOns = _G.C_AddOns and _G.C_AddOns.SaveAddOns or _G.SaveAddOns
local CreateFrame = _G.CreateFrame
local GetCoinIcon = _G.C_CurrencyInfo and _G.C_CurrencyInfo.GetCoinIcon or _G.GetCoinIcon
local print = _G.print
local strlower = _G.strlower
local C_Container= _G.C_Container
local GetContainerNumSlots = E.Modern and C_Container.GetContainerNumSlots or _G.GetContainerNumSlots
local GetContainerItemID = E.Modern and C_Container.GetContainerItemID or _G.GetContainerItemID
local GetContainerItemLink = E.Modern and C_Container.GetContainerItemLink or _G.GetContainerItemLink
local UseContainerItem = E.Modern and C_Container.UseContainerItem or _G.UseContainerItem
local next = _G.next
local SendChatMessage = _G.C_ChatInfo and _G.C_ChatInfo.SendChatMessage or _G.SendChatMessage
local SetCVar = _G.C_CVar and _G.C_CVar.SetCVar or _G.SetCVar
local NUM_BAG_SLOTS = _G.NUM_BAG_SLOTS
local ReloadUI = _G.ReloadUI
local wipe = _G.wipe
local pairs = _G.pairs
local Screenshot = _G.Screenshot
local string = _G.string
local stringmatch = string.match
local tonumber =_G.tonumber
local InCombatLockdown = _G.InCombatLockdown
local ACCEPT = _G.ACCEPT
local CANCEL = _G.CANCEL
local UnitName = _G.UnitName
local UnitExists = _G.UnitExists

-- Register on init
function ElvUI_EltreumUI:LoadCommands()
	self:RegisterChatCommand('eltruism', 'RunCommands')
	self:RegisterChatCommand('eltruismdebug', 'DebugMode')

	--prevent unsafe reloads in combat
	self:RegisterChatCommand('reload', 'BlockCombatReload')
	self:RegisterChatCommand('reloadui', 'BlockCombatReload')
	self:RegisterChatCommand('rl', 'BlockCombatReload')

	--add to moveui table
	if not self.ConfigModeAddedEltruism then
		E:ConfigMode_AddGroup("ELTREUMUI",ElvUI_EltreumUI.Name)
		--tinsert(E.ConfigModeLayouts, #(E.ConfigModeLayouts) + 1, "ELTREUMUI")
		--E.ConfigModeLocalizedStrings["ELTREUMUI"] =
		self.ConfigModeAddedEltruism = true
	end
	if E.Modern then
		if _G.SuperTrackedFrameMixin and E.db.ElvUI_EltreumUI.waypoints.waytext.enable then
			if not IsAddOnLoaded("TomTom") then
				self:RegisterChatCommand('way', 'WaypointTexttoCoordinate')
				self:RegisterChatCommand('waypoint', 'WaypointTexttoCoordinate')
			else
				self:RegisterChatCommand('eway', 'WaypointTexttoCoordinate')
				self:RegisterChatCommand('ewaypoint', 'WaypointTexttoCoordinate')
				ElvUI_EltreumUI:Print("TomTom detected, commands moved to /eway and /ewaypoint")
			end
		end
		if E.db.ElvUI_EltreumUI.otherstuff.mpluskeys then
			self:RegisterChatCommand('!key', 'Keys')
			self:RegisterChatCommand('!keys', 'Keys')
		end
	end
end

local function CommandList(unknown)
	if unknown then
		ElvUI_EltreumUI:Print("|cff82B4ffYou have entered an unknown command, here's a list of commands you can use:|r")
	end
	print("|cff82B4ff/eltruismdebug on/off|r - Toggles debug mode")
	print("|cff82B4ff/eltruism|r - Opens Eltruism Config")
	print("|cff82B4ff/eltruism options/config|r - Opens Eltruism Config")
	print("|cff82B4ff/eltruism setup/install|r - Opens Eltruism Installer")
	print("|cff82B4ff/eltruism update|r - Resets/Updates Eltruism Settings to Eltreum's Defaults")
	print("|cff82B4ff/eltruism elvuiskin|r - Toggles ElvUI Skin")
	print("|cff82B4ff/eltruism paging|r - Swaps Actionbar paging between Bar 1 and Bar4, otherwise resets to Bar4")
	print("|cff82B4ff/eltruism paging <1-10>|r - Swaps Actionbar paging to specified bar")
	print("|cff82B4ff/eltruism fader|r - Toggles ElvUI Fader")
	print("|cff82B4ff/eltruism autoupdate|r - Enables automatically updating Eltruism settings")
	print("|cff82B4ff/eltruism newchar|r - Runs Chat Setup, CVars and Edit Mode functions on the current character")
	if ElvDB.profileKeys[E.mynameRealm] and (ElvDB.profileKeys[E.mynameRealm]:match("Eltreum DPS") or ElvDB.profileKeys[E.mynameRealm]:match("Eltreum Healer")) then
		print("|cff82B4ff/eltruism autoadjust|r - Toggles Borders automatically adjusting the layout")
	end
	print("|cff82B4ff/eltruism detailshide|r - Toggles Details hiding out of combat")
	print("|cff82B4ff/eltruism color|r - Toggles unitframe between light and dark modes")
	print("|cff82B4ff/eltruism gradient|r - Toggles gradient mode")
	print("|cff82B4ff/eltruism transparent|r - Toggles unitframe transparent health")
	print("|cff82B4ff/eltruism performance|r - Disables a number of functions in ElvUI and Eltruism to optimize performance")
	print("|cff82B4ff/eltruism performancecvars|r - Applies several CVars to optimize performance")
	print("|cff82B4ff/eltruism encountercheck|r - Toggles Encounter Check to improve performance during boss fights")
	print("|cff82B4ff/eltruism togglemodels|r - Toggles several models to improve performance")
	print("|cff82B4ff/eltruism universalborders|r - Toggles test mode to enable borders everywhere")
	print("|cff82B4ff/eltruism universalshadows|r - Toggles test mode to enable shadows everywhere")
	print("|cff82B4ff/eltruism modeldebug|r - Prints target 3D model portrait ID")
	print("|cff82B4ff/eltruism weakauras|r - Toggles actionbars to be similar to WeakAuras, will overwrite settings")
	print("|cff82B4ff/eltruism screenshotcomparison|r - Takes multiple screenshots at different resolutions")
	print("|cff82B4ff/eltruism loot|r - Demonstrates the LootText")
	if E.Modern then
		if not IsAddOnLoaded("TomTom") then
			print("|cff82B4ff/way and /waypoint|r - Sets a map waypoint with the supplied coordinates")
		else
			print("|cff82B4ff/eway and /ewaypoint|r - Sets a map waypoint with the supplied coordinates")
		end
		print("|cff82B4ff/eltruism holdtocast|r - Toggles Hold to Cast fix (/eltruism holdtocastdiag for diagnostics or /eltruism holdtocastrestore to restore macros)")
	end
	if E.Forever then
		print("|cff82B4ff/eltruism foreverlfgdebug|r - Toggles Forever LFG server ID debug display")
	end
	if E.Retail then
		print("|cff82B4ff/!key and /!keys|r - Links your keystone in chat")
	end
	print("|cff82B4ff/eltruism background|r - Toggles between grey and black background")
	print("|cff82B4ff/eltruism chat|r - Toggles chat between dark and transparent modes")
end

local musicplaying = false
function ElvUI_EltreumUI:RunCommands(message)
	if message == 'installer' or message == 'install' or message == 'setup' then
		E:GetModule('PluginInstaller'):Queue(ElvUI_EltreumUI:GetInstallerData())
	elseif message == 'loot' then
		--_G.CombatText:AddMessage(message, scrollFunction, r, g, b, displayType, isStaggered)
		if E.db.ElvUI_EltreumUI.loot.loottext.enable then
			local goldIcon = GetCoinIcon(9999999999)
			local silverIcon = GetCoinIcon(100)
			local copperIcon = GetCoinIcon(1)
			--RaidNotice_AddMessage(RaidWarningFrame, "Raid Boss Emote Frame Raid Warning Test Message", ChatTypeInfo["RAID_WARNING"], 10)
			if E.Retail then
				_G.EltruismCombatText:AddMessage("|T" .. goldIcon .. ":22:22:0:0:64:64:5:59:5:59|t " .. "9.999.999 Gold", _G.EltruismCombatText.StandardScroll, 1, 1, 1, nil, true)
			else
				_G.EltruismCombatText:AddMessage("|T" .. goldIcon .. ":22:22:0:0:64:64:5:59:5:59|t " .. "214.748 Gold |T" .. silverIcon .. ":22:22:0:0:64:64:5:59:5:59|t " .. "36 Silver |T" .. copperIcon .. ":22:22:0:0:64:64:5:59:5:59|t " .. "47 Copper", _G.EltruismCombatText.StandardScroll, 1, 1, 1, nil, true)
			end
		else
			_G.EltruismCombatText:AddMessage("|T" .. 136176 .. ":22:22:-11:-11:64:64:5:59:5:59|t " .. "Eltruism Loot is currently disabled!", _G.EltruismCombatText.StandardScroll, 1, 1, 1, nil, true)
		end
	elseif message == 'config' or message == 'options' or message == '' then
		if not InCombatLockdown() then
			E:ToggleOptions("ElvUI_EltreumUI")
			--E.Libs.AceConfigDialog:SelectGroup('ElvUI', 'ElvUI_EltreumUI')
		end
	elseif message == 'music' then
		if E.db.ElvUI_EltreumUI.musicEnabled then
			if not musicplaying then
				_G.StopMusic()
				_G.PlayMusic([[Interface\AddOns\ElvUI_EltreumUI\Media\Music\EltruismTheme.mp3]])
				musicplaying = true
			else
				_G.StopMusic()
				musicplaying = false
			end
		end
	elseif message == 'musictoggle' then
		if E.db.ElvUI_EltreumUI.musicEnabled then
			E.db.ElvUI_EltreumUI.musicEnabled = false
		else
			E.db.ElvUI_EltreumUI.musicEnabled = true
		end
	elseif message == 'dev' then
		if not E.db.ElvUI_EltreumUI.dev then
			E.db.ElvUI_EltreumUI.dev = true
			ElvUI_EltreumUI:Print("Development Tools Enabled, please reload")
			E:StaticPopup_Show('CONFIG_RL')
		elseif E.db.ElvUI_EltreumUI.dev then
			E.db.ElvUI_EltreumUI.dev = false
			ElvUI_EltreumUI:Print("Development Tools Disabled, please reload")
			E:StaticPopup_Show('CONFIG_RL')
		end
	elseif message == 'chat' then
		if not InCombatLockdown() then
			if E.db.chat.panelBackdrop == "HIDEBOTH" then
				ElvUI_EltreumUI:DarkChat()
			elseif E.db.chat.panelBackdrop == "SHOWBOTH" then
				ElvUI_EltreumUI:TransparentChat()
			else
				ElvUI_EltreumUI:TransparentChat()
			end
		end
	elseif message == 'transparent' then
		local UF = E:GetModule('UnitFrames')
		if E.db.unitframe.colors.transparentHealth then
			E.db.unitframe.colors.transparentHealth = false
			UF:Update_AllFrames()
			ElvUI_EltreumUI:Print("Unitframes transparent health disabled")
		else
			E.db.unitframe.colors.transparentHealth = true
			UF:Update_AllFrames()
			ElvUI_EltreumUI:Print("Unitframes transparent health enabled")
		end
	elseif message == 'color' then
		if not InCombatLockdown() then
			ElvUI_EltreumUI:ColorModes()
			E:StaticPopup_Show('CONFIG_RL')
		end
	elseif message == 'gradient' then
		if not InCombatLockdown() then
			ElvUI_EltreumUI:GradientMode()
			E:StaticPopup_Show('CONFIG_RL')
		end
	elseif message == 'weakauras' then
		E.PopupDialogs["ELTRUISMWABARWARNING"] = {
			text = L["Overwrites some profile settings to move ActionBars, Unitframes and Powers to look more similar to a WeakAura. |cffFF0000WARNING:|r This will overwrite some of your profile settings with no way to restore"],
			OnAccept = function()
				if E.db.ElvUI_EltreumUI.otherstuff.ABlikeWA then
					E.db.ElvUI_EltreumUI.otherstuff.ABlikeWA = false
					ElvUI_EltreumUI:WeakAurasLikeActionBars()
				elseif not E.db.ElvUI_EltreumUI.otherstuff.ABlikeWA then
					E.db.ElvUI_EltreumUI.otherstuff.ABlikeWA = true
					ElvUI_EltreumUI:WeakAurasLikeActionBars()
				end
			end,
			--OnCancel = function() end,
			button1 = ACCEPT,
			button2 = CANCEL,
			timeout = 0,
			whileDead = 1,
			hideOnEscape = false,
		}
		E:StaticPopup_Show('ELTRUISMWABARWARNING')
	elseif message == 'performance' then
		E.PopupDialogs["ELTRUISMPERFORMANCE"] = {
			text = L["Disabling a number of functions in ElvUI and Eltruism to optimize performance"],
			OnAccept = function()
				ElvUI_EltreumUI:PerformanceOptimization()
				ElvUI_EltreumUI:PerformanceCVars(true)
				ReloadUI()
			end,
			button1 = ACCEPT,
			button2 = CANCEL,
			timeout = 0,
			whileDead = 1,
			hideOnEscape = false,
		}
		E:StaticPopup_Show('ELTRUISMPERFORMANCE')
	elseif message == 'performancecvars' then
		ElvUI_EltreumUI:PerformanceCVars(true)
		ElvUI_EltreumUI:Print("Applied several CVars to optimize performance")
	elseif message == "encountercheck" then
		if E.db.ElvUI_EltreumUI.encountercheck then
			ElvUI_EltreumUI:Print("Disabled Encounter Check. Some functions will no longer be disabled during boss fights")
			E.db.ElvUI_EltreumUI.encountercheck = false
		else
			ElvUI_EltreumUI:Print("Enabled Encounter Check. Some functions that could improve performance will be disabled during boss fights")
			E.db.ElvUI_EltreumUI.encountercheck = true
		end
	elseif message == "togglemodels" then
		ElvUI_EltreumUI:ModelsToggle()
	elseif message == 'universalborders' then
		E.PopupDialogs["ELTRUISMBORDERTEST"] = {
			text = "Placeholder",
			OnAccept = function()
				if not E.db.ElvUI_EltreumUI.borders.universalborders then
					E.db.ElvUI_EltreumUI.borders.universalborders = true
				else
					E.db.ElvUI_EltreumUI.borders.universalborders = false
				end
				ReloadUI()
			end,
			button1 = ACCEPT,
			button2 = CANCEL,
			timeout = 0,
			whileDead = 1,
			hideOnEscape = false,
		}
		if not E.db.ElvUI_EltreumUI.borders.universalborders then
			E.PopupDialogs["ELTRUISMBORDERTEST"].text = "Test mode to enable borders everywhere\nWarning: the memory usage will increase at first, then return to normal due to the borders being created."
		else
			E.PopupDialogs["ELTRUISMBORDERTEST"].text = "Disabling test mode universal borders."
		end
		E:StaticPopup_Show('ELTRUISMBORDERTEST')
	elseif message == 'universalshadows' then
		E.PopupDialogs["ELTRUISMSHADOWTEST"] = {
			text = "Placeholder",
			OnAccept = function()
				if not E.db.ElvUI_EltreumUI.skins.shadow.universalshadows then
					E.db.ElvUI_EltreumUI.skins.shadow.universalshadows = true
				else
					E.db.ElvUI_EltreumUI.skins.shadow.universalshadows = false
				end
				ReloadUI()
			end,
			button1 = ACCEPT,
			button2 = CANCEL,
			timeout = 0,
			whileDead = 1,
			hideOnEscape = false,
		}
		if not E.db.ElvUI_EltreumUI.borders.universalshadows then
			E.PopupDialogs["ELTRUISMSHADOWTEST"].text = "Test mode to enable shadows everywhere."
		else
			E.PopupDialogs["ELTRUISMSHADOWTEST"].text = "Disabling test mode universal shadows."
		end
		E:StaticPopup_Show('ELTRUISMSHADOWTEST')
	elseif message == 'background' then
		if E.db.ElvUI_EltreumUI.unitframes.greybackground then
			ElvUI_EltreumUI:BlackBg()
		elseif not E.db.ElvUI_EltreumUI.unitframes.greybackground then
			ElvUI_EltreumUI:GreyBg()
		else
			ElvUI_EltreumUI:GreyBg()
		end
	elseif message == 'secretbgtest' then
		if not E.db.ElvUI_EltreumUI.otherstuff.colorbg then
			local valuecolors = E.myClassColor
			E.db.ElvUI_EltreumUI.otherstuff.colorbg = true
			E.db.general.backdropcolor.b = valuecolors.b*0.3
			E.db.general.backdropcolor.g = valuecolors.g*0.3
			E.db.general.backdropcolor.r = valuecolors.r*0.3
			ElvUI_EltreumUI:Print("Secret test class color background. Backdrop updated, type /eltruism secretbgtest again to disable")
		else
			E.db.general.backdropcolor.b = 0.098039215686275
			E.db.general.backdropcolor.g = 0.098039215686275
			E.db.general.backdropcolor.r = 0.098039215686275
			E.db.ElvUI_EltreumUI.otherstuff.colorbg = false
			ElvUI_EltreumUI:Print("Disabled Class Color background, using default background color instead.")
		end
		--E:UpdateMediaItems()
	elseif message == 'modeldebug' then
		if E.db.unitframe.units.target.portrait.enable and E.db.unitframe.units.target.portrait.style == "3D" and UnitExists("target") then
			ElvUI_EltreumUI:Print(UnitName("target").." ".._G["ElvUF_Target"].Portrait3D:GetModelFileID())
		else
			ElvUI_EltreumUI:Print("Target either doesn't exist or doesn't have 3D model portrait enabled")
		end
	elseif message == 'update' then
		E.PopupDialogs["ELTRUISMSETTINGSWARNING"] = {
			text = L["Resets/Updates Eltruism Settings to Eltreum's Defaults"],
			OnAccept = function()
				ElvUI_EltreumUI:UpdateEltruismSettings()
				ReloadUI()
			end,
			--OnCancel = function() end,
			button1 = ACCEPT,
			button2 = CANCEL,
			timeout = 0,
			whileDead = 1,
			hideOnEscape = false,
		}
		E:StaticPopup_Show('ELTRUISMSETTINGSWARNING')
	elseif message == 'autoupdate' then
		if not E.db.ElvUI_EltreumUI.autoupdate then
			E.db.ElvUI_EltreumUI.autoupdate = true
			ElvUI_EltreumUI:Print("Auto Update of Eltruism settings during a new version enabled")
		else
			E.db.ElvUI_EltreumUI.autoupdate = false
			ElvUI_EltreumUI:Print("Auto Update of Eltruism settings during a new version disabled")
		end
	elseif message == 'detailshide' then
		if not E.db.ElvUI_EltreumUI.skins.detailsembedooc then
			E.db.ElvUI_EltreumUI.skins.detailsembedooc = true
			ElvUI_EltreumUI:EltruismDetails()
			ElvUI_EltreumUI:Print("Details Hiding out of Combat Enabled")
		else
			E.db.ElvUI_EltreumUI.skins.detailsembedooc = false
			ElvUI_EltreumUI:Print("Details Hiding out of Combat Disabled")
		end
	elseif message == 'autoadjust' then
		if ElvDB.profileKeys[E.mynameRealm] and (ElvDB.profileKeys[E.mynameRealm]:match("Eltreum DPS") or ElvDB.profileKeys[E.mynameRealm]:match("Eltreum Healer")) then
			if not E.db.ElvUI_EltreumUI.borders.borderautoadjust then
				E.db.ElvUI_EltreumUI.borders.borderautoadjust = true
				ElvUI_EltreumUI:Print("Borders Autoadjust enabled")
			else
				E.db.ElvUI_EltreumUI.borders.borderautoadjust = false
				ElvUI_EltreumUI:Print("Borders Autoadjust disabled")
			end
		end
	elseif message == 'elvuiskin' then
		if E.db.ElvUI_EltreumUI.skins.elvui.SetTemplate then
			E.db.ElvUI_EltreumUI.skins.elvui.SetTemplate = false
			ElvUI_EltreumUI:Print("ElvUI Skin disabled")
		else
			E.db.ElvUI_EltreumUI.skins.elvui.SetTemplate = true
			ElvUI_EltreumUI:Print("ElvUI Skin enabled")
		end
		E:StaticPopup_Show('CONFIG_RL')
	elseif message == 'paging' and not stringmatch(message, 'paging%s*(%d[,.%d]*)') then
		if not InCombatLockdown() then
			ElvUI_EltreumUI:ActionPagingSwap()
		end
	elseif stringmatch(message, 'paging%s*(%d[,.%d]*)') then
		local pagingnumber = tonumber(stringmatch(message, 'paging%s*(%d[,.%d]*)'))
		if pagingnumber then
			if pagingnumber <= 10 then
				if not InCombatLockdown() then
					ElvUI_EltreumUI:ActionPagingSwap(pagingnumber)
				end
			elseif pagingnumber > 10 then
				ElvUI_EltreumUI:Print("Using ActionBar ".._G.tostring(pagingnumber).." would cause issues with some spells")
			end
		end
	elseif message == 'fader' then
		ElvUI_EltreumUI:ToggleFader()
		E:StaticPopup_Show('CONFIG_RL')
	elseif message == 'newchar' then
		E:SetupChat()
		ElvUI_EltreumUI:HandleLFG(true)
		ElvUI_EltreumUI:Print(L["ElvUI Chat has been set."])
		ElvUI_EltreumUI:SetupCVars()
		ElvUI_EltreumUI:NameplateCVars()
	elseif message == 'screenshotcomparison' then
		ElvUI_EltreumUI:Print("Taking multiple screenshots with a delay due to the API, please wait")
		E:Delay(0, function()
			SetCVar('screenshotSizeOverride', "3840x2160")
			Screenshot()
		end)
		E:Delay(1, function()
			SetCVar('screenshotSizeOverride', "2560x1440")
			Screenshot()
		end)
		E:Delay(2, function()
			SetCVar('screenshotSizeOverride', "1280x720")
			Screenshot()
		end)
		E:Delay(3, function()
			SetCVar('screenshotSizeOverride', "1920x1080")
			Screenshot()
		end)
		E:Delay(4, function()
			SetCVar('screenshotSizeOverride', "0x0")
			Screenshot()
			ElvUI_EltreumUI:Print("Native, 720p, 1080p, 1440p and 4K screenshots taken")
		end)
	elseif E.Modern and message == 'holdtocastdiag' then
		ElvUI_EltreumUI:HoldToCastDiagnostics()
	elseif E.Modern and message == 'holdtocastrestore' then
		local count = ElvUI_EltreumUI:RestoreHoldToCastMacros()
		ElvUI_EltreumUI:Print("Restored " .. count .. " macro slot(s).")
	elseif E.Modern and message == 'holdtocast' then
		E.db.ElvUI_EltreumUI.otherstuff.holdtocast.enable = not E.db.ElvUI_EltreumUI.otherstuff.holdtocast.enable
		ElvUI_EltreumUI:HoldToCast()
		ElvUI_EltreumUI:Print("Hold to Cast fix " .. (E.db.ElvUI_EltreumUI.otherstuff.holdtocast.enable and "enabled" or "disabled"))
	elseif E.Forever and message == 'foreverlfgdebug' then
		ElvUI_EltreumUI:ToggleForeverLFGDebug()
	elseif message == 'help' then
		CommandList()
	else
		CommandList(true)
	end
end

--ty luckyone for allowing me to use this
local AddOns = {
	["ElvUI"] = true,
	["ElvUI_Libraries"] = true,
	["ElvUI_Options"] = true,
	["ElvUI_EltreumUI"] = true,
	["!BugGrabber"] = true,
	["BugSack"] = true,
	["!CPUThieves"] = true,
	["ElvUI_CPU"] = true,
}
function ElvUI_EltreumUI:DebugMode(message)
	local switch = strlower(message)
	if switch == 'on' then
		for i = 1, GetNumAddOns() do
			local name = GetAddOnInfo(i)
			if not AddOns[name] and E:IsAddOnEnabled(name) then
				DisableAddOn(name, E.myguid)
				SaveAddOns()
				ElvDB.EltruismDisabledAddOns[name] = i
			end
		end
		SetCVar('scriptErrors', 1)
		ReloadUI()
	elseif switch == 'off' then
		if next(ElvDB.EltruismDisabledAddOns) then
			for name in pairs(ElvDB.EltruismDisabledAddOns) do
				EnableAddOn(name, E.myguid)
				SaveAddOns()
			end
			wipe(ElvDB.EltruismDisabledAddOns)
			ReloadUI()
		end
	else
		ElvUI_EltreumUI:Print("Usage: /eltruismdebug on or /eltruismdebug off, to enable or disable debug mode")
	end
end

function ElvUI_EltreumUI:BlockCombatReload()
	if InCombatLockdown() then
		_G.UIErrorsFrame:AddMessage(_G.ERR_NOT_IN_COMBAT, 1.0, 0.2, 0.2, 1.0)
		_G.print("|cFFFF0000Cannot reload UI while in combat.|r")
		return
	end

	ReloadUI()
end

--Adapted from Luckyone's +keys as requested by khornan
-- keystone id tables and keys table with stored keys
local ids = {
	[138019] = true, -- Legion
	[158923] = true, -- BfA
	[180653] = true, -- Shadowlands
	[151086] = true, -- Tournament
	[187786] = true, -- Legion Timewalking
	[168196] = true, -- Time Trial
	[168195] = true, -- Time Trial
	[168197] = true, -- Time Trial
	[186159] = true, -- Dragonflight
	[211142] = true, -- Delve Keystone
	[210693] = true, -- Delve Keystone (alternate)
}
local keys = {}
local function updateKeys()
	wipe(keys)
	for bag = 0, NUM_BAG_SLOTS do
		local bagSlots = GetContainerNumSlots(bag)
		for slot = 1, bagSlots do
			local itemID = GetContainerItemID(bag, slot)
			if itemID and ids[itemID] then
				keys[itemID] = GetContainerItemLink(bag, slot)
			end
		end
	end
end
local function linkKeys(channel)
	updateKeys()
	if E.db.ElvUI_EltreumUI.otherstuff.mpluskeys then
		for _, itemlink in next, keys do
			SendChatMessage(itemlink, channel)
		end
	end
end
function ElvUI_EltreumUI:Keys(event,message)
	if not E.Retail then return end
	if message == nil or not ElvUI_EltreumUI:IsThisASafeSecret(message,true) then
		return
	end
	local lowerMsg = strlower(message)
	if lowerMsg == '!keys' or lowerMsg == '!key' then
		local channel = (event == 'CHAT_MSG_GUILD' and 'GUILD') or (event == 'CHAT_MSG_PARTY_LEADER' and 'PARTY') or (event == 'CHAT_MSG_PARTY' and 'PARTY')
		linkKeys(channel)
	end
end

--frame to update using events
local keyframe = CreateFrame("FRAME")
keyframe:SetScript("OnEvent", function(_,event, message)
	if E.Retail and E.db.ElvUI_EltreumUI.otherstuff.mpluskeys then
		ElvUI_EltreumUI:Keys(event, message)
	else
		keyframe:UnregisterAllEvents()
	end
end)

local function OnChallengesKeystoneShow()
	for bag = 0, NUM_BAG_SLOTS do
		local bagSlots = GetContainerNumSlots(bag)
		for slot = 1, bagSlots do
			local itemID = GetContainerItemID(bag, slot)
			if itemID and ids[itemID] then
				UseContainerItem(bag, slot)
			end
		end
	end
end

local keystone = CreateFrame("FRAME")
keystone:SetScript("OnEvent", function(_,_,addon)
	if (addon == "Blizzard_ChallengesUI" or IsAddOnLoaded("Blizzard_ChallengesUI")) and E.db.ElvUI_EltreumUI.otherstuff.mpluskeys then
		keystone:UnregisterAllEvents()
		if _G.ChallengesKeystoneFrame and not _G.ChallengesKeystoneFrame.EltruismKeyHooked then
			_G.ChallengesKeystoneFrame:HookScript("OnShow", OnChallengesKeystoneShow)
			_G.ChallengesKeystoneFrame.EltruismKeyHooked = true
		end
	end
end)

function ElvUI_EltreumUI:SetupKeystoneEvents()
	keyframe:UnregisterAllEvents()
	keystone:UnregisterAllEvents()
	if E.Retail and E.db.ElvUI_EltreumUI.otherstuff.mpluskeys then
		keyframe:RegisterEvent("CHAT_MSG_GUILD")
		keyframe:RegisterEvent("CHAT_MSG_PARTY_LEADER")
		keyframe:RegisterEvent("CHAT_MSG_PARTY")
		if IsAddOnLoaded("Blizzard_ChallengesUI") then
			if _G.ChallengesKeystoneFrame and not _G.ChallengesKeystoneFrame.EltruismKeyHooked then
				_G.ChallengesKeystoneFrame:HookScript("OnShow", OnChallengesKeystoneShow)
				_G.ChallengesKeystoneFrame.EltruismKeyHooked = true
			end
		else
			keystone:RegisterEvent("ADDON_LOADED")
		end
	end
end
