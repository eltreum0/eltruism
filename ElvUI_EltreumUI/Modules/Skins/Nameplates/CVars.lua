local E = unpack(ElvUI)
local _G = _G
local NP = E:GetModule('NamePlates')
local WorldMapFrame = _G.WorldMapFrame
local tostring = _G.tostring
local GetCVar = _G.C_CVar and _G.C_CVar.GetCVar or _G.GetCVar
local InCombatLockdown = _G.InCombatLockdown
local SetCVar = _G.C_CVar and _G.C_CVar.SetCVar or _G.SetCVar
local IsResting = _G.IsResting

--- Friendly Nameplate Control
function ElvUI_EltreumUI:FriendlyNameplates()
	local instanceType = ElvUI_EltreumUI:IsInInstance(nil,nil,nil,true)
	local mapID = WorldMapFrame:GetMapID()
	local nameplateShowOnlyNames = (E.Modern and tostring(GetCVar('nameplateShowOnlyNameForFriendlyPlayerUnits'))) or tostring(GetCVar('nameplateShowOnlyNames'))
	local showOnlyNamesString = (E.Modern and "nameplateShowOnlyNameForFriendlyPlayerUnits") or "nameplateShowOnlyNames"
	local nameplateShowFriends = tostring(GetCVar('nameplateShowFriends'))
	local nameplateShowFriendlyNpcs = tostring(GetCVar('nameplateShowFriendlyNpcs'))
	--print(mapID, instanceType)
	if not InCombatLockdown() then
		if E.Modern then

			--set the nameplates to use class colors instead of the blue for everything
			SetCVar("nameplateUseClassColorForFriendlyPlayerUnitNames", 1)

			local UnitNameHostleNPC = GetCVar('UnitNameHostleNPC')
			local UnitNameInteractiveNPC = GetCVar('UnitNameInteractiveNPC')
			local UnitNameNPC = GetCVar('UnitNameNPC')
			if E.db.ElvUI_EltreumUI.cvars.autohidenpcname then
				if instanceType == "none" then
					if UnitNameHostleNPC == "1" then
						SetCVar('UnitNameHostleNPC', 0)
					end
					if UnitNameInteractiveNPC == "1" then
						SetCVar('UnitNameInteractiveNPC', 0)
					end
					if UnitNameNPC == "1" then
						SetCVar('UnitNameNPC', 0)
					end
					if nameplateShowFriendlyNpcs == "0" then
						SetCVar('nameplateShowFriendlyNpcs', 1)
						nameplateShowFriendlyNpcs = "1"
					end
					E.db["nameplates"]["visibility"]["friendly"]["npcs"] = true
				elseif instanceType == "party" or instanceType == "raid" or instanceType == "pvp" or instanceType == "arena" or instanceType == "scenario" or mapID == 1662 or mapID == 582 or mapID == 590 then
					if UnitNameHostleNPC == "0" then
						SetCVar('UnitNameHostleNPC', 1)
					end
					if UnitNameInteractiveNPC == "0" then
						SetCVar('UnitNameInteractiveNPC', 1)
					end
					if UnitNameNPC == "0" then
						SetCVar('UnitNameNPC', 1)
					end
					if nameplateShowFriendlyNpcs == "1" then
						SetCVar('nameplateShowFriendlyNpcs', 0)
						nameplateShowFriendlyNpcs = "0"
					end
					E.db["nameplates"]["visibility"]["friendly"]["npcs"] = false
				end
			end
		end
		if E.db.ElvUI_EltreumUI.nameplates.friendlynameplatetoggle.friendlynames then
			if instanceType == "party" or instanceType == "raid" or instanceType == "pvp" or instanceType == "arena" or instanceType == "scenario" or instanceType == "none" or mapID == 1662 or mapID == 582 or mapID == 590 then
				if nameplateShowOnlyNames == "0" then
					SetCVar(showOnlyNamesString, 1)
				end
			end
		end
		if E.db.ElvUI_EltreumUI.nameplates.friendlynameplatetoggle.disablefriendly then
			if instanceType == "party" or instanceType == "raid" or instanceType == "pvp" or instanceType == "arena" or instanceType == "scenario" then
				if nameplateShowFriends == "1" then
					SetCVar("nameplateShowFriends", 0)
				end
				if nameplateShowFriendlyNpcs == "1" then
					SetCVar('nameplateShowFriendlyNpcs', 0)
					nameplateShowFriendlyNpcs = "0"
				end
				E.db["nameplates"]["visibility"]["friendly"]["npcs"] = false
			end
			if instanceType == "none" or mapID == 1662 or mapID == 582 or mapID == 590 then
				if nameplateShowFriends == "0" then
					SetCVar("nameplateShowFriends", 1)
				end
				if nameplateShowFriendlyNpcs == "0" then
					SetCVar('nameplateShowFriendlyNpcs', 1)
					nameplateShowFriendlyNpcs = "1"
				end
				E.db["nameplates"]["visibility"]["friendly"]["npcs"] = true
			end
			--due to elvui overwriting it, run again:
			NP:SetCVars()
		end
		if E.db.ElvUI_EltreumUI.nameplates.friendlynameplatetoggle.hidefriendly then
			if nameplateShowFriends == "1" then
				SetCVar("nameplateShowFriends", 0)
			end
			if nameplateShowFriendlyNpcs == "1" then
				SetCVar('nameplateShowFriendlyNpcs', 0)
			end
			E.db["nameplates"]["visibility"]["friendly"]["npcs"] = false
		end
	end
	ElvUI_EltreumUI:OriginalClassColors() --check for friendly
end

--change vertical and horizontal offsets when resting/not resting
function ElvUI_EltreumUI:NameplateRestedOverlaps()
	if E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.restedoverlap and E.private.nameplates.enable then
		if not InCombatLockdown() then
			if IsResting() then
				SetCVar("nameplateOverlapH", 0)
				SetCVar("nameplateOverlapV", 0)
			else
				SetCVar("nameplateOverlapH", E.db["nameplates"]["overlapH"])
				SetCVar("nameplateOverlapV", E.db["nameplates"]["overlapV"])
			end
		end
	end
end
