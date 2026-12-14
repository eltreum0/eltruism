local E = unpack(ElvUI)
local GetScreenWidth = _G.GetScreenWidth

local classBase = [[Interface\AddOns\ElvUI_EltreumUI\Media\Textures\Classes\]]
local symbolBase = [[Interface\AddOns\ElvUI_EltreumUI\Media\Textures\ClassSymbols\]]
local classFileNames = {
	WARRIOR = "Warrior",
	PALADIN = "Paladin",
	HUNTER = "Hunter",
	ROGUE = "Rogue",
	PRIEST = "Priest",
	DEATHKNIGHT = "DeathKnight",
	SHAMAN = "Shaman",
	MAGE = "Mage",
	WARLOCK = "Warlock",
	MONK = "Monk",
	DRUID = "Druid",
	DEMONHUNTER = "DemonHunter",
	EVOKER = "Evoker",
}
local styleSuffixes = {
	RELEAF = "Releaf",
	BLIZZARD = "",
	BORDER = "IconReleaf",
	SHADOW = "Shadow",
	OUTLINE = "1",
	ORIGINAL = "Original",
	GRADIENT = "Gradient",
	BW = "BW",
	UGG = "UGG",
	UGGGREY = "UGGBW",
}
local validResolutions = {
	["16"] = true,
	["32"] = true,
	["64"] = true,
	["128"] = true,
}
local pathCache = {}
local symbolCache = {}

--return icons for other functions
local ScreenWidth = GetScreenWidth()
local escapeSequence = E.Modern and ":16:16:0:0|t" or ":0:0:0:0|t"
local escapeSequence2 = E.Modern and ":16:16:0:0:64:64:64:0:0:64|t" or ":0:0:0:0:64:64:64:0:0:64|t"
local secretIcon = [[Interface\AddOns\ElvUI_EltreumUI\Media\Textures\secret]]
local secretIconString = "|T"..secretIcon..escapeSequence
local iconStringCache = {}
local iconStringInvertedCache = {}
local function GetCachedIconString(texPath, invert)
	if not texPath then return nil end
	local cache = invert and iconStringInvertedCache or iconStringCache
	local str = cache[texPath]
	if not str then
		str = "|T"..texPath..(invert and escapeSequence2 or escapeSequence)
		cache[texPath] = str
	end
	return str
end
function ElvUI_EltreumUI:GetClassIcons(icon,unitclass,invert,resolution,nostring)
	if ScreenWidth < 2000 then
		if resolution == "32" then
			resolution = "16"
		elseif resolution == "64" then
			resolution = "32"
		end
	end
	if not E:NotSecretValue(unitclass) then --secret class so do something else
		return nostring and secretIcon or secretIconString
	end
	local texPath
	if icon == "CUSTOM" then
		texPath = E.private.ElvUI_EltreumUI.chat.customicons[unitclass]
	elseif icon == "SYMBOLS" then
		texPath = symbolCache[unitclass]
		if not texPath then
			local classFile = classFileNames[unitclass]
			if classFile then
				texPath = symbolBase..classFile
				symbolCache[unitclass] = texPath
			end
		end
	else
		local suffix = styleSuffixes[icon]
		if suffix and validResolutions[resolution] then
			local styleCache = pathCache[icon]
			if not styleCache then
				styleCache = {}
				pathCache[icon] = styleCache
			end
			local resCache = styleCache[resolution]
			if not resCache then
				resCache = {}
				styleCache[resolution] = resCache
			end
			texPath = resCache[unitclass]
			if not texPath then
				local classFile = classFileNames[unitclass]
				if classFile then
					texPath = classBase..resolution..[[\]]..classFile..suffix
					resCache[unitclass] = texPath
				end
			end
		end
	end
	if nostring then
		return texPath
	else
		return GetCachedIconString(texPath, invert)
	end
end
