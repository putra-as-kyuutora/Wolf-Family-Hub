--[[
	WhatToDrawPanel.lua
	What to draw settings panel - box style, tracers, distance, name, health
]]

local WhatToDrawPanel = {}

function WhatToDrawPanel.Create(Window, Library, previewSettings)
	local Panel = Window:CreatePanel({
		Title = "📋 What to draw",
		ShowHeader = true,
		HeaderHeight = 40,
		BackgroundColor = Color3.fromRGB(55, 35, 45),
		Padding = 15,
		ScrollingEnabled = true
	})
	
	-- Elements section
	Panel:AddLabel({
		Text = "Elements",
		Size = 14
	})
	
	Panel:AddLabel({
		Text = "5 selected",
		Size = 11
	})
	
	-- Box Style
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddLabel({
		Text = "Box style",
		Size = 13
	})
	
	Panel:AddDropdown({
		Text = "Style",
		Options = {"Corners", "Full", "2D", "3D"},
		Default = "Corners",
		Callback = function(option)
			previewSettings.boxStyle = option
			print("Box style:", option)
		end
	})
	
	-- Fill the box
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddToggle({
		Text = "Fill the box",
		Default = false,
		Callback = function(enabled)
			previewSettings.fillBox = enabled
			print("Fill box:", enabled)
		end
	})
	
	-- Box width
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddSlider({
		Text = "Box width (% of height)",
		Min = 20,
		Max = 100,
		Default = 56,
		Increment = 1,
		Callback = function(value)
			previewSettings.boxWidth = value
			print("Box width:", value .. "%")
		end
	})
	
	-- Tracers
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddLabel({
		Text = "Tracers...",
		Size = 13
	})
	
	Panel:AddDropdown({
		Text = "Position",
		Options = {"Bottom", "Centre", "Top", "Mouse", "Off"},
		Default = "Bottom",
		Callback = function(option)
			previewSettings.tracers = option
			print("Tracers:", option)
		end
	})
	
	-- Distance text
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddToggle({
		Text = "Show Distance",
		Default = true,
		Callback = function(enabled)
			previewSettings.showDistance = enabled
			print("Show distance:", enabled)
		end
	})
	
	-- Name text
	Panel:AddToggle({
		Text = "Show Name",
		Default = true,
		Callback = function(enabled)
			previewSettings.showName = enabled
			print("Show name:", enabled)
		end
	})
	
	-- Health bar
	Panel:AddToggle({
		Text = "Show Health Bar",
		Default = false,
		Callback = function(enabled)
			previewSettings.showHealthBar = enabled
			print("Show health bar:", enabled)
		end
	})
	
	-- Skeleton
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddToggle({
		Text = "Show Skeleton",
		Default = false,
		Callback = function(enabled)
			previewSettings.showSkeleton = enabled
			print("Show skeleton:", enabled)
		end
	})
	
	-- Chams
	Panel:AddToggle({
		Text = "Show Chams",
		Default = false,
		Callback = function(enabled)
			previewSettings.showChams = enabled
			print("Show chams:", enabled)
		end
	})
	
	return Panel
end

return WhatToDrawPanel
