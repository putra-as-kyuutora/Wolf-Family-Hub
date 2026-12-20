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
	
	-- Load panel modules from GitHub
	local baseUrl = "https://raw.githubusercontent.com/putra-as-kyuutora/Wolf-Family-Hub/main/WolfUni/tabs/Visual/"
	
	print("📦 Loading Visual tab panels...")
	
	local PreviewPanel = loadstring(game:HttpGet(baseUrl .. "PreviewPanel.lua"))()
	local WhatToDrawPanel = loadstring(game:HttpGet(baseUrl .. "WhatToDrawPanel.lua"))()
	local ColourPanel = loadstring(game:HttpGet(baseUrl .. "ColourPanel.lua"))()
	
	print("✅ Visual panels loaded")
	
	-- ═══════════════════════════════════════════════════════
	-- LAYOUT STRUCTURE
	-- ═══════════════════════════════════════════════════════
	--
	-- Main horizontal split (Left side | Right side)
	-- Left: Preview panel (45%)
	-- Right: Vertical split (What to draw top | Colour bottom)
	--
	
	local MainHorizontalSplit = Window:CreateSplitContainer({
		Orientation = "Horizontal",
		InitialSplit = 0.45,
		MinSize = 300,
		Resizable = true
	})
	MainHorizontalSplit.Instance.Parent = Layout
	
	-- Right side vertical split
	local RightVerticalSplit = Window:CreateSplitContainer({
		Orientation = "Vertical",
		InitialSplit = 0.5,
		MinSize = 150,
		Resizable = true
	})
	
	-- Create panels
	local preview = PreviewPanel.Create(Window, Library, previewSettings)
	local whatToDraw = WhatToDrawPanel.Create(Window, Library, previewSettings)
	local colour = ColourPanel.Create(Window, Library, previewSettings)
	
	-- Assemble layout
	MainHorizontalSplit:SetPanel1(preview)
	MainHorizontalSplit:SetPanel2(RightVerticalSplit)
	RightVerticalSplit:SetPanel1(whatToDraw)
	RightVerticalSplit:SetPanel2(colour)
	
	print("✅ Visual tab layout assembled")
	
	return {
		Settings = previewSettings,
		Panels = {
			Preview = preview,
			WhatToDraw = whatToDraw,
			Colour = colour
		}
	}
end

return VisualTab
