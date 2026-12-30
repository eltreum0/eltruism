local E = unpack(ElvUI)
local L = ElvUI_EltreumUI.L

-- Eltruism Changelog
function ElvUI_EltreumUI:Changelog()

	--changelog
	ElvUI_EltreumUI.Options.args.changelog = E.Libs.ACH:Group(E:TextGradient(L["Changelog"], 0.50, 0.70, 1, 0.67, 0.95, 1), L["Check what has changed in the current version of Eltruism"], 0.7, 'tab')
	ElvUI_EltreumUI.Options.args.changelog.icon = 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Icons\\changelog'
	ElvUI_EltreumUI.Options.args.changelog.args.changelog = E.Libs.ACH:Input(L["Changelog"], "", 1, false, "full", function() return 'https://github.com/eltreum0/eltruism/blob/main/Changelog.md' end)
	ElvUI_EltreumUI.Options.args.changelog.args.description1 = E.Libs.ACH:Description(E.NewSign..E:TextGradient("v"..ElvUI_EltreumUI.Version, 0.50, 0.70, 1, 0.67, 0.95, 1), 2, "large", nil, nil, nil, nil, "full")

	--added
	ElvUI_EltreumUI.Options.args.changelog.args.added = E.Libs.ACH:Group(E:TextGradient("Added", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 3)
	ElvUI_EltreumUI.Options.args.changelog.args.added.inline = true
	ElvUI_EltreumUI.Options.args.changelog.args.added.args.description = E.Libs.ACH:Description([[
Added mMT (mMediaTag) class and spec icon sets to Details and Damage Meter, plus new SharedMedia textures
Added a note about /startattack macros in the Hold to Cast options for Forever
Added missing fonts to the Eltruism Font and Outline setup
Added a Shadow option to Cursor Cooldown
]], 3, "small", nil, nil, nil, nil, "full")

	--updated
	ElvUI_EltreumUI.Options.args.changelog.args.updated = E.Libs.ACH:Group(E:TextGradient("Updated", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 3)
	ElvUI_EltreumUI.Options.args.changelog.args.updated.inline = true
	ElvUI_EltreumUI.Options.args.changelog.args.updated.args.description = E.Libs.ACH:Description([[
Updated ElvUI layouts and profiles across DPS, Healer, Nameplates, and Thin mode, adding a detached Class Bar in Thin mode
Updated performance and memory usage by delaying frame creation, reducing event and glow overhead, and splitting modules
Updated Shadow & Light compatibility, fonts, and profile to support ElvUI_ShadowLight across all WoW versions
Updated textures with a compression pass and removed unused media to reduce addon size and memory usage
Updated for Retail Patch 12.2 and Forever PTR, including Waypoints, Group Finder, and Cursor Cooldown
Updated Minimap Button Bar with additional button icon support
Updated Battle Res tracking and disabled it outside of Retail
Updated Localizations
]], 5, "small", nil, nil, nil, nil, "full")

	--fixed
	ElvUI_EltreumUI.Options.args.changelog.args.fixed = E.Libs.ACH:Group(E:TextGradient("Fixed", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 4)
	ElvUI_EltreumUI.Options.args.changelog.args.fixed.inline = true
	ElvUI_EltreumUI.Options.args.changelog.args.fixed.args.description = E.Libs.ACH:Description([[
Fixed Character Panel specs, Inspect names, average item levels, and sockets in Forever, and hid Classic Sockets options elsewhere
Fixed issues in Chat, Loot, Mail, Scrap, Minimap, Instances, Group Finder, Quests, Waypoints, AFK, and Combat modules
Fixed Shadows, Borders, Dispel Aura Borders, Nameplate Threat Borders, Ace3, and ActionBar glow and keypress skins
Fixed issues across Blizzard, Objective Tracker, Quest, Boss Emote, Damage Meter, Tooltip, and addon skins
Fixed Glow defaults, pixel glow borders, repeat animations, and errors with the annoy flash option
Fixed Unitframe and Nameplate gradients, portraits, Dispel Glow, classbars, and nameplate height
Fixed issues in Datatexts (Teleports, Stats, Ammo, Loot), Cursor Cooldown, Cursor GCD, and Tags
Fixed CVars, profile defaults, commands, version checks, event registration, and options menus
Fixed addon profile imports for BigWigs, Capping, DynamicCam, Gladdy, Questie, and WarpDeplete
Fixed Details embed hide timer not resetting properly when changing zones
Fixed a possible issue with other addons that modify the Tooltip
Fixed Combat aura mover not restoring properly when toggled off
Fixed an issue where Nameplate Gradients were always enabled
Fixed missing Thin Mode aura bars on the Player unitframe
]], 7, "small", nil, nil, nil, nil, "full")

	--other
--	ElvUI_EltreumUI.Options.args.changelog.args.note = E.Libs.ACH:Group(E:TextGradient("Other", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 3)
--	ElvUI_EltreumUI.Options.args.changelog.args.note.inline = true
--	ElvUI_EltreumUI.Options.args.changelog.args.note.args.description = E.Libs.ACH:Description([[
--]], 5, "small", nil, nil, nil, nil, "full")
end
