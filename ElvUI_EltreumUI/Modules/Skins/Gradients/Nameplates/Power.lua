local E = unpack(ElvUI)
local NP = E:GetModule('NamePlates')
local _G = _G
local CreateColor = _G.CreateColor
local npPowerMin = CreateColor(1, 1, 1, 1)
local npPowerMax = CreateColor(1, 1, 1, 1)
local pairs = _G.pairs
local hooksecurefunc = _G.hooksecurefunc
local powerTypes = {
	power = true,
	classpower = true,
	runes = true,
}

local function ApplyNPBarGradient(bar, r, g, b, barType)
	local gm = E.db.ElvUI_EltreumUI.unitframes.gradientmode
	if not (gm.npenable and E.db.ElvUI_EltreumUI.unitframes.UFmodifications) then return end
	if barType == "power" then
		if not gm.enablepower then return end
	elseif not gm.enableclassbar then
		return
	end

	local tex = bar:GetStatusBarTexture()
	if tex then
		local orientation = gm.nporientation or "VERTICAL"
		npPowerMin:SetRGBA(E:Clamp(r - 0.5, 0, 1), E:Clamp(g - 0.5, 0, 1), E:Clamp(b - 0.5, 0, 1), 1)
		npPowerMax:SetRGBA(E:Clamp(r + 0.2, 0, 1), E:Clamp(g + 0.2, 0, 1), E:Clamp(b + 0.2, 0, 1), 1)
		tex:SetGradient(orientation, npPowerMin, npPowerMax)
	end
end

--power gradient/combo/runes
function ElvUI_EltreumUI:NPClassPower_SetBarColor(_, bar, r, g, b)
	local barType = NP.StatusBars[bar]
	if powerTypes[barType] then
		if r and E:NotSecretValue(r) then
			bar.EltruismR, bar.EltruismG, bar.EltruismB = r, g, b
			if not ElvUI_EltreumUI:EncounterCheck() then
				ApplyNPBarGradient(bar, r, g, b, barType)
			end
		else
			bar.EltruismR = nil
		end
	end
end
ElvUI_EltreumUI:SecureHook(NP, "SetStatusBarColor", "NPClassPower_SetBarColor")

--stagger uses oUF SetStatusBarColor directly
local function Stagger_SetStatusBarColor(bar, r, g, b)
	if r and E:NotSecretValue(r) then
		bar.EltruismR, bar.EltruismG, bar.EltruismB = r, g, b
		if not ElvUI_EltreumUI:EncounterCheck() then
			ApplyNPBarGradient(bar, r, g, b, "stagger")
		end
	else
		bar.EltruismR = nil
	end
end

function ElvUI_EltreumUI:NP_Update_Stagger(_, nameplate)
	local stagger = nameplate.Stagger
	if stagger and not stagger.EltruismHook then
		hooksecurefunc(stagger, "SetStatusBarColor", Stagger_SetStatusBarColor)
		stagger.EltruismHook = true
	end
end
ElvUI_EltreumUI:SecureHook(NP, "Update_Stagger", "NP_Update_Stagger")

--reapply gradients after ElvUI resets statusbar textures
function ElvUI_EltreumUI:NP_Update_StatusBars()
	local gm = E.db.ElvUI_EltreumUI.unitframes.gradientmode
	if not (gm.npenable and E.db.ElvUI_EltreumUI.unitframes.UFmodifications and (gm.enablepower or gm.enableclassbar)) then return end
	if not NP.StatusBars or ElvUI_EltreumUI:EncounterCheck() then return end
	for bar, barType in pairs(NP.StatusBars) do
		if bar.EltruismR then
			ApplyNPBarGradient(bar, bar.EltruismR, bar.EltruismG, bar.EltruismB, barType)
		end
	end
end
ElvUI_EltreumUI:SecureHook(NP, "Update_StatusBars", "NP_Update_StatusBars")

--style filters were removed
--[[
--to fix stylefilter for gradient nameplates
function ElvUI_EltreumUI:StyleFilterClearChanges(frame)
	if ElvUI_EltreumUI:EncounterCheck() then return end
	-- bar stuff
	local h = frame.Health
	if h.r and h.g and h.b then
		if E.db.ElvUI_EltreumUI.unitframes.gradientmode.npenable then
			ElvUI_EltreumUI.GradientNameplates(frame)
		end
	end
end
hooksecurefunc(NP, "StyleFilterClearChanges", ElvUI_EltreumUI.StyleFilterClearChanges)

--to set slight gradient to style filter
function ElvUI_EltreumUI:StyleFilterSetChanges(frame)
	if ElvUI_EltreumUI:EncounterCheck() then return end
	if E.db.ElvUI_EltreumUI.unitframes.gradientmode.npenable then
		if frame.StyleFilterChanges.health and frame.StyleFilterChanges.health.colors then
			local hc = frame.StyleFilterChanges.health.color
			if E.db.ElvUI_EltreumUI.unitframes.gradientmode.npcustomcolor then
				frame.Health:GetStatusBarTexture():SetGradient(E.db.ElvUI_EltreumUI.unitframes.gradientmode.nporientation or "VERTICAL", {r=hc.r,g= hc.g,b= hc.b,a= hc.a or 1}, {r=hc.r + E.db.ElvUI_EltreumUI.unitframes.gradientmode.stylefilterr,g= hc.g + E.db.ElvUI_EltreumUI.unitframes.gradientmode.stylefilterg,b= hc.b + E.db.ElvUI_EltreumUI.unitframes.gradientmode.stylefilterb,a= hc.a or 1})
			else
				frame.Health:GetStatusBarTexture():SetGradient(E.db.ElvUI_EltreumUI.unitframes.gradientmode.nporientation or "VERTICAL", {r=hc.r,g= hc.g,b= hc.b,a= hc.a or 1}, {r=hc.r-0.4,g= hc.g-0.4,b= hc.b-0.4,a= hc.a or 1})
			end
		end
	end
end
hooksecurefunc(NP, "StyleFilterSetChanges", ElvUI_EltreumUI.StyleFilterSetChanges)
]]
