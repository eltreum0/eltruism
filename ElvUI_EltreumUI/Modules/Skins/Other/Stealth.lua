local E = unpack(ElvUI)
local _G = _G
local UIFrameFadeIn = _G.UIFrameFadeIn
local UIFrameFadeOut = _G.UIFrameFadeOut
local IsStealthed = _G.IsStealthed
local CreateFrame = _G.CreateFrame

-- Create Stealth Overlay Frame
local StealthOptionsFrame

local function OnStealthEvent()
	if IsStealthed() then
		StealthOptionsFrame:Show()
		UIFrameFadeIn(StealthOptionsFrame, 0.125, 0, 1)
	else
		UIFrameFadeOut(StealthOptionsFrame, 0.1, 1, 0)
	end
end

local function EnsureStealthFrame()
	if not StealthOptionsFrame then
		StealthOptionsFrame = CreateFrame("Frame", "EltruismStealthOverlay", E.UIParent)
		StealthOptionsFrame:SetPoint("TOPLEFT")
		StealthOptionsFrame:SetPoint("BOTTOMRIGHT")
		StealthOptionsFrame:SetFrameLevel(0)
		StealthOptionsFrame:SetFrameStrata("BACKGROUND")
		StealthOptionsFrame.tex = StealthOptionsFrame:CreateTexture()
		StealthOptionsFrame.tex:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\StealthOverlay.tga")
		StealthOptionsFrame.tex:SetAllPoints(E.UIParent)
		StealthOptionsFrame:Hide()
		StealthOptionsFrame:SetScript("OnEvent", OnStealthEvent)
	end
end

-- Setup the Stealth Overlay Options
function ElvUI_EltreumUI:StealthOptions()
	if E.db.ElvUI_EltreumUI.skins.stealtheffect then
		EnsureStealthFrame()
		StealthOptionsFrame:RegisterEvent("UPDATE_STEALTH")
		if IsStealthed() then
			StealthOptionsFrame:Show()
			UIFrameFadeIn(StealthOptionsFrame, 0.125, 0, 1)
		else
			StealthOptionsFrame:Hide()
		end
	elseif E.db.ElvUI_EltreumUI.skins.screenvignette then
		EnsureStealthFrame()
		StealthOptionsFrame:Show()
		StealthOptionsFrame:SetAlpha(E.db.ElvUI_EltreumUI.skins.screenvignettealpha)
		StealthOptionsFrame:UnregisterAllEvents()
	elseif StealthOptionsFrame then
		StealthOptionsFrame:UnregisterAllEvents()
		StealthOptionsFrame:Hide()
	end
end
