local L = ElvUI_EltreumUI.L
local _G = _G
local type = _G.type

ElvUI_EltreumUI.ClassIcons = {}
ElvUI_EltreumUI.ClassIcons.mMT = {}
ElvUI_EltreumUI.ClassIcons.data = {
	WARRIOR = {
		texCoords = { 0, 0, 0, 0.125, 0.125, 0, 0.125, 0.125 },
	},
	MAGE = {
		texCoords = { 0.125, 0, 0.125, 0.125, 0.25, 0, 0.25, 0.125 },
	},
	ROGUE = {
		texCoords = { 0.25, 0, 0.25, 0.125, 0.375, 0, 0.375, 0.125 },
	},
	DRUID = {
		texCoords = { 0.375, 0, 0.375, 0.125, 0.5, 0, 0.5, 0.125 },
	},
	EVOKER = {
		texCoords = { 0.5, 0, 0.5, 0.125, 0.625, 0, 0.625, 0.125 },
	},
	HUNTER = {
		texCoords = { 0, 0.125, 0, 0.25, 0.125, 0.125, 0.125, 0.25 },
	},
	SHAMAN = {
		texCoords = { 0.125, 0.125, 0.125, 0.25, 0.25, 0.125, 0.25, 0.25 },
	},
	PRIEST = {
		texCoords = { 0.25, 0.125, 0.25, 0.25, 0.375, 0.125, 0.375, 0.25 },
	},
	WARLOCK = {
		texCoords = { 0.375, 0.125, 0.375, 0.25, 0.5, 0.125, 0.5, 0.25 },
	},
	PALADIN = {
		texCoords = { 0, 0.25, 0, 0.375, 0.125, 0.25, 0.125, 0.375 },
	},
	DEATHKNIGHT = {
		texCoords = { 0.125, 0.25, 0.125, 0.375, 0.25, 0.25, 0.25, 0.375 },
	},
	MONK = {
		texCoords = { 0.25, 0.25, 0.25, 0.375, 0.375, 0.25, 0.375, 0.375 },
	},
	DEMONHUNTER = {
		texCoords = { 0.375, 0.25, 0.375, 0.375, 0.5, 0.25, 0.5, 0.375 },
	},
}

local path = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Details\\mmt\\"

-- style = texture style, texture = path to the texture, texCoords = "default" or table with texture coords for each class, name = optional name to show in dropdown menu
function ElvUI_EltreumUI:AddClassIcons(style, texture, texCoords, name)
	if not (style and texture and texCoords) then
		ElvUI_EltreumUI:Print("|CFFEA1818Error|r: "..L["Could not add the texture."])
		return false, "missingArgs"
	end

	local icon = {
		name = name or style,
		texture = texture,
	}

	if texCoords ~= "default" then
		if type(texCoords) ~= "table" then
			ElvUI_EltreumUI:Print("|CFFEA1818Error|r: "..L["The texture coordinates must be passed as a table."])
			return false, "invalidCoords"
		end
		icon.texCoords = texCoords
	end

	if not ElvUI_EltreumUI.ClassIcons.mMT[style] then
		ElvUI_EltreumUI.ClassIcons.mMT[style] = icon
		return true
	else
		ElvUI_EltreumUI:Print("|CFFEA1818Error|r: "..L["The style already exists."])
		return false, "duplicate"
	end
end

ElvUI_EltreumUI:AddClassIcons("BLIZZARD", "Interface\\WorldStateFrame\\Icons-Classes", _G.CLASS_ICON_TCOORDS, "Blizzard")

ElvUI_EltreumUI:AddClassIcons("mmt_hd", path .. "mmt_border.tga", "default", "mMT HD")
ElvUI_EltreumUI:AddClassIcons("mmt_hd_black", path .. "mmt_classcolored_border.tga", "default", "mMT HD Black")
ElvUI_EltreumUI:AddClassIcons("mmt_hd_black_bg", path .. "mmt_hd_black.tga", "default", "mMT HD Black BG")
ElvUI_EltreumUI:AddClassIcons("mmt_hd_border", path .. "mmt_hd_border.tga", "default", "mMT HD Border")
ElvUI_EltreumUI:AddClassIcons("mmt_hd_class", path .. "mmt_hd_class.tga", "default", "mMT HD Class")
ElvUI_EltreumUI:AddClassIcons("mmt_hd_round", path .. "mmt_hd_round.tga", "default", "mMT HD Round")

ElvUI_EltreumUI:AddClassIcons("mmt_transparent", path .. "mmt_transparent.tga", "default", "mMT Transp. A")
ElvUI_EltreumUI:AddClassIcons("mmt_transparent_shadow", path .. "mmt_transparent_shadow.tga", "default", "mMT Transp. B")
ElvUI_EltreumUI:AddClassIcons("mmt_transparent_colorboost", path .. "mmt_transparent_colorboost.tga", "default", "mMT Transp. C")
ElvUI_EltreumUI:AddClassIcons("mmt_transparent_colorboost_shadow", path .. "mmt_transparent_colorboost_shadow.tga", "default", "mMT Transp. D")

ElvUI_EltreumUI:AddClassIcons("mmt_transparent_outline", path .. "mmt_transparent_outline.tga", "default", "mMT Outline A")
ElvUI_EltreumUI:AddClassIcons("mmt_transparent_outline_shadow", path .. "mmt_transparent_outline_shadow.tga", "default", "mMT Outline B")
ElvUI_EltreumUI:AddClassIcons("mmt_transparent_outline_colorboost", path .. "mmt_transparent_outline_colorboost.tga", "default", "mMT Outline C")
ElvUI_EltreumUI:AddClassIcons("mmt_transparent_outline_shadow_colorboost", path .. "mmt_transparent_outline_shadow_colorboost.tga", "default", "mMT Outline D")

ElvUI_EltreumUI:AddClassIcons("mmt_simple", path .. "mmt_simple.tga", "default", "mMT Simple")
ElvUI_EltreumUI:AddClassIcons("mmt_simple_border", path .. "mmt_simple_border.tga", "default", "mMT Simple Border")
ElvUI_EltreumUI:AddClassIcons("mmt_simple_class", path .. "mmt_simple_class.tga", "default", "mMT Simple Class")
ElvUI_EltreumUI:AddClassIcons("mmt_simple_trans", path .. "mmt_simple_trans.tga", "default", "mMT Simple Transp.")
ElvUI_EltreumUI:AddClassIcons("mmt_simple_class_bg", path .. "mmt_simple_class_bg.tga", "default", "mMT Simple Class BG")
