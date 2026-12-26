local E, L = unpack(ElvUI)
local oUF = E.oUF
local NP = E:GetModule('NamePlates')
local elementAdded = false
local _G = _G
local math = _G.math
local mathfloor = math.floor
local UnitCanAttack = _G.UnitCanAttack
local UnitIsPlayer = _G.UnitIsPlayer
local UnitGUID = _G.UnitGUID
local UnitClassification = _G.UnitClassification
local UnitLevel = _G.UnitLevel
local select = _G.select
local strsplit = _G.strsplit
local string = _G.string
local stringformat = string.format
local tonumber = _G.tonumber
local type = _G.type

local function IsClassicBossID(npcID)
	if not npcID or not ElvUI_EltreumUI.GetClassificationBossIDs then return false end
	local id = tonumber(npcID)
	return id and ElvUI_EltreumUI:GetClassificationBossIDs()[id] or false
end


local textureBase = [[Interface\AddOns\ElvUI_EltreumUI\Media\Textures\Nameplates\]]
local textureBase64 = [[Interface\AddOns\ElvUI_EltreumUI\Media\Textures\Nameplates\64\]]
local textureNames = {
	["TYPE1"] = "star",
	["TYPE2"] = "star2",
	["TYPE3"] = "star3",
	["TYPE4"] = "star4",
	["TYPE5"] = "star5",
	["TYPE6"] = "star6",
	["TYPE7"] = "star7",
	["TYPE8"] = "dragon",
	["TYPE9"] = "dragon2",
	["TYPE10"] = "treasure",
	["TYPE11"] = "skull",
	["TYPE12"] = "skull2",
	["TYPE13"] = "skull3",
	["TYPE14"] = "skull4",
	["TYPE15"] = "skull5",
	["TYPE16"] = "skull6",
	["TYPE17"] = "skull7",
	["TYPE18"] = "skull8",
	["TYPE19"] = "skull9",
	["TYPE20"] = "reaper",
	["TYPE21"] = "reaper2",
	["TYPE22"] = "skull10",
	["TYPE23"] = "skull11",
	["TYPE24"] = "skull12",
	["TYPE25"] = "skull13",
}
local textureDB = {}
local textureDB64 = {}

local function GetTextureByType(textureType, is64)
	local name = textureNames[textureType]
	if not name then return nil end
	local cache = is64 and textureDB64 or textureDB
	local path = cache[textureType]
	if not path then
		path = (is64 and textureBase64 or textureBase)..name
		cache[textureType] = path
	end
	return path
end

 local unitDB = {
	["worldboss"] = "boss",
	["elite"] = "elite",
	["rareelite"] = "rareelite",
	["rare"] = "rare",
}

local keyFields = {
	boss = { r = "bossR", g = "bossG", b = "bossB", icontype = "icontypeboss", custom = "customboss" },
	rareelite = { r = "rareeliteR", g = "rareeliteG", b = "rareeliteB", icontype = "icontyperareelite", custom = "customrareelite" },
	elite = { r = "eliteR", g = "eliteG", b = "eliteB", icontype = "icontypeelite", custom = "customelite" },
	rare = { r = "rareR", g = "rareG", b = "rareB", icontype = "icontyperare", custom = "customrare" },
}
local cachedIconStrings = {}

local function getTexturePath(db, key)
	local fields = keyFields[key]
	local iconType = db[fields.icontype]
	if iconType == "CUSTOM" then
		return [[Interface\AddOns\]] .. db[fields.custom]
	end
	return GetTextureByType(iconType, false)
end

function ElvUI_EltreumUI:GetBossIconTextureAndID(textureType,isbossID,bossID,resolution)
	if textureType then
		return GetTextureByType(textureType, resolution)
	elseif isbossID then
		return IsClassicBossID(bossID)
	end
end

local function Update(self)
	local element = self.EltruismClassificationIndicator

	if element.PreUpdate then
		element:PreUpdate()
	end

	local classification = self.classification
	local frameType = self.frameType

	if frameType then
		--if frameType and frameType == 'ENEMY_NPC' then
		local key = (classification == 'worldboss' or (not E.Modern and IsClassicBossID(self.npcID))) and "boss" or unitDB[classification]
		if key then
			local db = E.db.ElvUI_EltreumUI.nameplates.classification
			local fields = keyFields[key]
			element:SetTexture(getTexturePath(db, key))
			element:SetVertexColor(db[fields.r], db[fields.g], db[fields.b], 1)
			element:Show()
		else
			element:Hide()
		end
	else
		element:Hide()
	end

	if E.db.ElvUI_EltreumUI.dev then
		ElvUI_EltreumUI:Print("npcID: " .. (self.npcID or "nil") .. "," .. (classification or "nil") .. "," .. (frameType or "nil"))
	end

	if element.PostUpdate then
		return element:PostUpdate(classification)
	end
end

local function Path(self, ...)
	return (self.EltruismClassificationIndicator.Override or Update) (self, ...)
end

local function ForceUpdate(element)
	return Path(element.__owner, 'ForceUpdate', element.__owner.__unit)
end

local function Enable(self)
	local element = self.EltruismClassificationIndicator
	if element then
		element.__owner = self
		element.ForceUpdate = ForceUpdate

		if element:IsObjectType('Texture') and not element:GetTexture() then
			element:SetTexture([[Interface\AddOns\ElvUI_EltreumUI\Media\Textures\tinylogo]])
		end

		self:RegisterEvent('UNIT_CLASSIFICATION_CHANGED', Path)

		return true
	end
end

local function Disable(self)
	local element = self.EltruismClassificationIndicator
	if element then
		element:Hide()

		self:UnregisterEvent('UNIT_CLASSIFICATION_CHANGED', Path)
	end
end

local function Construct_ClassificationIndicator(nameplate)
	return nameplate:CreateTexture(nameplate:GetName() .. 'EltruismClassificationIndicator', 'OVERLAY')
end

local function Update_ClassificationIndicator(nameplate)
	if not nameplate or type(nameplate) ~= "table" then return end

	local enabled = E.db.ElvUI_EltreumUI and E.db.ElvUI_EltreumUI.nameplates and E.db.ElvUI_EltreumUI.nameplates.classification and E.db.ElvUI_EltreumUI.nameplates.classification.enable
	local plateDB = NP:PlateDB(nameplate)

	 -- add your settings here
	local db = plateDB and plateDB.eliteIcon
	if enabled and db and db.enable and (nameplate.frameType == 'FRIENDLY_NPC' or nameplate.frameType == 'ENEMY_NPC') then
		--if db and (nameplate.frameType == 'ENEMY_NPC') then
		if not nameplate.EltruismClassificationIndicator and nameplate.RaisedElement then
			nameplate.EltruismClassificationIndicator = Construct_ClassificationIndicator(nameplate.RaisedElement)
		end
		if nameplate.IsElementEnabled and not nameplate:IsElementEnabled('EltruismClassificationIndicator') then
			nameplate:EnableElement('EltruismClassificationIndicator')
		end
		local icon = nameplate.EltruismClassificationIndicator
		if icon and nameplate.IsElementEnabled and nameplate:IsElementEnabled('ClassificationIndicator') then
			if icon.EltruismSize ~= db.size or icon.EltruismPos ~= db.position or icon.EltruismX ~= db.xOffset or icon.EltruismY ~= db.yOffset then
				icon:ClearAllPoints()
				icon:Size(db.size, db.size)
				icon:Point(E.InversePoints[db.position], nameplate, db.position, db.xOffset, db.yOffset)
				icon.EltruismSize = db.size
				icon.EltruismPos = db.position
				icon.EltruismX = db.xOffset
				icon.EltruismY = db.yOffset
			end
			Path(nameplate)
		end

		if nameplate.IsElementEnabled and nameplate:IsElementEnabled('ClassificationIndicator') then --hide elvui's icon if eltruism's is enabled
			if nameplate.ClassificationIndicator and nameplate.ClassificationIndicator:GetAlpha() ~= 0 then
				nameplate.ClassificationIndicator:SetAlpha(0)
			end
		end

	else
		if nameplate.IsElementEnabled and nameplate:IsElementEnabled('EltruismClassificationIndicator') then
			nameplate:DisableElement('EltruismClassificationIndicator')
		end
		if nameplate.EltruismClassificationIndicator then
			nameplate.EltruismClassificationIndicator:Hide()
		end
		if not enabled and nameplate.ClassificationIndicator and nameplate.ClassificationIndicator:GetAlpha() == 0 then
			nameplate.ClassificationIndicator:SetAlpha(1)
		end
	end
end

function ElvUI_EltreumUI:NP_StylePlate_Classification(nameplate)
	if not E.db.ElvUI_EltreumUI.nameplates.classification.enable then return end
	local plate = (type(nameplate) == "table" and nameplate) or (type(self) == "table" and self ~= ElvUI_EltreumUI and self)
	if plate and plate.RaisedElement and not plate.EltruismClassificationIndicator then
		plate.EltruismClassificationIndicator = Construct_ClassificationIndicator(plate.RaisedElement)
	end
end

function ElvUI_EltreumUI:NP_Update_ClassificationIndicator(_, nameplate)
	Update_ClassificationIndicator(nameplate or _)
end

function ElvUI_EltreumUI:NPClassificatioNIcon()
	if E.db.ElvUI_EltreumUI.nameplates.classification.enable then
		-- hook to create the icon
		if not self.NPClassificationHooked then
			ElvUI_EltreumUI:SecureHook(NP, "Update_ClassificationIndicator", "NP_Update_ClassificationIndicator")
			self.NPClassificationHooked = true
		end

		-- add it to ouf
		if not elementAdded then
			oUF:AddElement('EltruismClassificationIndicator', Path, Enable, Disable)
			elementAdded = true
		end
	end
end

--Difficulty Icon for npcs
local function returnIcon(classification, isBoss)
	local key = isBoss and "boss" or unitDB[classification]
	if not key then return end

	local db = E.db.ElvUI_EltreumUI.nameplates.classification
	local fields = keyFields[key]
	local tex = getTexturePath(db, key)
	local r = mathfloor(db[fields.r] * 255)
	local g = mathfloor(db[fields.g] * 255)
	local b = mathfloor(db[fields.b] * 255)

	local cache = cachedIconStrings[key]
	if cache and cache.tex == tex and cache.r == r and cache.g == g and cache.b == b then
		return cache.str
	end
	local str = stringformat("|T%s:0:0:0:0:32:32:0:32:0:32:%d:%d:%d|t", tex, r, g, b)
	cachedIconStrings[key] = { tex = tex, r = r, g = g, b = b, str = str }
	return str
end

E:AddTag('eltruism:classification', 'UNIT_NAME_UPDATE', function(unit)
	-- if not ElvUI_EltreumUI:IsThisASafeSecret() then return end
	local classification = UnitClassification(unit) -- "worldboss", "rareelite", "elite", "rare", "normal", "trivial", or "minus"
	if E.Modern then
		local isBoss = not UnitIsPlayer(unit) and UnitCanAttack("player", unit) and UnitLevel(unit) == -1
		return returnIcon(classification, isBoss)
	end
	local guid = UnitGUID(unit)
	if guid and not UnitIsPlayer(unit) and UnitCanAttack("player", unit) then
		local unitID = select(6, strsplit('-', guid))
		return returnIcon(classification, IsClassicBossID(unitID))
	end
end)
E:AddTagInfo('eltruism:classification', ElvUI_EltreumUI.Name .. " " .. L["Miscellaneous"], L["Shows an Icon for the classification of the unit"])
