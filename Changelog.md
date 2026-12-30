### 🌌 Next Version
The future is uncertain
___
### 5.2.5.2
Fixed an issue where Nameplate Gradients were always enabled  
___
### 5.2.5.1
Fixed a possible issue with other addons that modify the Tooltip  
___
### 5.2.5
Added mMT (mMediaTag) class and spec icon sets to Details and Damage Meter, plus new SharedMedia textures  
Added a note about /startattack macros in the Hold to Cast options for Forever  
Added missing fonts to the Eltruism Font and Outline setup  
Added a Shadow option to Cursor Cooldown  
Updated ElvUI layouts and profiles across DPS, Healer, Nameplates, and Thin mode, adding a detached Class Bar in Thin mode  
Updated performance and memory usage by delaying frame creation, reducing event and glow overhead, and splitting modules  
Updated Shadow & Light compatibility, fonts, and profile to support ElvUI_ShadowLight across all WoW versions  
Updated textures with a compression pass and removed unused media to reduce addon size and memory usage  
Updated for Retail Patch 12.2 and Forever PTR, including Waypoints, Group Finder, and Cursor Cooldown  
Updated Minimap Button Bar with additional button icon support  
Updated Battle Res tracking and disabled it outside of Retail  
Updated Localizations  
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
Fixed Combat aura mover not restoring properly when toggled off  
Fixed missing Thin Mode aura bars on the Player unitframe  
___
### 5.2.4.1
Fixed possible issues due to database not being loaded  
___
### 5.2.4
Added Shadows to Forever Shard Transfer frames, Group Finder tooltips, and Shaman Totem buttons  
Added options to hide the Blizzard Main Hand and Off Hand Swing Timers in Forever  
Added an option to click the Loss of Control icon to announce it in chat  
Added an option to change the LootText scroll direction (Up or Down)  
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
Updated Localizations  
Fixed an issue where dead, offline, or tapped unitframe gradient colors could be missing on login  
Fixed Waypoints not hiding properly, overlapping frames, or erroring when distance is unavailable  
Fixed missing clipping and improved icon cropping for icons and arrows on the Rectangle Minimap  
Fixed Hold to Cast when action bars are already paged and reduced blocked action errors  
Fixed an error in Nameplate Classification Icons when boss data was not yet loaded  
Fixed hiding Party, Raid, and Arena unitframes in Battlegrounds and Arenas  
Fixed missing gradient colors on the Target Nameplate Class Power bar  
Fixed Edit Mode installer setup creating duplicate profiles  
___
### 5.2.3.3
Added options to disable the coloring of Borders by Class and/or Item Quality  
Added shadows and borders to the Cooldown Manager  
Updated Waypoint options to allow better customization  
Updated the Autoupdate function  
Fixed an issue with portraits when the unit went offline  
Fixed a possible error with the Minimap Buttons  
___
### 5.2.3.2
Fixed an issue with version checking after ElvUI database changes  
___
### 5.2.3.1
Fixed an issue where Character Panel Skin would fail to hide some Blizzard backgrounds  
___
### 5.2.3
Added quest objective steps below tracked quest Waypoints  
Added [happiness:discord] to hunter's pet tags in Forever  
Added Gradient Text options to the Minimap Location text  
Added Auto Role to correctly set player roles in groups  
Added a mover for the Minimap Location text  
Added custom icons to Waypoints  
Updated Nameplate Threat Gradients to better match ElvUI's threat and Solo Color settings  
Updated many functions to improve performance and reduce memory usage  
Updated Boss unitframe and Nameplate buff vertical positioning  
Updated Rectangle Minimap to properly clip minimap pins  
Updated Stats Datatext to better display all stats  
Updated Time to Arrive options to Waypoints  
Updated for Retail Patch 12.1.7  
Updated Chat Loot Icons  
Fixed Cursor Cooldown stopping in place instead of following your cursor while fading out  
Fixed an issue where some an AI Follower in Retail could have a missing gradient power  
Fixed the Game Menu window having the wrong height when the Eltruism button is added  
Fixed Rare Nameplates keeping their rare color when already tagged by another player  
Fixed an issue where Friendly Nameplates were not correctly being applied  
Fixed a possible issue with Cooldowns when swapping ElvUI profiles  
Fixed tags not displaying correctly (thanks bosswick)  
___
### 5.2.2.2
Added Reset Buttons to Aura Filters to reset to ElvUI Defaults  
Updated Waypoints to use a fallback method in Forever since blizzard disabled it, this might not work in the future  
Updated Gradient Nameplates and Unitframes to better handle Secret Classes and Reactions  
Updated Character Panel in Forever to better handle the frame being expanded or not  
Updated Aura Filters to better display Enrage, Crowd Control and other Auras  
Updated Filters to better show Crowd Control and other debuffs  
Updated Loot Text to better display skill point gains  
Updated Nameplate Buff vertical positioning  
Fixed an issue where Details profiles wouldn't import due to a removed function  
___
### 5.2.2.1
Updated Class Symbols to have a better outline  
Fixed an issue where enemy nameplates in battlegrounds would have your own class color  
___
### 5.2.2
Added a setting to fix the Press and Hold to Keep Casting introduced in Dragonflight, this setting works in Retail and Forever  
Updated CVars to remove Brightness and Contrast  
Updated Spell List for the Nameplate Power Bar  
Updated Quest Item Bar  
Updated Cursor Casts  
Updated LootText  
Fixed an issue where the Player unitframe power bar was not using the correct texture  
___
### 5.2.1
Added a Secret Tracker datatext to Retail and Forever in order monitor active addon restriction states  
Added a command (/eltruism newchar) to run Chat Setup, CVars, and Edit Mode on alts  
Updated ActionBar vehicle and override paging in Forever for GamePad UI compatibility (requires ElvUI dev or future ElvUI 16.02+)  
Updated F.A.Q tab, renaming it to Help with organized categories, updated answers, and quick actions  
Updated Objective Tracker anchor to better position itself after a level up in Forever and Retail  
Updated Enemy NPC nameplate castbar target settings to use ElvUI's separate target display  
Updated Cursor Cooldown to once again work in Retail and Forever  
Updated Cooldown Pulse to once again work in Retail and Forever  
Updated Damage Meter Skin, enabling Specialization Icons again  
Updated Localizations  
Fixed button and tab text staying yellow after clicking or hovering a Button  
___
### 5.2.0
Added an option to hide the Blizzard Ranged Swing Timer in Forever when no timer is active  
Updated DBM skin to match Ace3 styling, optimizing bar and timer hooks, textures, and options  
Updated performance across shadows, unitframes, gradients, borders, tooltips, and nameplates  
Updated keystone commands (/!key and /!keys) to improve detection and bag scanning  
Updated specialization detection to better support Retail, Forever, and Classic  
Updated Stats datatext to cache calculations and support Devourer Demon Hunters  
Updated [eltruism:leader] and [eltruism:leader:emoji] tags with secret checks  
Updated HereBeDragons pin masking on the rectangle minimap for Questie  
Updated Localizations  
Fixed portrait models and custom textures continuing to show when portraits are disabled  
Fixed leader and assist icons not displaying properly across unitframes and group frames  
Fixed custom sound errors in DBM profiles by utilizing Voice Encounter Mods  
Fixed ammo text not displaying in Forever and other versions that have ammo  
Fixed avoidance calculations in Classic when defense values are secret  
Fixed stance detection and bar switching in dynamic functions  
Fixed Player and Target of Target Dispel Glow  
___
### 5.1.9
Added Pixel Glow fallback to Dispel Glow in Forever due to missing textures  
Added a command (/eltruism fader) and installer option to toggle the Fader  
Updated command list with new commands, help display, and improved formatting  
Updated Healer layout to disable party buffs to reduce clutter with debuffs  
Updated configuration and media menu icons with optimized textures  
Updated Target unitframe fader to always use range fading  
Updated actionbar paging command  
Updated Localizations  
Fixed debuff and aura overlap on player, target, and pet frames in the Healer layout  
Fixed an issue where quest titles in Quest Skin could display incorrect colors  
Fixed player aurabar friendly filter restricting non-player helpful auras  
Fixed an issue with Bag Profession Buttons when spellbook offsets shift  
Fixed multiple skin and frame hooks from registering repeatedly across  
Fixed Enchanting skin showing the Vellum button in Forever  
___
### 5.1.8
Added an option to show quests only in the same zone you are in  
Added a Rectangle Minimap option, with 3 aspect ratios  
Added a Minimap Button Bar to gather minimap icons  
Updated Forever character and inspect skins to fix some text overlaps and texture cropping  
Updated Chat Race Icon to better respect Elvui Chat Font Size  
Updated nameplates to remove realm tags in Forever  
Updated RareScanner skin to fix the map search box  
Updated FollowTheArrow skin to fix text only mode  
Fixed a possible issue with the Auctionator skin after an Auctionator update  
Fixed an issue where Rogue Poisons was not showing up in Forever and Classic  
Fixed aura bars coloring in both regular and thin mode  
___
### 5.1.7.2
Updated Forever Character Panel to fix its skin  
Updated several shadows for Forever  
Fixed a possible issue when using map addons where the wowhead button would become unresponsive  
Fixed an issue where Target of Target could be missing class color in Dark Mode  
Fixed a possible issue with the Eltruism Stats datatext in combat  
Fixed an issue where Bags would not be openable in combat  
Fixed an issue where the Tooltip could start blinking  
Fixed an issue where Edit Mode toggle was missing  
___
### 5.1.7.1
Fixed an issue with the Damage Meter after Spec Icon became secret  
___
### 5.1.7
Added an option to display player Level in Chat with difficulty coloring  
Added Several Glow styles to Custom Glow via the new LibEltreumGlow  
Added Power Texture option to Unitframe Custom Textures  
Added Duel music to Combat Events with duel detection  
Added a skin for FollowTheArrow  
Updated Custom Glow to use LibEltreumGlow, replacing active glows smoothly, improving performance, and adding repeat controls  
Updated Character Panel, Cursor Cooldown, and Nameplate Power Bar to optimize event handling and performance  
Updated LootText to use custom scroll functions and removed the Blizzard_CombatText dependency  
Updated Dispel Glow to once again work in Retail and Forever after the aura containers change  
Updated Aura Borders registration to simplify and improve container handling  
Updated Mail arrival notification with updated flipbook animations  
Updated Performance Optimization to disable Target of Target  
Updated Skyborne Elf race icons with in-game textures  
Updated Evoker default gradient colors  
Updated Localizations  
Fixed unitframe and castbar backdrop alpha and texture hiding when using static or hidden backdrops  
Fixed Craft and Beast Training frame expansion and button sizing in Classic Era and TBC  
Fixed Damage Meter skin errors when specialization is nil and improved secret checks  
Fixed the [name:eltruism:gradientreverse] tag using the target instead of unit  
Fixed secret value issues across Character Panel stats and Blinkii portraits  
Fixed PetBattleFrame shadow error in non-Mists clients  
Fixed Shaman totem options in Custom Glow  
___
### 5.1.6
Added support for World of Warcraft Forever  
Added Fishing and Titan Reforged cooking ID to Bag Profession Buttons (thanks Dongchen Xu)  
Added option previews for Dark/Light modes, textures, AFK music, and Death animations  
Added a command (/eltruism transparent) to toggle unitframe transparent health  
Added Nameplate Custom Height back using different functions  
Added support for Skyborne Elves in several functions  
Added Rare 2, Boss 1 and Boss 2 textures to Portrait  
Added a Waypoint Name option to Map Waypoints  
Added an ElvUI mover for LootText  
Added several more shadows  
Updated Castbars to unify player and target, improve interrupt handling, and revamp non-interruptible shields  
Updated options layout, installation process, and moved combat settings into a dedicated section  
Updated Shadows and Universal Borders to improve size, coloring, strata, and aura containers  
Updated Quest Objective Tracker progress bars to improve backdrop coloring and dynamic hooks  
Updated several tags to improve performance and restore [eltruism:classification] in Retail  
Updated DataTexts and Max Camera Distance Zoom to better support Forever and Classic Era  
Updated Aurabars to re-add gradients, custom fonts/outlines, thin mode, and fix shadows  
Updated Class Combat Indicator to use default ElvUI indicator when unit class is secret  
Updated Immersion skin to reliably skin dialogue options and quest reward choices  
Updated CVars to show loot sparkle effects when object outline is disabled  
Updated Nameplate threat scaling, borders, and power bar autopositioning  
Updated hooks, glows, and gradient caching to optimize performance  
Updated Tooltip skin to use separate functions and dynamic hooks  
Updated Aura Filters and Chat Icons to sync with ElvUI changes  
Updated Wishlist to automatically remove items once obtained  
Updated Group Power gradient textures and color updates  
Updated Thin Mode layout  
Updated Localizations  
Fixed non-interruptible castbar colors persisting across casts, missing gradients, and aurabar debuffs  
Fixed texture escape sequences in tags causing classification, role, and class icons to not display  
Fixed Nameplate Target Model persisting, Power Bar sizing/clipping, and disabled gradient errors  
Fixed health tags in modern WoW when values are secret, restoring short values and status icons  
Fixed player and group unitframe textures, backgrounds, and transparency on login and reload  
Fixed several errors caused by secret values in combat, character stats, and DataTexts  
Fixed a possible issue when applying custom font outlines with mMediaTag enabled  
Fixed aura and group borders coloring, container changes, and hiding behavior  
Fixed Damage Meter skin after ElvUI changes and name shortening in non-Retail  
Fixed border auto adjust in combat lockdown and Minimap border misalignment  
Fixed 3D portraits and models not inheriting alpha and nil value errors  
Fixed aura positioning overlapping with castbars in the DPS layout  
Fixed unitframe gradient backdrop colors when unit class is secret  
Fixed BugSack skin after updates and several shadow issues  
Fixed Game Menu buttons animation in the Ace3 skin  
Removed profiles for abandoned addons (Gladius, GladiusEx, BattleGroundEnemies, OmniCD, AddOnSkins, ProjectAzilroka)  
Removed deprecated friendly nameplate sizing and interaction options in instances  
___
### 5.1.5
Added gradient backdrop to group frames  
Updated Pet and Party border colors to more correctly use their class/rection  
Updated some tags to use colors from default Blizzard API  
Fixed an issue with the installer due to an Ace3 change limiting number of characters in profile names  
Fixed an issue where inverted target gradient wasn't working correctly  
Fixed a possible issue with Ace3 when some frames are secret  
Fixed an issue with Gradient Health due to reactions  
Fixed issues with Borders due to secrets  
___
### 5.1.4
Added an option to change widget texture when using ElvUI Skin  
Added borders to datatext panels  
Updated Death Animations to better handle changes in Retail  
Updated Edit Mode Layout  
Fixed an issue where in Burning Crusade Classic the Talent frames weren't scaling properly  
Fixed an issue (script ran too long) with the ElvUI Skin and Ace3 skins  
Fixed an issue with the Death Animation in Retail  
Fixed an issue with Actionbar glows in Classic  
Fixed an issue with Shadows and Secret Values  
___
### 5.1.3
Updated for ElvUI 15.23  
Fixed some secret checks  
___
### 5.1.2
Updated for Retail Patch 12.1  
Updated for Classic Era Patch 1.15.9  
Updated BugSack skin to add version listings (thanks Luckyone)  
Updated Chat functions to work with the Discord icon  
Updated LootText to once again work on all game versions  
Updated Gradient functions to perform better  
Fixed some missing textures due to an ElvUI folder change  
Fixed several issues related to the patches mentioned.  
Note: due to the Container change for Auras a lot of features will be missing related to them.  
___
### 5.1.1
Updated for Burning Crusade Anniversary 2.5.6  
Updated Nameplate Threat color functions  
Updated Chat to sync with ElvUI changes  
Fixed an Error when trying to Link Achievements in Chat  
Fixed an issue with Gradient Power in Retail  
Removed LootText from Burning Crusade Anniversary due to it now being synced with Retail  
___
### 5.1.0
Updated for Midnight 12.0.7  
Fixed an error with pet action bars in Mists of Pandaria Classic  
Fixed Eltruism Game Menu button position after an ElvUI change  
___
### 5.0.9.1
Fixed an error in Classic Mists due to a change in Blizzard Chat  
___
### 5.0.9
Updated for Classic Mists 5.5.4  
Removed LootText from Classic Mists due to the removal of the Blizzard functions necessary for it  
___
### 5.0.8
Updated Waypoint Time To Arrive to use other calculations when player speed is secret  
Fixed an issue with the Time to Arrive due to player speed being secret  
Fixed an issue with the Quest Auto Accept due to NPC id being secret  
Fixed an issue with the font dropdown due to the AvQuest font  
___
### 5.0.7
Updated Nameplate Target Model to be disabled in Retail for now due to the unit tokens now being secret in 12.0.5  
Updated the Friendly Nameplate hide to better work with the Class Color due to CVar not being account wide  
Updated Ace3 and ElvUI skin to disable the PVP Scoreboard skin in Retail due to an error in PVP  
Updated for Titan Reforged 3.8.1  
Fixed an error in the [eltruismrealm:dash] tag due to realm being secret in Retail  
Fixed an error in Burning Crusade Classic due to aura button being nil sometimes  
Fixed issues with several stats due to stats now being secret in 12.0.5  
Fixed issues with Tooltip due to changes introduced in 12.0.5  
___
### 5.0.6
Added Haranir Character Panel skin  
Added Haranir Chat Icons
Added Haranir AFK music
Fixed issues with tags due to hotfixes that changed UnitIsUnit, target reversed colors won't work in Retail  
Fixed an error on Classic versions due to missing Damage Meter  
Fixed an error on Classic versions due to the Inspect Talent skin  
Fixed an error due to a removed function from ElvUI  
___
### 5.0.5
Updated Character Panel skin in Classic, TBC and Wrath to allow resizing in combat again  
Updated Damage Meter skin to avoid skinning in PVP areas  
Fixed an issue with the Character Panel shadow in TBC  
Fixed an issue with the Character Panel Skin in PVP  
Fixed an issue related to secrets on the tooltip  
Fixed issues with tags due to secrets  
___
### 5.0.4
Added an option to use custom gradient colors in the Character Panel skin  
Added an option to disable skinning the Vehicle Leave Button  
Updated [name:eltruism:gradient] to handle args ([name:eltruism:gradient{1}] for example) and use that to disable reversing target color  
Updated TBC cooking bag icon due to a change in its ID, thank you shadowtoots  
Updated the handling of quests in Arenas to try to avoid the spamming event  
Updated TBC's profession bag icons due to a change in how they work  
Updated Enchanting skin in TBC due to a change in the global value  
Updated thin aura bars to once again trim icon and use shadows  
Updated tags to better handle unit being connected or ghost  
Updated Combo Borders to rename it to Classbar Borders  
Updated tags to protect against some secrets  
Fixed an issue with the profession icons where they couldn't be clicked in some game versions  
Fixed an issue where Spell Hit was not being displayed correctly in TBC  
Fixed an issue with gradient power due to some values now being secret  
Fixed Details custom gradient colors due to an update in Details  
Fixed an issue where custom textures were not applying correctly  
Fixed an issue with borders when a unit's reaction could be nil  
Fixed an issuew with the missing Level Up toast in TBC  
Fixed some issues with the Socket Gems in TBC  
Fixed an issue with the Quest Skin in Retail  
___
### 5.0.3
Added a new tag [eltruism:status] that combines the dead and dc icons, check note below  
Added an option to disable replacing Damage Meter icons  
Updated Actionbar Glows to once again work in TBC and Wrath  
Updated Damage Meter skin to disable embed by default  
Updated Sockets to once again work in Wrath and TBC  
Updated Portrait Fix to add more models  
Fixed an issue with the Quest Hiding not working correctly during Delve and Mini bosses  
Fixed an issue where the Damage Meter icons could error if the Pack was missing  
Fixed an issue where the BetterCooldownManager popup wouldn't be dismissed  
Fixed an issue where all nameplate bars would be colored gradient  
Fixed an issue in TBC where loot quality filter could error  
Fixed issues with the Compatibility Check  
Fixed an issue with the AFK screen  
Note: after a hotfix icons can no longer be displayed with Health values, meaning tags need to be set on separate fields to display those icons. Your [eltruism:hpstatus...] tags won't display icons due to this. I recommend creating a new custom text and using [eltruism:status] or [eltruism:dead][eltruism:dc] to get those icons working again. Sadly this is out of my control.  
___
### 5.0.2
Added an option to disable the mouseover of the Damage Meter  
Added an option to disable the coloring of Rare Nameplates  
Added an option to disable Mirror Timer skins  
Added [name:eltruism:gradientreverse] tag  
Updated Damage Meter skin to add Acidweb's fix for the clamping  
Updated some Datatext options that are no longer used  
Updated the nameplate backdrop remover to work again  
Updated several tags to solve issues with secrets  
Updated Retail talent scale (thanks Sash)  
Updated German locale by Dlarge  
Updated Windtools profile  
Fixed an issue where the Holy Paladin spec icon had a Devourer Demon Hunter overlayed  
Fixed several issues related to PVP instances after the hotfix made them secret  
Fixed an issue where the Leave Vehicle Button no longer had the Texture  
Fixed an issue where some Portrait options were not applying  
Fixed an issue related to using transparent Power  
Fixed an issue with Borders and secrets  
Fixed issues related to chat in Retail  
___
### 5.0.1
Added an option to disable Borders on Raid Unitframe Auras  
Updated Gradient Nameplates to fix issue with flashing threat colors  
Updated Portraits naming scheme  
Updated Damage Meter skin  
Updated Nameplate CVars  
Fixed an issue with Borders and changes in ElvUI debuff types  
Fixed an issue with the Burning Crusade Profession skin  
Fixed an issue with the Alternate Power Bar and secrets  
Fixed issues with secrets related to Tooltip borders  
Fixed an issue with the Sockets in Burning Crusade  
Fixed an issue when changing Portrait settings  
___
### 5.0.0
Added support for 12.0  
Added a skin for the Blizzard Damage Meter  
Added a function to allow other addons to add Icon Packs for the Blizzard Damage Meter (ElvUI_EltreumUI:AddDamageMeterIconPack)  
Added portraits from mMediaTag, thanks Blinkii!  
Updated several functions to work in Midnight, some of them will not be the same  
Fixed an issue where Expanded Talents option wasn't being shown in TBC and Wrath  
Fixed an issue with the Auctionator skin in TBC  
  
Note: There are too many changes to list here, 12.0 is a huge departure from what the game used to be. Expect tags and more to not work in some scenarios.  
___
### 4.4.4
Added support for Burning Crusade Classic  
Updated for ElvUI 14.07  
Fixed undocumented changes in Burning Crusade Anniversary  
Fixed an issue with classic action bars  
___
### 4.4.3.1
Updated .toc for Mists of Pandaria Classic  
___
### 4.4.3
Added Teleport to Home to the Teleport Datatext (please note you can't return due to taints)  
Added more shadows  
Fixed an issue with the Chat where it could error after the Chat changes in 11.2.7  
Fixed some issues on Wrath Titan with the help of Barney  
Fixed some issues on TBC PTR  
___
### 4.4.2
Added back support for TBC and Wrath  
Updated for 11.2.7  
Fixed an error due to a change on the Windtools database  
___
### 4.4.1
Added a check to prevent possible nameplate filter changes on login  
Updated German locale by Dlarge  
Updated for Classic Era 1.15.8  
___
### 4.4.0.1
Fixed version check in Retail  
___
### 4.4.0
Added shadows to the Blizzard Cooldown Viewer  
Updated Russian locale by ZamestoTV  
Fixed an issue where the Quest Icon button wouldnt follow the side of the quest  
___
### 4.3.9.1
Updated Nameplate Health and Castbar Border colors to use unit colors and interrupt status  
Updated text on Item Wishlist to use a global string instead of pure English  
Updated profile to disable nameplate fade-in animation in ElvUI nameplates  
Updated Details table cleanup function  
Fixed an issue with the EltreumWorldCombatFriendly Nameplate Style Filter where some nameplates could disappear inside instances  
Fixed an issue where Item Deletion stopped working in Mists of Pandaria due to a Blizzard change  
Fixed an issue where ElvUI Skin was missing on some buttons such as Actionbars and Bags  
Fixed an issue with a missing Atlas for the Pool of Mixed Monstrosities  
Fixed an issue while using ElvUI AFK and Eltruism AFK  
___
### 4.3.9
Added EltreumWorldCombatFriendly nameplate stylefilter, which will hide friendly units while in combat in the open world  
Added the command /eltruism performancecvars, which will change several graphical settings to improve performance  
Added the command /eltruism universalborders, which is an update to add borders to all ElvUI frames  
Added 2 new borders that are new versions that use the same default border dimensions  
Added the command /eltruism universalshadows, which adds shadows to all ElvUI Frames  
Added several fonts to the Font Outline and Custom Font functions  
Added borders to nameplate castbars  
Added a skin for SimpleAddonManager  
Updated how some events are handled to improve how Delve bosses are detected for Quests and Combat Music  
Updated Ace3 skin to use some ElvUI values and run without needing Eltruism's ElvUI Skin  
Updated Ace3 skin to make ElvUI Tabs transparent like they used to be  
Updated ElvUI profiles to use the new Bank settings  
Updated NPC ID list to filter more bosses  
Updated ElvUI nameplate Style Filters  
Updated Quest hiding while in combat  
Updated German locale by Dlarge  
Updated ElvUI profiles movers  
Updated DeadlyBossMods skin  
Updated DynamicCam profile  
Updated WindTools profile  
Updated RareScanner skin  
Updated Auctionator Skin  
Updated BigWigs profile  
Updated Hekili skin  
Updated SimC skin  
Fixed some coloring and text on the Objective Tracker Skin for Retail  
Fixed an issue with the Objective Max Height in Retail  
Fixed an issue with the Objective Mover in Retail  
Fixed a compatibility issue with Reforged Armory  
Fixed an issue with the Cursor  
___
### 4.3.8.2
Added shadows to Fly outs  
Updated Portrait function to enable overlay and toggle the 3D models alongside the setting  
Updated Combat Music to better handle Boss units that don't trigger Encounter Start events  
Updated the maximum size shadows can be set to  
Fixed an issue with the Leatrix Maps DB when not using Leatrix Maps  
___
### 4.3.8.1
Fixed an issue with the Bag Profession missing Icons in Mists of Pandaria Classic and Classic Era  
___
### 4.3.8
Added an experimental instant DPS tag [eltruism:unitdps]  
Added more models to the Portrait Fix  
Updated some tags and other functions to allow AI party members to use class colors  
Updated Sockets in Classic Era to better show tooltips for the Enchants  
Updated Quest Item Bar to allow item usage in combat  
Updated Bag Profession Icons to add missing IDs  
Updated Immersion skin to better handle fonts  
Updated music for Earthen and Dracthyr  
Fixed an issue when disabling ElvUI's spellbook skin would still have the shadows  
Fixed an issue when using Leatrix Maps and having ElvUI world map disabled  
Fixed shadows on unitframes when the infopanel was enabled but not shown  
Fixed an error with the Item Delete due to a change on Blizzard's API  
Fixed an error in Classic Era when inspecting units  
___
### 4.3.7
Added an option to hide the icon on the Teleports Datatext  
Added timer text to the Mirror Timers in Retail  
Added Delve Tier list to the Instance indicator  
Updated Waypoint to attempt to solve the taints related to setting user waypoints  
Updated the Automatic Border adjust to account for Classic Era Totem Shamans  
Updated Unitframe models and also added Monk to Mists of Pandaria Classic  
Updated gradient Custom Glow to avoid using the wrong color  
Updated profiles to add a custom Power Prediction color  
Updated the Quest Item Bar to attempt to avoid taints  
Updated NPC Ids for Nameplate Classification Icons  
Updated list of models for the Portrait Fix  
Updated LFG skin to add the Leaver Icon  
Updated WindTools profile  
Updated Auctionator skin  
Updated Immersion skin  
Updated CVar list  
Fixed an issue where the Inspect frame in Mists of Pandaria Classic was not being skinned correctly  
Fixed an issue where coloring the Waypoint wouldn't work if the Waypoint ETA was disabled  
Fixed an issue with the profile due to a change in the ElvUI tooltip database  
Fixed an issue where some AFK music was not being played in Classic Era  
Fixed an issue with the Vellum button on Classic 
Fixed an issue with ReforgedArmory  
Note: The bug with the 3d Models is now on all game versions, as such 3d Portraits are disabled on my profiles until that bug is solved  
___
### 4.3.6
Added a few more Heartstones to the Teleport Datatext  
Added [name:eltruism:gradient:targetoftarget] tag  
Updated the Nameplate Classification Icons to add all Dungeons and Raids of all game versions  
Updated Waypoint Time to Arrive to also calculate when using a Taxi  
Updated how Number of Quests is calculated in Retail  
Updated how tags are handled  
Updated some shadows  
Fixed an issue where the Player Name/Class/Level text on the Character Panel could overlap equipped items if not using the Expanded Character Panel option  
Fixed an issue where the LFG icon was missing if using the Rotate Minimap option in Mists of Pandaria Classic  
Fixed an issue where Tracking was missing if using the Rotate Minimap option in Mists of Pandaria Classic  
Fixed an issue where the Inspect Panel texture could be wrongly displayed due to a missing backdrop  
Fixed an issue where the selected transmog could end up hidden on the Transmogrification frame  
Fixed an issue where Chi colors for unitframes were not being imported with the ElvUI profiles  
Fixed an issue where Quest Items could be too close to text in Mists of Pandaria Classic  
Fixed an issue where Monk was missing from some options in Mists of Pandaria Classic  
Fixed an issue where double Item Level could appear in Mists of Pandaria Classic  
Fixed an issue where Chat Item Icons were not being shown in Classic and Retail  
Fixed an issue where text was hidden in the talent frame in Classic  
___
### 4.3.5.1
Fixed an error with the LFG List due to an API change  
___
### 4.3.5
Added support for Mists of Pandaria Classic  
Added the Mirror Timer mover  
Updated Stats datatext to better reflect certain stats  
Updated BigWigs profile due to nameplate changes  
Fixed Chat shadow color when using Eltruism Datatext  
___
### 4.3.4
Added an option to set a custom texture for the absorb/healcomm on the unitframe  
Added options to enable the static backdrop size in Nameplates  
Added an option to flip the target unitframe backdrop texture  
Added an option to disable shadows in the OmniCD skin  
Added portraits to the Boss unitframe
Added Russian locale by ZamestoTV  
Added gradient to Boss Castbars  
Updated Portraits function to enable the required 3D model when enabling the portrait  
Updated profile to remove some references to warlock class resource colors  
Updated the chat Race icon to be disabled by default  
Updated German locale  
Updated for 11.1.7  
Fixed an issue where classbar shadows would not work when detached  
___
### 4.3.3.1
Fixed an issue where chat could error  
___
### 4.3.3
Added enableMouseoverCast CVar to the cvar list due to it being needed for mouse over casts with Clique  
Added OverwatchHQ, OverwatchLQ, OverwatchLQ2 and OverwatchLQFlip statusbar textures  
Added an option to allow the Backdrop Texture in unitframes to not change size  
Added an option to disable the Click Casting Button on the spellbook in Retail  
Updated how keybinds are set for the Quest Item Bar, now making use of the ElvUI keybind mode /kb  
Updated how some movers are created to avoid issues with MoveAnything and similar Addons  
Updated Chat Race Icons to be enabled with the default profile if using other settings  
Updated Keybind text in Quest Item Bar to use ElvUI Action Bar 1 text settings  
Updated RareScanner skin to avoid overlapping texts in the Quest Frame  
Updated Unitframe Backdrop Texture to be able to be changed more often  
Updated how Unitframe Backdrop Texture is applied in Light Mode  
Updated OmniCD to be able to be used in Classic  
Updated BigWigs profile to use the new format  
Updated Shadow and Light profile  
Updated German locale by Dlarge  
Updated Auctionator Skin  
Fixed a possible error with the Character Panel skin  
Fixed an issue with the Objective Tracker shadows  
Fixed a missing line on the option menu for skins  
Fixed a possible error with the click casting
Fixed a possible error with the ElvUI Skin  
___
### 4.3.2.1
Fixed an error when using French Locale  
___
### 4.3.2
Added an option to disable interaction with Friendly Nameplates inside Instances  
Added options to change the Friendly Nameplate size inside instances  
Added Arena Borders  
Added Nameplate Borders  
Updated Classic to use the same AFK music api as Cataclysm  
Updated the Warrior Combat Indicator  
Updated German locale by Dlarge  
Updated for Retail 11.1.5  
Fixed an issue where Borders didn't work nicely with Information Panel on Top  
Fixed Archeology Bar Title Text not moving correctly  
Fixed the Spark texture on some Reversed Castbars  
___
### 4.3.1
Added a toggle to disable the custom health height combat conditions by Leo  
Added a few models to the 3D Portrait Fix  
Updated Eltruism Instance indicator to hide when the Instance skin is disabled by Angelos  
Updated German locale by Dlarge  
Updated for Classic 1.15.7  
Fixed an issue with the Circle minimap due to an ElvUI update  
Fixed an error with the OmniCD skin  
___
### 4.3.0
Added a few shadows  
Updated Unitframe Portrait skin to show NPC portraits when using Custom Textures  
Updated to support Retail 11.1  
Updated ElvUI Skin function  
Fixed a possible error with the Character Panel Icons  
___
### 4.2.9
Added more BossIDs to the classification icons, ty blinkii  
Fixed an error when using Custom Role Icons in Chat but not setting the files to be used  
Fixed an error with the Auctionator skin after the Auction House update in Cataclysm  
Fixed detached Object Quest Line Texture if ElvUI skin was disabled  
Fixed an issue with Baganator where item borders could disappear  
Fixed Speed Detection for the Time to Arrive in Retail  
Fixed a few shadows when using non thin mode frames  
Fixed the Spell Haste datatext in Cataclysm/Era  
Fixed some issues with the Race Icons in Chat  
Fixed Rotate Minimap not working sometimes  
Fixed a nil error for Sockets in Era  
___
### 4.2.8.1
Updated enchant list for Classic Era, fixing issues due to missing enchants  
Fixed an error when using Tooltip borders and having the mouse over the target of target that was not a player  
Fixed [eltruism:lowhealth{number}] not firing correctly  
___
### 4.2.8
Added [eltruism:healthcurrentmaxpercentshort:gradient] tag  
Added Race/Sex icons to chat messages  
Added [eltruism:hpstatus:line] tag  
Added some missing shadows  
Updated Gradient to allow custom Focus color on Classic Era  
Updated BattlegroundEnemies profile  
Fixed an issue where portraits could error due to custom colors  
Fixed an issue with borders custom color  
Fixed an error with Auctionator Skin  
___
### 4.2.7.1
Fixed an error on the LFG Skin due to a change on Blizzard's API  
___
### 4.2.7
Added an option to hide the Objective Tracker in Mythic Plus  
Added a possible fix to the LFG Set Title taint  
Added Pet to the unitframe Portrait Skin  
Added Blizzard's Action Bar Border  
Added Borders to the GameTooltip  
Updated Character Panel Class Icons to allow the usage of other Class Icons  
Updated ElvUI Map settings to be the same across all game versions  
Updated the Portrait 3D Model Fix to also apply to Pets  
Updated the max width and height of borders  
___
### 4.2.6
Added Simplified Chinese translation by Meowcactus  
Updated the setup of combat cvars to work with other addons besides ElvUI_FCT and NameplateSCT  
Updated the hiding of Raid frames in PvP to also work when not using GladiusEX  
Updated /eltruism encountercheck to also disable gradient castbar  
Updated Immersion Skin  
Fixed an issue where Borders were not working correctly with Unitframe Auras  
Fixed an issue with custom portraits on NPCs  
Fixed the rotation of party portraits  
Fixed the OmniCD skin  
___
### 4.2.5
Added support for Cataclysm version 4.4.1  
Updated Immersion skin to better handle the dialog buttons  
Updated some of the Power Bar Prediction values  
Fixed Class Combo Borders not working when detached  
Fixed some shadows  
___
### 4.2.4
Added /eltruism togglemodels command to disable 3D models on unitframes, this is recommended due to a bug on Blizzard's end with 3D models causing a big performance impact  
Added a new button in Eltruism > Aura Filters to more easily change filters on all frames  
Added movers to AuctionHouseFrame, TradeSkillFrame, CraftFrame and ProfessionsFrame  
Updated shadows to better handle adding shadows when Borders are enabled  
Updated Aura Filters, its now recommended to use the Minimal Filter  
Updated profiles to now use the Minimal Aura Filters during install  
Updated profile to disable ElvUI Abbreviating Enchants  
Updated profiles to now disable Models in Retail during install  
Updated some of the version checking  
Fixed an issue with Borders where some Buffs/Debuffs could have the wrong color on Unitframes  
Fixed /eltruism paging NUMBER command incorrectly setting visibility settings  
Fixed Windtools's GameBar shadows  
___
### 4.2.3.1
Added a test function, /eltruism encountercheck, which will block some functions from running during Encounters  
Updated [eltruism:stance] to once again display stances in Retail, such as paladin auras  
Updated action paging to properly display in some World Quests  
Updated Blizzard's Edit mode import function  
Fixed an issue where the Objective Tracker was not moving with the ElvUI Mover due to it being locked into the display zone  
Fixed a possible issue with the Talent Scale when it was displayed in combat  
Fixed Target and Focus gradient color reverse not working  
___
### 4.2.3
Added several NPC ids for the classification icons tag  
Added more models to the rotation fix for 3D portraits  
Added options to reverse Focus gradient direction  
Added a reload prompt when exiting Edit Mode  
Added Tank and Assist unitframe borders  
Added BigWigs nameplate icons settings  
Updated Objective Tracker Skin to not skin the Quest Item, this can still cause issues and is likely to end up hiding the Quest Item if none can be found  
Updated /eltruism paging to accept arguments such as /eltruism paging 3 to page a specific action bar  
Updated Class Combat Icons to attempt to detect if an enemy is melee or ranged  
Updated LootText to only replace font when it is enabled  
Updated German locale by Dlarge  
Updated for Classic Era 1.15.4  
Fixed Addon list not being saved with the debug commands due to a change in the API  
Fixed an issue by removing the Battleground Map mover since it can be moved in game  
Fixed Arena unitframes missing textures when custom textures was enabled  
Fixed some missing movers disappearing in ElvUI mover mode  
Fixed some of ProjectAzilroka's profile not being imported  
Fixed an error while importing Shadow and Light's profile  
Fixed the Cooldown Pulse appearing in Cinematics  
Fixed a possible error with the Instance Text  
Fixed a compatibility issue with MerathilisUI  
Fixed an issue in Cataclysm with RareScanner  
Fixed Delves objective skin 
Fixed Immersion Skinning  
Fixed Scrap skinning  
___
### 4.2.2
Added Thin Layout to install alongside a preview  
Added some missing CVar options  
Updated BigWigs Bars to avoid some texture gaps  
Updated Objective Tracker Skin in Retail  
Updated Edit Mode Profile import  
Updated ProjectAzilroka Profile  
Updated German locale by Dlarge  
Fixed an error when logging into Garrisons due to some changes to mapIDs  
Fixed an error with Windtools profile import after it was updated  
Fixed an issue with the Boss Music due to how events changed  
Fixed a possible error with the Character Panel Icons  
Fixed RareScanner skin after it was updated  
___
### 4.2.1
Added support for 11.0.2
Added a missing enchant in Season of Discovery  
Updated Objective Tracker Skin in Retail to better handle the Quest Item Buttons and some errors  
Updated Profession Bag Icons to decrease icon size slightly to match bag size  
Updated Pet Custom Glow to better hide the default Glow  
Updated Details Gradient Name to allow longer names  
Updated Cell skin to also skin Pets  
Fixed an issue with the Class colored keybinds where Numpad could overwrite other Numpad keybinds  
Fixed Delve Listing overlapping Party in the Custom Instance Text  
Fixed missing item icons in the Auctionator Skin  
___
### 4.2.0
Updated install to remove ProjectAzilroka and AddOnSkins installation until those two are updated  
Updated several Power Generator spells for the Nameplate Power Bar in Retail  
Updated Quest skin in Retail to avoid some grey text  
Updated Quest skins to also skin the M+ Timer  
Updated how BattleRes is detected in LFR  
Updated German locale by Dlarge  
Fixed an issue where the Game Menu could keep increasing in height due to the Eltruism Button  
Fixed an issue where the Quest Item Button could be locked in Retail due to the Objective Height  
Fixed an issue in Classic Era where the Sockets could cause errors due to missing enchants  
Fixed an issue with the Cursor Cooldown where some spells were not being tracked  
Fixed a typo in the Priest Insanity 2 texture that caused it to be missing  
Fixed the Talent frame not scaling when the scale was changed in Retail  
Fixed the Click Casting button missing on the Spellbook  
Fixed the Clique skin after Clique got updated  
___
### 4.1.9.1
Added a menu in Eltruism > Installer to import and export Gradient settings  
Updated Experimental Thin Mode layout to add a new layout instead of Overwriting current one
Updated Border Frame Levels to allow higher levels  
Updated how the Quest Tracker hides  
Fixed Pet Autocast error in Classic/Cataclysm due to 11.0 changes  
Fixed icon for professions in Classic and Cataclysm  
Fixed a possible error with the Quest Tracker skin  
Fixed Hekili's skin hiding the Textures  
Fixed Event Toast lines  
Fixed Game Menu Button  
___
### 4.1.9
Added support for The War Within  
Added several more statusbar textures from Blizzard's default textures  
Added the experimental Thin Mode to Eltruism > Installer > Layouts  
Added Quest and Delve Instances to the Instance Indicator  
Added more of Blizzard's skull icons  
Added Borders to Focus Power  
Added more Shadows  
Updated BigWigs profile to fix message positioning  
Updated several functions to support War Within  
Updated the Max Camera distance in Classic  
Updated Rest animation's anchoring  
Fixed an issue where the Unitframe Aura borders would reset size on export  
Fixed a possible issue with the Quest Hide  
___
### 4.1.8
Added support for Season of Discovery Season 4  
Updated Item Level text on character panel to follow some of ElvUI's options  
Updated Background Alpha in the Character Panel Skin to not follow Crest Alpha  
Updated Character Panel Gradient and Class Colors to work separately  
Fixed a possible error when using /way command with text instead of zone id  
Fixed Combat Icons option missing  
___
### 4.1.7.1
Fixed a leftover debug print  
___
### 4.1.7
Added an option to disable the Unitframe Heal Prediction Texture override  
Added options to use different Custom Textures in Party and Raid Frames  
Added [name:eltruism:capital] tag  
Added a few missing shadows  
Updated Focus Castbar Border size to use the Focus Border size  
Fixed an issue with instant loot where it could get stuck if a corpse was looted more than once in Cataclysm  
Fixed an issue where the Character Panel Camera settings were not working in Cataclysm Classic  
Fixed an issue where the EltruismDatatext texture would not hide with the datatext  
Fixed an issue where some items were not being pushed to the LootText  
Fixed an issue with the install due to a change in Shadow and Light  
Fixed an issue with the EltruismDatatext when it was loading  
Fixed an error with the Honor Datatext in Cataclysm Classic  
Fixed an issue with the DBM skin due to its update  
Fixed OmniCD skin and profile  after its update  
Fixed BigWigs profile after its update  
___
### 4.1.6
Added an option to disable moving the Item Level text in the Character Panel in Cataclysm Classic  
Added Eltruism Datatext 3 to Retail where it will show Armor and Dodge change  
Updated Aura borders to split Unitframe Auras and Secure Auras  
Updated the color of the texture for Item Level text in Retail  
Updated party gradient to work when not in a group  
Updated Debuff borders to use Color by Dispel  
Updated Debuff borders to use Elvui Colors  
Updated shadows for some new frames  
Fixed an issue with the Objective Tracker mover due to a change in Edit Mode  
Fixed an issue with Macro Text colors in Action Bars due to the ElvUI Skin  
Fixed Professions missing in bags in Cataclysm due to different Ids  
Fixed a possible error with the Character Panel in Remix  
Fixed shadows for detached power  
Fixed the zhTW locale missing  
___
### 4.1.5
Added Power bars to the Border Auto Adjust function  
Added borders to Experience and Reputation databars  
Added Total Item Level font to the Font functions  
Added borders to Alternative Power bar  
Added zhTW translation by 魔能機曱  
Added a few missing shadows  
Updated Borders by Class Color to use the Power Colors for Player and Target, Target of Target doesn't have events that fire to update it  
Updated Dark Souls death animation to better position the text  
Updated Inspect Item Level text in Retail to fix the font size  
Updated some profiles to use general ElvUI font outline  
Updated LFG skin to desaturate when unavailable  
Updated German locale by Dlarge  
Fixed an issue with nameplate Threat colors where Off Tanks didnt get the correct color (thanks Trenchy)  
Fixed an issue where non Fire Mages could get the Nameplate Powerbar stuck in wrong units  
Fixed an issue due to MerathilisUI removing some of its options  
Fixed Inspect Talent Size in Cataclysm  
Fixed Retail World Map shadows  
___
### 4.1.4
Added Hunter Pet Stable in Cataclysm since it now uses the old Retail Stables  
Added backgrounds to Portrait Skin  
Added support for 10.2.7  
Updated PallyPower skin to only run in Classic Era since Cataclysm doesn't have the same Paladin Blessing system  
Updated the expanded Hunter Pet Stable in Retail by removing it due to the update to Pet Stables  
Updated the Portraits Skin to also fix the rotation of models like the 3D Portraits  
Updated Ammo Datatext to be only in Classic Era since ammo is gone in Cataclysm  
Updated Character Frame Skin to better position the Weapons in Cataclysm  
Updated general Shadow system to be more consistent across versions  
Updated Character Frame Skin to better handle the Item Level text  
Updated DPS profile pet name to not use happiness in Cataclysm  
Updated Cursor to better support Evoker's Empowered Casts  
Fixed a possible issue with the Cooldowns on spells that returned a wrong cooldown from the game's API  
Fixed a possible issue with the original Class Colors for Shaman, Mage and Warlock  
Fixed the glow for Profession Disenchant button in 10.2.7  
Fixed several other shadows in Cataclysm and Classic Era
Fixed shadows in the PvP battleground score frame  
Fixed an Error in the Character Panel Skin  
Fixed the double Level Up in Cataclysm  
Fixed Quest Reward shadows  
___
### 4.1.3
Added an option to set the Unitframe Models to be inside the Texture or inside the Frame itself  
Added an option to change several textures in ElvUI in Eltruism > Media  
Added Zalgo to NPC block list to avoid auto turn-in quests  
Added an option to have a circular minimap and not rotate  
Added an option to disable worldPreloadNonCritical  
Added a fix for Scrap addon when using ElvUI bags  
Added borders to more frames  
Added Support for Cataclysm  
Updated Details skin to only shorten names when using Details shorten names option  
Updated Eltruism Res Panel to also work in LFR in Season 4  
Updated install for Season of Discovery due to Dual Spec  
Updated Power Prediction to use ElvUI Unitframe Texture  
Updated locale by Dlarge  
Updated Auctionator Skin  
Fixed an issue in Hardcore due to the events for Guild Deaths being removed  
Fixed Classic Shadow Priest not correctly paging with Shadowform  
Fixed an issue with Sockets in Season of Discovery  
Fixed shadows when Power/Classbar were detached  
Fixed an issue when using AnnoyingPopupRemover  
Fixed coloring of Debuffs when using Borders  
Fixed an error with Focus Target border  
Fixed an issue with Action Bar Masks  
Fixed a few Custom Texts  
Fixed Classic Datatexts  
___
### 4.1.2
Added Details icons to its dropdown  
Updated Party and Raid visibility settings to follow ElvUI's new format  
Updated Nameplate Powerbar to remove the possible flashing in Classic  
Updated Waypoint time calculation to better detect movement  
Updated German locale by Dlarge  
Fixed a possible error with the LFG skin due to a Blizzard bug where scores dont return colors  
Fixed the default value of the Hide Dash in the Quest Skin  
Fixed a Minimap difficulty icon change in Retail  
Fixed the Spellbook shadow in Classic  
___
### 4.1.1
Added an option to change the font size of the header text in the Quests skin  
Added an option to hide the checkmark in the Quests skin  
Added a few more units to the classification icon list  
Added an option to hide the dash in the Quests skin  
Added a Details icon pack for the Class Symbols  
Added basic support for Cataclysm Beta  
Added a few more cursor textures  
Added FAQ in the options  
Updated Details name skin to be one character shorter and avoid the escape sequences  
Updated the Blizzard Raid frames skin to also work with Raid style Party frames  
Updated Quests skin to also skin a few things on the Traveler's Log  
Updated Font application in Media to now better apply to Datatexts  
Updated options layout to split non options from the others  
Updated Datatext shadows to better apply to Datatext panels  
Updated the teleports Datatext to also use toys in Wrath  
Updated Role Function to once again work in Wrath  
Updated ElvUI and Ace3 Skin  
Updated for 10.2.6
Fixed an issue where fonts could be applied to other ElvUI profiles if the names of the characters matched  
Fixed a possible issue with the Power Bar where it could have wrong starting values  
Fixed an issue where BigWigs profile could overwrite current profiles  
Fixed an issue where a German locale text was being used in English  
Fixed the [eltruism:healermana] tag in Wrath  
Fixed a possible issue when hiding toasts  
Fixed some Unitframe shadows  
___
### 4.1.0
Added the Mythic Plus completion toast to the Hide Toasts option  
Added U.GG class icons to Details, Tags and Portraits  
Added shadows to the top and bottom panels from ElvUI  
Updated Rotate Minimap to hide the Cardinals when in instances since the API doesn't exist there  
Updated Shadows to include Unitframe Aura shadows when Masque is loaded  
Updated Vignette Texture and added an option to change its Alpha  
Fixed a possible issue with the Old Class colors option due to an out of sync load order from the game  
Fixed an issue with Unitframe Power when using Dark Mode and Transparent Power  
Fixed a possible issue in Season of Discovery with the two new Enchants  
Fixed classbar shadows when detached from unitframes  
Fixed a possible issue with Party Custom Textures  
___
### 4.0.9.2
Added an option to disable the Blue Shaman class color in Classic Era  
Added [eltruism:hpstatus:reverse] tag  
Updated German translation by Dlarge  
Fixed an issue where the texture color of backgrounds would be replaced in dark mode  
Fixed an issue with borders when using offset or spaced power on some frames  
Fixed an error in the Auctionator skin after an Auctionator update  
___
### 4.0.9.1
Added /eltruism paging command to quickly swap action paging between Bar1 and Bar4  
Updated Shadows to not apply to ElvUI frame if Ace skin is disabled  
Updated German locale by Dlarge  
Fixed an error during install due to a database change in Shadow and Light  
___
### 4.0.9
Added an Allowed list to Cooldown Module where only spells on the list will be announced/shown  
Added an option to set the maximum length for the Cooldown module  
Added greyscaletags such as [eltruism:greyscaleclass:player]  
Added an option for vertical gradient Experience Databar  
Added an option for Custom Class Icons in Chat  
Fixed a possible error with the AvQuest font  
Added Greyscale Class Icons  
Added Metal Lord font  
Updated gradient and tags to also apply to Followers while in Follower dungeons  
Updated animation scale for Cooldown to allow for bigger icons  
Updated Color Picker Wheel mask for 10.2.5  
Updated Immersion skin to fix a font  
Updated Player Castbar mover  
Fixed an issue with the Details embed where it would not properly position  
Fixed a possible issue with the Quest Skin  
Fixed incorrect tags on player unitframe  
___
### 4.0.8
Added an option to show the Stealth Vignette at all times  
Added Path of Twisted Time to the teleport list  
Added more models to the Portrait Fix  
Added more 1080p optimizations  
Added Loot Method DataText  
Added AvQuest Font  
Updated Ace3 skin to better handle disabled buttons/tabs  
Updated OmniCD skin to be able to be disabled on Classic  
Updated German locale by Dlarge  
Updated Shadows for classbars  
Updated Battlefield Mover  
Fixed an issue with the Raid Warning when ElvUI unitframes were disabled  
Fixed an error with the Quest Skin in Classic when using custom colors  
Fixed an issue where the Portrait Skin could show up on certain frames  
Fixed an issue with the LFG Skin where titles could not be changed  
Fixed an issue where Pet Borders could not be changed in Classic  
Fixed an issue with Shadows when castbar icons were attached  
Fixed an issue with Shadows when using Actionbar backdrops  
Fixed a possible issue with the Quest Auto Accept  
Fixed the Hit Stat calculation in Classic  
___
### 4.0.7
Added an option to use the original colors of Mage and Warlock instead of the new ones added in Legion  
Added [name:eltruism:abbrev] and [target:eltruism:abbrev] tags, which accept length args  
Added an option to disable the Gradient Class Bar separately from the Power Gradient  
Added several addon fonts to the font function, such as NameplateSCT and mMediaTag  
Added several shadows to Windtools frames when Windtools shadows is disabled  
Added options to change the Alpha of Health separately from the Backdrop  
Added an option to hide the Event Toaster Frame  
Added more models to the Portrait Fix  
Added a mover to the Battlefield Map  
Updated Eltruism autoupdate to only update ElvUI settings when using an Eltruism profile  
Updated the Dynamic Datatext option to show on the Datatext tab of Eltruism > Misc  
Updated locales to remove duplicate entries and add a few missing ones  
Updated the LFG skin with a possible fix for the create group taint  
Updated Pet Custom Glow to better handle when the pet is summoned  
Updated Target Combat Icons to be higher resolution on unitframes  
Updated size and position of Player and Target castbars in 1080p  
Updated Quest Item button to move to the correct size in Retail  
Updated quest auto accept to better handle gossip dialogs  
Updated Questie profile to handle the new Ace profiles  
Updated the position of the Addon Compartment frame  
Updated Shadows to better handle other situations  
Updated CVars during install to hide critters  
Updated OmniCD skin to also work in Wrath  
Updated mover for the Addon Compartment  
Updated German locale by Dlarge  
Fixed a possible issue with Leatrix Maps in Classic when attempting to move/adjust the size of the Map  
Fixed a possible issue with free to play accounts when the Subscription Warning shows up  
Fixed an issue with shadows when the orientation of target of target was non default  
Fixed an issue with the Castbar shadows where the orientation was not being checked  
Fixed an issue where the backdrop alpha of unitframes didn't work on group units  
Fixed an issue with the Ace3 skin where it would color item rewards on quests  
Fixed an issue with Portraits where target of target could be missing color  
Fixed an issue with the Ace3 skin where it would flash on the options tree  
Fixed an issue with the Wide transmog when blizzard skins were disabled  
Fixed an issue with [eltruism:healermana] where it would not update  
Fixed an issue with shadows when blizzard skins were disabled  
___
### 4.0.6
Added several fonts and font outlines that were missing to the settings in Eltruism > Media  
Added shadows and improved the mask on the Color Picker Wheel  
Updated [eltruism:healermana] to better deal with value when the unit does not have mana  
Updated Eltruism localization by allowing it to follow ElvUI locale  
Updated DBM profile to remove range references  
Updated default values for the Backdrop Fade  
Updated Retail Method Raid Tools profile  
Fixed an issue where Gradient backdrop for Power would apply when Gradient Backdrop was disabled  
Fixed an error with the Windtools profile due to the removal of Error Text  
Fixed some functions not firing during login due to Event changes  
Fixed an error in Classic Era due to Roles while in a Group  
Fixed Shadows/Gradient on ElvUI Loot frames  
___
### 4.0.5.1
Added a gradient to Dead, Ghost and Disconnected unitframes when using the dead backdrop setting  
Added backdrop alpha to the power of unitframes  
Updated the Class Combat Icon to use the Nameplate Icons such as Rare and Boss for the target  
Updated profile Backdrop alpha from 0.7 to 0.8 as default  
Updated Custom Glow to work with SpellActivationOverlay  
Updated Nameplate Classification Boss IDs  
Fixed issues with the backdrop alpha on unitframes where the health would also use the alpha  
Fixed a possible error with the Cooldown TTS where it would spam "nil"  
Fixed Auctionator skin not working sometimes  
___
### 4.0.5
Added an option to show Classes instead of Specs in the LFG Skin in Retail  
Added a toggle for showing Pet cooldowns on the Cooldown module  
Added ElvUI settings to the /eltruism autoupdate command  
Updated Action Bar 4 paging on Classic Era when playing a Priest due to Mind Control  
Updated Custom Glow on Classic/Wrath to use new ElvUI functions and perform better  
Updated Tank/DPS Layout to use the Alternate Party UnitFrames as the default  
Updated some functions such as Nameplate Threat Gradient to be faster  
Updated Cooldown for the Text to Speech to also work with Items  
Updated a few function events to load after the loading screen  
Updated Portrait Fix with more models  
Fixed an issue where the Font options in Eltruism > Media would not apply if you were on a character that had the same name as others in other realms  
Fixed the filter on Target Aura, Dispellable was causing other player's debuffs to show up on classses that could dispel it  
Fixed an issue with the Ace3 skin where a selected button or tab could have disabled color  
Fixed an issue with the Enchant Button when Tradeskillmaster is enabled  
Fixed an error during install for Shamans and Druids on Classic Era  
Fixed a few textures being black due to ElvUI changes  
Fixed an error with the OmniCD skin  
___
### 4.0.4
Added the ability for Font Outline and Font functions in Eltruism > Media to apply to any Custom Text found in the unitframes  
Updated Details profiles to no longer use auto align in order to avoid the truncated text  
Updated Portraits to once again require ElvUI portraits due to how the function updates  
Updated Zone Texts, Error Frame Text and others to use ElvUI settings added in 13.48  
Updated Immersion skin to add a small gap between buttons  
Updated Nameplate Threat Gradient to run better  
Updated C_AddOns references  
Fixed an issue where strata and level options for the unitframe aura border were in the auras section  
Fixed a possible error with Shadows when backdrops were not found  
Fixed an issue when attempting to scale the Professions frame  
Fixed shadows in the Focus and Focus Target unitframes  
Fixed text color on Ace3 buttons when clicked  
Fixed an error in the Auctionator Skin  
___
### 4.0.3
Added [name:eltruism:gradientshortfirst] tag, which will display the first name fully but abbreviate the rest  
Added a check for resolutions lower than 2000 pixels wide to get a downscaled version of some icons  
Added an option to make Combat Icons class based on the Player and Target unitframes  
Added portraits to the list of things to be disabled with /eltruism performance  
Added options to change the Strata and Level of the Borders  
Added several new combat icons  
Updated Ace3 skin to better handle disabled buttons and also when their state changes  
Updated the Quest Minimize button in Classic to hide if no quests are being tracked  
Updated Wowhead button to better position itself when the skin is disabled  
Updated OmniCD skin due to a change in it's Icon and Statusbar  
Updated Portraits Skin to be independent of ElvUI Portraits  
Updated Honor Datatext to change with pvp kills in Classic  
Updated Auctionator skin to better handle some resolutions  
Updated Compatibility to not check for Questie for now  
Updated Immersion skin to better color the buttons  
Updated Portrait Fix due to ElvUI Portrait changes  
Updated German translation by Dlarge  
Fixed an issue with Borders for Raid2 and Raid3 where they were using Raid1 settings instead of their own  
Fixed an issue where the Progress Bar in Quests would sometimes flash due to the backdrop  
Fixed an error when attempting to copy the Edit mode layout to clipboard  
Fixed Minimap shadows showing up when the Minimap was set to rotate  
Fixed Nameplate Debuff Glow when other players debuffs were showing  
Fixed Nameplate Height when ElvUI nameplates were disabled  
Fixed the size of the class border in the LFG skin  
___
### 4.0.2
Added a new button in Eltruism > Media, that will automatically apply texture mode to all aura indicators, such as Party/Raid Unitframes  
Added /eltruism performance command, which will disable several Eltruism and ElvUI settings in order to maximize performance  
Added another style to BigWigs, Eltruism Top Text, which will show the texts above the progress bar  
Added an option to change the Time to Arrive on Waypoints to be class colored  
Added options to disable the Pause/Grey on portrait while the unit is dead  
Added an option to hide Auras on Nameplates when they are not in combat  
Added Questie Tracker to the compatibility check  
Added Lockpicking to the Profession Bag Buttons  
Added a toggle for Datatext shadows  
Updated Objective Frame Anchor in Retail to better handle removing it from Edit Mode, this also prevents some taints  
Updated [eltruism:combatindicator] to use any texture set in the player combat indicator  
Updated Waypoint Coordinate Inputs to also support TomTom inputs (#Zone X Y)  
Updated Gradient Backdrop to also work with Offline and Tap Denied states  
Updated Resting Icon animation to better hide during cinematics  
Updated target combat indicator to be the same as player  
Updated power models when the power bar is transparent  
Updated profile to use Tile3 on the ElvUI Skin  
Updated Portrait Fix with a few models  
Updated German locale by Dlarge  
Updated Auctionator Skin  
Fixed an issue where entries could be duplicated in the LFG Spec Icons option due to other addons also adding text  
Fixed an issue where raid control could error when Blizzard Raid frames were enabled  
Fixed a possible issue with the Ace3 skin where the database was not loaded for tabs  
Fixed a possible issue with the Teleports Datatext where the item could be invalid  
Fixed World Quest Icon in the Quest Skin  
Fixed Shadows when power is detached  
___
### 4.0.1
Added /eltruism autoupdate command, which will run the Eltruism Update function when a new version is installed  
Added alpha settings to custom color shadows  
Fixed an error with Priest unitframe model in Classic since the model was removed  
Fixed Font Outline since Shadow outlines are not a real font setting  
___
### 4.0.0
Added Blizzard Dungeon Score to the LFG Listing in Retail, which also has a spam blocking element  
Added a possible fix for the GetPlaystyleString taint in Retail  
Added a button to import the Edit Mode Layout in Retail  
Added more font outline options in Eltruism > Media  
Added an option to increase the shadows in Details  
Added [eltruism:longhpstatusnopc:gradient] tag  
Added Spec Icons in the LFG Listing in Retail  
Added Class Icons in the LFG Listing in Wrath  
Added a simple skin to WeakAuras Options  
Added Rank to Honor Datatext in Classic  
Added a mover for Raid Utility  
Added in game Changelog  
Added more role icons  
Updated Eltruism DataText Texture to better follow the position of the Datatext  
Updated custom Nameplate Classification Icons to also work on friendly units  
Updated gradient on Boss, Arena and Target of Target frames to invert colors  
Updated Party Borders frame strata to avoid issues with the party frames  
Updated Unitframe Aura Borders to update color when the target changes  
Updated Quests Skin adding progress coloring and new checkmark texture  
Updated Talents Scale to also allow talents to be moveable in Retail  
Updated Bag Profession Icons to better handle the Disenchant button  
Updated ElvUI Skin to also add text shadows to widgets if possible  
Updated the toggling of colors when using Light Mode/Dark Mode  
Updated Quests Skin adding option to change the title color  
Updated [eltruism:lowmana] to also work in Wrath/Classic  
Updated some Quest Options to be inside the Quests tab  
Updated ElvUI Profile to disable Item Rarity Color  
Updated Gradient to load earlier when logging in  
Updated Gradient to not overwrite Offline color  
Updated World Map scale to also work in Wrath  
Updated Leader Icon skin to desaturate tanks  
Updated Spellcrit datatext in Wrath/Classic  
Updated Nameplate Arrow Texture for 1080p  
Updated transparency when using gradient  
Updated Ace3 skin to color more elements  
Updated Edit Mode Layout in Retail  
Updated German locale by Dlarge  
Updated Paladin Symbol Texture  
Updated Target Portrait Fix  
Updated Windtools profile  
Updated Minimap Skin  
Updated Shadows  
Fixed a possible issue with the player name in the character panel that would cause it to not be gradient  
Fixed a possible issue with the Profession Bag Icons that would prevent Bags from opening in combat  
Fixed the offline/online chat text coloring when a character has a similar name  
Fixed an issue where Death Animation sound would not play in Classic Era  
Fixed an issue that would cause Boss Combat Music to not play  
Fixed a possible issue with the Blizzard Raid frames skin  
Fixed a possible issue with the Auctionator Skin  
Fixed OmniCD skin missing shadows on extra bars  
Fixed the fading of the Pet Model while AFK  
Fixed Gradient Health when in a vehicle  
Fixed a possible double Death Animation  
Fixed Hit Datatext for Classic Hunters  
Fixed Honor datatext in Classic  
Fixed Haste Datatext in Classic  
___
### 3.9.9.2
Fixed an issue where colors were being forced when gradient was enabled but neither Light nor Dark modes were selected  
___
### 3.9.9.1
Added an option to disable Other Stats in the Character Panel  
Updated Backdrop Alpha to allow backdrop transparency when Health isn't transparent  
Updated the Gradient Mode toggle  
Fixed a double Shadow on Target Unitframe when power was Detached  
Fixed some possible errors with Unitframes  
Fixed Custom Textures in Dark Mode  
Fixed Dark Mode Backdrop Texture  
___
### 3.9.9
Added Details nickname tags, [eltruism:detailsnickname] and [eltruism:detailsnickname:gradient] which will show the nickname set in Details instead of the unit name  
Added minimize and maximize buttons to Classic Era Objective Frame  
Added gradient health tags such as [eltruism:hpstatus:gradient]  
Added custom color option for Class Texture Eltruism Datatext  
Added option to Rotate Minimap and updated Cardinals for it  
Added an option to disable skinning Blizzard raid frames  
Added Ace3 skin to slider and fixed some coloring  
Added Gradient to Unitframe backdrops  
Added some missing shadows  
Added profession buttons to bags  
Added a skin for Auctionator  
Updated Unitframe Gradients to now more correctly use ElvUI Unitframe Transparency setting instead of Eltruism backdrop alpha  
Updated the Gradient enable/disable function and command "/eltruism gradient" to also swap tags to gradient and non gradient  
Updated Inspect frame Name to fix the default UI issue of the name not being centered  
Updated Rare Portrait border to also color the border when an enemy is Rare or Elite  
Updated Gradient Unitframes to better follow ElvUI Unitframe Transparency Settings  
Updated the Gradient Reverse for target to also reverse target of target colors  
Updated Portrait to invert Party Portrait if anchor is set to Right side  
Updated Gradient Power Backdrop Fade to also apply to Health Backdrop  
Updated some gradient options to be on their own frame tab  
Updated ElvUI profiles to use the gradient tag  
Updated mMediaTag interrupt check  
Updated German locale by Dlarge  
Updated Questie profile  
Fixed death color and tapped color on Unitframes when Gradient was enabled by adding an option for it  
Fixed an issue where Custom Gradients were not applying to the Class Texture for Eltruism Datatext  
Fixed an issue with Custom Texture and No Class Textures in Group Unitframes  
Fixed shadows when unitframes had portraits enabled and non spaced power  
Fixed an error when ElvUI Character Panel skin was disabled  
Fixed Quest Combat hide not working correctly with Questie  
Fixed a possible error with chat class icons  
Fixed AFK skin while traveling between zones  
Fixed a possible issue with Unit reactions  
Fixed Portrait showing up on Party Pets  
Fixed death animation for Classic Era  
Fixed AFK music not stopping  
Fixed some Ace3 skin issues  
Fixed Details shadow  
___
### 3.9.8
Added Mail Animation, which will show a Blizzard animation when mail arrives and exists  
Added Resting Animation by Blizzard to Wrath and Classic  
Added gradient to Resting Animation  
Added a Dark mode skin for Details  
Updated Details skin Replace Texture, which will now use textures set in Details and add a shadow to them while making them look like Eltruism 7pixel texture  
Updated Details Gradient Name function to no longer force the position number and better avoid string escape sequences  
Updated various Textures to improve scaling in 1080p and 1440p  
Updated Character Panel Skin line textures  
Updated Ace3 Skin to cover more buttons  
Updated German locale by Dlarge  
Fixed shadows when classbar was detached and power was set to inset on player unitframe  
Fixed a possible error with Portrait Fix when 3D portraits were disabled  
Fixed a rare issue when a unit's class could return nil in tags  
Fixed a possible error with Portrait Skin and Party unitframes  
Fixed a possible error with Loot Text when reloading  
Fixed Ace3 Skin hiding backdrop borders  
Fixed Portrait Skin overlapping the Map  
___
### 3.9.7
Added Ace3 Skin, which can be enabled in Eltruism > Skins > Addons > ElvUI  
Added an option to use Default Gradient colors for Portraits  
Updated Portraits to further scale them out  
Updated Minimap Border Strata  
Updated Compatibility check  
Updated Portraits Strata  
Fixed an issue where shadows could appear when using Borders and Information Panel on Top  
Fixed an issue where Rest Icon was being forced to be class color in Classic/Wrath  
Fixed an issue with the ElvUI skin on invisible frames  
Fixed Portrait having wrong color in some scenarios  
___
### 3.9.6
Added options to disable the Hardcore player death sound and the guild member death  
Added options for custom color Portraits  
Added an option to change the Waypoint Arrow Color in Retail  
Fixed a possible error with the PallyPower Skin in Classic  
Fixed a possible taint in the Objective Frame in Retail  
Fixed shadows when using Information Panel on Top  
Fixed target portrait in Classic  
___
### 3.9.5
Added Portrait Skin, which can add Blizz-like portraits and more to ElvUI Unitframes, alongside customization options in Eltruism > Unitframes > Portrait  
Added an option to Disable the Eltruism AFK logo, separate from the skin  
Added Blizzard's animated rest icon to ElvUI Unitframes Rest Icon  
Added [name:eltruism:caps] which will show the name in full caps  
Updated the Chat Fading Functions, which will now better detect messages that are in each panel  
Updated the Classic Hardcore Death to also play a sound and animation when a Guild member dies  
Updated Gladdy, Gladius, GladiusEx, BattleGroundEnemies profiles to remove unused tables  
Updated Details skin to create shadows and allow usage of other textures  
Updated the Camera Max Distance Zoom to better work with Classic  
Updated DynamicCam profile to be the same in Classic and Retail  
Updated shadows on EltruismDatatext when using Dark Chat mode  
Updated Options, moving Gradient into a more unified tab  
Updated several Class Textures to higher resolution  
Updated Installer with new Screenshots  
Updated German locale by Dlarge  
Fixed an issue where it was possible the Class Symbol would not show up during install  
Fixed an issue with the Quest Detail Model being hidden by the backdrop in Retail  
Fixed [name:eltruism:abbreviateshort] not shortening when name was 11 characters  
Fixed an issue where Stance X offset for Borders was not able to be changed  
Fixed an issue with the Tooltip gradient when item names could return empty  
Fixed the third stat in the Classic Era armory using wrong font size  
Fixed a possible error with some tags where the unit could be nil  
Fixed missing Mirror Timer scaling in Retail  
Fixed some Shaman colors in Classic Era  
___
### 3.9.4
Added [name:eltruism:gradientcaps] and [name:eltruism:gradientshortcaps] tags which will display the names in all caps  
Added an option to change the alpha of the EltruismDatatext texture  
Added a function to make Shamans blue again in Classic Era  
Added several missing enchants to Sockets in Classic Era  
Updated some CVars during install for Wrath and Classic Era  
Updated some settings to allow them in Classic Era  
Updated Shadow and Light profile  
Fixed shadows in Target and Target of Target Unitframes when using power in fill mode  
Fixed wrong custom color when leaving combat  
___
### 3.9.3.1
Updated German locale by Dlarge  
Fixed Inspect Class background skin in Classic Era  
Fixed Classic Era talent texture position  
___
### 3.9.3
Added [eltruism:classSymbols:player] tag, which shows the new class symbols used during install  
Added /eltruism elvuiskin command to disable the ElvUI skin  
Added a gradient texture to the EltruismDatatext  
Added proc glow to Pet unitframe and Nameplates  
Added gradient to the compare items on tooltips  
Added new boss ids to the classification icons  
Added an option to disable Pet gradient  
Updated Immersion skin, adding reputation bar  
Updated Bigwigs and DBM profiles  
Updated for Classic Era  
Fixed PallyPower shadows when solo and when playing a low level character  
Fixed a possible error with the Teleport and Hearthstones datatext  
Fixed a possible error with mMediaTag when playing in Classic  
Fixed a shadow for icons on DBM when the icon was disabled  
Fixed shadows for non spaced classbar when its detached  
Fixed player castbar shadows when the icon is detached  
Fixed an error with the Quest Skin in Classic  
Fixed Unitframe Dispel Glow Color  
Fixed chat bubble shadows  
___
### 3.9.2
Added a new type of glow in Retail: Proc, and options for it in Custom Glow  
Updated the strata of borders for Boss frames  
Updated the Fast Loot with another event  
Updated German locale by Dlarge  
Fixed an issue where Progress Bar Icons for the Objective Frame could end up without shadow in Retail  
Fixed a possible issue with the Character Panel skin when ElvUI Blizzard skins were disabled  
Fixed Instance Text missing in some scenarios, and the indicator not hiding in Classic/Wrath  
Fixed an issue where on some new profiles Action Bar 4 was not automatically enabled  
Fixed a possible issue with gradients when a new type of power resource was detected  
Fixed a possible error in Classic/Wrath related to the Profession/Tradeskill frame  
Fixed a possible issue with the Nameplate Power Bar not attaching to the target  
Fixed the shadow in the Scenario Block frame in Retail  
Fixed Profession frame shadows and scaling in Retail  
___
### 3.9.1
Added missing Augmentation Evoker spec icon to Details icons  
Updated ElvUI version check  
Fixed possible taints with the Objective Tracker Mover in Retail  
___
### 3.9.0
Added new Class Crests/Symbols, with options to change versions  
Added Class Crest to AFK screen (if option is enabled)  
Added a tooltip to the Edit Mode button  
Updated AFK screen shadows to only appear if Eltruism AFK is enabled  
Updated Character Panel Stat Font to split Name font from it  
Updated Objective Tracker to add new Transmog tracker  
Updated Details embed to handle extra Details windows  
Updated Mirror Timers scale/size to work in Classic  
Updated Install to add the new class symbols  
Updated German locale by Dlarge  
Updated Archeology Bar Mover  
Fixed a possible issue with the chat icons when the database was not loaded  
Fixed a possible issue with the number of stats on the Character Panel  
Fixed Mirror Timers for 10.1.5  
___
### 3.8.9
Added [eltruism:presencecolor] tag which shows Death Knight Presence with color  
Added Tank Stats Datatext in Wrath and Classic  
Added options to resize Mirror Timers  
Updated Custom Textures to work outside of Gradient  
Updated German locale by Dlarge  
Fixed a possible issue where class custom textures could be locked out  
Fixed an issue with shadows when some unitframes were disabled  
Fixed castbar borders when cast bar icon was disabled  
Fixed other glows not hiding if changed in ElvUI  
Fixed an issue where some options were hidden  
Fixed missing Custom Glow after a reload  
Fixed a possible issue with shadows in Wrath  
___
### 3.8.8
Added scale to Mirror Timers (such as Breath and Fatigue)  
Added an option to disable DPS role icons in unitframes  
Added gradients to party castbars  
Added a few shadows  
Updated unitframe orientation to only run on ElvUI unitframes that lack the option  
Fixed BigWigs import being disabled while BigWigs was loaded due to another BigWigs addon not being loaded  
Fixed portrait automatic rotation running when the unitframe was disabled  
Fixed retail pet unitframe having happiness tag  
Fixed Gradient Colors in OmniCD interrupt bars  
Fixed an error while loading in Wrath/Classic  
Fixed the tooltip in Unitframe Orientation  
Fixed custom class backdrop color  
___
### 3.8.7
Added DBM skin, similar to BigWigs skin  
Added Sarkareth to portrait fix  
Updated Teleports Datatext to show correct Icon on login  
Updated Details Name Gradient with a fix for long names  
Fixed a possible issue in Classic Era for Teleports Datatext  
Fixed the Group Finder Eye in Retail showing after combat  
Fixed an issue with some tag options  
Fixed Keystone Frame skin  
___
### 3.8.6.1
Added a few models to portrait fix  
Updated some tag functions thanks to Simpy  
Fixed an issue where other addons could cause the Tooltip gradient to error  
___
### 3.8.6
Added Icons and Cooldowns for the Item or Spell selected in Eltruism Teleport Datatext  
Added Khadin to NPC ignore list for Quest Auto Accept  
Added Town Portal to Teleport Datatext  
Added shadows to Addon compartment  
Added Neltharion to Portrait Fix  
Updated Tooltip Gradient to avoid issues with Icons  
Updated Tooltip Gradient to be independent of Ilvl  
Fixed a possible error with the Teleport Datatext if hovered over during loading screens  
Fixed ElvUI Skin interfering with the transmog frame selection  
Fixed Gradient Power colors in Classic Era  
___
### 3.8.5.1
Updated Classic Era Details Profiles  
Updated German translation by Dlarge  
Fixed an error with progress bars in Retail Quests Skin  
Fixed an error in Classic Era due to Details changes  
___
### 3.8.5
Added options to customize the Teleport/Hearthstone Datatext to use other Spells/Items  
Added Season 2 Mythic Plus Bosses to Nameplate Classification Icons  
Added Aberrus and World Bosses to Nameplate Classification Icons  
Added an option to disable Gradient Names in Details Skin  
Added shadows to base Loot Frame  
Added shadows to widgets  
Updated Low Latency Mode to not show in Retail since it was added to default UI  
Updated Castbar Spark for Party frames to only run when in an actual Party  
Updated several Spell Generators for the Nameplate Power Bar in Retail  
Updated Tooltip options to move it into Skins instead of Unitframes  
Updated Nameplate Style Filters to remove Explosive references  
Updated Chat Icons and Chat Gradient to run independently  
Updated Queue Status in DPS/Tank and Healer profiles  
Updated Minimap Hide to also hide Queue Status  
Updated how Eltruism Options is toggled  
Updated Hekili Skin  
Fixed a possible issue in the Quests Skin where the Texture in the Progress Bar could flash  
Fixed missing transparency and wrong default color in Target Cast Bar Gradient  
Fixed an issue with shadows and info panel on top in raid frames  
Fixed a possible issue with Pet Glow Colors in Wrath  
Fixed a possible issue with the Cursor Cooldowns  
Fixed a possible error with Mail Sound TTS  
Fixed Wowhead quest button in Retail  
Fixed Pet Power Effect Alpha  
___
### 3.8.4.1
Added a fix for the Friendly Nameplates not showing  
Added Gradient Class Icons to Chat Class Icons  
Fixed Details Embed always showing up  
Fixed Map Pin Max Distance  
___
### 3.8.4
Added an option to disable the reversed gradient on target health frame  
Added [eltruism:reverseReleafgradient:player] tag with gradient icons  
Added [eltruism:reverseReleafgradient:all] tag with gradient icons  
Added [eltruism:Releafgradient:player] tag with gradient icons  
Added [eltruism:Releafgradient:all] tag with gradient icons  
Added an option to use a custom font on the Error Frame  
Added [name:eltruism:gradientdefaultcolorsshort] tag  
Added options to change the Ghost text into Icons  
Added Gradient to Item names, alongside settings  
Added [name:eltruism:gradientdefaultcolors] tag  
Added Eltruism to the Addon Compartment Frame  
Added settings for Private Auras in Retail  
Added an option to scale the Loot Frame  
Added an option to make Glows Gradient  
Added [eltruism:perhpstatus] tag  
Added [eltruism:levelskull2] tag  
Added gradients to Details names  
Added Skin for Cell Unitframes  
Added another Skull icon  
Updated [eltruism:effectivehp] to show only in classic since the formula is for classic only  
Updated general ElvUI Texture to ElvUI Norm1 instead of Asphyxia due to ElvUI Skin  
Updated Transparent Power on unitframes to use the ElvUI unitframe texture instead  
Updated [name:eltruism:gradienttranslit] tag to allow length to be customizable  
Updated ElvUI Skin to work with more Buttons when Buttons skinning is disabled  
Updated [name:eltruism:gradientshort] tag to allow length to be customizable  
Updated Class Bars to follow power transparency if enabled in ElvUI  
Updated [eltruism:stance] to use throttled time instead of events  
Updated Nameplate Health Height to also adjust when its casting  
Updated general Gradient functions with Simpy's advice  
Updated iOS and Material role icons  
Updated German locale by Dlarge  
Updated Minimal Aura Filtering  
Fixed a possible issue where the value from Dynamic Resolution Min was not applying  
Fixed an issue where gradient names could reverse on party/raid frames  
Fixed a possible issue in the Transmog Window when using ElvUI Skin  
Fixed models showing up during Dark Souls or GTA death animations  
Fixed [eltruism:classcolor] tag sometimes not returning colors  
Fixed Target Portrait Fix causing issues with paused portraits  
Fixed an issue with Gradient Power and non Thin Unitframes  
Fixed gradient mode missing gradient texture in light mode  
Fixed Blizzard's Alt Power spamming when not shown  
Fixed [eltruism:reverseclass:all] missing icons  
Fixed Unitframe Shadows in more configurations  
Fixed extra pixels on the Target Arrow Texture  
Fixed a possible error when Pet Battle ends  
Fixed Aura Bars reversed gradient  
Fixed Boss Frame Spaced Shadows  
Fixed a few missing options  
___
### 3.8.3
Added options to set Aura Filters for Party, Raid and Aura Bars  
Added Shadows to Zone Text and Bonus Objective  
Added Painsmith -Unleash the Instrument sound  
Added several optimizations based on Luckyone  
Added the optimizations to ElvUI Update  
Added a new Minimal Aura filter option  
Added Original Icons to Chat Icons  
Added a new Nameplate Target Arrow  
Added ElWigo to BigWigs skin  
Added OmniCD profile  
Updated Minimap Combat hide to move Auras back into their original position instead  
Updated Chat icons functions to not run when Chat modifications are disabled  
Updated Questie Profile Nameplate/Unitframe Quest Icon Position  
Updated Eltruism default settings for Quest Autoaccept  
Updated Options to use ACH lib  
Updated Immersion Skin font  
Fixed Tooltip Gradient Name not being Gradient when a mod key was pressed  
Fixed a possible error in combat due to the Eltruism Teleport Datatext  
Fixed an error related to AutoDelete when ConsolePort was loaded  
Fixed ElvUI Skin when Unitframe Health was not transparent  
Fixed WarpDeplete Skin sometimes not changing to gradient  
Fixed an issue on Character Panel where Icons could flash  
Fixed Transparent Power Custom backdrop in ElvUI  
Fixed Gradient Power when Power was Transparent  
Fixed OmniCD Name Bar mode having shadows  
Fixed Raid Pets not being Gradient  
Fixed Focus Target ElvUI Skin  
Fixed Master Looter Icon  
___
### 3.8.2.1
Fixed Player Model in AFK screen sometimes overlapping the timer  
Fixed Quest Dialog Frame Model Shadows/Skin not hiding  
___
### 3.8.2
Added an option to disable the Gradient Health and Name on tooltips  
Added options to customize the Entering/Leaving Combat Indicator  
Added glow to EltreumInterrupt Style filter if using ElvUI 13.30  
Added an option in CVars to change Nameplate Global scale  
Added Gradient and Custom Textures to Assist Targets  
Added an option to disable the ElvUI skin on Buttons  
Added Eltruism Icons for Author, Donators and MVPs  
Added an option in CVars to disable Soft Targets  
Added an extra Combat Icon and used it in Party  
Added gradient names to player names in chat  
Added class icons to player names in chat  
Added Auto Delete to Pet Cages in Retail  
Added a new sound: Overconfidence  
Added Shadows to Assist Targets  
Added shadows to datatexts  
Added a skin for BagSync  
Added a skin for Hekili  
Added a skin for OmniCD  
Updated Eltruism Teleports/Hearthstones datatext to allow double clicking to use Hearthstone  
Updated World Map to make the Retail Bounty Icon a mouse over and skin the selection  
Updated Item Level tooltip in Classic to show the Item Level on the second line  
Updated ElvUI Preview to allow Boss and Arena frames to work with it  
Updated several ElvUI Skin Textures to better deal with transparency  
Updated Quest Items to prevent adding multiples of the same item  
Updated Warrior Action Paging in Wrath/Classic to fix stances  
Updated gradient tag to reverse gradient on Target unitframe  
Updated Eltruism Stat Datatext to show Crit before Haste  
Updated Nameplate Custom Height to better detect combat  
Updated Rogue Action Paging to fix Vehicle UI in Retail  
Updated Retail Quest Dialog Frame to skin the NPC Model  
Updated Nameplate Power Bar to better handle events  
Updated Eltruism Profile to enable the ElvUI Skin  
Updated Chat /roll to show colors per class  
Updated German locale by Dlarge  
Updated AddOnSkins profile  
Updated WindTools profile  
Updated Pet Stable Skin  
Updated AFK Skin  
Fixed castbar shadows when the castbar icon was of a different size from the castbar  
Fixed an issue with unitframe shadows when all power frames were detached  
Fixed Nameplate Power Bar sometimes having the wrong texture  
Fixed some texture transparencies in ElvUI skin  
Fixed ElvUI skin on some buttons  
___
### 3.8.1
Added EltreumStance custom tag to player unitframe, which show show the current stance  
Added ElvUI Skin in Eltruism > Skins > Addons, which adds textures to frames  
Added several background textures that can be used with the ElvUI Skin  
Added an empty texture, None, that can be used to disable textures  
Added the teleport NPC to Quest Auto Turn in block list  
Added Dead/Disconnected Icon Customization for tags  
Added Dynamic Render Scale CVar to Graphics CVars  
Added an option to show skill ups on LootText  
Added a skin to the Vehicle Leave Button  
Added Master Looter Icon customization  
Added spark replacement to Aura Bars  
Added Raid Assist Icon customization  
Added Leader Icon customization  
Added Gradient to tooltip names  
Added custom spark to aura bars  
Added a few shadows  
Updated Nameplate Height to also work when the player is targeted  
Updated Details Embed to not rely on the skin  
Updated Weakauras tutorial image for anchors  
Updated Install to remove the Services chat  
Updated some functions to perform better  
Updated German locale by Dlarge  
Updated Immersion Skin speed  
Fixed an issue where Item Level backdrop would appear while Shadow and Light's Armory was enabled  
Fixed an issue where Raid Shadows would run when Unitframes Shadows were disabled  
Fixed an issue where when changing fonts custom texts could get reapplied  
Fixed an issue where BigWigs Custom Gradient Colors could not work  
Fixed an issue in Court of Stars after Blizzard changed Gossip API  
Fixed wrong combat icon in Party unitframes  
Fixed a double Combat Indicator Icon  
___
### 3.8.0
Added an option to disable forcing the ElvUI chat toggles on  
Added a slider to set the Occluded Nameplate CVar  
Added an option to change the shadow color  
Added several new Role Icon styles  
Added [eltruism:leader:emoji] tag  
Added some missing shadows  
Added several Combat Icons  
Added two Rest Icons  
Updated Nameplate Import to apply gradient names only when setting gradient  
Updated Nameplate Height to better detect threat/combat  
Updated DPS/Healer profile Combat/Rest Icons  
Updated German locale by Dlarge  
Updated Plugin Installer skin  
Fixed an issue where the Objective Frame could error if loading in while in combat  
Fixed an issue where the Nameplate Portrait Shadows option wouldn't work  
Fixed a possible issue where Role Icons would not show up in chat  
Fixed an issue with Item Levels in Wrath/Classic  
___
### 3.7.9.1
Added 3 new Statusbar textures  
Fixed a possible error when applying Fonts  
___
### 3.7.9
Added NameplateSCT to Font and Font Outline functions  
Added Questie to Font and Font Outline functions  
Updated German locale by Dlarge  
Fixed Immersion skin not sometimes skinning the options  
Fixed player/target unitframe shadows in some scenarios  
Fixed Paladin Smart Class Bar hiding not working  
___
### 3.7.8
Added gradient to Objective Frame progress bars in Retail  
Added Custom Gradient Colors to BigWigs Skin  
Added Custom Role Icons to Blizzard Raid Frames  
Added Custom Textures to Blizzard Raid Frames  
Added Gradient to Blizzard Raid Frames  
Added Shadows to Blizzard Raid Frames  
Updated Nameplates to enable Shadows by default, adjusting some castbar settings  
Updated Nameplate PowerBar which should be more in line with ElvUI skins  
Updated EltreumExecute to also enable health color due to Rares  
Updated Information Panel on Top function and its shadows  
Updated Eltruism AFK screen  
Fixed an issue where player spec would not update in the Character Panel in Wrath  
Fixed Quest Headers not following fonts when Shadow and Light was loaded  
Fixed a possible error in the Immersion Skin while unloading the game  
Fixed [eltruism:stance] due to Blizzard's API being inconsistent  
Fixed Rarescanner item list shadows and skinned the search box  
Fixed Nameplate power shadows for Death Knights and Monks  
Fixed an issue with Custom Quest Line Colors in Wrath  
Fixed Toggle Hide Armor shadows in the Trading Post  
Fixed PallyPower Skin not properly skinning Seals  
Fixed actionbars above 10 not getting shadows  
Fixed [eltruismrealm:dash] not being gradient  
Fixed some player unitframe shadows  
___
### 3.7.7
Added detection for where the Objective Frame is in Retail and used it to move the Quest Button  
Added several gradient name tags, such as title, guild, realm and more  
Added new compatibility frame by fang2hou from windtools, thanks fang  
Added several reverse tags that flip icons  
Updated gradient Nameplates to check for MmediaTag's Kick on cd function  
Updated listing of Tags in ElvUI to show different tag categories  
Updated Quest Autoaccept to avoid Red Gossip texts (skip texts)  
Updated Immersion skin due to a statusbar not being skinned  
Updated nameplate tags to use gradient versions instead  
Updated Shadow and Light profile's AFK settings  
Updated Waypoint ETA to decrease memory usage  
Updated German locale by Dlarge  
Fixed an issue where quests could become unclickable due to Waypoints in Retail
Fixed [eltruism:stance] due to paladin changes  
___
### 3.7.6
Added multiple tabs to options, revamping many to make them easier to read  
Fixed issues with Nameplates flashing due to a change in the functions  
Fixed an issue with Quest Accept frame shadows in Wrath/Classic  
Fixed Classification Icons sometimes showing on non Enemy NPCs  
Fixed profile install missing BigWigs shadows setting  
Fixed issues with Shadow and Light's Armory mode  
Fixed Max Distance for Waypoints in Retail  
___
### 3.7.5.2
Updated some functions to better hook into ElvUI (thanks Repooc)  
Fixed Datatexts using incorrect dimensions due to GetScreenWidth() returning a dimension based on UI scale instead of actual Screen Width  
Fixed Zone Texts not being skinned when Shadow & Light was loaded  
Fixed Chat Shadows depending on ElvUI setting  
Fixed an issue with the Objective Frame mover when reloading in combat  
___
### 3.7.5.1
Fixed Waypoints not working in Retail, do note that there seems to be a cap for max distance currently and workarounds are being researched  
___
### 3.7.5
Added Skin to SimulationCraft, WarpDeplete, RareScanner, Immersion, BugSack and Clique  
Added an option to toggle Keybind text on the Quest Item Bar  
Added [/eltruism detailshide] to toggle the out of combat hide  
Added [/eltruism autoadjust ]to toggle border's autoadjust  
Added Gradient to Alternative Power in Group Unitframes  
Added shadows to Wrath/Classic Auction House Tabs  
Added descriptions to each options tab  
Added a BigWigs Style to BigWigs  
Added shadows to LBIcon Tooltips  
Added shadows to Chat Bubbles  
Added Embed to Details  
Added models to Focus  
Updated Eltruism to no longer require AddOnSkins, using AddOnSkins is still highly recommended  
Updated Nameplate Profiles and Style Filters to re-add Textures and change colors  
Updated Install, which should better hide other addon frames that can be imported  
Updated Shadow and Light profile to accommodate to new database references  
Updated Wide Nameplates functionality since it was implemented in ElvUI  
Updated Teleports Datatext to hide the Cypher when not in the Maw  
Updated Castbar Latency Texture to use Unitframe Textures  
Updated Custom Textures function in Retail  
Updated Boss Banner and Level Up fonts  
Updated German translation by Dlarge  
Updated WarpDeplete profile  
Updated Immersion Profile  
Updated BigWigs profile  
Fixed an issue where some Character Panel Skins would not apply if Shadow and Light was loaded and Armory Mode was disabled  
Fixed Pawn's button on the Character Panel being stuck behind the Character Model  
Fixed gradient tag not applying when using the Media functions to apply fonts  
Fixed an error when MerathilisUI was enabled due to a database change  
Fixed a possible error when Focus Unitframe was disabled  
Fixed Focus Target having incorrect custom textures  
Fixed an Issue when changing Zones  
Fixed Waypoints not working in Retail, do note that there seems to be a cap for max distance currently and workarounds are being researched  
___
### 3.7.4
Added Previews During Install, simply mouse over the buttons to preview the profile  
Added [name:eltruism:gradienttranslit], [name:eltruism:gradientshorttranslit] tags  
Added Borders to Blizzard Raid frames, which will use Raid1 Border Settings  
Added an option to hide Chat during Boss Encounters  
Added Apply to All buttons to Custom Textures  
Added Overwatch Death/Kill Sound  
Added Gradient to Zone Texts  
Updated the version check function to check for wrong action bar offsets in Wrath  
Updated Evoker's Class Icon to use the official Icon instead of the placeholder  
Updated Cooldown and Cursor Functions to further improve performance  
Updated Pally Power Skin to use ElvUI's Primary Texture  
Updated Unitframe Models to set Health to Transparent  
Updated name tags to use the gradient names  
Updated some Instance Text Colors  
Updated Options Colors  
Updated Atwood icons  
Fixed a possible error with Shadow and Light due to a database change in Shadow and Light  
Fixed the Waypoint Time To Arrive showing wrong timers when dragonriding  
Fixed a possible error with Mirror Timers in Wrath/Classic  
Fixed a possible wrong text in  Heroic-10 Raids in Wrath  
___
### 3.7.3
Updated Tank and Assist shadows to update like Raid Shadows  
Updated Rested Nameplates to only run with ElvUI Nameplates  
Updated Classification Icons to only show on Enemies  
Updated some Boss IDs for Classification Icons  
Updated some Role Icons by Atwood  
Fixed a possible issue with Custom Textures when the Database was not loaded  
Fixed an issue where Waypoints were being cleared automatically  
Fixed errors during install due to a change in ProjectAzilroka  
Fixed Instance Gradient Text having incorrect colors  
Fixed an error on some event instances  
___
### 3.7.2
Added Custom Classification Icons for Nameplates, showing different icons for Elites, Rares, Rare Elites, World Bosses and Dungeon Bosses  
Added several more options to Instance Text, such as Difficulty Specific Colors and Gradient Colors  
Added [eltruism:classification] tag, which will use the settings for the new classification icons  
Added Gradient to Blizzard's Alternative Power Bar  
Added options to Scale the Bank Frame  
Updated Instance Text mover size in order to allow better placement  
Updated Details profiles to 0.8 update interval  
Updated shadows with new shadows for 10.0.5  
Updated German locale by Dlarge  
Updated Expanded Transmog Skin  
Fixed an issue with multiple entries of Eltruism showing up in the ElvUI move UI menu  
Fixed Shadows for Target Unitframe when its orientation was set to Right  
Fixed an issue with the Interruptible Color in NPC Castbars Nameplates  
Fixed an issue with the setting for Disabling Instance Text missing  
Fixed an issue with the Custom Glow when not using ElvUI Actionbars  
Fixed an issue the Teleport Datatext in Classic Era  
Fixed an issue with Cooldowns in Classic Era  
Fixed some shadows in Classic Era  
___
### 3.7.1
Added an option to not use class textures when using custom textures  
Added a few more shadows for 10.0.5  
Added a mover to the Ghost Frame  
Updated Chat Class colors to not run with ElvUI Chat History due to how the class information is obtained  
Updated German translation by Dlarge  
Fixed Aura Blinking when Shadow and Light had Aura Texture enabled by disabling Shadow and Light's Aura Texture option  
Fixed Boss Unitframe Custom Texture and added options for it  
Fixed a possible error in Wrath due to a font issue  
Fixed power shadows in some scenarios  
Fixed Wrath bar paging  
___
### 3.7.0
Fixed possible errors in Wrath Mirror Timers due to the Gradient API change  
Fixed a possible issue related to profiles and gradient mode  
Fixed errors in Wrath Quest Auto Accept due to API changes  
Fixed an error in Wrath due to Animation API changes  
___
### 3.6.9
Added tooltip for Warlock Soul Shards on the Ammo datatext in Wrath/Classic  
Added options to customize the position of aura texts in nameplates  
Added Withered sound ("One of the withered is running away!")  
Added option to change the scale/size of the ElvUI bags  
Added options to disable the World Map scaling  
Added Boss Emote Block and Scale to Wrath  
Added Nvidia Reflex options to Wrath  
Added Reckoner font  
Updated shadow priest's power prediction in Nameplate Power Bar  
Updated Cooldown's alpha options to allow smaller increments  
Updated Datatexts for new ElvUI format  
Updated German locale by Dlarge  
Updated for Wrath 3.4.1  
Fixed a possible issue in loading screens with Cooldown and Teleports Datatext  
Fixed Custom Glow options not being enabled if other Glow frames were enabled  
Fixed a possible issue with Shadows in the Encounter Journal  
Fixed a possible issue when ElvUI nameplates were disabled  
Fixed the alpha of models when player status was changed  
Fixed a possible error with Reputation Databars in Wrath  
Fixed a possible issue with detached power shadows  
Fixed a shadow mismatch in the castbars  
___
### 3.6.8
Added SoftTarget Cvars to the Cvars list  
Added EltreumDeadNP Style Filter for Soft Target Nameplates  
Updated Max Quests value in Retail since the Global String was not updated by Blizzard yet  
Updated EltreumInterrupt Style Filter to not run inside Raids  
Updated Error Frame Font Max Size  
Updated Shadows function  
Fixed a possible issue with Cooldown due to Alpha values possibly being set above the max limit of 1  
Fixed a double line issue with Item Level on Tooltips in Wrath  
___
### 3.6.7
Added gradient to Pet Castbar  
Added more shadows  
Updated Quest Item Bar to improve performance and memory usage  
___
### 3.6.6
Added Gradient and Class Textures to Tank Targets  
Added some compatibility checks with WindTools  
Added Wyrmhole Generator to Teleports Datatext  
Added a new Shuffle option the Combat Music  
Added a few models to Portrait Fix  
Added more shadows  
Updated some settings placements, with some settings moving to the CVars tab and a new Addon tab being added to Skins  
Updated Install to recognize Evokers as another class that can support the party  
Updated Quest Skins to properly hide the parchment in the Tuskarr Feast Event  
Updated Top Center Widget Position to not overlap with Dragonriding  
Updated Quest Skin to Skin the new Profession Recipes Tracking  
Updated a castbar reference to mMediaTag's new version  
Updated WindTools profile, enabling LFG class icons  
Updated Capping and Gladius Profile Textures  
Updated German locale by Dlarge  
Fixed Enemy Player not correctly using castbar colors when reaction/class colors were disabled in Nameplate Gradients  
Fixed Mail sound requiring TTS voice being selected  
Fixed a possible issue with Map Coordinates  
___
### 3.6.5
Added alpha values to cursor colors  
Added pet to custom textures  
Added more shadows  
Updated several castbars hold time to be 0.6s  
Updated Details profile in Classic Era  
Updated Pet buff/debuff sizes  
Updated WindTools profile  
Fixed a possible error with databars when the ElvUI database was not loaded or reaction was invalid  
Fixed missing pet battle visibility for action bars  
Fixed a focus shadow error in Classic Era  
Fixed target castbar shadow  
___
### 3.6.4
Added multiple frames to the function to resolve possible taints  
Added Therazal to ignored npcs for Quest Turn in  
Added a few models to unitframe portrait fix  
Added a few missing shadows  
Updated Unitframe Modifications to also use the Unitframe texture in the Absorbs Texture  
Updated Action Bar visibility to hide other bars when dragonriding  
Updated EltreumInterrupt Nameplate Style filter to not set a border color  
Updated quest auto turn to better detect some quests  
Updated nameplate castbar character name indicator  
Fixed a possible issue with nameplates if the database was not loaded  
Fixed some items being added to Quest Bar when they shouldn't be  
Fixed a possible issue when inspecting players in Classic/Wrath  
Fixed major faction reputation gradient in Retail  
Fixed demon hunter action bar paging paging  
Fixed non overlaid 3D portrait shadows  
___
### 3.6.3
Updated EltreumExecute Nameplate Style Filter to check for Death Knight's Soul Reaper talent  
Updated Custom Glow due to it being re-added to ElvUI  
Updated German locale by Dlarge  
Fixed Evoker missing mana Nameplate Power Bar  
___
### 3.6.2
Added Quest Count to Retail Objective Frame (only shows up when quest log is near full)  
Added shadows to Objective Frame Quest Item  
Added a few models to portrait fix  
Added Archeology Mover to Retail  
Updated Nameplate Debuff Glow with more checks for Debuffs not having timers  
Updated Dynamic Cam profile with missing raid camera reset in Retail  
Updated Bonus Objective text color in the Quests Skin in Retail  
Updated AFK function to show class icon instead of faction  
Updated !key and !keys command to remove the covenant info  
Updated Boss debuffs to remove personal debuffs  
Updated ElvUI Bags to split the reagent bag  
Updated German locale by Dlarge  
Updated WindTools profile  
Updated fonts functions  
Fixed Unitframe castbar not correctly using unitframe skin when gradient was enabled  
Fixed an issue with the Windtools message not properly going away in one case  
Fixed Pandaria Scenarios missing the Blocks Skin  
Fixed power shadows when using detached power  
___
### 3.6.1
Added some tutorial frames to a kill list to prevent them from blocking some frames due to them overlapping while hidden  
Added more workarounds for taints and placement of the objective tracker in Retail  
Added more checks for talents to EltreumExecute Nameplate Style Filter  
Added an option to change Low Latency CVars (Nvidia Reflex) in Retail  
Added option to not change offset of 3D portraits  
Added more missing shadows  
Updated Cursor Size to only show in Wrath and Classic since Retail now has a Blizzard option for it  
Updated Friendly NPC nameplate buff duration to set a time limit to buffs  
Updated Method Raid Tools profile with new Raid Cooldowns in Retail  
Updated 3D portrait fix to also fade when logging in  
Updated German locale by DLarge  
Updated WarpDeplete profile  
Fixed Equipment Manager and Title Manager positions in Retail  
Fixed !key and !keys commands due to container changes  
Disabled MicroBar due to it causing some Taints  
___
### 3.6.0
Added Aman'Thul's Wipe Sound ("No! After all we have endured it must not end this way!")  
Added Aman'Thul's Wipe sound to BigWigs wipe sound  
Added gradient and custom textures to focus castbar (uses target settings)  
Added shadows to focus castbar  
Updated some nameplate style filters to require the nameplate to not be tap denied  
Updated Evoker Crest  
Updated Target Aurabars filters  
___
### 3.5.9
Added an option to customize the Evoker Empowered Castbar Spark  
Added gradient power to group units (party/raid)  
Added a few missing models to Portrait Fix  
Added a few missing shadows  
Added a vignette to AFK  
Updated multiple references for 10.0.2  
Updated German locale by Dlarge  
Fixed a possible error in [eltruism:gradient] tag due to reactions  
Fixed Class Crests not showing up  
___
### 3.5.8.1
Fixed a Version Check Popup  
___
### 3.5.8
Added custom textures to group units castbars  
Added /eltruismdebug command, which will disable all addons besides ElvUI/Eltruism/Addonskins/BugSack in order to make it easier to troubleshoot errors, thank you Luckyone for allowing its usage  
Added [name:eltruism:gradient] tag, which will turn names into a gradient text color based on class or reaction  
Added [name:eltruism:gradientshort] tag, which do the same as [name:eltruism:gradient] but shorten names that have more than 16 characters  
Added Chromie to Portrait Fix  
Fixed an error with gradient castbars custom colors  
Updated EltruismExecute nameplate style filter with a check for the player having talents in Retail  
Updated multiple references to new ElvUI format (Elvui/ElvUI Options/ElvUI Libraries)  
Updated BattleGroundEnemies profile to not overlap as much in 40man Battlegrounds  
___
### 3.5.7
Added a workaround fix for the Custom Textures issue in Retail, allowing the usage of Custom Textures again  
Added fallback colors for Power Types that are not used in the Gradient Power function  
Added a button in Eltruism > Installer to set general ElvUI settings  
Added a few more missing models  
Added a few missing shadows  
Updated EltreumDebuff nameplate style filter to be disabled by default since when its empty it triggers everywhere, you can enable and add debuffs as needed and it will work correctly afterwards  
Updated Gradient functions to use a different type of Color Mixin to decrease memory usage that was introduced in 10.0  
Updated EltreumInterrupt nameplate style filter to use health color instead of texture due to an issue with Textures  
Updated Objective Tracker Anchor to only run when other quest addons are not running  
Updated Delete Item function following Simpy's recommendations  
Updated files for new ElvUI oUF11  
Updated German locale by DLarge  
Fixed Quests Skin not fitting correctly and sometimes not showing depending on difficulty  
Fixed a possible wrong color in the Interrupted Gradient CastBar in Classic/Wrath  
Fixed Aurabars colors when Gradient Aurabars were disabled  
Fixed a possible error with mail sound  
___
### 3.5.6.1
Added an option to disable the Objective Frame Anchor  
Reverted the Objective Frame Taint Fix as it was causing problems for some but not all  
___
### 3.5.6
Added multiple checks for frames being loaded due to a change in the Retail API  
Added various Evoker features such as backgrounds, crest and others  
Added more missing enchants to Sockets in Wrath  
Added more models to the Portrait Rotation Fix  
Added a skin to Mythic Plus Key Timers  
Added more missing shadows  
Updated ElvUI Nameplate Cast Target to shorten spell names as to not overlap the cast timer, and also color the target per class/reaction  
Updated Character Panel Skin in Retail with a new method to detect number of stats  
Updated EltreumExecute Nameplate Style filters with new Execute thresholds  
Updated Objective Frame mover adding more guards against taints  
Updated Gradient Nameplates to better detect Style Filters  
Updated Combo Point Colors and Chi Colors  
Updated Quest Hiding in Retail  
Updated GladiusEX profile  
Updated German translations by DLarge  
Updated Pet debuffs and buffs positions  
Fixed an issue where Information Panel On Top didn't have the correct Portrait settings after the 3D Portrait fix  
Fixed a possible issue when using borders with ElvUI action bars disabled  
Fixed Rogue not auto opening the Order Hall  
Fixed Arena Frames not Hiding  
___
### 3.5.5.1
Added Lighweave and Darkglow Embroidery Enchants in Wrath  
Added missing settings to ProjectAzilroka's Enhanced Friends List  
Updated Quest Height to better apply Objective Tracker Height in Retail  
Fixed a possible error with the fix for 3D Portrait Models  
Fixed an issue where Target of Target Shadow would not display if power was disabled  
___
### 3.5.5
Added Class Colors to Party and Raid Borders  
Added a few missing shadows  
Added a temporary Model Alpha fix, still waiting on Blizzard to fix it on their end  
Added missing Fur Lining enchant to Sockets & Enchants in Wrath  
Added an option to filter items displayed in LootText by item quality  
Added shadows to BigWigs Icons on the BigWigs Skin  
Updated Character Item Quality Texture to also change the item Border color to the Set Color  
Updated Nameplate Gradient with a workaround fix for the Health Color flashing  
Updated Target to not Reverse Health and Power  
Updated DynamicCam Profile for Retail  
Updated Loot options to split into separate tabs  
Fixed [eltruism:leader] not displaying when the unit had assist and was a tank  
Removed Key Down CVar due to ElvUI fixing the issue  
___
### 3.5.4
Added a temporary option to change the Keypress CVar that is currently causing issues in Retail due to 10.0  
Added transparency to Castbar Gradient which will now better follow ElvUI settings  
Added 10.0 dungeon Teleports to the Teleports Datatext  
Added Paladin Battle Res Icon in Retail  
Added Evoker to multiple tags  
Added a few missing shadows  
Updated Hide Arena to Hide in Battlegrounds if Battleground Enemies is loaded since it also adds indicators  
Updated Waypoint function to remove Waypoint once you arrive at the destination  
Updated DynamicCam profile to fix an issue with the new Fade UI default  
Updated Custom Backdrop for Castbars to use a 0.4 alpha  
Updated profile to reverse Target Unitframe  
Updated German Locale by Dlarge  
Fixed SoulShape paging Warlock's ActionBar in Retail  
Fixed an Error on LootText when refunding an item  
___
### 3.5.3
Added cvar to enable all minimap tracking options during install  
Added an option to change the Objective Tracker Height  
Updated Spell Power Prediction for Nameplate Power Bar in Retail  
Updated [eltruism:ReleafIconOutline:player] tag icon outline  
Updated BigWigs profile's Info and Proximity Panels  
Updated Demon Hunter's Fury Power Gradient Color  
Fixed Objective Mover and changed Edit Mode Button to show ElvUI Movers in Retail, Edit Mode Button can be return if Eltruism Button is disabled  
Fixed transparency on unitframes and aurabars, Aurabars will now follow general ElvUI backdrop alpha  
Fixed the disabling of custom textures and other settings to only Light Mode in Retail  
Fixed an issue where some Crafting Descriptions were not showing up in Classic/Wrath  
Fixed Power and Classbar shadows if they are detached from Player Unitframe  
Fixed Loot Frame's Gradient erroring in Classic/Wrath  
Fixed Retail Instance Text  
___
### 3.5.2
Added Borders to Unitframe Auras (buffs/debuffs)  
Updated Nameplate Style Filters to reduce texture usage and use gradient colors instead  
Updated Details Spec icons due to Details changes  
Updated GladiusEx profile  
Updated Battleground Enemies profile  
Updated DynamicCam profile  
Fixed Classic/Wrath using Retail gradient functions  
Fixed a possible error when choosing custom colors for Quest Line in Retail  
Fixed Minimap border and shadow due to ElvUI changes  
Fixed a possible error when checking Bank due to ElvUI changes  
___
### 3.5.1
Added various fixes for Dragonflight Prepatch  
Added shadows to Archeology Digsite Frame  
Added gradient to Archeology Digsite Frame  
Added option to resize the Archeology Digsite Frame  
Added various shadows for 10.0  
Added Objective Tracker Mover since ElvUI's was removed, Objective Height needs to be manually set in Blizzard's Edit Mode  
Added various models to the Target Portrait Fix  
Added toggles for BigWigs, Chat and Minimap shadows  
Added options to change the scale of the Talents and Profession frames in Retail  
Added Dispel Illusion sound ("Something is not quite right" from Suramar)  
Added a new Texture option for Light Mode, "NONE", which will disable Light Mode Textures  
Added an option to set Debuff Borders separate from Buffs  
Updated some files to better load functions  
Updated [eltruism:leader] tag to also show main tank and assist icons  
Updated map shadows in Wrath/Classic to check for Leatrix Maps due to it changing the skin  
Updated Target of Target mover in some resolutions to not overlap when borders are enabled  
Updated tooltip shadows to remove Enhanced shadows since they could break the tooltip shadows  
Updated Action Paging to the new paging in 10.0  
Updated Gradient Power to be enabled separately from Gradient Health  
Updated Waypoint Time to Arrive to calculate based on distance changed since Dragonriding does not give player speed  
Fixed Rare nameplate Style filter not updating when changing classes  
Fixed Role Icons in chat sometimes not applying  
  
For Retail:  
There are various outstanding bugs in Blizzard's UI, such as SetStatusBarTexture causing Statusbar values to be incorrectly set for a frame, Models not inheriting alpha and various others that can be found here <https://github.com/Stanzilla/WoWUIBugs/issues>  
If you are using Light Mode and not Gradient, i recommend checking the new "NONE" texture option to prevent the blinking  
If you are using Light Mode and Gradient, i recommend enabling ElvUI Unitframe Textures instead of Gradient Textures  
Custom Textures in Light Mode will cause issues due to Blizzard bugs  
Aurabar Blinking is due to the SetStatusBarTexture issue mentioned, and can happen even without Eltruism enabled  
Nameplates Blinking is also due to the SetStatusBarTexture issue and happens if there is Texture replacing the existing Texture, this can happen to other nameplate addons like Plater and not just ElvUI Nameplates  
Objective Frame lost its mover in ElvUI but Eltruism has added it back, in order to get it to work you need to enter Edit Mode and move the Quest a bit, you can also change the Max Height there (used to be 550 in Eltruism), then reload. You will now be able to use the mover from ElvUI  
___
### 3.5.0
Added an option to enable automatically enabling the combat logging during raids/dungeons and disabling outside them  
Added a few more missing enchants to Sockets and Enchants in Wrath  
Added Vellum Button to Retail Enchanting Profession Frame  
Added a few items to the block list for Quest Item Bar  
Added Disenchant Button to Enchanting Profession Frame  
Added a few more models to the Target Portrait Fix  
Added an option to adjust Taxi Frame Scale  
Added gradient to Party Pets and Raid Pets  
Added an option to adjust Quest Scale  
Added an option to adjust Map scale  
Added a few more shadows  
Updated Loot Roll frame position to be below the Threat Bar to avoid overlap in Wrath/Classic  
Updated Borders print to only print when enabling during install  
Updated Character Panel Skin to update when swapping specs  
Updated German locale by Dlarge  
Fixed an issue where some combat CVars were not being correctly set in Wrath due to Wrath using a different system  
Updated Pet Action Bar Glow to run on non Hunters and Warlocks  
Fixed Details Spec Icons due to an update from Details  
___
### 3.4.9
Added option to set the Quest Item Bar Vertically  
Added preset settings for Pet Party Frames in Wrath  
Added more models to the Target Portrait Fix  
Added a new sound: Durumu - Wipe  
Added player to Portrait Fix  
Added a few missing shadows  
Updated Inspect Sockets, Enchants and Item Level unit detection  
Updated AFK Music with more possible fixes  
Updated Chinese translation by Neo  
Updated Nameplate Aura Filters  
Fixed a possible issue when using other Quest Trackers besides Questie  
Fixed Number of Groups for Raid2 in Retail  
Fixed Spec Details Profile in Classic Era  
Fixed Questie Hide in Classic Era  
Fixed a shadow in Classic Era  
Fixed Stats Datatext in Classic Era  
___
### 3.4.8
Updated Character Panel Skin while in Combat in Classic/Wrath, it will not be the same but should be more usable and contain a warning about being in Combat  
Updated Quest Skin to adjust the Quest Item Button if the Quests is set on the left side instead of the right side of the screen  
Updated TradeSkill Skin to move the Auctionator Price Check Button if Auctionator is Enabled  
Updated TradeSkill Skin in Classic Wrath to prevent Engineering Tinkers Text Overlap  
Updated Questie Profile Import, which will now not overwrite your current profile  
Updated Target Portrait Fix with many more Models to be detected  
Updated Aurabars to Sort by Ascending  
Updated Aura Filtering Priorities for Profiles  
Fixed Shaman Totem Glows activating when the Classbar was disabled in Classic/Wrath  
Fixed Wowhead Quest Button only appearing when the Quests Skin was enabled  
Fixed AFK Music rarely enabling Sounds  
___
### 3.4.7
Added Engineering Enchants to Sockets in Wrath  
Added Wrath Instance Difficulties (10/25/10 Heroic/25 Heroic)  
Added an option to disable Tooltip Item Level in Classic/Wrath  
Added a setting to change the Volume of Text to Speech to Cooldowns and Mail Text To Speech  
Added options to change the Width and Height of the Quest Item Bar Buttons, alongside button spacing settings  
Added another NPC to the block list for Automatic Quest Turn Ins (Magical Kingdom of Dalaran NPC in Dalaran)  
Updated [eltruism:presence] into [eltruism:stance] which will work with more classes and return their stances in Classic/Wrath, in Retail it will only work with Paladins due to stances being removed  
Updated Sockets and Enchants to not always require Rings and Belt enchants due to professions limitations, and enabled level checking again  
Updated Gradient Aurabars to make them compatible with Transparent and Non Transparent Aura Bars from ElvUI  
Updated Portrait Fix to also use Model detection for some models  
Updated Chat Class Colors to not depend upon Chat Loot Icons  
Updated Quest Item Bar to prevent a keybind issue  
Updated German locale by Dlarge  
Updated MeetingHorn Skin  
Fixed Threat Bar not being centered  
Fixed Non Interruptible Gradient Color not having the correct gradient  
___
### 3.4.6
Added compatibility between Custom Textures and Gradient, now allowing both at the same time  
Added support for ProjectAzilroka's Enhanced Shadows, allowing shadows to change colors if ProjectAzilroka is loaded and using that module  
Added Evoker preliminary Textures and Colors  
Added a button in Eltruism > Installer to reset Nameplate Style Filters  
Updated Wowhead button to check game version  
Updated Quest Item Bar to better detect items  
Updated Threat Databar to not overlap with the Eltruism Datatext Panel  
Updated Addon profiles to better detect ElvUI Font Outlines  
Updated Nameplate Power Bar setup process  
Updated Threat Databar in Classic/Wrath  
Updated Cursor Textures to avoid aliasing in lower resolutions  
Updated Options, making it easier to see which options are incompatible  
Updated Target Portrait Fix, which will now also pause and desaturate dead target models  
Updated Procs in Wrath, adding missing ranks for Kill Shot  
Updated Quest Skin in an attempt to avoid the moving Quest Item in Wrath  
Updated some addon profiles to prevent overwriting existing profiles  
Updated Nameplate Power Bar Prediction  
Fixed a possible error with Cursor when reloading in combat  
Fixed gradient for Target of Target of Target  
Fixed Custom Textures not automatically updating without a reload  
___
### 3.4.5
Added EltreumRefreshDebuff nameplate style filter, which will set nameplates that have expiring debuffs to full scale and alpha, but it requires the player to manually add the debuffs to its list  
Added a shortcut to the EltreumRefreshDebuff nameplate style filter in Eltruism > Nameplates so that its easier to add Debuffs to it  
Added shadows to multiple Alert Frames like Achievements  
Added Shadows to some missing frames  
Added Gradient to Mirror Timers such as the Breath Timer  
Added an option to Automatically Confirm Bind on Pickup Items in Classic/Wrath  
Added Gradient to Classbars/Additional Power Bar  
Added shadows and Gradient to Loot Roll Frame in Classic/Wrath  
Added action paging for stances for Warrior and Death Knight in Classic/Wrath  
Added Cardinal Directions to Minimap  
Updated profiles, enabling smoothbars again and changing the backdrop color  
Updated Details Icon to the new version of Details, also adding Evoker Icons  
Updated some events related to Quest Item Bar  
Updated German locale by Dlarge  
Updated Quest Item Bar  
Fixed a possible error with Details  
Fixed Profession skin not loading when other addons loaded Blizzard's Addons before Eltruism was loaded  
Fixed a possible error with Glows when ElvUI action bars were not enabled  
Fixed Guild Bank Shadows  
Fixed a possible issue with chat custom colors due to the color table loading after the chat history had loaded  
Fixed a possible issue with the Stats on Character Panel being outside the Panel in Retail when the number of stats was too many  
Fixed the Inspect Sockets option button not disabling when the Character Sockets option was disabled  
Fixed action paging for Priests and Death Knights in Classic/Wrath  
Fixed a possible error with Cardinal Directions when using class colors  
___
### 3.4.4
Added some more missing shadows  
Added customizable gradient colors to Details Skins, if the option is enabled in Gradient Colors then Details will use the custom colors  
Added Shadows to BigWigs Skin  
Updated ElvUI FCT profile  
Updated how fonts for other addons are applied during install, now they should use the font you have chosen  
Updated Install process removing Automatic Scale since Eltruism is only really adjusted for the default Scale and not multiple ones (you can use any other scale but profiles won't be adjusted for it)  
Updated Evoker Icons  
Fixed an issue with Borders toggling during install if the profile was already installed  
Fixed Target of Target size in WeakAuras mode if the Healer profile was used  
Fixed Player Power not appearing if using WeakAuras mode with Healer Profile  
Fixed Quests overlapping with the Boss Frame by hiding quests during boss fights when the option was enabled instead of collapsing quests  
Fixed an error when attempting to type a voice for Mail Sound when Text To Speech did not have a voice selected  
Fixed Details having a white bar texture during login  
Fixed some shadow issues  
Fixed an issue with action paging with Demon Hunters  
Fixed spaced power shadows in Party  
___
### 3.4.3
Added Gradient to BigWigs Bars with a BigWigs Skin in Eltruism > Skins  
Added Gradient to Details Bars with a Details Skin in Eltruism > Skins  
Added a few checks for Unitframe Modifications being enabled before applying settings like gradient power and models  
Added the chat command /eltruism translate which will turn off DeepL translation warnings  
Updated Bigwigs, DBM, Capping and ElvUI FCT profiles  
Updated Warlock Model to be different from Paladin  
Updated Pet Castbar color to have a different color between Interruptable and Non Interruptable  
Fixed the Death Animations (such as "You Died") activating inside instances  
*Note: Details alpha/beta versions might have issues with the skin since those versions are meant for Dragonflight and not release, make sure to use the release version from August 31st  
___
### 3.4.2
Added settings for new Totems from ElvUI 12.89  
Added Shadows to Totem Tracker  
Added a missing enchant to sockets  
Updated EltreumTarget Nameplate Style Filter by disabling Health by Class  
Updated gradient functions to improve performance  
Updated tooltip and enabled item quality border  
Updated general Totem Settings due to new totems on all game versions  
Updated PallyPower skin to use icons like the character panel skin(Releaf or Blizzard icons)  
Updated Offhand Weapon Quality Texture in Character Panel Skin in Wrath/Classic  
Fixed Minimap and Chat shadows not changing size when changing the size option for shadows  
Fixed incorrect Group Spacing in Raid2 Healer Layout for Wrath/Classic  
Fixed Inspect Item Level Text sometimes not updating  
___
### 3.4.1
Added Gradient Aurabars and added shadows to Aurabars  
Added Glows for Dispels on Unitframes, enabled in the Healer profile  
Added an option to change Shadow Sizes  
Updated Healer Raid Frames Layouts  
Updated Shadow and Light profile  
Updated PallyPower Skin by adding a few missing buttons  
Fixed some PallyPower shadows  
Fixed an issue where Health Color and Texture for Nameplates when Gradient was enabled were not being disabled  
Fixed the Buff in Arenas function having wrong visibility after ElvUI changed Raid frames  
Fixed an issue when ProjectAzilroka was loaded by some modules were not enabled when creating shadows  
Fixed Shaman Totem Glow order in Wrath/Classic  
___
### 3.4.0
Added a skin to PallyPower  
Added gradient to focus target  
Updated MeetingHorn skin  
Updated a few shadows  
Updated actionbar glows in Wrath/Classic to only load on classes that actually have procs  
Updated the automatic role setup to ignore Death Knights in Wrath  
Updated some class icons  
Updated Chat Positions one pixel down due to the toggles  
Updated Gladdy profile to add Totem Pulse  
Fixed a possible error during Layout install if the LFG channel was not found  
Fixed Tooltip Shadow when Healthbar was set at the bottom  
Fixed some PallyPower Shadows  
___
### 3.3.9
Added Item Level to tooltips in Wrath/Classic  
Added a skin to the Gear Manager Toggle Button  
Added an option to disable moving auras when hiding minimap in combat  
Added gradient to Focus Target  
Added Spirit to the Stats Datatext for the Specs that use it in Classic/Wrath  
Added an option to use custom colors for classes in chat, these colors sue the colors from gradient  
Updated Layouts to use 0.71111111111111 scale as a multiplier for 1080p, 1440p and 4K  
Updated Player and Target Castbar shadows to more reliably be set on the correct position  
Updated Weakauras Actionbar mode  
Updated [name:eltruism:abbreviateshort] to not use "..." and instead use one extra letter  
Updated Layouts to use Locked ActionBars by default  
Updated German locale by Dlarge  
Updated [eltruism:groupnumber] tag to say, for example, "Group 1" instead of just "1"  
Updated some references in how they obtain item info to use a more generic method compatible with non enUS locales  
Updated Inspect Talent frame skin by adjusting some the text/buttons to be more centered  
Fixed an issue with the Quest Skin that could cause an ElvUI message to appear  
Fixed an issue with the Wrath Quest Skin where text sizes would change  
Fixed Achievement Skin in the Objective Frame in Retail when the cursor entered/left the text  
Fixed an issue with unitframe shadows when BenikUI ha detached portrait enabled and Eltruism had Information Panel on top enabled  
Fixed Bars in Quest Skin having a gap when not using ElvUI Thin Borders  
Fixed an issue where shadows would still get created for tooltips when not using ElvUI tooltips  
___
### 3.3.8
Added option to color chat messages by player class  
Added options to hide some blizzard frames  
Added shadows to Inspect tabs  
Updated for ElvUI 12.86  
Updated Inspect Frame Talent Skin to be the same Size as the Player  
Updated a few functions with combat checks that will show messages when they cannot be run in combat  
Updated German locale by Dlarge  
Updated Stats Datatext with more relevant Stats per Spec in Wrath/Classic  
Updated profile by enabling power model during install  
Fixed Close Button on Glyphs not being Interactable  
Fixed Shaman Totem Shadow in Wrath  
___
### 3.3.7
Added new Datatexts for Stats, showing Crit, Mastery, Haste and Versatility in Retail and Power, Hit, Crit and Haste in Classic, alongside main stats  
Added the new Datatexts to the EltruismDataText Panel and updated the Time datatext with a new panel  
Added an option to set unitframes information panel to be on top of the frame  
Added an option to change the background fade of Power Gradient  
Added Gradient to Wrath Boss Unitframes  
Added an option to use ElvUI Unitframes texture in Gradient mode instead of a Gradient Mode specific texture  
Added Atwood's Role Icons  
Added shadows and borders to Focus Target  
Added a button to restore Blizzard's Combat Text in case it was hidden  
Added a [name:eltruism:abbreviateshort] tag which will abbreviate names for Raid frames  
Added the tags [eltruism:hpdeficitpc] and [eltruism:pchpdeficit] which will show health lost and hp % when health is not full  
Added a function to set the cooldown colors to be class colored  
Added Gradient to Cursor's Cast  
Added Releaf's Role Icons  
Updated Raid Frames to new ElvUI Layout  
Updated Custom Texts to new ElvUI layout, some custom texts might need to be refreshed if changing fonts/outlines  
Updated MeetingHorn skin  
Updated German locale by Dlarge  
Updated Sockets and Enchants to show missing sockets and enchants when above 60 instead  
Updated Datatext layout, with a new EltruismTime datatext that has a Time datatext in a larger size, and the new Stat datatexts added to replace friends and missing tables/coords  
Updated Expanded Talents skin by increasing the size of the rank text  
Updated Quest Items and added a few missing items  
Updated ElvUI Cooldown Text options and changed some of the colors  
Updated the Aura Filters to add more Auras when using Show All  
Updated Logic for Aura Borders and Shadows, which should perform better  
Updated Chat Install Logic in Classic, moving LFG to a separate Tab as to prevent spam  
Updated Power Models to not be wiped away when going AFK  
Updated Nameplate Style Filters (EltreumTarget, EltreumRare and ElvUI_Boss) in Wrath due to an issue with world bosses (mainly AV bosses) where the scale would not apply, EltreumTarget will now scale Worldbosses instead of ElvUI_Boss  
Updated EltreumRestedNP and EltreumHideNP Style Filters to once again use Name Only since the issue with stuttering was fixed in ElvUI  
Updated how Eltruism's Nameplate Style Filters are applied, they will now enable or disable when they are toggled on in the options  
Updated a few more checks when installing profiles and skipping some options  
Updated how nameplate IDs are checked and fixed an issue where sometimes gradient would not apply  
Updated Gladdy profile with more Totem options  
Updated the Frame Strata for some borders so text would not overlap  
Updated Party Castbars on Profiles  
Updated other plugins install message to only display when using an Eltruism profile  
Updated objective frame skin to skin the collapse/expand button in Classic  
Updated Quest Item Bar with a few extra items  
Updated Questie profile, disabling DBM hud  
Updated options enabling Boss frame options in Wrath  
Fixed an issue where the character model would overlap the texture quality icons on the Character Panel Skin  
Fixed an issue with one line of localization  
Fixed an issue with Boss Borders multiplying when changing settings  
Fixed an issue where the color of Gradient Castbar interrupts was not using the custom colors  
Fixed an issue where some Role Icons could be missing textures  
Fixed an issue where the Border is Disabled message could be spammed when leveling up and in other scenarios due to how events were firing  
Fixed some texts not changing outline when using the outline functions  
Fixed Borders Auto Adjust turning on when changing specs/profiles  
Fixed missing Role Icons in Wrath  
Fixed Tooltip Shadow when Health bars exist  
Fixed an issue where the Character Panel Skin Font Size wouldn't change it stat colors was not enabled  
Fixed some missing shadows on Player and Target unitframes depending on settings like power position  
Fixed an issue where player model would reset on certain events  
Fixed an error due to ElvUI_Explosives Nameplate Style Filter on Wrath/Classic  
Fixed missing outline function during Roboto font install  
Fixed an action bar overlap in 1080p  
___
### 3.3.6
Added gradient nameplate castbars, which follow the castbar settings from unitframes  
Added an option to set the Information Panel in Unitframes to be on top instead of bottom  
Added Item Set Color to Item Quality Texture, coloring Item Sets differently and also adding color settings for it  
Added bag ilvl to the Item Level Text on the Character Panel Skin, alongside color settings for it  
Updated Power Gradient with the backdrop being also gradient colored if not using a custom backdrop  
Updated the Character Panel Skin Stats to attempt better aligment of the text for other locales  
Updated the default Gradient Castbars to not use reaction since colors for hostile npcs could be confusing with non interruptable spells  
Updated German locales by Dlarge  
Updated procs to remove moongoose bite since it is not a proc in Wrath  
Updated shadows function to better detect Player and Target Power  
Updated Dynamic Datatext to make it only work for Hunters and Warlocks  
Fixed Meeting Horn Skin, thanks to slm20200822  
Fixed an issue with LootText that caused some World Texts and Combat Texts to be larger than expected  
Fixed an issue that caused Item Level text on Inspect frames to not update in Classic/Wrath  
Fixed a debug print when deleting items  
Fixed an issue with the Role Check happening in combat  
___
### 3.3.5
Added an option to turn off gradient npc castbars being colored by reaction and added color options for it  
Added LootText to some created items  
Added options to change the size and font of LootText, which will also affect some Combat Texts  
Added an option to change the scale of the Expanded Talents in Wrath/Classic  
Updated German translations by Dlarge  
Updated the automatic stats setting to detect player spec and more reliably set the correct stats  
Fixed the compatibility check with MerathilisUI after its database was changed  
Fixed player model effects not always appearing  
Fixed possible errors in gradient power due to enemy NPCs having more powers than expected (over 100 power types), this will cause them to fallback to a mana gradient  
Fixed the Stat Dropdown overlapping the stats on the Character Panel Skin for Wrath  
Disabled MeetingHorn skin as I lack access to it in order to test and fix it  
___
### 3.3.4
Added models to power bars and options for it, with nameplate power bar using the same settings as unitframe powers  
Added options for gradient databars such as reputation, experience and honor  
Added options for the nameplate style filter gradient  
Added gradient to tooltips, this option is attached to unitframes  
Added a function that will automatically set the correct role while in a group for Wrath  
Updated German translations by DLarge  
Updated Execute nameplate style filter to apply only a texture in order to not conflict with the gradient colors  
Updated the custom nameplate height function to ignore player personal nameplate  
Fixed a wrong icon for battle res while playing as a warlock in Retail  
Fixed a possible error with shamans and totem bars during install  
Fixed a possible class color overwrite when using custom colors for quests  
Fixed Death Knight missing for Gradient Colors  
___
### 3.3.3
Added new options for the Objective Frame skin, including fonts colors and textures  
Added missing paging for Rogues and Warlocks in Wrath  
Updated the position of some minimap icons  
Updated Cooldown's minimum length to fix Death Knight's cooldowns  
Updated Sockets and Enchants adding a few missing Death Knight runes  
Updated borders in WeakAuras mode  
Updated Nameplate Power Bar to more reliably hide when the nameplate is gone  
Updated default Death Knight class Model background in unitframes  
Updated Death Knight's Runic Power color's for gradient
Fixed text overlap for Runeforging skin  
Fixed Pet/Companion overlapping the button in Wrath  
___
### 3.3.2
Added full support for Wrath of the Light King Classic  
Added gradient power to player, target, target of target, focus and target of target of target frames, and also the nameplate power bar  
Added French translation by DeepL, much like the Spanish translation this locale is in testing  
Added a new datatext, Eltruism Teleports, which will show the current hearthstone location and if its on cooldown, alongside a list of all teleports you may have that have a cooldown  
Added a new datatext panel, disabling the minimap and chat panels to use this new datatext instead. An option to add it can be found in Eltruism > Installer  
Added shadows to ProjectAzilroka's minimap buttons  
Updated the Weakauras Action Bar function  
Updated German translations by Dlarge  
Updated Draenei Character Background  
Updated general power colors  
Updated Reputation Colors  
Updated AFK functions to prevent misfiring  
Updated the size of the aura border to not overlap the icon  
Updated the position of the Objective Frame for Classic/Wrath  
Updated the position of some stats in the character panel to fix the aligment issue, this may not work on all locales  
Updated Character Panel Skin Custom background by cropping it the same way as other backgrounds when the panel is not seen  
Fixed minimap border overlapping the location text when using rectangle minimap with Shadow and Light or Windtools  
Fixed Classic/Wrath Objective Skin losing green completion color  
Fixed custom colors for unitframes not applying in some scenarios  
Fixed a missing setting for toggling Level and Boss Skins  
Fixed a missing mover for the Totem Bar  
Fixed Threat function firing while dead  
___
### 3.3.1
Updated Quest Skin to also use Custom Gradient colors if they are enabled  
Updated player combat icon position  
Fixed Nameplate Threat Colors always using Custom Gradient colors  
Fixed DELETE item spamming in some scenarios  
Fixed a possible error with a shadow when opening the Guild/Community window  
Fixed Quest Item Bar not always updating  
___
### 3.3.0
Added FSR scale to the FSR always on option so that FSR factor can be set in Classic/TBC/Wrath  
Updated a few shadows for Wrath  
Updated Quest Item Bar to center when it has only one item  
Fixed Class Cres overlapping some bars in Classic/TBC/Wrath  
Fixed a possible error with custom role icons  
___
### 3.2.9
Added an option to use Custom Role Icons, simply enable and type the file name inside Interface > Addons  
Added an option to change the Character Model position on the Character Skin  
Added an option to force AMD's FSR on even when not using a lower scale  
Added options for gradient Reputation and Honor databars  
Added an Option to move the Item Level Text Position  
Added profile for BigWigs for Wrath  
Updated Gladdy profile  
Updated DBM profile font outline  
Updated EltreumExecute nameplate style filter to automatically set the HP % based on class  
Updated Item Level coloring in Classic/TBC/Wrath to reflect the average Item Quality Color  
Updated Nameplate Player Class texture to be disabled if gradient nameplates are being used  
Updated Healer profile Boss Buff/Debuffs  
Updated Eltruism Role Icons  
Updated Character Panel Skin Ammo position to not overlap with Item Level Text  
Fixed Auto Adjust of Borders being enabled when borders were disabled during install  
Fixed Glyphs in Wrath showing some backgrounds  
Fixed Unitframes Health backdrop color  
Fixed Class Crest position in other panels  
___
### 3.2.8
Added an option to change the font size on the Character Panel Skin  
Added an option to hide datatexts outside of combat and show them in combat  
Added alpha option to the Nameplate Power Bar background  
Updated Gradient Mode, finally solving the Gradient colors for Priest in light mode and making it more compatible with other ElvUI settings  
Updated Objective Tracker Skin to better skin World Quests and added a Gradient Bar to it like the others  
Updated WeakAuras Action Bar visibility and added a few checks to prevent errors  
Updated pet unitframe health configuration due to an ElvUI update  
Updated waypoint autopin to more reliably autopin in some scenarios  
Updated German translations by Dlarge  
Updated Action bar out of range color  
Fixed health backdrop alpha in light mode  
Fixed Talking Head not correctly hiding in some situations  
Fixed profile not applying when spec specific profiles were selected  
___
### 3.2.7
Added an option in Eltruism > Media to make the actionbars and power similar to a WeakAura, a command (/eltruism weakauras) was also added  
Added an option to move the cursor anchor using offsets  
Added an option to enable/disable the class colored modifier keys on action bars  
Added a button in Eltruism > Installer to rerun the Database Check and improved the version check  
Added new media, "Oh no no no"  
Updated Character Panel Skin, allow more settings to be independent and also improved compatibility with Shadow and Light armory and Deja Character Stats  
Updated Expanded Talents for Classic/TBC/Wrath, which will now better use the background art  
Updated the Chat Color System messages to better detect messages in other languages than English  
Updated German locale by Dlarge  
Updated Nameplate Style filter for Explosives, now forcing it to have full Alpha and higher Priority  
Updated Quest Items Bar in Retail to more reliably detect quest items  
Fixed Pet Name in Wrath not correctly replacing fonts  
Fixed a possible error if trying to open the game menu while in combat  
Fixed Other stats in Character Panel skin sometimes not being correctly positioned  
Fixed an error with Style Filters  
___
### 3.2.6
Added an option to toggle off gradient texts on character panel skin and use class color instead  
Added a black background option to expanded art in character panel skin  
Updated the item quality texture size to not overlap when not using the character panel skin  
Updated some character skin options to work without expanded art/panel  
Fixed Cooldown's Text To Speech option checking for Mail Text to Speech in order to enable/disable  
___
### 3.2.5
Added models options, which will add models to Player, Pet, Target, Target of Target, Player Castbar and Target Castbar, these can be customized and changed to custom ones instead of being class based  
Added Cooldown, a fork of discoteq's Doom Cooldown Pulse, which will show an icon for skills that are coming of cooldown. This fork includes an option to play Text-To-Speech for the skill coming of cooldown  
Added Text-To-Speech option to Mail sound  
Added an option to change the nameplate overlap whenever entering rested areas, and setting them to normal values once leaving  
Added and updated movers to a new Eltruism category, making it easier to see frames from Eltruism  
Added option to automatically adjust the portrait of the target based on it being a creature or a player  
Added an option to hide the cooldown swipe on nameplates buffs and debuffs  
Added a compatibility check to fix a possible issue with MerathilisUI  
Added a class color to modifier keys (Alt,Shift,Ctrl and so on) on ActionBars  
Updated Inspect Skin making the frame a bit wider as to not overlap as much information, for Retail moved the Item Level text and Dressing Room, for TBC/Wrath an expanded talents skin was also added  
Updated German locale by Dlarge  
Updated Character Panel skin to use more gradients and to use custom gradients it they are enabled  
Updated Custom Nameplate Height function to more reliably detect units that are in combat  
Updated the Database, which will make the Database Converter run and move settings to their new locations, a reload is necessary to save settings. (Thank you Repooc!)  
Fixed an issue with the Loot Screenshot option missing  
Fixed NPCs incorrectly using custom gradient castbars when the custom option was disabled  
Fixed duplicate items in Quest Item Bar and made its position detection better  
Fixed backdrop alpha in some scenarios  
Fixed a possible error with the AFK screen  
Fixed a typo on the combatindicator tag  
Fixed Light mode not using correct textures  
Fixed Class Icon for Focus in Light/Dark Modes  
Fixed Explosives in M+ not using normal nameplate heights  
Fixed PvP Season History check position for Character Skin in Classic/TBC  
Fixed an issue with the Error frame option toggling the Zone option for Skins  
Fixed a missing option for the Character Panel art in Classic/TBC/Wrath  
Fixed some colors in Gradient Mode being incorrect due to an alpha being supplied
Fixed Borders not toggling on and off during install  
Fixed Classic Skill Glows not working  
___
### 3.2.4
Added an option to have enemies that are not engaged in combat or not targeted to have thinner nameplate healthbars, and to use ElvUI's settings or custom settings when they are engaged in combat or targeted  
Added an option to have the target's model show up on the target nameplate  
Added Shadows to Quest Item Bar  
Added support to Blinkii's mMediaTag Interrupt Castbar feature while in Gradient mode  
Added an option to use the combat font for Loot Text instead of the ElvUi general font  
Added options to play a sound when an item from the Wishlist is looted  
Added a mover to the Loot Wishlist  
Added an Effect to Nameplate Power Bar, default disabled but enabled on profile install  
Updated for 9.2.7  
Updated the function that disables Blizzard's Combat text to more reliably only disable if the option was enabled  
Updated the Dungeon/Scenario Block to be more centered  
Updated focus name to use the same format as player and target  
Updated nameplate profile to include some missing settings for nameplate width and height  
Updated german locale by Dlarge  
Updated the entering/leaving combat indicators to not need LootText enabled  
Updated Gradient Nameplates to also make Nameplate Style Filters slightly gradient  
Updated EltreumTarget filter to have a lower priority in order to allow other filters to overwrite it  
Updated Hostile NPC, Hunter and Monk default gradient colors  
Updated Quest Item Bar, which should now more correctly identify usable quest items  
Updated Quest Item Bar Mover, which will now more correctly center itself, no longer misaligning  
Updated MeetingHorn skin to not keep listening for MeetingHorn if the addon is disabled  
Updated Classic/TBC QuestWatch frame skin to add the Header bar from Wrath  
Fixed UnitFrame Fill Orientation in darkmode  
Fixed Enchanting and Profession Skin in TBC/Classic/Wrath not correctly working with the Mouse Wheel  
Fixed Shaman Totem border/shadow loading on TBC PTR  
Fixed Nameplate Gradient Colors sometimes not working with Style Filters  
Fixed a possible error with custom unitframe textures  
Fixed missing castbar custom color in gradient mode  
Fixed a possible error when applying fonts without some of Eltruism's Custom Texts being imported  
Fixed Healer layout missing auto adjusting borders for the pet bar  
Fixed Boss and Arena missing gradients after the gradient rework  
Fixed Target of Target of Target gradient/custom textures  
Fixed Chat fade options not working when Chat was transparent  
Fixed Combat Indicator icon overlapping with name or absorbs in some situations by moving it in the profiles  
___
### 3.2.3
Added an option to change Fill Direction of Unitframes  
Fixed an error in Version Check  
Fixed an issue with Custom Textures not correctly applying Textures  
___
### 3.2.2
Added Gradient Nameplates and moved some options to a new Gradient Colors option, Gradient Nameplates uses the same colors as Unitframe Gradients so changing colors there will change for both  
Added an option to disable the Eltruism logo while AFK  
Added an option to limit the max distance for the Waypoint Time to Arrive  
Added an option to change the color of the Waypoint and Time To Arrive texts  
Updated ElvUI profiles to use non transparent power since transparent power does not use the texture, also small adjustments to some text positions  
Updated Gradient function, making it use less memory and CPU and allowing light mode to use backdrop alpha, same as dark mode  
Updated backdrop alpha, adding option to hide the backdrop to give unitframes a truly transparent background  
Updated reaction detection, fixing unfriendly npcs  
Updated automatic screenshot to also screenshot achievements in Wrath Beta  
Updated Quest/Objective skin in Retail to be more similar to the Wrath Beta skin  
Updated talent change detection in Wrath Beta, preparing for dual spec ElvUI  
Updated custom textures, adding textures and options for Tapped Units  
Updated EltreumStatus and EltreumHealth custom texts, mostly disabling EltreumStatus and using [eltruism:hpstatusnopc] for EltreumHealth  
Fixed some combat text CVars not correctly applying during login, they should more reliably work now  
Fixed some missing role icons  
Fixed issues in Classic/TBC/Wrath Beta due to changes in ElvUI dev that are not yet released  
Fixed issues in Classic/TBC/Wrath Beta due to some units not existing on those versions  
Fixed an issue with gradient overwriting the tapped unit color by adding an option for gradient tapped units  
Fixed the chat not correctly embedding details in Classic/TBC  
Fixed points position in Craft Skin for Classic/TBC/Wrath  
Fixed Pet Background overlapping Pet Name/Title/Loyalty in TBC/Wrath  
___
### 3.2.1
Added Inspect Average Ilvl to Classic/TBC/Wrath  
Added option to change the scale/size of the Character Panel  
Added an option to hide the Button/Key Press on Action Bars  
Added statusbar textures from Dragonflight  
Added more enchants to Classic/TBC/Wrath list  
Added option to change the Player Castbar Spark Texture  
Added [eltruism:lowmana{12}] tag (where 12 is 12% and can be changed), this tag will display nothing and will instead use the emote "OOM" for healers when they fall below that percentage of mana. Works in Retail and Wrath Beta  
Added [eltruism:lowhealth{12}] tag (where 12 is 12% and can be changed), this tag will display nothing and will instead use the emote "HEALME" when the player falls below the health percentage.  
Added [eltruism:hpstatusnopc{1,2}] tag where 1 is a dead texture and 2 is a disconnected texture that can be swapped up to 6 and are made by Releaf. This tag will not report health percentage like [eltruism:hpstatus] and will instead keep the shortvalue only  
Updated profile, changing tags to use [eltruism:hpstatus] and [eltruism:hpstatusnopc] and disabling EltreumStatus custom text for most unitframes.  
Updated EltreumRestedNP Nameplate Style Filter to hide the HP bar of enemies you cannot attack, such as when you are in a sanctuary or when you are unable to attack them  
Updated Wintools, Shadow and Light and ElvUI Floating Combat Text profiles  
Updated german locale by Dlarge  
Updated Eltruism Options to now be the same across versions, a future update is also planned to make it easier to change settings  
Updated some ElvUI profile settings, including new ElvUI Death Knight options  
Updated some Cursor functions to update/run when the options are changed and not require a reload, but a reload is still recommended  
Updated Cursor sizes to increase it slightly  
Fixed some style filters not correctly enabling after being disabled  
Fixed some fonts not correctly setting to outline in resolutions below 4k  
Fixed Retail version being 9.2.7 when 9.2.7 is not yet released  
Fixed Shadows for Power Bars and Class Bars when detached or non spaced  
Fixed Shield/OffHand Quality Texture position in Classic/TBC/Wrath  
Fixed Borders auto adjust not auto adjusting after a spec/profile change in Retail  
Fixed an Inventory is Full error message that could become spammy due to fast loot  
Fixed an issue with Nameplate Power Bar and Death Knights in Wrath Beta  
  
Note: all tags that use arguments such as [eltruism:lowmana{10}] will fail if they are used in conjunction with other tags that use arguments, so do not use more than one tag like that for the same text  
___
### 3.2.0
Added [eltruism:combatindicator] tag, which will display the same icon used for Player Combat indicator as a tag for that unit, such as on other players showing their combat status  
Added more checks for settings being double enabled when they shouldn't and added more checks to prevent it from happening  
Updated Character Skin for all versions to become more similar, Classic/TBC/Wrath also have added character name color and icon to inspect, changed the size of the name text and made the reputation dropdown a mouseover  
Updated Character Stats to use general ElvUI font and Font Outline  
Updated german translations by Dlarge  
Updated profile update to only enable autoadjust if borders are clicked during install  
Updated Character Skin Expanded Art Race backgrounds to have higher resolution and better cropping, including on Inspect. Also added new backgrounds options  
Updated profile settings during install to use Race Backgrounds instead of Class Backgrounds  
Updated some style filter disable logic  
Updated default AFK music to be Class based in Retail  
Fixed Character Role Button overlapping some talent trees in Wrath Beta  
Fixed a wrong message during install when detecting addons enabled/disabled  
Fixed Character Skin Specialization not updating when changing specs in Wrath Beta  
Fixed Expanded Talents and Character Skin overlapping in some situations  
Fixed Role Button on Talents in Wrath Beta showing up in the Glyph Panel  
___
### 3.1.9
Added Item Quality Textures to character/inspect panel when the character panel skin is enabled  
Added [eltruism:hp{number1,number2}] which will display current health in short value, and when the unit dies it will display an icon from number1, and if disconnected will display an icon from number2  
Added [eltruism:classcolor] which will color targets based on their class, but only for player characters  
Added ptBR translation  
Added FOV slider to Wrath (Beta)  
Added Border to Focus Castbar, alongside settings for it  
Added Heroic Raids to Wrath Beta Instance options  
Added Nameplate Classbar and Powerbar to Nameplate Shadows Options  
Added Borders to missing Temporary Buffs in Auras  
Added Custom and Racial Backgrounds for Character Panel Expanded Art and Inspect Skins, this is why the addon gained a few megabytes in size (does not impact in game size or load time)  
Updated some default textures  
Updated german localization by Dlarge  
Updated Shadows for Wrath Beta  
Updated pet frame castbar, debuff and buff settings  
Updated Nameplate Powerbar to allow smaller adjustments and fixed it not being pixel perfect because of this  
Updated cooldown sound to disable the error speech when enabled, so that the sounds dont stack together  
Updated Sockets to check for Belt Buckles since Wrath will have Belt Buckles  
Updated Classic/TBC/Wrath Class Icons on Character Panel to more correctly be placed next to the Character name  
Updated general Character Panel skin in Classic/TBC/Wrath, which will now only expand on the character panel, and not on other panels  
Updated nameplate debuffs and buffs in Classic/TBC/Wrath to use Fluid mode from ElvUI  
Updated ElvUI Nameplate StyleFilters for Classic/TBC/Wrath to enable ElvUI_Boss, which otherwise would not color some Boss type enemies like target dummies  
Fixed some debuff and buff offsets when using wide nameplate debuffs in Classic/TBC/Wrath  
Fixed some tags not being listed in Available Tags (they were working, just not listed)  
___
### 3.1.8
Added an option to play a sound when attempting to use a spell while it is in cooldown, this option can be enabled in Eltruism > Cursor (Default disabled)  
Added EltreumStatus custom text, which will display symbols for the unit being dead or disconnected  
Added some Warcraft 3 sounds  
Added shadows to Shaman Totem Bar (Wrath) and to Pet Action Bar  
Added borders to Shaman Totem Bar (Wrath)  
Added borders to Stance Bar and Pet Action Bar, alongside options for it  
Added [eltruism:dead{x}] tag, where x is a number for the texture between 1 and 6, the texture will appear when the unit dies (textures by Releaf)  
Added [eltruism:dc{x}] tag, where x is a number for the texture between 1 and 6, the texture will appear when the unit disconnects (textures by Releaf)  
Added [eltruism:groupnumber] tag which will display the group number for the first member of that group only. Keep in mind that changing players groups can cause this tag to not correctly report which group the unit belongs to.  
Updated lootroll settings for Classic/TBC/Wrath  
Updated german localization by DLarge  
Updated spanish localization using DeepL and Google Translate, feedback is still welcome  
Updated Shaman Totem Bar layout movers and Objective Frame movers for Wrath  
Updated Nameplate Debuff glow to use the same type glow as action bars  
Fixed Wowhead button alignment in Wrath Beta  
Fixed Glyph frame having dual talent specialization buttons/info  
Fixed Death Knight's Runes not being affected by dark power setting in Wrath Beta  
Fixed Death Knight's gradient, light and dark modes since the class was not being detected in Wrath Beta  
Fixed castbar interrupt gradient coloring both castbars when it should not (fix by Blinkii)  
Fixed AddonSkins hiding wrong chat when Details profile is loaded (Wrath)  
Fixed Wrath's Expanded Talents overlapping with the dual spec buttons  
___
### 3.1.7
Added EltreumTarget Nameplate Filter, which will be used instead of ElvUI_Target  
Added [eltruism:presence] tag, which will display the Death Knight's presence in Classic Wrath (Beta)  
Added Questie, Details and DBM profiles to Wrath Beta, which are currently working  
Updated auto adjust to prevent some scenarios where it would activate  
Fixed LootText error when looting some currencies/items  
Fixed [eltruism:smartlevel] in Classic  
Fixed in game navigation being forced on in Retail  
___
### 3.1.6
Added support for Wrath of the Lich King Classic Beta  
Added [eltruism:smartlevel] tag which show level the difference when it exists for NPCs and players but hide for players if they are the same level  
Updated auto adjust borders to not enforce class colored borders  
Updated german translations by Dlarge  
Updated gradient castbar colors for non interruptible spells  
Updated Class Colors for castbars, which now prevents Custom Colors for castbars  
Updated Item Levels in Inspect Frame, which now should be faster and more reliable  
Updated shaman totem glow colors  
Fixed gradient castbar colors now properly applying  
Fixed NPC castbars having NPC colors, which could become confusing (thank you Blinkii)  
Updated ProjectAzilroka profile, enabling Moveable Frames by default  
Fixed improperly named texture during install  
Fixed ElvUI_Target nameplate filter having borders forced off if Eltruism nameplate settings were turned off  
Fixed Automatically Closing Loot Window being enabled by default instead of disabled  
Fixed Vehicle Leave Button overlapping tracking options in TBC/Classic  
___
### 3.1.5
Fixed an error with boss borders  
___
### 3.1.4
Added more border size options  
Added gradient to player and target castbars when non interruptable  
Added gradient to player and target castbars when interrupted  
Added gradient and custom texture to Target of Target of Target  
Added minimap border options to adjust its size  
Added pet border options to adjust its size  
Added V3 statusbar textures by Blinkii  
Updated the nameplate debuff glow function and added an option to customize the timer  
Updated install, adding borders and making Light/Dark a toggle  
Updated gradient chat command to be a toggle, typing it while gradient is active will disable gradient  
Updated gradient function, splitting player and target castbars  
Updated some shadows to not apply when borders are enabled since borders would hide them  
Updated borders function to update without a reload  
Updated borders to check for ElvUI Action Bar Masks being loaded  
Updated auto adjust borders function to apply when changing specs in retail if the profiles are both from Eltruism  
Fixed target class statusbar textures options in nameplates, which was applying player class instead of target  
Fixed an issue where auto adjusting borders would not load with Eltruism profiles  
Fixed an issue where borders could sometimes not be centered correctly on Player/Target unitframes  
Fixed player and target castbar borders on different types of cast attachment  
Fixed aura borders overlapping the timer text  
___
### 3.1.3
Added more frames that can have borders, including auras, chat, raid, party, focus, boss and other frames  
Added a warning when ElvUI is out of date during install  
Updated border auto adjust functions, which will now only adjust when using Eltruism profiles
Updated border auto adjust to adjust more settings  
Updated translations by Dlarge  
Updated Warrior Class Panel gradient colors in order to improve readability  
Updated some v2 Statusbar textures  
Fixed some borders overlapping some windows  
Fixed spam messages from Delete Item  
Fixed chat shadows when using dark mode chat  
Fixed Priest Gradient not working correctly  
Fixed Classic and TBC showing options for classes that don't exist in these versions  
___
### 3.1.2
Added more statusbar textures for classes  
Added options to use a different version of the statusbar textures for nameplates and light mode  
Added an option to automatically apply custom textures based on the class/reaction  
Updated some labeling related to unitframes  
Updated install process, changing fonts to be after Eltruism modes  
Updated default textures to use version 2 in light mode and nameplates  
Fixed an error when skipping install due to custom texts not being set  
Fixed the positioning of the more skins option in TBC  
Further improved the performance of gradient/unitframe functions  
___
### 3.1.1
Added an option for the experience databar to have gradient coloring  
Added borders to minimap and pet unitframe  
Added the [eltruism:difficulty:all] tag, which will color all units and not just enemies  
Improved Gradient functions, which should use less CPU time  
Updated German translation by DLarge  
Updated the hide talking head function  
Updated general profile textures  
Updated Install process and added a new page for addon profiles  
Updated the labeling in Eltruism > Install, where Reset/Update can be used to update Eltruism settings to the current version if using an old install  
Updated WarpDeplete/BattlegroundEnemies/Capping installation  
Updated the quest npc ignore, adding the darkmoon teleport  
Updated the position of the microbar in the DPS profile  
Fixed tabs in Unitframes not being disabled when they should be  
Fixed a possible error when leveling in combat  
Fixed an error with the quest items bar when an item that could be equipped was detected as a quest item  
Fixed transparency in an extra details texture  
Fixed debuff alignment for the pet unitframe  
Fixed border colors not updating when changing zones  
Fixed a possible border error when changing profiles or specializations  
Fixed gradient target castbar not using correct colors when custom colors were changed  
Removed options to load extra media, media will now be loaded by default since ElvUI/WeakAuras fixed the Sharedmedia issue  
___
### 3.1.0
Enabled gradient castbar option for Player and Target castbars when using Eltruism profiles  
Added a CVar option to change Field of Vision in Retail  
Fixed castbar gradient colors for interrupts and non interruptible spells  
Fixed chat loot icons not being disabled when chat options were disabled  
Fixed Minimap shadow depending on datatext settings  
Fixed Minimap shadow when using rectangle minimap options from Shadow and Light or Windtools  
Fixed shadows when using 2D portraits  
Removed some unused files  
___
### 3.0.9
Added a button during install to swap the background color to a greyer color instead of black  
Added a reload prompt to the action paging swap between Bar1 and Bar4 due to the paging not switching without a reload  
Fixed an error due to a database change in Windtools during install when Windtools was loaded  
___
### 3.0.8
Added [eltruism:shortclassification] tag, which displays the difficulty of an enemy in simple letters such as R and R+ for rare and rare elite  
Added partial Chinese localization by Neo  
Added a Skin for MeetingHorn  
Skinned IME frame in some locales  
Fixed the [eltruism:difficulty] tag improperly coloring enemies  
Fixed the minimap shadow being created when ElvUI's minimap module was disabled  
Fixed the EltruismConsumablesWA anchor incorrectly resetting during login  
Updated some profiles to check for the addon being enabled before attempting to apply a profile  
Updated ElvUI nameplate debuff duration detection for the duration glow to activate in 9.2.5  
Updated German translation by Dlarge  
___
### 3.0.7
Fixed a possible error when importing Dynamic Status Icons and Capping profiles  
Fixed an error during install due to a database change in Windtools  
___
### 3.0.6
Added tooltip header font setting due to ElvUI update  
Added Eltruism's logo to the options list  
Added new media, including fonts and sounds  
Updated Windtools profile and Shadow and Light profile due to new features introduced in Windtools  
Updated German translations by Dlarge  
___
### 3.0.5
Added an option to disable tracking of pet cooldowns on the cursor, default disabled  
Updated arena gradients  
Updated Battle Res frame detection  
Updated default party frame visibility  
Updated nameplate castbar text position  
Updated paladin gradient on character panel skin  
Updated player unitframe power strata in order for its shadow to match target uf shadow  
Updated quest Skin while Shadow and Light is loaded  
Updated the character panel skin lines, making them align a bit better in other locales  
Updated the skip install button to also skip plugin profiles message  
Updated the Shaman and Hunter stat gradients on the character panel skin and used these new colors as the default for custom gradients  
Fixed an error with the character panel skin stats related to ranged stats in TBC/Classic  
Disabled arena frames in BattlegroundEnemies profile  
Removed Party Leader Icon Size option since ElvUI now has a scale option that fulfills the same role  
___
### 3.0.4
Added gradient to Boss frames 6, 7 and 8 for Retail  
Added shadows to ElvUI Arena frames  
Added gradients to ElvUI Arena frames  
Updated boss buffs and castbar placement  
Fixed missing gradients on the character panel when using Shadow and Light's Armory mode  
Fixed expanded talents not applying when other addons loaded Blizzard's Talent UI before Eltruism was loaded in TBC/Classic  
Disabled using level in ElvUI nameplates to show target of casts since ElvUI now has an option to show the target in its castbar option
___
### 3.0.3
Fixed Nameplate Buffs and Debuffs border by type not being colored when the ElvUI option was enabled  
Fixed Minimap shadows when Rectangle Minimap was enabled in Shadow and Light or Windtools
___
### 3.0.2
Added gradient to target castbar  
Updated target castbar shadows  
Updated the target tag  
Updated Boss unitframe for the new ElvUI amount of boss units  
Fixed Mail sound being enabled by default when it should be disabled by default  
Fixed an error with the Eltruism Game Menu Button
___
### 3.0.1
Added an option to enable or disable the stat gradients  
Updated Borders class color option to use target and target of target's class and reaction to color the border  
Fixed Character Panel Skin compatibility with Deja Character Stats  
Fixed Character Panel Skin not being correctly sized on other languages
___
### 3.0.0
Added gradient class colors to the character stats panel in the character frame  
Added an option to change the progress bar in the objective frame for Retail  
Added WarpDeplete profile  
Updated player and target castbar shadows detection  
Updated German translations by Dlarge  
Fixed an issue with the mail text font for TBC  
Fixed Battle Ressurection Count/Countdown  
Fixed mail sound playing twice  
Fixed an error with the objective frame skin when ElvUI's skin was disabled  
Fixed an error with the Eltruism Game Menu Button
___
### 2.9.9
Added a Battle Resurrection frame that shows the count and cooldown for battle resurrection when in a party/raid that has the count system in Retail  
Added a check for item existing to chat icons  
Added a second weakaura anchor (EltruismWA2) in case more Weakauras need anchoring  
Added compatibility with TomTom by renaming the commands to /eway and /ewaypoint when TomTom is loaded  
Added a mail sound that can be enabled and customized in Eltruism > Misc  
Added Eltruism button to the game menu, which can be enabled in Eltruism > Misc  
Updated the Enemy Nameplate Level function to show enemy target for spellcasts when max level, and level when the player is not max level  
Updated Details Spec/Blizzard Icons (Details profile v1)  
Updated default ElvUI Arena Frames  
Updated the Hide Raid Unitframes in battlegrounds function to also hide party frames if GladiusEX is loaded in retail since the GladiusEX profile now uses party frames and they show more information than ElvUI party frames  
Updated the target casting tags to better detected when casting and colorize when the target is an NPC according to the player's reaction to the target  
Updated Quest Skins compatibility with Shadow and Light  
Updated the role icon in chat to also show when WindTools is not loaded  
Updated Healer profile  
Fixed !keys not linking in guild chat when not in a party  
Fixed Expanded Stable
___
### 2.9.8
Added BattleGroundEnemies profile for Retail, this profile can be found in Eltruism > Addons  
Added several checks before applying shadows and fixed errors when ElvUI Blizzard Skin was disabled  
Updated Eltruism profile gradient texture to Asphyxia-Norm, this setting is only applied when installing a profile  
Updated NameplateSCT profile damage offset, making it not overlap with buffs/debuffs  
Updated Raid/Raid40 DPS Unitframes, along with Original and Alternative layouts for those frames  
Fixed Close button on Expanded Talents for TBC/Classic  
Fixed a possible error when deleting battle pets  
Fixed a possible double icon when deleting items  
Fixed a possible error when reloading during a boss fight  
Fixed healer layout target and target of target power position and settings
___
### 2.9.7
Added gradient to pet frame  
Added a custom Dark Souls text death animation, replacing the YOU DIED text with anything the user inputs  
Updated resolution detection and font weight functions, with some fonts like player name now more reliably applying the correct outline and not applying thickoutline in cases where it shouldn't  
Updated player/target buff/debuff count/duration text position to avoid overlapping with actionbars and other buffs/debuffs  
Updated Leader Indicator size and moved it to the Unitframes section  
Updated Power Prediction on Nameplate Power Bar to make it blend less with Shadow Priest Insanity Power  
Updated Retail GladiusEX profile  
Fixed Tank and Assist frames not applying priest texture in gradient mode while using light mode  
Fixed a possible error in Dark Mode when applying Gradient Texture  
Fixed a rare error on automatic accept/turn in quests where npc's GUID returned nil
___
### 2.9.6
Added Spell Haste datatext for TBC/Classic  
Added priest gradients to dark mode  
Added priest texture in gradient mode while in light mode  
Updated gradient unit options, splitting player, target, target of target, focus and boss into different options  
Updated default gradient colors for some classes  
Updated cursor cooldown to prevent some low cd skills from spamming  
Updated AFK music to prevent overwriting the game's music setting  
Updated Instance text to hide in some locations, such as garrisons  
Fixed some gradient healthbars not applying correctly due to a missing alpha  
Fixed Player and Target castbar shadows  
Fixed missing Mage class crest in character panel skin  
Fixed power bar prediction coloring not applying correctly  
Further improved detection of item level in chat item links
___
### 2.9.5
Added custom gradient colors to NPCs  
Updated alternative unitframes layout positions  
Updated alternative unitframes option and moved it to Unitframes section  
Fixed Chat Item Levels not showing for items that were not in the player's inventory  
Fixed Guild logo showing when Instance Text was enabled  
Fixed Tank and Assist frames gradient  
Removed the aura filters import for Shadowlands as it was outdated and similar to baseline ElvUI
___
### 2.9.4
Updated Light/Dark Mode to not disable gradient mode when applying  
Fixed Raid Frame detection for TBC/Classic  
Fixed a scenario where light mode and dark mode could be active at the same time, preventing both from working  
Removed the confirmation prompt from the apply button for Light/Dark Mode
___
### 2.9.3
Added gradient to dark mode, making backdrops have gradient colors  
Updated Media, which was split into Media and Unitframes, with unitframes being moved into the new Unitframes menu making it clearer when an option cannot be enabled because another one is enabled  
Updated default Mage gradient colors  
Updated spanish translation using deepL  
Updated chat loot icon by trimming the borders  
Fixed Method Raid Tools profile installation due to a change in MRT's internal profile structure  
Fixed Eltruism Config datatext not showing for some classes in TBC/Classic  
Removed a duplicate world text size in TBC/Classic
___
### 2.9.2
Added player castbar gradient  
Added auto-adjusting actionbar spacing and positions based on borders being enabled, this option is disabled by default and can be enabled in Eltruism > Borders  
Updated autoadjust textures, which is now Dark Power Background, making your class power in unitframes and nameplates have a black color instead of a shade of the power  
Updated chat item level by disabling consumables from showing ilvl  
Updated Eltruism Honor/Arena Points Datatext by adding Conquest Points and enabling it in Retail  
Updated shadows, some shadows will now not be created when borders is enabled to prevent overlapping  
Updated Waypoint ETA, which will now try to prevent waypoints from being registed inside instances/pvp where they should not be  
Fixed Healer layout buffs being wrongly attached to debuffs instead of the frame  
Fixed Instance Text not hiding default blizzard icons for difficulty  
Fixed Method Raid Tools textures  
Disabled chat link levels in Windtools profile  
Disabled instance text in Shadow and Light profile
___
### 2.9.1
Added an option to disable raid shadows  
Fixed Instance Text not hiding in some situations  
Fixed Raid Shadows positioning  
Fixed an error with nameplate style filters in retail
___
### 2.9.0
Added gradients to tanks, assists and boss unitframes
Added an option to disable sockets and enchants showing on inspection for TBC/Classic
Added shadows to raid, tank and assist frames
Fixed DBM profile missing fonts
Fixed Instance Text not hiding the Guild Icon
Fixed Boss debuff/buff icon position
Fixed Boss health color due to light/dark/gradient mode
Disabled the announcement in the Windtools profile
___
### 2.8.9
Added another check in an attempt to prevent sockets from erroring when inspecting players inside instances  
Added Honor/Arena Points Datatext for TBC/Classic  
Added gradients to NPCs  
Updated Nameplate Stylefilters  
Updated Dynamic Cam Profile, removing instance events/druid forms which were causing the camera to reset  
Updated border textures  
Fixed an issue that caused action bar borders to not apply  
Fixed Death Knights gradients being wrong color in gradient mode by default  
___
### 2.8.8
Added Gradient Mode, which will add gradient colors to unitframes. This option uses a separate texture and can be found in Eltruism > Media > Gradient where colors and textures can be customized  
Note that for group units priests cannot have gradients and gradient mode, just like Light Mode, requires Auto Adjusting textures to be enabled in Eltruism > Media  
Added automatically placing the keystone inside the pedestal when using the !keys command  
Added Instance text, allowing the text that appears inside instances to be customized, this text can be moved using /moveui  
Added a loot icon to the wishlist toast that appears when looting an item from the wishlist  
Added a shortcut button in the spellbook for the click casting interface in Retail  
Added enhancement console from Zereth Mortis to the ignore list of automatic quests  
Attempted a fix for a socket and enchants error when inspecting a player inside an instance  
Updated locales  
Updated install process  
Updated Quest Items icons  
Updated automatic quest turn in and accept  
Updated the healer layout for player/target unitframes, changing buffs/debuffs/aurabars and positioning the player power bar in case the player decides to use it while detached from frame  
Updated the automatic positioning of the nameplate power bar  
Fixed some shadows not being created when borders was enabled
___
### 2.8.7
Improved how the background texture is applied  
Profiles will now apply Asphyxia-Norm texture and 0.7 alpha for the background texture, your settings will not be changed unless you reapply the profile  
Added options to change the font and font size of the nameplate power bar text  
Added [eltruism:leader] tag, which will show an icon for party leader or assist  
Added [name:eltruism:abbreviate20] tag, which will abbreviate at 20 characters instead of the normal 16  
Added [eltruism:newline] tag, which will add a line break  
Added Pocopoc to the automatic quest ignore list  
Updated how ilvl is calculated during login in TBC/Classic  
Updated player/target/targettarget border size  
Updated how borders are applied and shadows are applied, since some shadows conflict with borders they will not show up if borders are activated.  
Updated healer layout for TBC/Classic, adding party pets  
Updated quest item bar icon texture
___
### 2.8.6
Added options in Eltruism > Media > Unitframe to change the backdrop texture of unitframes, and to change the backdrop alpha  
Added custom glow to actionbars in TBC/Classic  
Added options to enable/disable the !key and !keys chat commands  
Added more npcs to the automatic quest turn in ignore list  
Added Pepsi-Cyr-Lat font  
Added an option to change the font size of the Error Frame  
Added a mover for the Raid Warning Frame  
Updated german translations by Khornan and spanish translations using deepL  
Updated how friendly nameplates is applied  
Updated waypoint ETA to also show itself when the player has a waypoint when logging in  
Updated how fonts are applied, they should no longer overwrite light/dark mode texts  
Updated Item Levels for TBC/Classic, making it use less memory and be generally faster  
Updated automatic quest turn, improving how gossips and quests are detected  
Updated Details v3 Icons  
Fixed debuff positions in the party unitframe for the DPS Layout
___
### 2.8.5
Fixed custom class textures for unitframes
___
### 2.8.4
Updated german translation with additional translations by Khornan  
Added options to change class textures when using light mode in Eltruism > Media > Unitframes  
Added !keys and !key commands adapted from Luckyone's M+ keys weakaura  
Fixed some quests not turning in when using automatic turnin  
Fixed loading german translation  
Fixed enchanting material scroll bar not hiding in TBC
Improved the cursor cooldown mask texture
___
### 2.8.3
Added German language translation by Khornan  
Added options to change the Player, Target, Target of Target and Focus unitframe textures, this option can be found in Eltruism > Media > Unitframes and needs light mode or class colors enabled in ElvUI unitframes  
Added a check to prevent fast looting when a BoP that needs confirmation is detected  
Improved the Minimap combat hide, which will now also move auras to where the minimap was, and move them back once the minimap is shown  
Improved the Quest Automatic Turn-in when gossips were involved, also added an ignore list for some npcs that shouldn't be automatically interacted with  
Made the System/Interface window movable
___
### 2.8.2
Added option to change the font for the Error Frame and Raid Boss Emote Frame  
Added an option to hide the Error Frame  
Added a dark bar to the Dark Souls death animation  
Added a GTA death animation  
Updated the Pet castbar to not be transparent since the text was overlapping with the Pet unitframe  
Updated the Weakauras tutorial image since the previous one was for single Weakauras, which was causing misunderstandings  
Improved the addon profile importing for some addons  
Improved the install logic detection of Gladdy and Gladius for TBC  
Fixed an error with Database Converter due to a change in game version checking
___
### 2.8.1
Added test Spanish translation using DeepL automatic translation.  
Added a popup if ElvUI is out date, since Eltruism is a plugin for ElvUI if its out of date a lot of problems can happen  
Added [eltruism:levelskull] tag which displays the unit's level or a skull if the level difference is too high  
Fixed Enchanting/TradeSkill window increasing the number of crafts when it shouldn't  
Fixed the Enchant button when TSM was loaded  
Fixed error with instant loot if the inventor was full  
Fixed Death animation playing when in a party/raid in TBC/Classic  
Fixed Nameplate Debuff Glow showing up on debuffs that had no duration  
Fixed waypoint time to arrive not attaching to some quests  
Improved quest detection for wowhead button in Retail  
Updated Auras in Eltruism > Aura Filters  
Updated locale files since many changes happened since they were originally made
___
### 2.8.0
Added Wowhead button for quests  
Added Dark Souls death animation for player death, default disabled and can enabled in Eltruism > Misc  
Improved the Delete Item with the item texture and item link in the message to make it clearer which item is being deleted  
Fixed an error in loot options when the wishlist was empty
___
### 2.7.9
Added an option to display the item level of the item being linked in chat  
Added an option to display the Class Crest in the Character Panel (Eltruism > Skins> Character)  
Added an option to also accept weekly and daily quests automatically for retail  
Added an option to filter loot items by quality  
Added an option to put loot items into a wish list, which can also display a toast once the item is looted, alongside another option to restrict items to be looted only from the wishlist  
Added a few items that are not considered quest items to the quest item bar  
Skinned the professions window to be wider, this skin can be enabled in Eltruism > Skins  
Fixed Aura Filters and Alternative Layout not applying due to the profile name change
___
### 2.7.8
Reworked many functions and how they are registered, resulting in improved performance and memory usage, especially in combat  
Set smoothbars to off and friendly nameplates inside instances to off since it's been discovered that they impact performance. It is recommended to do the same, by going into ElvUI > Unitframes/Nameplates and unchecking Smooth Bars, then ElvUI > Eltruism > Nameplates > Hide Friendly Nameplates inside instances  
Fixed an annoying World Quest Title being displayed when it shouldn't  
Fixed Class Icon on Character Panel not showing up in the reputation and currency tabs for Retail
___
### 2.7.7
Added a mover for the Error Frame, along with making it use the ElvUI General Font and Font Size  
Added Capping profile, which can be found in Eltruism > Addons  
Added Method Raid Tools profile for TBC/Classic  
Fixed missing Threat bar for TBC/Classic  
Fixed ElvUI Floating Combat Text not showing up on other targets  
Improved how addon profiles are applied, detecting if the profile already exists and if so just setting your character to use it  
Improved the Socket and Enchants loading function  
Improved how Item Levels detects tabards and shirts  
Improved how Zone text is applied
___
### 2.7.6
Added Light mode to Party/Raid/Raid40 Unitframes  
Added [eltruism:effectivehp] tag which will show effective hp for tanks based on the target's level for TBC/Classic  
Added glows to Shaman Totems in TBC/Classic (Eltruism > Custom Glow)  
Updated Priest Statusbar Texture  
Fixed Automatic Experience Databar not working sometimes  
Fixed Classic/TBC Shaman power not having shadows and not being colored. This option is liked to Auto Texture in Eltruism > Media  
Fixed the Quest Log scrollbar overlapping the quest titles
___
### 2.7.5
Added a button in Eltruism > Installer that will reset Eltruism settings  
Improved the Quests skins for Classic by adding a bigger Quest Log to it  
Updated Instant Loot to be compatible with TSM Destroy  
Updated how shadows are applied  
Updated the profile install process with the profile naming using your character name and realm name to prevent possible overwrites from happening
___
### 2.7.4
Added a button in Eltruism > Nameplates that restores all unit names should you disable the automatic name toggling.
Fixed a few options that were overlapping in the Eltruism menu  
Fixed World Quest banner colors for some classes
___
### 2.7.3
Added Sockets and Enchants to the Character Panel for TBC and Classic (Classic only has Enchants), this option can be enabled in Eltruism > Skins > Character. This module is a fork of Kibs Item Level by Kibsgaard, which is licensed under Public Domain  
Skinned the World Quest Banner and the quests statusbars  
Fixed Druid Smart classbar not working  
Fixed some World Quests not showing emotes due to the Raid Boss Emote Frame  
Eltruism Database has been revamped, with almost all settings being disabled now.  
A Database converter will be run the first time you load into the game, copying your settings over to the profile. The original settings now will be set on the layout install and players that skip the install can choose what to enable at will. Make sure to reload after running the database converter to save your settings
___
### 2.7.2
Improved Media loading  
Made Quest Item Bar disabled by default, if you still want to use it simply enable it in Eltruism > Quests  
Updated the Party/Raid sound selection, now any sound can be selected  
Updated many functions, decreasing their cpu/memory use  
Added an option to disable the Party/Raid death sound during battlegrounds and arenas  
Added an option to automatically type DELETE on certain popups  
Fixed Waypoint Time to Arrive not updating when selecting World Quests  
Fixed Light Mode texture not updating on druid shapeshift and when loading in  
Fixed an action paging issue for Druids when doing some world quests
___
### 2.7.1
Improved the Retail Character Panel skin, making it more compatible with Shadow & Light  
Added some checks to prevent possible taints related to Quest Items while being in combat  
Fixed a possible scenario where things on the Character Panel could get multiplied  
Fixed a rare error with cursor cooldown  
Fixed Player and Target Castbar shadows not being correctly placed when the castbar was set to be inside the power bar
___
### 2.7.0
Fixed Quest Items showing up inside instances when it shouldn't  
Fixed Blizzard Combat Text getting disabled/enabled when it shouldn't  
Added some missing shadows  
Skinned the Scenario Block, used in places like Dungeons/Raids/M+
___
### 2.6.9
Added a grey background mode for ElvUI, simply type /eltruism background to switch between grey and black backgrounds, or go to Eltruism > Media and choose which mode to use  
Added Quest Items, which will display quest items in a bar. Default keybind for the first is ], but it can be changed in the default Blizzard UI (Keybinds > ElvUI Eltruism). Quest Items is a fork of QBar by Aezay  
Fixed an error when attempting to automatically turn in quests in TBC/Classic  
Fixed missing smart classbar for Brewmaster Monks
___
### 2.6.8
Added an option to disable the automatic pinning of waypoints in Retail  
Added an option to automatically accept and turn in quests  
Improved the Party/Raid Death function  
Improved the Cursor Cooldown function  
Updated the Light Mode texture switch when your target changes target (target of target)  
Updated the Install process  
Updated the Retail Quest Skin, which under some scenarios could end up using more memory than needed  
Fixed a bug where the position of Buffs/Debuffs on nameplates couldn't be adjusted  
Fixed the Quest Skin on Retail causing unnecessary memory usage  
Fixed Combat Music playing instead of Boss Music inside instances
___
### 2.6.7
Update for ElvUI 12.62/2.34/1.60  
Improved the install process by revamping the pages  
Improved the Hybrid spec detection for TBC/Classic  
Improved the Dark/Light mode switch and the Dark/Transparent chat mode switch  
Fixed the Character Panel art sometimes having wrong alpha  
Fixed the Target of Target statusbar not updating sometimes in Light mode
___
### 2.6.6
Added an option for Nameplate Texture to be based on the Target's Class/Reaction  
Added borders to Target of Target unitframe  
Updated Details install with a new profile, this profile is equal to v2 but the icons are not as transparent. All three profiles are still available  
Fixed a dev print that wasn't supposed to be on release
___
### 2.6.5
Added various shadows, such as Nameplate Healthbars, which can be enabled in the Eltruism > Skins settings  
Fixed shaman Power Prediction in Retail  
Updated the Eltruism Options, with some settings now showing up in tabs instead  
Updated the detection of targets for Light mode, adding more reactions  
Updated the Combat Music function, now simply type the name of the sound file inside Interface  Addons, and Combat Music can now play during Boss Fights in TBC/Retail  
Updated specialization in the character panel for TBC/Classic, which now displays hybrids  
Updated the chat install process  
Updated the code behind the layout install process  
Updated the automatic stats for TBC/Classic with Shaman now also getting spell stats
___
### 2.6.4
Added an option to toggle the automatic stats in the Character Panel for TBC/Classic  
Added an option to load the extra media  
Updated Dynamic Cam profile for Retail  
Updated DBM profile  
Updated various addon profile import functions  
Updated Light mode name colors  
Fixed the Player Title Dropdown in TBC/Classic  
Fixed Healer Layout Buffs and Debuffs  
Fixed Cursor being stuck in some situations  
Fixed Aura shadows not updating
___
### 2.6.3
Added Power Prediction to Nameplate Power Bar  
Added an option to show Cursor outside of combat  
Added an option to hide the Minimap while in combat  
Added options to customize the player castbar spark  
Added borders to Nameplate Power Bar  
Added an option to change the background of the Nameplate Power Bar  
Added a Smart Classbar option for Nameplates  
Added a Level Up toast for TBC and Classic  
Added a skin to the Character Panel for TBC and Classic, which includes a fork of Simple Item Levels by kemayo  
Added options to change the colors of the borders  
Added Quests to TBC and Classic, also adding an option for any combat event  
Added Crystalzcuhei as a font option during install  
Added an option to automatically show or hide the experience bar depending on level  
Added an option to display floating Power gains (such as Mana/Rage/Energy)  
Added more options to control some CVars  
Added a new Nameplate filter for Totems, if you can attack a totem its portrait will be shown  
Added a new tag [eltruism:raidmarker] which will display the raid marker icon  
Added a new tag [eltruism:difficulty] which will color the enemy npc according to its difficulty compared to the player's level  
Added a new tag [eltruism:targetcast] which will show the target of an enemy spellcast  
Added a new tag [eltruism:targetcast:indicator] which will show the target of an enemy spellcast alongside a Target > text  
Added new commands: /eltruism color and /eltruism chat, color will toggle between dark and light mode, and chat will toggle between dark and transparent mode
Updated Light and Dark Modes, now Light mode will have the Target Unitframe Texture as its own class based texture, with the player keeping its own and power and classbars not being affected by it  
Updated Cursor, GCD, Combat Cursor and Cooldown Cursor functions  
Updated references to FCT to make it clearer that it's Simpy's ElvUI FCT  
Updated references to nameplates due to a change in ElvUI code  
Updated Chat Fade to register events only when enabled  
Updated Dynamic Cam Profile for Retail due to Dynamic Cam's internal changes
Updated Chat, which is now transparent with a new option in Eltruism > Chat to revert to the dark mode or switch to the transparent mode if the user wants
Fixed an error when setting fonts without Project Azilroka installed  
Fixed shadows showing up when chat panels were disabled  
Fixed player castbar shadows being mismatched in some scenarios  
Fixed some missing shadows  
Fixed Auto Screenshot not working in some situations  
Fixed some unitframe texts not being disabled before setting up custom texts  
Fixed pet cooldowns not always working with Cursor Cooldowns  
Fixed Target of Target Height on Healer Profile  
Fixed Expanded Talents for Season of Mastery  
Fixed Objective/Quest Tracker position due to Questie (only for new installations of Questie)  
Fixed an issue where disabling wide nameplate auras would also disable the nameplate glows  
Fixed an issue when using certain combinations of characters with the /way command could cause errors  
Fixed an issue where some install options would be disabled when they shouldn't  
Fixed an issue with nameplate power bar visibility when using Plater instead of ElvUI Nameplates
___
### 2.6.2
Fixed an error that occurred when ElvUI unitframes were disabled
___
### 2.6.1
Fixed an error causing the install of the healer profile to fail when Shadow and Light was enabled
___
### 2.6.0
Fixed an error causing the install prompt to not appear due to a change in WindTools
___
### 2.5.9
Fixed an error related to shadows when ElvUI Action Bars were disabled
___
### 2.5.8
Fixed Shadow and Light Profile not applying and failing to install Eltruism Profile due to a database change
___
### 2.5.7
Updated all versions to newest ElvUI and game versions  
Fixed Nameplate Buffs and Debuffs's position being adjusted even when auto adjust was disabled  
Fixed Action Bar 4 showing up during pet battles  
Moved the Raid Pet frames for Burning Crusade Classic and Classic to allow healers heal pets more easily  
Fixed Expanded Talents on Classic
___
### 2.5.6
Fixed duplicate name text  
Fixed error on install due to a Shadow & Light change  
Changed action paging for Rogue due to an issue with Shadowdance
___
### 2.5.5
Updated toc for TBC classic  
Attempted to fix errors related to font file format  
If you still have errors or issues, please report to the Eltruism discord, thank you
___
### 2.5.4
Fixed GothanNarrow font not working well with French localization  
Fixed chat loot icons being enabled even when chat modifications were disabled
___
### 2.5.3
Disabled the Hardware Cursor change by default  
Changed how detecting combat text addons work, now it is an option in Eltruism >Misc
___
### 2.5.2
Fixed tags in TBC due to a new ElvUI version  
Fixed buffs being too high on nameplates due to a change in how they are handled
___
### 2.5.1
Fixed shadows error related to unitframes
___
### 2.5.0
Added a check for resolution for pet unitframe  
Enabled buffs and debuffs on pet unitframe for DPS/Tank profile  
Changed castbar on Healer profile to fit the shadows, this change will be pushed if you login with the healer profile after updating  
Added a button in Eltruism > Media to swap action paging and visibility for Action Bar 1 and Action Bar 4  
Added more checks before creating shadows to prevent errors  
Tweaked class icons in light mode to not be so pixelated  
Set most chat fade options to be disabled by default, making it user preference to enable them
___
### 2.4.9
Updated tags for new ElvUI version  
Added an option to disable hardware cursor, resolving the cursor lag introduced in Battle for Azeroth
___
### 2.4.8
Fixed Multiple Class Icons on Character Frame  
Added check for elvui bags before adding shadows to prevent errors
___
### 2.4.7
Removed SmartAura from Pet Unitframe  
Added a check for ProjectAzilroka before applying shadows to stAddonManager  
Added an option to skip plugin install warnings on login
___
### 2.4.6
Eltruism now only requires ElvUI and AddOnSkins. ProjectAzilroka, Shadow & Light and Windtools are highly recommended screenshots still use them, but you no longer need to have to use Eltruism  
Updated layout for ElvUI 12.38  
Added loot icons which is merged from Stanzilla's Chat Loot Icons which is Public Domain  
Added Shadows to frames  
Added an option to hide the NPC Talking Head Popup  
Added InstantLoot, yet another fast looter  
Added Skins to the default Objective Frame/Quest Log  
Optimized nameplates and other functions  
Hid the copy chat and Voice Buttons on the layouts  
Nameplate Power Bar will now break down big numbers such as 50000 becoming 50k  
Waypoint Time to Arrive now has unlimited range, automatically tracks new waypoints and the font follows ElvUI General Font
___
### 2.4.5
Added a Preview for Custom Glow, you will need to toggle it on and off to update the glow options  
Updated Time to Arrive to use less CPU  
Fixed Buffs being moved when auto adjust was turned off  
Cooldown will now color the text red when below 1 second
___
### 2.4.4
Added glow to pet action bars, this setting is also available for TBC/Classic in Eltruism > Custom Glow  
Added glow to expiring debuffs on nameplates, this can be turned off in Eltruism > Custom Glow  
Moved the timer text for Buffs & Debuffs on Nameplates to a more readable position (top)  
Added Colors to some events in Chat  
Added an option to play a sound when someone rolls a 1 or a 100 (default off)  
Added Combat indicator Floating Text, +Combat when entering combat and -Combat when leaving combat, this setting can be toggled off in Eltruism > Misc  
Added mana to Raid and Raid40 uniframes for Classic/TBC  
Removed the 75% alpha from action bars for DPS/Tank profiles  
Fixed missing Arcane Mage Debuff mover when using Nameplate Power Bar  
Disabled Flash on EltreumExecute Nameplate Style Filter  
Readded Cast Icons on Nameplates and changed their position/size  
Retail can now have threat on nameplates just like Classic/TBC if you enable Nameplate titles on Enemy NPC and/or Enemy Player
___
### 2.4.3
Added an option to hide Blizzard Boss Alerts (default on)  
Added more fonts and textures  
Changed textures and flash on EltreumExecute and EltreumInterrupt nameplate filters  
Split Textures on Unitframes from Light Mode and Dark Mode  
Updated AddOnSkins hide chat to current ElvUI chat frames, this might only work on the alpha version of AddOnSkins for now
___
### 2.4.2
Improved Party/Raid death detection  
Split Cooldown from Cursor, now you can enable one without needing the other  
Fixed Light Mode not having gradient unitframes  
Fixed Class Icon on Armory being blurry sometimes
___
### 2.4.1
Added Class Icons by Releaf  
Added a second Details profile that includes class icons by Releaf
Added an option to switch icon types on character profile
Added custom dead and offline indicators in Retail using Releaf's textures
Updated chat install according to ElvUI changes
Fixed switching Dark Mode > Light Mode > Dark mode  
Fixed cooldown being enabled when cursor was disabled
___
### 2.4.0
Added Class Icons to Player and Target unitframe Name  
Borders is now released  
Added Cooldown to Cursor  
When you try to use your cooldowns again their icon will show up inside Cursor, alongside a timer  
The icon will show again when the skill becomes usable  
Revamped changelog into a markdown file linked in the Support options menu  
Added support for Dynamic Status Icons when importing profile
___
### 2.3.9
Fixed Transmog Window  
Exorsus Raid Tools was renamed to Method Raid Tools and the references were updated for it  
BigWigs profile is now working according to Funkeh's suggestions  
Fixed .toc interface version
___
### 2.3.8
9.1 Compatibility  
Wide Transmog updated to support transmogrifying each shoulder separately  
Level Up and Event Toast updated to new system  
New Misc option that includes some options that didnt fit into other places  
Quests can now be hidden in Arenas and Battlegrounds  
The following can be found under misc, and are defaulted to off:  
Added Arena Buffs, show target and enemy player buffs in arena but hide them elsewhere.  
Added option to hide arena unitframes in arena (in case you are using an addon like Gladius/Gladdy/sArena/GladiusEX)  
Added option to hide raid frames in battlegrounds (in case you are using an addon like Battleground Enemies)  
Rogue Order Hall Auto Open has been moved to Misc
___
### 2.3.7
Improved event detection for Nameplate Power Bar (Thanks Repooc!)  
Hunter and Demon Hunter power bars will now follow Unitframe Power Colors like other classes  
Left Chat hide will now behave the same as Right Chat hide  
Moved the Focus Castbar into an easier to see position  
Changed Experience and Reputation databars to on the top of the screen, disabled honor and azerite databars
___
### 2.3.6
Added Borders (Beta), disabled by default  
You will need to adjust the borders if using them with profile or setting outside of the defaults for Eltruism DPS/Tank  
Added Border media, credits in the License folder  
Fixed AFK music error for Undead players since the race code is Scourge  
Changed code for Nameplate Power Bar  
Nameplate Power Bar colors will now follow Unitframe Power Colors so they can be changed by the user over there  
Changed BigWigs and Details import logic (thanks Luckyone!)
___
### 2.3.5
Tweak chat hide so that it will hide without a mouse click  
Prepared for 9.1  
Changed classpower on nameplates that was defaulting to class color when it was meant not to  
LootText will now have trimmed icons without the grey border
___
### 2.3.4
Added Localization Support (only English is live for now)  
Added World Text Scale option  
Fixed overlapping debuffs on nameplates due to Nameplate Power Bar  
Moved the Focus to the top left side since on the right side there are boss frames and Arena frames and it should not overlap the Alternate Unitframes
___
### 2.3.3
Improved module loading between TBC/Classic/Retail  
Fixed missing Demon Hunter Power Bar due to the position being behind the nameplate  
Added Gladius and Gladdy profiles for TBC
___
### 2.3.2
Added more options to Nameplate Power Bar, such as changing its size, position, and texture  
Fixed Nameplate Power Bar not appearing for retail Shamans until they swapped specs  
Bundled ElvUI Chat and CVArs setup with Eltruism Install  
ElvUI Install prompt will now be skipped since Eltruism sets the same things or overwrites things  
Swapped Chat functions: Now it starts disabled and after a left click it can fade
___
### 2.3.1
Chat Fade/Hide can now be toggled off by Left clicking on either chat, clicking again will enable the Fade/hide again  
Quests will now expand when the boss encounter ends  
Reworked Classic/TBC Druid logic for Nameplate Power Bar  
Changed BigWigs profile name to Default so that it doesn't get reset with a reload  
Fixed missing Enemy Player Buffs/Debuffs on Aura Filters  
Added Expanded Stables to Shadowlands Hunters, merged from Improved Stable Frame by Cybeloras and licensed under GNU GPLv3  
Rogue Order Hall will automatically open following Rogue Door Opener by Burzolog licensed under GNU GPLv3
___
### 2.3.0
Added Chat Modifications, check Eltruism > Chat for the options  
Added Expanded Transmog Window to Shadowlands  
Spellsteal filter will now check for player class  
Waypoint Timer will now follow ElvUI general font  
Optimized Nameplate Power Bar  
Fixed Nameplate Power Bar showing on neutral or unattackable NPCs  
Fixed LootText not showing Gold earned when in other locales  
Fixed Stealth not working when entering world or the first time stealth was used
___
### 2.2.9
Fixed Classic/TBC feral druid power bar overlapping combo points  
Added ElvUI movers that can be used as Weakauras anchors: EltruismWA and ELtruismConsumables  
Simply open your weakaura group and in Display > Anchored To > Select Frame > Type either EltruismWA or EltruismConsumables  
The Weakauras will anchor to the mover and now you can use /moveui to move them.
___
### 2.2.8
Added aura filter options to show more buffs/debuffs  
Added more options to Cursor  
Added more options to Action Bars Glow  
Reworked Shadow and Light and Windtools dependencies: Eltruism still requires them for Shadowlands, but not on Curse due to TBC/Classic issues
___
### 2.2.7
Added option for LootText to use ElvUI General Font (Found in ElvUI > General > Media)  
Changed LootText icon scaling to be more inline with the font  
Removed Weakauras page from install since most of them are now options in the plugin
___
### 2.2.6
Added Nameplate Power Bars - Based on the Weakaura  
Added expanded talents to Classic  
Added AFK music to TBC and Classic  
Added Class Icons to Character Panel  
Added tags to show Class Icons on unitframes/nameplates  
Added Role Icons to Role Swap message  
Modified Dynamic Datatext to Show Icon for Ammo/Soul Shards  
Fixed an error due to scroll wheel being killed on talent window  
Tweaked the Healing Profile Tank and Assist Frames
___
### 2.2.5
Fixed TBC Expanded Talents --Thanks Gregory!  
Reworked Version Checks to have less errors
___
### 2.2.4
Added option to change the position of LootText  
Fixes for TBC Expanded Talents
___
### 2.2.3
Added Expanded Talents for TBC  
Added options in Media for the Expanded Talents, Level Up skin and Boss Loot Frames depending on game version  
Added threat to Enemy NPC nameplates  
Fixed errors when user first installing Eltruism  
Fixed missing possession bar on Death Knights  
Fixed the Healer Layout Tank and Assist Frames
___
### 2.2.2
Fixed error when ElvUI nameplates were turned off
___
### 2.2.1
Added option to change the strata of LootText  
Fixed an error due to a missing table for Rare Style Filter
___
### 2.2.0
Added scale option to LootText  
Optimization/Cleaning Pass  
Added dynamic datatexts that change according to player class, showing Ammo/Soul Shards for Hunters and warlocks, and Friends for other classes  
Fixed heal prediction being gray for some classes in TBC/Classic due to a low alpha value  
Dynamic Level tags on enemy nameplates that will show only when the player is below max level  
Due to how aura filters work in ElvUI it's recommended to go to |cffff0000ElvUI > Unitframes > Group Units > Party/Raid/Raid40 > Aura Indicator > Set them to Textured Icon with Display Timer|r
___
### 2.1.9
Fixed repeating install process prompt due to a database change
___
### 2.1.8
Revamped Changelog to fit more versions  
Layout now has additional checks for resolution  
Added class check to change left chat datatext panel to count Ammo/Soul Shards if playing Hunter or Warlock in Classic/TBC  
Do note that the datatext will not dynamically swap if you change characters  
Further streamlined the install process code
___
### 2.1.7
Added new Cursors, changed their file path  
Revamped Cursor options  
Changed some internal code  
Improved Party/Raid death according to Simpy's suggestion
___
### 2.1.6

Fixed Cursor error related to instances
___
### 2.1.5
Added an option to change the size of the cursor  
Added images showing the rings for the cursor  
Fixed abbreviation when using cyrillic letters
___
### 2.1.4
Added Cursor, a fork of CastCursor by michaelsp (this module is GNU GPLv3)  
Changed how version checking works  
Added alternative layouts for party/raid/raid40 for the DPS/Tank profiles  
Tweaked install process to offer alternative layouts for certain classes  
The original layouts for those frames were made with pure dps classes in mind,  
if your class has off heals or raid cooldowns you might want to use the alternative layout  
Check it in Eltruism > Party/Raid
___
### 2.1.3
Updated settings to ElvUI's newest version  
Changed TBC/Classic profiles to show mana/energy regen
___
### 2.1.2
Added option to reset nameplates to Eltruism defaults  
Tweaked nameplate class borders, colors, and textures when option is off
___
### 2.1.1
Fixed friendly nameplates being forced on during login
___
### 2.1.0
Converted database to profile from private  
Renamed Nameplate Stylefilters to avoid confusion, please remove the |cffff0000EnemyCasting, ExecuteRange, StealThisBuff and HideThis nameplate filters|r  
Fixed Details! TBC profile due to Details! changes  
Fixed Pet Unitframe happiness missing when using Custom Fonts  
Reworked absorb logic for Retail profiles (disabled for DPS, enabled for Healer)
___
### 2.0.9
Streamlined install process  
Updated ProjectAzilroka profile  
Added missing Party Castbar to Retail Healer profile and TBC profiles  
Added new death sound (Ion's - Frankly that's a skill issue)  
Added custom fonts option (Eltruism > Media)  
Fixed a rare issue with Shadow and Light viewport on profile install
___
### 2.0.8
Added power bar to pets  
Update function has been changed  
Added level to enemy nameplates in Classic/TBC  
Fixed .toc versions
___
### 2.0.7
Condensed the install screen to be faster  
Fixed ProjectAzilroka install due to its internal change  
Revamped Threat bar in Classic/TBC to be in the Left Chat Datatext
___
### 2.0.6
Tweaked init function for quests
___
### 2.0.5
Removed Quest options in Classic/TBC due to those versions not supporting the function
___
### 2.0.4
Fixed a bug with LootText when awarded honor in Classic and Burning Crusade Classic  
More pet unitframe changes to accommodate name length and happiness tracking  
Changed the DBM HUD size in Questie profile  
Warning: DBM HUD will cause bugs in bgs due to not being supported in instances
___
### 2.0.3
Improved Font Outline detection  
Friendly Nameplate disable option added  
Pet bar change to accommodate name length and happiness  
Other minor changes to profile  
Questie profile for Classic and Burning Crusade Classic  
You will need to reload after questie builds the database and reload again after setting the profile  
Classic Questie has some issues for now, and you might need several reloads due to a known bug with townsfolk
___
### 2.0.2
Added Dark Mode and Light Mode  
Can be found in Eltruism > Media  
Fixed Bigwigs profile for TBC due to new version
___
### 2.0.1
Fixed absorb tags in Classic/TBC  
Fixed nameplate clamping to screen in TBC  
Fixed LootText test command in TBC
Fixed datatext height
___
### 2.0.0
Added combat music! Type the path to your file in the settings  
Classic/TBC Support! Report any bugs in the Discord  
Many addons weren't updated for TBC yet, so profiles might not work  
Added class colored level up and boss loot by Aftermathh  
Style Filter StealThisBuff fixed to be mage only  
Enabled Class Totems  
Changed the size and position of the Gladius Ex profile  
Recommended settings for font outline:
- 4K resolution: Use profile default
- 1440p resolution: Eltruism > Media > Outline
- 1080p resolution: Eltruism > Media > Outline  
Implemented automatic switching of font outlines
___
### 1.9.3
Added /way and /waypoint command, usage:  
/way XX YY or /waypoint XX YY  
/way XXX YYY or /waypoint XXX YYY  
/way XX.XX YY.YY or /waypoint XX.XX YY.YY  
/way XX,XX YY,XX or /waypoint XX,XX YY,YY  
It will only work in places where waypoints work  
Any other types of inputs may result in an error  
Added option to enable/disable the /way and /waypoint commands  
Added checks for installed addons  
Added Font Outline options to Media  
Fixed missing Sepsis paging for Night Fae Rogues (thanks to Naifu)
___
### 1.9.2
Fixed a CVar bug due to triggering in combat  
Fixed full inventory in LootText
___
### 1.9.1
Removed test print
___
### 1.9
Added LootText, a fork of SLoTE. (This module of Eltruism is GNU GPLv3)  
You can test LootText by typing '/eltruism loot'  
Added a version check which will automatically update settings if the user is out of date  
Changed Class Texture on Nameplates, Mage and Shaman use a different texture to avoid the green color  
Included a nameplate filter for rares that is active with Class Textures on Nameplates  
Changed the Friendly Nameplate option, now it will show friendly names inside instances also, with the previous setting being a separate option  
Fixed a missing friendly nameplate setting that was not exported  
Changed a few CVar values for nameplates  
Moved dependencies, added checks on the installer for missing addons  
Turned minimap bar into mouse over  
Fixed pet on healer profile  
Added a few commands:  
/eltruism config - open Eltruism plugin settings  
/eltruism options - open Eltruism plugin settings  
/eltruism install - prompt the installer  
/eltruism setup - prompt the installer  
/eltruism loot - Display a test message for LootText
___
### 1.8.1
Added Changelog to options  
Tweaked Quests during encounters  
Fixed AFK music muting music on login
___
### 1.8
Version check for Shadow & Light  
Added media (class textures)  
Split Functions into Modules  
Fixed a duplicate Font when importing other fonts  
Class Gradient on Target Nameplate (default off!)  
AFK Class Music  
Quest Collapse during boss encounters to prevent overlap with boss frame  
Roboto Font added as option during install
___
### 1.7
New option to change font during the install, choose between Kimberley, Exo2 and GothamNarrow  
New media added  
Tweaks to AFK sound, should no longer play duplicate sounds  
Fixed DBM Y-Offset that was broken due to a change in DBM
___
### 1.6
Wide Nameplate Buffs and Debuffs  
Nameplate Buffs and Debuffs stack count moved to lower right when using wide nameplate  
New death sounds  
Nameplate tweaks to make them stick inside the screen while targeted  
Tweaks to font outlines  
Minor tweaks to profiles
___
### 1.5.2
Fixed action paging for some classes
___
### 1.5.1
Fixed global fade on healer profile  
Updated the waypoint options
___
### 1.5.0
Revamped Waypoint Time to arrive, decreasing memory usage by a lot!  
Added Role Icons  
Layout Changes  
Added Weakaura recommendations that were made for this addon
___
### 1.4.5
Changed Action bar visibility options  
Now you can have actionbars on all the time by disabling Inherit Global Fade on each bar
___
### 1.4.4
New death sound (Wilson Wow)  
New media available  
Tweaked Enemy Player Nameplates  
Tweaked install process  
Fixed missing chat height
___
### 1.4.3
Fix global soundHandle  
Tweaked Nameplate classpower background color
___
### 1.4.2
Fixed classpower position
___
### 1.4.1
Time to Arrive includes the memory usage of the SuperTrackedFrame and should reset automatically just like Blizzard's code, but for now it will reflect Blizzard's memory usage  
Added Time to Arrive text below Waypoints  
Tweaked a few profile settings  
Fixed SuperTrackedFrame inside instances
___
### 1.4.0
Added time to arrive text below waypoints  
This setting includes the memory usage of the SuperTrackedFrame, and should reset automatically just like Blizzard's code  
Tweaked a few profile settings
___
### 1.3.2
Fixed CVar taint from friendly nameplates near WQ areas  
Fixed missing music for some races
___
### 1.3.2
AFK music is now working correctly
___
### 1.3.0
Added options to nameplates  
Friendly Nameplates will now show outside instances, and hide while inside instances  
Test version for Racial AFK Music added
___
### 1.2.0
Added a function to play a sound when someone dies
___
### 1.1.0
Healer profile was changed  
Additional Media
___
### 1.0.0
Initial version  
Added Layout for DPS and Healer  
Added Options Menu  
Added Media  
Added Class Glow to Action Bars
