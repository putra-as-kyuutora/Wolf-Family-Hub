--[[
	ColourPanel.lua
	Colour and weight settings panel
]]

local ColourPanel = {}

function ColourPanel.Create(Window, Library, previewSettings)
	local Panel = Window:CreatePanel({
		Title = "🎨 Colour & weight",
		ShowHeader = true,
		HeaderHeight = 40,
		BackgroundColor = Color3.fromRGB(60, 40, 50),
		Padding = 15,
		ScrollingEnabled = true
	})
	
	-- Colour by
	Panel:AddLabel({
		Text = "Colour by",
		Size = 13
	})
	
	Panel:AddDropdown({
		Text = "Mode",
		Options = {"One colour", "Team colour", "Health", "Distance"},
		Default = "One colour",
		Callback = function(option)
			previewSettings.colorMode = option
			print("Color mode:", option)
		end
	})
	
	-- Main colour
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddLabel({
		Text = "Colour",
		Size = 13
	})
	
	Panel:AddColorPicker({
		Text = "ESP Color",
		Default = Color3.fromRGB(100, 255, 100),
		Callback = function(color)
			previewSettings.espColor = color
			print("ESP color changed:", color)
		end
	})
	
	-- Friends colour
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddLabel({
		Text = "Friends",
		Size = 13
	})
	
	Panel:AddColorPicker({
		Text = "Friends Color",
		Default = Color3.fromRGB(100, 200, 255),
		Callback = function(color)
			previewSettings.friendsColor = color
			print("Friends color changed:", color)
		end
	})
	
	-- Team colour
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddLabel({
		Text = "Team",
		Size = 13
	})
	
	Panel:AddColorPicker({
		Text = "Team Color",
		Default = Color3.fromRGB(255, 100, 100),
		Callback = function(color)
			previewSettings.teamColor = color
			print("Team color changed:", color)
		end
	})
	
	-- Own colour when in view
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddToggle({
		Text = "Own colour when in view",
		Default = true,
		Callback = function(enabled)
			previewSettings.showInView = enabled
			print("Show in view:", enabled)
		end
	})
	
	-- Line weight
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddSlider({
		Text = "Line Weight",
		Min = 1,
		Max = 5,
		Default = 2,
		Increment = 1,
		Callback = function(value)
			previewSettings.lineWeight = value
			print("Line weight:", value)
		end
	})
	
	-- Transparency
	Panel:AddSlider({
		Text = "Transparency (%)",
		Min = 0,
		Max = 100,
		Default = 0,
		Increment = 5,
		Callback = function(value)
			previewSettings.transparency = value
			print("Transparency:", value .. "%")
		end
	})
	
	-- Fill transparency
	Panel:AddLabel({
		Text = " ",
		Size = 5
	})
	
	Panel:AddSlider({
		Text = "Fill Transparency (%)",
		Min = 0,
		Max = 100,
		Default = 50,
		Increment = 5,
		Callback = function(value)
			previewSettings.fillTransparency = value
			print("Fill transparency:", value .. "%")
		end
	})
	
	return Panel
end

return ColourPanel
