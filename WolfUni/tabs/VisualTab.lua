--[[
	VisualTab.lua
	Visual tab that loads and arranges Preview, WhatToDraw, and Colour panels
]]

local VisualTab = {}

function VisualTab.Create(Window, Library)
	-- Shared settings across all panels
	local previewSettings = {
		playerESP = false,
		boxStyle = "Corners",
		fillBox = false,
		boxWidth = 56,
		tracers = "Bottom",
		colorMode = "One colour",
		espColor = Color3.fromRGB(100, 255, 100),
		friendsColor = Color3.fromRGB(100, 200, 255),
		teamColor = Color3.fromRGB(255, 100, 100),
		showInView = true,
		lineWeight = 2,
		transparency = 0,
		fillTransparency = 50,
		maxDistance = 1000,
		showTeam = true,
		showFriends = true,
		showEnemiesOnly = false,
		showDistance = true,
		showName = true,
		showHealthBar = false,
		showSkeleton = false,
		showChams = false
	}
	
	-- Enable custom panel layout
	local Layout = Window:CreatePanelLayout()
	
	-- Load panel modules from GitHub (NO PREVIEW)
	local baseUrl = "https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Family-Hub/main/WolfUni/tabs/Visual/"
	
	print("📦 Loading Visual tab panels...")
	
	local WhatToDrawPanel = loadstring(game:HttpGet(baseUrl .. "WhatToDrawPanel.lua"))()
	local ColourPanel = loadstring(game:HttpGet(baseUrl .. "ColourPanel.lua"))()
	
	print("✅ Visual panels loaded (without preview)")
	
	-- ═══════════════════════════════════════════════════════
	-- SIMPLE LAYOUT - JUST VERTICAL SPLIT (NO PREVIEW)
	-- ═══════════════════════════════════════════════════════
	--
	-- Vertical split: What to draw (top) | Colour (bottom)
	--
	
	local MainVerticalSplit = Window:CreateSplitContainer({
		Orientation = "Vertical",
		InitialSplit = 0.5,
		MinSize = 150,
		Resizable = true
	})
	MainVerticalSplit.Instance.Parent = Layout
	
	-- Create panels (NO PREVIEW)
	local whatToDraw = WhatToDrawPanel.Create(Window, Library, previewSettings)
	local colour = ColourPanel.Create(Window, Library, previewSettings)
	
	-- Assemble layout
	MainVerticalSplit:SetPanel1(whatToDraw)
	MainVerticalSplit:SetPanel2(colour)
	
	print("✅ Visual tab layout assembled (without preview)")
	
	return {
		Settings = previewSettings,
		Panels = {
			WhatToDraw = whatToDraw,
			Colour = colour
		}
	}
end

return VisualTab
