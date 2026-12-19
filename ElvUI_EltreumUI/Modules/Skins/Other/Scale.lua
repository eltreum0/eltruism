local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G

local function ApplyFrameScale(self)
	local scale = E.db.ElvUI_EltreumUI.otherstuff[self.EltruismScaleKey]
	if scale then
		self:SetScale(scale)
	end
end

local function HookFrameScale(frame, key)
	if frame and not frame.EltruismScaleHooked then
		frame.EltruismScaleKey = key
		frame:HookScript("OnShow", ApplyFrameScale)
		frame.EltruismScaleHooked = true
	end
end

--frame scaling
function ElvUI_EltreumUI:FrameScales()
	HookFrameScale(_G["TaxiFrame"], "taxiscale")
	HookFrameScale(_G["FlightMapFrame"], "taxiscale")
	HookFrameScale(_G["ElvUI_ContainerFrame"], "bagscale")
	HookFrameScale(_G["ElvUI_BankContainerFrame"], "bankscale")
	HookFrameScale(_G["ElvLootFrame"], "lootscale")
end

local function HookFlightMapScale()
	HookFrameScale(_G["FlightMapFrame"], "taxiscale")
end
S:AddCallbackForAddon('Blizzard_FlightMap', 'EltruismFlightMapScale', HookFlightMapScale)
