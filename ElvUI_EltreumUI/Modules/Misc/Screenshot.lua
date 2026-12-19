local E = unpack(ElvUI)
local _G = _G
local CreateFrame = _G.CreateFrame
local Screenshot = _G.Screenshot

local EltruismScreenShot
function ElvUI_EltreumUI:AutoScreenshot()
	if E.db.ElvUI_EltreumUI.otherstuff.screenshot then
		if not EltruismScreenShot then
			EltruismScreenShot = CreateFrame("Frame", "EltruismScreenShot")
			EltruismScreenShot:SetScript("OnEvent", function(_,event)
				if event == "PLAYER_LEVEL_UP" then
					E:Delay(2, function() Screenshot() end)
				else
					E:Delay(1, function() Screenshot() end)
				end
			end)
		end
		if E.Modern or E.Mists or E.TBC or E.Wrath then
			EltruismScreenShot:RegisterEvent("ACHIEVEMENT_EARNED")
			EltruismScreenShot:RegisterEvent("CHALLENGE_MODE_COMPLETED")
		end
		EltruismScreenShot:RegisterEvent("PLAYER_LEVEL_UP")
	elseif EltruismScreenShot then
		EltruismScreenShot:UnregisterAllEvents()
	end
end
