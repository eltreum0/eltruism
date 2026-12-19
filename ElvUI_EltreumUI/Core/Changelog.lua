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
Added Shadows to Forever Shard Transfer frames, Group Finder tooltips, and Shaman Totem buttons
Added options to hide the Blizzard Main Hand and Off Hand Swing Timers in Forever
Added an option to click the Loss of Control icon to announce it in chat
Added an option to change the LootText scroll direction (Up or Down)
]], 3, "small", nil, nil, nil, nil, "full")

	--updated
	ElvUI_EltreumUI.Options.args.changelog.args.updated = E.Libs.ACH:Group(E:TextGradient("Updated", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 3)
	ElvUI_EltreumUI.Options.args.changelog.args.updated.inline = true
	ElvUI_EltreumUI.Options.args.changelog.args.updated.args.description = E.Libs.ACH:Description([[
Updated performance and memory usage across unitframes, nameplates, skins, borders, shadows, tags, datatexts, and glows
Updated skins for BagSync, BigWigs, BugSack, Clique, FollowTheArrow, OmniCD, SimpleAddonManager, and WarpDeplete
Updated Aura Filters, buff duration settings, and Aura Bar colors for Retail and Forever
Updated Minimap Button Bar toggle to respect frame level and avoid overlapping windows
Updated Thin layout with Releaf icons, centered mail icon, and improved tag settings
Updated for Retail Patch 12.2 PTR, including Cooldown Manager borders and shadows
Updated Shaman Totem Glow detection and enabled its options in Wrath and Forever
Updated Nameplate Height to better handle units entering and leaving combat
Updated Group Finder class icons and region flags to also work in Forever
Updated PallyPower and SimulationCraft skins and enabled them in Forever
Updated Tooltip gradient checks to avoid issues on restricted tooltips
Updated Addon Skins to remove Hekili since it is no longer maintained
Updated Nameplate Power Bar to hide more reliably when inactive
Updated Stats Datatext to better display stats while in combat
Updated performance and memory usage by delaying frame creation, reducing event and glow overhead, and splitting flavor-specific data
Updated textures with a compression pass to reduce addon size and memory usage
Updated Battle Res tracking and disabled it outside of Retail
Updated for Retail Patch 12.2 and Forever PTR
Updated Minimap Button Bar with additional button icon support
Updated Waypoints option checks
Updated Localizations
]], 5, "small", nil, nil, nil, nil, "full")

	--fixed
	ElvUI_EltreumUI.Options.args.changelog.args.fixed = E.Libs.ACH:Group(E:TextGradient("Fixed", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 4)
	ElvUI_EltreumUI.Options.args.changelog.args.fixed.inline = true
	ElvUI_EltreumUI.Options.args.changelog.args.fixed.args.description = E.Libs.ACH:Description([[
Fixed an issue where dead, offline, or tapped unitframe gradient colors could be missing on login
Fixed Waypoints not hiding properly, overlapping frames, or erroring when distance is unavailable
Fixed missing clipping and improved icon cropping for icons and arrows on the Rectangle Minimap
Fixed Hold to Cast when action bars are already paged and reduced blocked action errors
Fixed an error in Nameplate Classification Icons when boss data was not yet loaded
Fixed hiding Party, Raid, and Arena unitframes in Battlegrounds and Arenas
Fixed missing gradient colors on the Target Nameplate Class Power bar
Fixed Edit Mode installer setup creating duplicate profiles
Fixed possible issues due to database not being loaded
Fixed Teleports Datatext missing text and combat usage issues
Fixed a possible error in Glows when using the annoy flash option
Fixed event registration issues in Portraits and Dispel Glow
Fixed Classic Sockets options appearing on Retail, Forever, and Mists
Fixed a shadow check typo in the Objective Tracker skin
]], 7, "small", nil, nil, nil, nil, "full")

	--other
--	ElvUI_EltreumUI.Options.args.changelog.args.note = E.Libs.ACH:Group(E:TextGradient("Other", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 3)
--	ElvUI_EltreumUI.Options.args.changelog.args.note.inline = true
--	ElvUI_EltreumUI.Options.args.changelog.args.note.args.description = E.Libs.ACH:Description([[
--]], 5, "small", nil, nil, nil, nil, "full")
end
